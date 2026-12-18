#!/usr/bin/env python3
"""Build and query this app's registry database: every ID of its docs and every link between them.

The docs are the source of truth. The database is an index built from them, never edited: change
the file, and the next command rebuilds it.

    registry_db.py build             rebuild .registry/registry.db from the docs
    registry_db.py check [CHECK...]  run the shipped checks (all, or those named: L3-02, or CODE for every CODE check)
        --since REV                  also compare with the docs at git revision REV (G-03)
    registry_db.py impact ID...      everything a change to these IDs can reach, nearest first
    registry_db.py where ID...       where each ID is defined and every line that cites it
    registry_db.py query SQL         run one read-only SQL query
    registry_db.py schema            list the tables and views with their columns
    registry_db.py diff BASE HEAD    IDs and links added, removed or changed between two docs folders,
                                     then G-03: exits 1 when an ID is gone without being retired
    registry_db.py changes REV       what changed in the docs since git revision REV, old and new values,
                                     and the prompts to run again
    registry_db.py auto-decisions    the decisions chosen on autopilot that wait for review (--count: how many)
    registry_db.py questions ID...   the open questions a task on these IDs can settle

Every command except build and diff first rebuilds the database when a doc changed since it was built.
Docs are read from docs/ and claude_docs/ at the repo root: *.yaml files, and the ```yaml blocks of
*.md files, joined in order so that a YAML split over several blocks parses as one. A flow (prompt 5)
is prose, not YAML: it is defined by a Markdown heading that starts with its ID ("## FL-01 Connexion"),
and its section cites the pages, features and entities it links to. A rule, a criterion or a requirement
(BR, AC, NFR) is defined by the first line that starts with its ID, in a feature spec or the cross-cutting page,
with a criterion's proof block under it. The TLA+ models give the rules they check (BR_007_2), the backlog its
tasks (T) and what they serve, the questions register and the workarounds log their entries (Q, W), and the
threat model its findings.
The code is read from src/ for its names only, never for what it does: the folders, files, routes, test
identifiers and test names that carry an ID land in the `code` table.
"""
import argparse
import datetime
import hashlib
import io
import json
import os
import re
import sqlite3
import subprocess
import sys
import tarfile
import tempfile
from pathlib import Path

try:
    import yaml
except ImportError:
    sys.exit("registry_db.py needs PyYAML: pip install pyyaml")

HERE = Path(__file__).resolve().parent
CHECKS_FILE = HERE / "checks.sql"
DEFAULT_DOCS = ["docs", "claude_docs"]
DEFAULT_CODE = "src"
DB_REL = Path(".registry") / "registry.db"
PLATFORMS = ("web", "desktop", "mobile")
CANONICAL = "canonical"

# Kind of each ID, most specific prefix first, so that SM-E-03 is never read as E-03.
KINDS = [
    ("state_model", r"SM-E-\d{2,}"),
    ("nfr", r"NFR-(?:\d{3,}|X)-\d+"),
    ("rule", r"BR-(?:\d{3,}|X)-\d+"),
    ("criterion", r"AC-(?:\d{3,}|X)-\d+"),
    ("table", r"TB-\d{2,}"),
    ("data_flow", r"DF-\d{2,}"),
    ("flow", r"FL-\d{2,}"),
    ("component", r"C-[WDM]?\d{2,}-\d{2,}"),
    ("page_state", r"P-[WDM]?\d{2,}\.[a-z]{1,2}"),
    ("page", r"P-[WDM]?\d{2,}"),
    ("variant", r"F-\d{3,}\.[a-z]{1,2}"),
    ("feature", r"F-\d{3,}"),
    ("entity", r"E-\d{2,}"),
    ("role", r"R-\d{2,}"),
    ("decision", r"D-\d{2,}"),
    ("node", r"N-\d{2,}"),
    ("question", r"Q-\d{2,}"),
    ("workaround", r"W-\d{2,}"),
    ("task", r"T-\d{3,}"),
    ("token", r"TK-\d{2,}"),
    ("primitive", r"UI-\d{2,}"),
    ("infra_resource", r"IR-\d{2,}"),
    ("migration", r"MIG-\d{2,}"),
]
KIND_RES = [(k, re.compile(p)) for k, p in KINDS]
MENTION_RE = re.compile(r"(?<![\w-])(?:" + "|".join(p for _, p in KINDS) + r")(?![\w-])")
# A format template copied from a prompt is not data. It is a YAML block where a placeholder ID is a
# value (`stockage: N-xx`, not a quoted sentence or a comment that names one), or where every `nom:`
# is empty.
PLACEHOLDER_RE = re.compile(r"(?<![\w-])(?:P-[WDM]?|F-|E-|R-|D-|TB-|N-|DF-|FL-|C-|SM-E-|TK-|UI-|IR-|MIG-|T-)(?:x{2,3}|NNN?)(?![\w])")
QUOTED_RE = re.compile(r"\"(?:[^\"\\]|\\.)*\"|'(?:[^']|'')*'")
COMMENT_RE = re.compile(r"(?:^|\s)#.*$")
EMPTY_NOM_RE = re.compile(r"^\s*(?:-\s*)?nom\s*:\s*$")
FULL_NOM_RE = re.compile(r"^\s*(?:-\s*)?nom\s*:\s*\S")


def is_template(block):
    bare = [COMMENT_RE.sub("", QUOTED_RE.sub('""', line)) for line in block.splitlines()]
    if any(PLACEHOLDER_RE.search(line) for line in bare):
        return True
    return any(EMPTY_NOM_RE.match(l) for l in bare) and not any(FULL_NOM_RE.match(l) for l in bare)
FENCE_OPEN_RE = re.compile(r"^(`{3,}|~{3,})\s*([\w-]*)\s*$")
ID_LINE_RE = re.compile(r"^\s*(?:-\s*)?(?:id|page)\s*:\s*['\"]?([A-Z][\w.-]*)")
ARCHIVE_RE = re.compile(r"archiv", re.I)
HEADING_RE = re.compile(r"^(#{1,6})\s+(.*?)\s*#*\s*$")
# A flow's heading starts with its ID, after an optional "Flow": "## FL-01 Connexion", "### Flow FL-02 : Purge".
FLOW_HEADING_RE = re.compile(r"^(?:\*\*)?(?:flow\s+)?(FL-\d{2,})(?![\w-])(?:\*\*)?[\s:·.–—-]*(.*)$", re.I)
NAME_TRIM = " \t\"'«»“”*:·–—-"
# A rule, criterion or requirement is defined by the line that starts with its ID: "BR-012-3: refuses an expired coupon",
# as a list item, a heading or a table row too.
SPEC_ID_RE = re.compile(r"^\s*(?:[-*+]\s+|#{1,6}\s+|\|\s*)?(?:\*\*|`)?((BR|AC|NFR)-(?:\d{3,}|X)-\d+)(?![\w-])(.*)$")
SPEC_KINDS = {"BR": "rule", "AC": "criterion", "NFR": "nfr"}
# An NFR the infrastructure is sized from starts with its measure and number: "NFR-X-3: rpo ≤ 15 min, we lose…".
# The value runs to the first comma, semicolon or dash followed by a space.
MEASURE_RE = re.compile(r"^(charge|volume|disponibilit[eé]|rpo|rto|r[eé]sidence)(?![\w-])\s*(≤|<=|≥|>=|=|<|>|:)?\s*(.*)$", re.I)
MEASURE_END_RE = re.compile(r"\s*(?:[,;—–]\s|\s-\s)")
DURATION_RE = re.compile(r"^(\d+(?:[.,]\d+)?)\s*(s|sec|secondes?|seconds?|min|minutes?|mn|h|heures?|hours?|j|jours?|d|days?)?$", re.I)
DURATION_UNITS = {"s": 1, "sec": 1, "seconde": 1, "secondes": 1, "second": 1, "seconds": 1, "min": 60, "minute": 60,
                  "minutes": 60, "mn": 60, "h": 3600, "heure": 3600, "heures": 3600, "hour": 3600, "hours": 3600,
                  "j": 86400, "jour": 86400, "jours": 86400, "d": 86400, "day": 86400, "days": 86400}
MENTIONS_RPO_RTO_RE = re.compile(r"(?<![\w-])(rpo|rto)(?![\w-])", re.I)


def duration_seconds(value):
    """A duration as written in the docs (15 min, 2 h, 30 s, 0, continue) in seconds; None when unreadable."""
    v = (value or "").strip().lower()
    if v in ("continue", "continu", "continuous", "0"):
        return 0
    m = DURATION_RE.match(v)
    if not m or not m.group(2):
        return None
    return float(m.group(1).replace(",", ".")) * DURATION_UNITS[m.group(2)]


def nfr_measure(wording):
    """(measure, operator, value) for an NFR whose wording starts with a measure the database knows, else None."""
    m = MEASURE_RE.match(wording or "")
    if not m:
        return None
    measure = m.group(1).lower().replace("é", "e")
    value = MEASURE_END_RE.split(m.group(3), maxsplit=1)[0].strip().rstrip(".")
    return measure, (m.group(2) or "").replace("<=", "≤").replace(">=", "≥"), value
# The names in the code that carry an ID (the method's Reference part, "Where the IDs go").
FEATURE_FOLDER_RE = re.compile(r"(F-\d{3,})(?:-|$)")
JOB_FOLDER_RE = re.compile(r"(FL-\d{2,})(?:-|$)")
ENTITY_FOLDER_RE = re.compile(r"(E-\d{2,})(?:-|$)")
CONTRACT_FILE_RE = re.compile(r"(DF-\d{2,})[-.]")
# A primitive's folder in src/ui/primitives/ (UI-03-button), an infrastructure resource's file or folder in infra/
# (IR-02-jobs-queue.tf). Other names there (the navigation shell, the tokens file, main.tf) carry no ID.
PRIMITIVE_FOLDER_RE = re.compile(r"(UI-\d+)(?:-|$)")
INFRA_FILE_RE = re.compile(r"(IR-\d+)(?:[-.]|$)")
INFRA_DIR = "infra"
ROUTE_RE = re.compile(r"(?<![\w-])(P-[WDM]?\d{2,})-[a-z][a-z0-9]*(?:-[a-z0-9]+)*(?![\w-])")
COMPONENT_RE = re.compile(r"(?<![\w-])C-[WDM]?\d{2,}-\d{2,}(?![\w-])")
TEST_NAME_RE = re.compile(r"""["'`]((?:BR|AC|NFR)-(?:\d{3,}|X)-\d+)\s*:\s*([^"'`]*)""")
BOUNDARY_TEST_RE = re.compile(r"""["'`](DF-\d{2,})\s*:\s*([^"'`]*)""")
# A line that starts like a rule, criterion or requirement but whose ID breaks the format (BR-12-3).
SPEC_NEAR_RE = re.compile(r"^\s*(?:[-*+]\s+|#{1,6}\s+|\|\s*)?(?:\*\*|`)?((?:BR|AC|NFR)-[\w.-]*)")
# A feature spec is named after its feature: docs/features/F-012-apply-coupon.md.
SPEC_FILE_RE = re.compile(r"^(F-\d{3,})(?![\d])")
# The lines of a proof block, under its criterion: Reach, Do, Expect (in the snapshot), Proof.
PROOF_FIELD_RE = re.compile(r"^\s*(?:[-*]\s+)?(?:\*\*)?(Reach|Do|Expect[^:]*|Proof)(?:\*\*)?\s*:\s*(.*)$", re.I)
NO_SCREEN_RE = re.compile(r"nothing on screen|no proof block|rien à l'écran|pas de bloc de preuve", re.I)
SCREENSHOT_RE = re.compile(r"([A-Z]{2,3}-(?:\d{3,}|X)-\d+)\.(web|desktop|ios|android)\.png")
# A quoted name in a Do line, unless it is what is typed ("type "OLD10" in …").
QUOTED_NAME_RE = re.compile(r"(?<!\w)(type|tape|saisis|enter|write)?\s*[\"“«]\s*([^\"”»]+?)\s*[\"”»]", re.I)
# A rule checked in a TLA+ model is named after its business rule: BR_007_2 == …
MODEL_RULE_RE = re.compile(r"^\s*(BR_(?:\d{3,}|X)_\d+)\s*(?:\([^)]*\))?\s*==")
COLUMN_REF_RE = re.compile(r"(?<![\w-])(TB-\d{2,}\.[A-Za-z_][\w.]*)")
THREAT_FILE_RE = re.compile(r"threat|menace", re.I)
NOTE_FILES = {"questions.md": ("question", "Q"), "workarounds.md": ("workaround", "W")}
NOTE_RE = re.compile(r"^\s*(?:[-*+]\s+|#{1,6}\s+|\|\s*)?(?:\*\*|`)?((?:Q|W)-\d{2,})(?![\w-])(.*)$")
LIST_ITEM_RE = re.compile(r"^\s*(?:[-*+]|\d+[.)])\s+\S")
TABLE_SEP_RE = re.compile(r"^\s*\|?\s*:?-{3,}:?\s*(?:\|\s*:?-{3,}:?\s*)*\|?\s*$")
CODE_SKIP_DIRS = {"node_modules", "dist", "build", "coverage", "vendor", "__pycache__"}
CODE_MAX_BYTES = 2_000_000
# The link from a flow to each kind of ID its section cites.
FLOW_RELS = {"page": "flow_page", "page_state": "flow_page", "feature": "flow_feature", "variant": "flow_feature",
             "entity": "flow_entity", "role": "flow_role", "decision": "flow_decision", "flow": "flow_flow"}

# Direction of each link for the impact walk: 1 when a change to `source` can affect `target`,
# 0 when it is the other way round. Links not listed here (aliases) stay out of the `links` view.
REL_DIRECTION = {
    "page_state": 1, "page_feature": 0, "feature_page": 1, "feature_role": 0, "feature_entity": 0,
    "entity_feature": 1, "variant_feature": 0, "variant_page": 1, "variant_role": 0,
    "decision_cites": 1, "table_entity": 0, "table_store": 0, "column_reference": 0,
    "node_role": 0, "data_flow_source": 0, "data_flow_target": 0, "data_flow_entity": 0,
    "data_flow_feature": 0, "data_flow_flow": 0, "contract_role": 0, "component_page": 0,
    "component_feature": 0, "component_table": 0, "component_data_flow": 0,
    "component_condition": 0, "component_visible_role": 0, "flow_page": 0, "flow_feature": 0, "flow_entity": 0, "flow_role": 0,
    "flow_decision": 0, "flow_flow": 0, "flow_cites": 0,
    "task_feature": 0, "task_serves": 0, "note_cites": 0,
    "primitive_token": 0, "component_primitive": 0,
    "sizing_node": 0, "sizing_cites": 0, "sizing_behind": 0, "sizing_read_replica": 0,
    "resource_cites": 0, "resource_flow": 0, "resource_reads": 0, "resource_dead_letter": 0, "resource_serves": 0,
    "migration_decision": 0, "migration_task": 1,
}

SCHEMA = """
CREATE TABLE meta(key TEXT PRIMARY KEY, value TEXT);
CREATE TABLE sources(path TEXT, part TEXT, content TEXT, scope TEXT, note TEXT);
CREATE TABLE docs(path TEXT PRIMARY KEY, scope TEXT, archived INT);
CREATE TABLE defs(scope TEXT, id TEXT, kind TEXT, expected_kind TEXT, path TEXT, line INT, name TEXT, data TEXT, number TEXT);
CREATE TABLE refs(scope TEXT, source TEXT, rel TEXT, target TEXT, path TEXT);
CREATE TABLE aliases(kind TEXT, id TEXT, platform TEXT, alias TEXT, path TEXT, partial INT DEFAULT 0, retired INT DEFAULT 0);
CREATE TABLE alias_decisions(scope TEXT, id TEXT, decision TEXT, path TEXT);
CREATE TABLE retired(scope TEXT, id TEXT, decision TEXT, path TEXT);
CREATE TABLE roles(scope TEXT, id TEXT, name TEXT, reach TEXT, path TEXT);
CREATE TABLE pages(scope TEXT, id TEXT, name TEXT, platform TEXT, path TEXT);
CREATE TABLE features(scope TEXT, id TEXT, name TEXT, operations TEXT, path TEXT);
CREATE TABLE feature_platforms(scope TEXT, feature TEXT, platform TEXT);
CREATE TABLE variants(scope TEXT, id TEXT, feature TEXT, difference TEXT, own_access INT, path TEXT);
CREATE TABLE variant_platforms(scope TEXT, variant TEXT, platform TEXT);
CREATE TABLE entities(scope TEXT, id TEXT, name TEXT, path TEXT);
CREATE TABLE entity_fields(scope TEXT, entity TEXT, field TEXT);
CREATE TABLE decisions(scope TEXT, id TEXT, subject TEXT, choice TEXT, reason TEXT, path TEXT);
CREATE TABLE data_tables(id TEXT, name TEXT, type TEXT, store TEXT, entity TEXT, reason TEXT, path TEXT);
CREATE TABLE table_columns(table_id TEXT, name TEXT, type TEXT, key TEXT, reference TEXT, required INT, reason TEXT);
CREATE TABLE nodes(id TEXT, type TEXT, name TEXT, role TEXT, model TEXT, path TEXT);
CREATE TABLE data_flows(id TEXT, source TEXT, target TEXT, protocol TEXT, sensitive INT, path TEXT);
CREATE TABLE page_contracts(page TEXT, name TEXT, path TEXT);
CREATE TABLE components(id TEXT, page TEXT, accessible_name TEXT, type TEXT, feature TEXT, primitive TEXT, path TEXT);
CREATE TABLE tokens(id TEXT, name TEXT, type TEXT, value TEXT, reason TEXT, path TEXT);
CREATE TABLE primitives(id TEXT, name TEXT, states TEXT, path TEXT);
CREATE TABLE primitive_platforms(primitive TEXT, platform TEXT);
CREATE TABLE infra_regions(name TEXT, usage TEXT, reason TEXT, path TEXT);
-- One row per entry of `dimensionnement`: the server or a store, by its node. Empty when the entry does not say.
-- backup_seconds and failover_seconds: the backup interval and the failover time (bascule_en) in seconds,
-- empty when not written or not a duration the script reads.
CREATE TABLE infra_sizing(node TEXT, instances TEXT, scaling TEXT, zones TEXT, behind TEXT, primaries TEXT,
  replicas TEXT, failover TEXT, failover_time TEXT, backup_frequency TEXT, backup_retention TEXT, reason TEXT, path TEXT,
  backup_seconds REAL, failover_seconds REAL);
-- The measure and number an NFR starts with (rpo ≤ 15 min); seconds for an RPO or an RTO the script can read.
CREATE TABLE nfr_measures(nfr TEXT, measure TEXT, op TEXT, value TEXT, seconds REAL, path TEXT, line INT);
-- The day the app went into production: the registry's `mise_en_production`.
CREATE TABLE production(since TEXT, path TEXT);
-- A migration (prompt 17) and its steps, in order. The items of a step: what it changes in the official docs
-- (an ID, TB-xx.column, or `regions`). A step's status is its task's, in the backlog.
CREATE TABLE migrations(id TEXT, name TEXT, decision TEXT, start TEXT, target TEXT, path TEXT);
CREATE TABLE migration_steps(migration TEXT, n INT, task TEXT, state TEXT, back TEXT, no_return INT, proof TEXT, path TEXT);
CREATE TABLE migration_items(migration TEXT, n INT, item TEXT);
CREATE TABLE infra_resources(id TEXT, type TEXT, name TEXT, ordering TEXT, order_key TEXT, delivery TEXT,
  retries TEXT, dead_letter TEXT, instances TEXT, scaling TEXT, reason TEXT, path TEXT);
CREATE TABLE component_columns(component TEXT, column_ref TEXT, mode TEXT);
CREATE TABLE component_conditions(component TEXT, mode TEXT, condition TEXT);
CREATE TABLE condition_columns(component TEXT, column_ref TEXT);
CREATE TABLE page_entries(page TEXT, kind TEXT, value TEXT, path TEXT);
CREATE TABLE spec_files(path TEXT, feature TEXT, cross_cutting INT);
CREATE TABLE spec_lines(id TEXT, path TEXT, line INT);
CREATE TABLE spec_bad_ids(path TEXT, line INT, written TEXT);
CREATE TABLE proof_blocks(criterion TEXT, path TEXT, line INT, reach TEXT, act TEXT, expect TEXT, proof TEXT, no_screen INT);
CREATE TABLE proof_items(criterion TEXT, path TEXT, line INT, kind TEXT, value TEXT, platform TEXT);
CREATE TABLE model_rules(rule TEXT, written TEXT, path TEXT, line INT);
CREATE TABLE tasks(id TEXT, feature TEXT, serves TEXT, title TEXT, status TEXT, path TEXT, line INT);
CREATE TABLE notes(kind TEXT, id TEXT, path TEXT, line INT, text TEXT);
CREATE TABLE threat_findings(path TEXT, line INT, text TEXT);
CREATE TABLE flows(scope TEXT, id TEXT, name TEXT, path TEXT, line INT, end_line INT);
CREATE TABLE missing(path TEXT, line INT, text TEXT);
CREATE TABLE mentions(scope TEXT, id TEXT, kind TEXT, path TEXT, line INT, written TEXT);
CREATE TABLE problems(path TEXT, line INT, message TEXT);
CREATE TABLE code(kind TEXT, id TEXT, path TEXT, line INT, written TEXT, feature TEXT);
CREATE TABLE rel_direction(rel TEXT PRIMARY KEY, forward INT);
CREATE VIEW ids AS SELECT scope, id, kind, MIN(path) AS path, MIN(line) AS line, MIN(name) AS name
  FROM defs GROUP BY scope, id, kind;
CREATE VIEW links AS SELECT DISTINCT
  CASE d.forward WHEN 1 THEN r.source ELSE r.target END AS source,
  CASE d.forward WHEN 1 THEN r.target ELSE r.source END AS target,
  r.rel AS rel
  FROM refs r JOIN rel_direction d ON d.rel = r.rel WHERE r.scope = 'canonical';
-- An ID out of its kind's format, defined twice, or written with other digits (D-01 and D-001):
-- L3-01 reads the registry's rows (registry = 1), G-01 the others.
CREATE VIEW id_problems AS
  WITH d AS (SELECT *, expected_kind IN ('role','page','feature','variant','entity','decision') AS registry FROM defs)
  SELECT scope, id,
    'a ' || expected_kind || ' whose ID ' || CASE kind WHEN 'unknown' THEN 'has no known format' ELSE 'reads as a ' || kind END AS problem,
    path, line, registry
  FROM d WHERE kind != expected_kind AND NOT (expected_kind = 'page' AND kind = 'page_state')
  UNION ALL
  SELECT scope, id, 'defined ' || COUNT(*) || ' times', GROUP_CONCAT(DISTINCT path), MIN(line), registry
  FROM d GROUP BY scope, id, registry HAVING COUNT(*) > 1
  UNION ALL
  SELECT scope, GROUP_CONCAT(DISTINCT id), 'the same ID written with different digits: an ID is a number',
    GROUP_CONCAT(DISTINCT path), MIN(line), registry
  FROM d GROUP BY scope, number, registry HAVING COUNT(DISTINCT id) > 1;
CREATE INDEX refs_source ON refs(scope, source);
CREATE INDEX refs_target ON refs(scope, target);
CREATE INDEX defs_id ON defs(scope, id);
CREATE INDEX mentions_id ON mentions(id);
CREATE INDEX code_id ON code(id);
"""


def id_number(id_):
    """An ID compared as a number: D-01 and D-001 are both D-1, the same ID."""
    return re.sub(r"\d+", lambda m: str(int(m.group())), id_)


def id_key(id_):
    """Sorts IDs by number: D-200 before D-1000."""
    return [(0, int(part), "") if part.isdigit() else (1, 0, part) for part in re.split(r"(\d+)", id_ or "")]


def kind_of(id_):
    for kind, rx in KIND_RES:
        if rx.fullmatch(id_):
            return kind
    return None


def as_list(v):
    if v is None:
        return []
    if isinstance(v, (list, tuple)):
        return list(v)
    return [v]


def text(v):
    if v is None:
        return None
    if isinstance(v, (list, dict)):
        return json.dumps(v, ensure_ascii=False, default=str)
    return str(v)


RANGE_WORD_RE = re.compile(r"\s+(?:à|au|to)\s+$")
NUMBERED_RE = re.compile(r"^(.*-)(\d+)$")


def cited_ids(line):
    """The IDs a text cites. An ID followed by "…" or "..." is a format example (D-01…), not a
    citation. A range of one kind ("R-01 à R-07", "F-024 to F-035") cites every ID in it."""
    out, prev = [], None
    for m in MENTION_RE.finditer(line):
        rest = line[m.end():m.end() + 3]
        if rest.startswith("…") or rest.startswith("..."):
            prev = None
            continue
        id_ = m.group(0)
        if prev and RANGE_WORD_RE.search(line[prev.end():m.start()]):
            a, b = NUMBERED_RE.match(prev.group(0)), NUMBERED_RE.match(id_)
            if a and b and a.group(1) == b.group(1) and 0 < int(b.group(2)) - int(a.group(2)) <= 200:
                width = len(a.group(2))
                out += [f"{a.group(1)}{n:0{width}d}" for n in range(int(a.group(2)) + 1, int(b.group(2)))]
        out.append(id_)
        prev = m
    return out


def ids_in(v):
    """Every ID cited in a value, however nested: a list, a dict or free text."""
    out = []
    if isinstance(v, dict):
        for x in v.values():
            out += ids_in(x)
    elif isinstance(v, (list, tuple)):
        for x in v:
            out += ids_in(x)
    elif v is not None:
        out += cited_ids(str(v))
    return out


def repo_root():
    try:
        out = subprocess.run(["git", "rev-parse", "--show-toplevel"], capture_output=True, text=True, check=True)
        return Path(out.stdout.strip())
    except (subprocess.CalledProcessError, FileNotFoundError):
        return Path.cwd()


def git_head(root):
    try:
        out = subprocess.run(["git", "-C", str(root), "rev-parse", "--short", "HEAD"], capture_output=True, text=True, check=True)
        return out.stdout.strip()
    except (subprocess.CalledProcessError, FileNotFoundError):
        return ""


def doc_files(root, docs):
    files = []
    for d in docs:
        base = root / d
        if not base.is_dir():
            continue
        for p in sorted(base.rglob("*")):
            if p.is_file() and p.suffix.lower() in (".md", ".yaml", ".yml", ".tla"):
                files.append(p)
    return files


def code_walk(root, code):
    """The folders of the code, as os.walk gives them, without dependencies, build output and hidden folders."""
    base = root / code if code else None
    if base is None or not base.is_dir():
        return
    for folder, dirs, files in os.walk(base):
        dirs[:] = sorted(d for d in dirs if d not in CODE_SKIP_DIRS and not d.startswith("."))
        yield Path(folder), dirs, sorted(files)


def fingerprint(root, docs, code=None):
    h = hashlib.sha256()
    for p in (Path(__file__).resolve(), CHECKS_FILE):
        h.update(p.name.encode())
        h.update(p.read_bytes())
    for p in doc_files(root, docs):
        h.update(str(p.relative_to(root)).encode())
        h.update(p.read_bytes())
    h.update(json.dumps(docs).encode())
    # The code is read for its names: a file's path, size and date are enough to see a change.
    # infra/, the infrastructure as code, sits at the root, next to the code folder.
    walks = [code_walk(root, code), code_walk(root, INFRA_DIR if code else None)]
    for folder, _, files in (x for walk in walks for x in walk):
        h.update(str(folder.relative_to(root)).encode())
        for f in files:
            st = (folder / f).stat()
            h.update(f"{f}|{st.st_size}|{st.st_mtime_ns}".encode())
    return h.hexdigest()[:16]


def yaml_blocks(lines):
    """Top-level ```yaml blocks of a Markdown file, as (first line number, text)."""
    blocks, i = [], 0
    while i < len(lines):
        m = FENCE_OPEN_RE.match(lines[i])
        if not m:
            i += 1
            continue
        fence, lang = m.group(1), m.group(2).lower()
        j = i + 1
        while j < len(lines) and not (lines[j].strip().startswith(fence[0] * len(fence)) and lines[j].strip().strip(fence[0]) == ""):
            j += 1
        if lang in ("yaml", "yml"):
            blocks.append((i + 2, "\n".join(lines[i + 1:j])))
        i = j + 1
    return blocks


def md_headings(lines):
    """Headings of a Markdown file outside fenced blocks, as (line number, level, text, last line of
    its section): the section runs to the next heading of the same or a higher level."""
    heads, fence = [], None
    for n, line in enumerate(lines, 1):
        stripped = line.strip()
        if fence:
            if stripped.startswith(fence) and stripped.strip(fence[0]) == "":
                fence = None
            continue
        m = FENCE_OPEN_RE.match(stripped)
        if m:
            fence = m.group(1)
            continue
        m = HEADING_RE.match(line)
        if m:
            heads.append([n, len(m.group(1)), m.group(2), len(lines)])
    for i, h in enumerate(heads):
        nxt = next((g for g in heads[i + 1:] if g[1] <= h[1]), None)
        if nxt:
            h[3] = nxt[0] - 1
    return [tuple(h) for h in heads]


def is_registry(doc):
    return isinstance(doc, dict) and ("pages" in doc or "features" in doc)


def platform_words(name):
    return [p for p in PLATFORMS if re.search(rf"(?<![a-z]){p}(?![a-z])", name, re.I)]


class Builder:
    def __init__(self, root, docs, db_path, fp=None, code=None):
        self.root, self.docs, self.db_path, self.fp, self.code = root, docs, db_path, fp, code
        self.file_scope = {}
        self.id_lines = {}
        self.spec_ids = set()

    def rel(self, p):
        return str(p.relative_to(self.root))

    # -- writing rows -------------------------------------------------------------------------
    def row(self, table, *values):
        self.db.execute(f"INSERT INTO {table} VALUES ({','.join('?' * len(values))})", values)

    def problem(self, path, msg, line=None):
        self.row("problems", path, line, msg)

    def define(self, scope, id_, expected, path, name=None, data=None, line=None):
        if not isinstance(id_, str) or not id_.strip():
            self.problem(path, f"a {expected} has no id: {text(data)[:120] if data else ''}")
            return None
        id_ = id_.strip()
        line = line or self.id_lines.get(path, {}).get(id_)
        self.row("defs", scope, id_, kind_of(id_) or "unknown", expected, path, line, text(name), text(data), id_number(id_))
        return id_

    def ref(self, scope, source, rel, targets, path):
        for t in as_list(targets):
            if t is None or t == "":
                continue
            # One token is an ID as written, even in a format the method does not know (P-01.c);
            # a sentence or a nested value gives every ID it cites.
            single = isinstance(t, (str, int)) and len(str(t).split()) == 1
            for tid in ([str(t).strip()] if single else ids_in(t)):
                self.row("refs", scope, source, rel, tid, path)

    def alias(self, kind, id_, item, scope, path, retired=0):
        """An item's old IDs: `alias`, `alias_partiel` (a split, prompt 10) and `alias_decision` (a merge)."""
        def pairs(value):
            if value is None or value == {} or value == "":
                return []
            if isinstance(value, dict):
                return [(str(pl), str(o)) for pl, old in value.items() for o in as_list(old)]
            return [(None, str(o)) for o in as_list(value)]
        for platform, old in pairs(item.get("alias")):
            self.row("aliases", kind, id_, platform, old, path, 0, retired)
        for platform, old in pairs(item.get("alias_partiel")):
            hit = self.db.execute("UPDATE aliases SET partial = 1 WHERE id = ? AND alias = ? AND platform IS ?",
                                  (id_, old, platform)).rowcount
            if not hit:
                self.row("aliases", kind, id_, platform, old, path, 1, retired)
        for dec in as_list(item.get("alias_decision")):
            self.row("alias_decisions", scope, id_, text(dec), path)

    # -- reading the docs ---------------------------------------------------------------------
    def build(self):
        self.db_path.parent.mkdir(parents=True, exist_ok=True)
        ignore = self.db_path.parent / ".gitignore"
        if not ignore.exists():
            ignore.write_text("# Built by .claude/skills/tool-id-database from the docs; never committed.\n*\n")
        tmp = self.db_path.with_suffix(".tmp")
        if tmp.exists():
            tmp.unlink()
        self.db = sqlite3.connect(tmp)
        self.db.executescript("PRAGMA journal_mode=OFF; PRAGMA synchronous=OFF; BEGIN;" + SCHEMA + "COMMIT;")
        self.db.executemany("INSERT INTO rel_direction VALUES (?,?)", REL_DIRECTION.items())

        files = doc_files(self.root, self.docs)
        parsed = []
        for p in files:
            path = self.rel(p)
            try:
                raw = p.read_text(encoding="utf-8")
            except UnicodeDecodeError:
                self.problem(path, "not UTF-8 text")
                continue
            lines = raw.splitlines()
            self.id_lines[path] = {}
            for n, line in enumerate(lines, 1):
                m = ID_LINE_RE.match(line)
                if m:
                    self.id_lines[path].setdefault(m.group(1), n)
            if p.suffix.lower() in (".yaml", ".yml"):
                blocks = [(1, raw)]
            else:
                blocks = yaml_blocks(lines)
            skip_lines = set()
            data_text = []
            for first, block in blocks:
                if is_template(block):
                    n = block.count("\n") + 1
                    skip_lines.update(range(first, first + n))
                    self.row("sources", path, f"line {first}", "template", None, "format template from a prompt: not read as data")
                else:
                    data_text.append(block)
            doc = None
            if data_text:
                try:
                    doc = yaml.safe_load("\n".join(data_text))
                except yaml.YAMLError as e:
                    mark = getattr(e, "problem_mark", None)
                    self.problem(path, f"YAML does not parse: {getattr(e, 'problem', e)}"
                                 + (" (in the YAML blocks joined, line %d)" % (mark.line + 1) if mark else ""))
            parsed.append((p, path, raw, lines, doc, skip_lines))

        # An app with an archived per-platform registry targets several platforms.
        multi = any(is_registry(d) and self.is_archive(path, lines)
                    for _, path, _, lines, d, _ in parsed)

        canonical_registries = []
        for p, path, raw, lines, doc, skip in parsed:
            scope = self.scope_of(path, lines, doc, multi)
            self.file_scope[path] = scope
            if isinstance(doc, dict):
                self.load(doc, path, scope, lines)
                if scope == CANONICAL and is_registry(doc):
                    canonical_registries.append(path)
            elif doc is not None:
                self.problem(path, "the YAML is not a mapping of sections (roles, pages, features, …)")
            if p.suffix.lower() == ".tla":
                self.load_model(path, lines)
            if p.suffix.lower() == ".md":
                self.load_flows(path, scope, lines, skip)
                if scope == CANONICAL and (p.parent.name == "features" or p.name.startswith("cross-cutting")):
                    self.load_specs(path, lines, skip)
                if scope == CANONICAL and p.name == "backlog.md":
                    self.load_backlog(path, lines, skip)
                if scope == CANONICAL and p.name in NOTE_FILES:
                    self.load_notes(path, lines, skip, *NOTE_FILES[p.name])
                if scope == CANONICAL and THREAT_FILE_RE.search(p.stem):
                    self.load_threat_model(path, lines, skip)
            # A doc named or titled "archive" is frozen history: kept, never held to the current IDs.
            self.row("docs", path, scope, int(self.is_archive(path, lines)))
            # Every ID cited. After the merge, a live doc cites canonical IDs only, inventories included.
            for n, line in enumerate(lines, 1):
                if n in skip:
                    continue
                for m in cited_ids(line):
                    self.row("mentions", scope, m, kind_of(m), path, n, m)
        if len(canonical_registries) > 1:
            self.problem(", ".join(canonical_registries),
                         "more than one canonical registry: archive the per-platform ones (name them with 'archive' and their platform)")

        self.scan_code()

        meta = {
            "built_at": datetime.datetime.now(datetime.timezone.utc).isoformat(timespec="seconds"),
            "commit": git_head(self.root),
            "fingerprint": self.fp or fingerprint(self.root, self.docs, self.code),
            "docs": json.dumps(self.docs),
            "code": self.code or "",
            "multi_platform": "1" if multi else "0",
        }
        self.db.executemany("INSERT INTO meta VALUES (?,?)", meta.items())
        self.db.commit()
        self.db.close()
        os.replace(tmp, self.db_path)
        return meta

    @staticmethod
    def title(lines):
        return next((l for l in lines[:15] if l.startswith("# ")), "")

    def is_archive(self, path, lines):
        """An archived per-platform registry says so in its file name or its title."""
        return bool(ARCHIVE_RE.search(Path(path).name) or ARCHIVE_RE.search(self.title(lines)))

    def scope_of(self, path, lines, doc, multi):
        words = platform_words(Path(path).name)
        if is_registry(doc) and self.is_archive(path, lines):
            if len(words) == 1:
                return words[0]
            title = platform_words(self.title(lines))
            if len(set(title)) == 1:
                return title[0]
            plats = {pg.get("plateforme") for pg in doc.get("pages") or [] if isinstance(pg, dict)}
            if len(plats) == 1 and None not in plats:
                return str(plats.pop())
            self.problem(path, "archived registry whose platform is unclear: put web, desktop or mobile in its file name")
            return "unknown"
        return CANONICAL

    def load(self, doc, path, scope, lines):
        sections = []
        if any(k in doc for k in ("roles", "pages", "features", "entites", "decisions", "ids_retires")):
            self.load_registry(doc, path, scope)
            sections.append("registry")
        if "tables" in doc:
            self.load_data_model(doc, path)
            sections.append("data_model")
        if "noeuds" in doc or "flux" in doc:
            self.load_data_flows(doc, path)
            sections.append("data_flows")
        if "page" in doc and "composants" in doc:
            self.load_contract(doc, path, lines)
            sections.append("page_contract")
        if "tokens" in doc or "primitives" in doc:
            self.load_design_system(doc, path)
            sections.append("design_system")
        # Not `noeuds`: that key is the data-flow file's.
        if any(k in doc for k in ("regions", "dimensionnement", "ressources")):
            self.load_infrastructure(doc, path, lines)
            sections.append("infrastructure")
        if isinstance(doc.get("migration"), dict):
            self.load_migration(doc["migration"], path, scope)
            sections.append("migrations")
        if not sections:
            sections.append("other")
        for s in sections:
            self.row("sources", path, "yaml", s, scope, None)

    def items(self, doc, key, path):
        out = []
        for it in as_list(doc.get(key)):
            if isinstance(it, dict):
                out.append(it)
            else:
                self.problem(path, f"an item of `{key}` is not a mapping: {text(it)[:120]}")
        return out

    def load_registry(self, doc, path, scope):
        for r in self.items(doc, "roles", path):
            rid = self.define(scope, r.get("id"), "role", path, r.get("nom"), r)
            if rid:
                self.row("roles", scope, rid, text(r.get("nom")), text(r.get("portee")), path)
                self.alias("role", rid, r, scope, path)
        for pg in self.items(doc, "pages", path):
            pid = self.define(scope, pg.get("id"), "page", path, pg.get("nom"), pg)
            if pid:
                self.row("pages", scope, pid, text(pg.get("nom")), text(pg.get("plateforme")), path)
                self.ref(scope, pid, "page_feature", pg.get("features"), path)
                self.alias("page", pid, pg, scope, path)
                if kind_of(pid) == "page_state":
                    # A state belongs to its page: a change to the page can reach it.
                    self.row("refs", scope, pid.split(".")[0], "page_state", pid, path)
        for f in self.items(doc, "features", path):
            fid = self.define(scope, f.get("id"), "feature", path, f.get("nom"), {k: v for k, v in f.items() if k != "variantes"})
            if not fid:
                continue
            self.row("features", scope, fid, text(f.get("nom")), text(f.get("operations")), path)
            for plat in as_list(f.get("plateformes")):
                self.row("feature_platforms", scope, fid, str(plat))
            self.ref(scope, fid, "feature_page", f.get("pages"), path)
            self.ref(scope, fid, "feature_role", f.get("acces"), path)
            self.ref(scope, fid, "feature_entity", f.get("entites"), path)
            self.alias("feature", fid, f, scope, path)
            for v in as_list(f.get("variantes")):
                if not isinstance(v, dict):
                    self.problem(path, f"a variant of {fid} is not a mapping: {text(v)[:120]}")
                    continue
                vid = self.define(scope, v.get("id"), "variant", path, v.get("difference"), v)
                if not vid:
                    continue
                self.row("variants", scope, vid, fid, text(v.get("difference")), 1 if "acces" in v else 0, path)
                for plat in as_list(v.get("plateforme")):
                    self.row("variant_platforms", scope, vid, str(plat))
                self.row("refs", scope, vid, "variant_feature", fid, path)
                self.ref(scope, vid, "variant_page", v.get("pages"), path)
                self.ref(scope, vid, "variant_role", v.get("acces"), path)
                self.alias("variant", vid, v, scope, path)
        for e in self.items(doc, "entites", path):
            eid = self.define(scope, e.get("id"), "entity", path, e.get("nom"), e)
            if not eid:
                continue
            self.row("entities", scope, eid, text(e.get("nom")), path)
            for fld in as_list(e.get("champs", e.get("champs_visibles"))):
                self.row("entity_fields", scope, eid, text(fld))
            self.ref(scope, eid, "entity_feature", e.get("utilisee_par"), path)
            self.alias("entity", eid, e, scope, path)
        for d in self.items(doc, "decisions", path):
            did = self.define(scope, d.get("id"), "decision", path, d.get("sujet"), d)
            if not did:
                continue
            self.row("decisions", scope, did, text(d.get("sujet")), text(d.get("choix")), text(d.get("raison")),
                     path)
            cited = ids_in({k: v for k, v in d.items() if k not in ("id", "alias", "alias_partiel")})
            self.ref(scope, did, "decision_cites", sorted(set(cited) - {did}), path)
            self.alias("decision", did, d, scope, path)
        # The app-wide questions may sit in the registry, as a top-level questions_ouvertes of Q items: the register.
        found = False
        for q in as_list(doc.get("questions_ouvertes")):
            qid = text(q.get("id")) if isinstance(q, dict) else None
            if scope != CANONICAL or kind_of(qid or "") != "question":
                continue
            body = " · ".join(f"{k}: {text(v)}" for k, v in q.items() if k != "id" and v not in (None, ""))
            self.row("notes", "question", qid, path, self.id_lines.get(path, {}).get(qid), body)
            self.define(scope, qid, "question", path, text(q.get("question")), q)
            self.ref(scope, qid, "note_cites", sorted(set(ids_in({k: v for k, v in q.items() if k != "id"})) - {qid}, key=id_key), path)
            found = True
        if found:
            self.row("sources", path, "yaml", "notes", scope, None)
        if scope == CANONICAL and doc.get("mise_en_production") not in (None, ""):
            self.row("production", text(doc.get("mise_en_production")), path)
        for r in self.items(doc, "ids_retires", path):
            # No `id`: an old per-platform ID retired before the merge, never canonical.
            rid = text(r.get("id"))
            if not rid and not r.get("alias"):
                self.problem(path, f"an entry of ids_retires has neither id nor alias: {text(r)[:120]}")
                continue
            if rid:
                self.row("retired", scope, rid, text(r.get("decision")), path)
            olds = ids_in(r.get("alias"))
            self.alias(kind_of(rid or (olds[0] if olds else "")) or "unknown", rid, r, scope, path, retired=1)

    def load_migration(self, m, path, scope):
        """A migration doc (prompt 17): its decision, start and target, and its steps in order, each one a
        backlog task with what it changes in the official docs."""
        mid = self.define(scope, m.get("id"), "migration", path, m.get("nom"), m)
        if not mid:
            return
        self.row("migrations", mid, text(m.get("nom")), text(m.get("decision")), text(m.get("depart")),
                 text(m.get("cible")), path)
        self.ref(scope, mid, "migration_decision", m.get("decision"), path)
        for n, e in enumerate(self.items(m, "etapes", path), 1):
            self.row("migration_steps", mid, n, text(e.get("tache")), text(e.get("etat")), text(e.get("retour")),
                     int(e.get("sans_retour") is True), text(e.get("preuve")), path)
            self.ref(scope, mid, "migration_task", e.get("tache"), path)
            for item in as_list(e.get("docs")):
                if text(item):
                    self.row("migration_items", mid, n, text(item).strip())

    def load_data_model(self, doc, path):
        s = CANONICAL
        for t in self.items(doc, "tables", path):
            tid = self.define(s, t.get("id"), "table", path, t.get("nom"), {k: v for k, v in t.items() if k != "colonnes"})
            if not tid:
                continue
            self.row("data_tables", tid, text(t.get("nom")), text(t.get("type")), text(t.get("stockage")),
                     text(t.get("entite")), text(t.get("raison")), path)
            self.ref(s, tid, "table_entity", [x for x in ids_in(t.get("entite")) if kind_of(x) == "entity"], path)
            self.ref(s, tid, "table_store", t.get("stockage"), path)
            for c in as_list(t.get("colonnes")):
                if not isinstance(c, dict):
                    self.problem(path, f"a column of {tid} is not a mapping: {text(c)[:120]}")
                    continue
                req = c.get("obligatoire")
                self.row("table_columns", tid, text(c.get("nom")), text(c.get("type")), text(c.get("cle")),
                         text(c.get("reference")), None if req is None else int(bool(req)), text(c.get("raison")))
                self.ref(s, tid, "column_reference", [x for x in ids_in(c.get("reference")) if kind_of(x) == "table"], path)

    def load_data_flows(self, doc, path):
        s = CANONICAL
        for n in self.items(doc, "noeuds", path):
            nid = self.define(s, n.get("id"), "node", path, n.get("nom"), n)
            if nid:
                self.row("nodes", nid, text(n.get("type")), text(n.get("nom")), text(n.get("role")),
                         text(n.get("modele")), path)
                self.ref(s, nid, "node_role", n.get("role"), path)
        for f in self.items(doc, "flux", path):
            fid = self.define(s, f.get("id"), "data_flow", path, None, f)
            if not fid:
                continue
            sens = f.get("sensible")
            self.row("data_flows", fid, text(f.get("de")), text(f.get("vers")), text(f.get("protocole")),
                     None if sens is None else int(bool(sens)), path)
            self.ref(s, fid, "data_flow_source", f.get("de"), path)
            self.ref(s, fid, "data_flow_target", f.get("vers"), path)
            self.ref(s, fid, "data_flow_entity", f.get("donnees"), path)
            self.ref(s, fid, "data_flow_feature", f.get("features"), path)
            self.ref(s, fid, "data_flow_flow", f.get("flows"), path)

    def load_design_system(self, doc, path):
        """docs/design-system.yaml (prompt 15): tokens (TK) and primitives (UI), each primitive with its tokens."""
        s = CANONICAL
        for t in self.items(doc, "tokens", path):
            tid = self.define(s, t.get("id"), "token", path, t.get("nom"), t)
            if tid:
                self.row("tokens", tid, text(t.get("nom")), text(t.get("type")), text(t.get("valeur")),
                         text(t.get("raison")), path)
        for p in self.items(doc, "primitives", path):
            pid = self.define(s, p.get("id"), "primitive", path, p.get("nom"), p)
            if not pid:
                continue
            states = [text(x) for x in as_list(p.get("etats")) if x not in (None, "")]
            self.row("primitives", pid, text(p.get("nom")), ", ".join(states) or None, path)
            for plat in as_list(p.get("plateformes")):
                self.row("primitive_platforms", pid, str(plat))
            self.ref(s, pid, "primitive_token", p.get("tokens"), path)

    def load_infrastructure(self, doc, path, lines):
        """docs/system-design/infrastructure.yaml (prompt 16): regions, the sizing of the server and of each
        store by node, and the resources (IR): load balancers, queues, worker pools, caches."""
        s = CANONICAL

        def cites(v):
            return [x for x in ids_in(v) if kind_of(x) in ("nfr", "decision")]

        for r in as_list(doc.get("regions")):
            if isinstance(r, dict):
                self.row("infra_regions", text(r.get("nom")), text(r.get("usage")), text(r.get("raison")), path)
            else:
                self.problem(path, f"an item of `regions` is not a mapping: {text(r)[:120]}")
        for e in self.items(doc, "dimensionnement", path):
            node = text(e.get("noeud"))
            if not node:
                self.problem(path, f"a sizing entry names no node (noeud): {text(e)[:120]}")
                continue
            backup = e.get("sauvegarde")
            freq, keep = ((backup.get("frequence"), backup.get("retention")) if isinstance(backup, dict)
                          else (backup, None))
            self.row("infra_sizing", node, text(e.get("instances")), text(e.get("mise_a_l_echelle")),
                     text(e.get("zones")), text(e.get("derriere")), text(e.get("primaires")), text(e.get("replicas")),
                     text(e.get("bascule")), text(e.get("bascule_en")), text(freq), text(keep), text(e.get("raison")), path,
                     duration_seconds(text(freq)), duration_seconds(text(e.get("bascule_en"))))
            self.row("refs", s, node, "sizing_node", node, path)
            self.ref(s, node, "sizing_cites", cites(e.get("raison")), path)
            self.ref(s, node, "sizing_behind", e.get("derriere"), path)
            self.ref(s, node, "sizing_read_replica", e.get("lecture_replica"), path)
        for r in self.items(doc, "ressources", path):
            rid = self.define(s, r.get("id"), "infra_resource", path, r.get("nom"), r)
            if not rid:
                continue
            self.row("infra_resources", rid, text(r.get("type")), text(r.get("nom")), text(r.get("ordre")),
                     text(r.get("cle")), text(r.get("livraison")), text(r.get("tentatives")), text(r.get("echecs")),
                     text(r.get("instances")), text(r.get("mise_a_l_echelle")), text(r.get("raison")), path)
            self.ref(s, rid, "resource_cites", cites(r.get("raison")), path)
            self.ref(s, rid, "resource_flow", r.get("flows"), path)
            self.ref(s, rid, "resource_reads", r.get("lit"), path)
            self.ref(s, rid, "resource_dead_letter", r.get("echecs"), path)
            # Any other node, flow or resource it names is one it serves (a cache in front of a store).
            rest = {k: v for k, v in r.items() if k not in ("id", "raison", "flows", "lit", "echecs")}
            self.ref(s, rid, "resource_serves", sorted({x for x in ids_in(rest) if x != rid and kind_of(x) in
                                                        ("node", "flow", "infra_resource")}, key=id_key), path)
        for n, line in enumerate(lines, 1):
            if "MANQUANT" in line:
                self.row("missing", path, n, line.strip())

    def load_flows(self, path, scope, lines, skip):
        """Flows (prompt 5) are prose: a heading that starts with an FL ID defines that flow, and every
        ID its section cites (template blocks aside) is linked to it."""
        found = False
        for first, _, heading, last in md_headings(lines):
            m = FLOW_HEADING_RE.match(heading)
            if not m:
                continue
            fid = m.group(1).upper()
            name = m.group(2).strip(NAME_TRIM) or None
            section = [lines[n - 1] for n in range(first + 1, last + 1) if n not in skip]
            self.define(scope, fid, "flow", path, name, {"nom": name, "texte": "\n".join(section).strip()}, first)
            self.row("flows", scope, fid, name, path, first, last)
            cited = sorted(set(ids_in(section)) - {fid}, key=id_key)
            for kind in sorted({kind_of(c) for c in cited}):
                self.ref(scope, fid, FLOW_RELS.get(kind, "flow_cites"), [c for c in cited if kind_of(c) == kind], path)
            found = True
        if found:
            self.row("sources", path, "markdown", "flows", scope, None)

    def load_specs(self, path, lines, skip):
        """A feature spec (docs/features/*.md) or the cross-cutting page: the first line that starts with a
        BR, AC or NFR ID defines it, and the rest of the line is its wording. Under a criterion, its proof
        block (Reach, Do, Expect, Proof) runs to the next ID line or heading."""
        name = Path(path).name
        cross = name.startswith("cross-cutting")
        m = SPEC_FILE_RE.match(name)
        self.row("spec_files", path, m.group(1) if m else None, int(cross))
        found, block = False, None

        def close():
            if not block:
                return
            self.row("proof_blocks", *block)
            # The names it clicks or fills (not what it types), and the screenshots it lists.
            for q in QUOTED_NAME_RE.finditer(block[4] or ""):
                if not q.group(1):
                    self.row("proof_items", block[0], path, block[2], "name", q.group(2), None)
            for s in SCREENSHOT_RE.finditer(block[6] or ""):
                self.row("proof_items", block[0], path, block[2], "screenshot", s.group(1), s.group(2))

        for n, line in enumerate(lines, 1):
            if n in skip:
                continue
            m = SPEC_ID_RE.match(line)
            if m or HEADING_RE.match(line):
                close()
                block = None
            if not m:
                near = SPEC_NEAR_RE.match(line)
                if near:
                    self.row("spec_bad_ids", path, n, near.group(1))
                elif block:
                    f = PROOF_FIELD_RE.match(line)
                    if f:
                        key = {"reach": 3, "do": 4, "proof": 6}.get(f.group(1).lower(), 5)
                        block[key] = ((block[key] + " ") if block[key] else "") + f.group(2).strip()
                    if NO_SCREEN_RE.search(line):
                        block[7] = 1
                continue
            sid = m.group(1)
            self.row("spec_lines", sid, path, n)
            if m.group(2) == "AC":
                block = [sid, path, n, None, None, None, None, int(bool(NO_SCREEN_RE.search(line)))]
            found = True
            if id_number(sid) in self.spec_ids:
                continue
            self.spec_ids.add(id_number(sid))
            wording = m.group(3).strip(NAME_TRIM + "|`") or None
            self.define(CANONICAL, sid, SPEC_KINDS[m.group(2)], path, wording, {"texte": wording}, n)
            measured = nfr_measure(wording) if m.group(2) == "NFR" else None
            if measured:
                measure, op, value = measured
                secs = duration_seconds(value) if measure in ("rpo", "rto") else None
                self.row("nfr_measures", sid, measure, op, value, secs, path, n)
        close()
        if found:
            self.row("sources", path, "markdown", "specs", CANONICAL, None)

    def load_model(self, path, lines):
        """A TLA+ model (docs/system-design/*.tla): each rule it checks is named after a business rule."""
        found = False
        for n, line in enumerate(lines, 1):
            m = MODEL_RULE_RE.match(line)
            if m:
                self.row("model_rules", m.group(1).replace("_", "-"), m.group(1), path, n)
                found = True
        self.row("sources", path, "tla", "models" if found else "other", CANONICAL, None)

    @staticmethod
    def md_tables(lines, skip):
        """The Markdown tables of a file, as (header cells, [(line number, cells)])."""
        tables, n = [], 0
        while n < len(lines) - 1:
            if n + 1 not in skip and lines[n].lstrip().startswith("|") and TABLE_SEP_RE.match(lines[n + 1]):
                head = [c.strip().strip("*`").strip() for c in lines[n].strip().strip("|").split("|")]
                body, k = [], n + 2
                while k < len(lines) and lines[k].lstrip().startswith("|"):
                    body.append((k + 1, [c.strip() for c in lines[k].strip().strip("|").split("|")]))
                    k += 1
                tables.append((head, body))
                n = k
            else:
                n += 1
        return tables

    def load_backlog(self, path, lines, skip):
        """The backlog (docs/backlog.md): a table with a task ID, its feature, and the rules, criteria and
        decisions it serves (`Serves`)."""
        found = False
        for head, body in self.md_tables(lines, skip):
            low = [h.lower() for h in head]
            if not any("serves" in h for h in low):
                continue
            col = lambda *names: next((i for i, h in enumerate(low) if any(h.startswith(x) for x in names)), None)
            serves = next(i for i, h in enumerate(low) if "serves" in h)
            # The ID column is the one that holds T IDs, else the one headed ID, else the first.
            id_col = next((i for i in range(len(head)) if any(i < len(c) and re.match(r"\W*T-\d", c[i]) for _, c in body)),
                          col("id", "task id", "tâche id"))
            id_col = 0 if id_col is None else id_col
            feat, status = col("feature", "fonctionnalité"), col("status", "statut")
            title = next((i for i, h in enumerate(low) if i not in (id_col, feat, serves, status)
                          and h.startswith(("title", "titre", "task", "tâche", "description", "what"))), None)
            for n, cells in body:
                get = lambda i: cells[i].strip().strip("*`").strip() if i is not None and i < len(cells) else ""
                tid = get(id_col)
                self.row("tasks", tid, get(feat) or None, get(serves) or None, get(title) or None,
                         get(status) or None, path, n)
                if kind_of(tid) == "task":
                    self.define(CANONICAL, tid, "task", path, get(title) or None, {"cells": cells}, n)
                    self.ref(CANONICAL, tid, "task_feature", ids_in(get(feat)), path)
                    self.ref(CANONICAL, tid, "task_serves", ids_in(get(serves)), path)
                found = True
        if found:
            self.row("sources", path, "markdown", "backlog", CANONICAL, None)

    def load_notes(self, path, lines, skip, kind, prefix):
        """The questions register (Q) or the workarounds log (W): an entry starts with its ID and runs to
        the next entry, heading or blank line."""
        entries, cur = [], None
        for n, line in enumerate(lines, 1):
            m = None if n in skip else NOTE_RE.match(line)
            heading = HEADING_RE.match(line)
            if m and m.group(1).startswith(prefix + "-"):
                # An entry under its own heading runs to the next heading, blank lines included.
                cur = [m.group(1), n, [m.group(2)], bool(heading)]
                entries.append(cur)
            elif cur and not heading and n not in skip and (line.strip() or cur[3]):
                cur[2].append(line)
            else:
                cur = None
        for nid, n, body, _ in entries:
            body = "\n".join(body).strip(NAME_TRIM + "|` \n")
            self.row("notes", kind, nid, path, n, body)
            self.define(CANONICAL, nid, kind, path, body[:120] or None, {"texte": body}, n)
            self.ref(CANONICAL, nid, "note_cites", sorted(set(ids_in(body)) - {nid}, key=id_key), path)
        if entries:
            self.row("sources", path, "markdown", "notes", CANONICAL, None)

    def load_threat_model(self, path, lines, skip):
        """The threat model: each top-level list item and each table row is a finding."""
        found, fence = False, None
        for n, line in enumerate(lines, 1):
            s = line.strip()
            if fence:
                fence = None if s.startswith(fence) and s.strip(fence[0]) == "" else fence
                continue
            m = FENCE_OPEN_RE.match(s)
            if m:
                fence = m.group(1)
                continue
            if n not in skip and LIST_ITEM_RE.match(line) and not line[:1].isspace():
                self.row("threat_findings", path, n, s)
                found = True
        for head, body in self.md_tables(lines, skip):
            for n, cells in body:
                self.row("threat_findings", path, n, " | ".join(cells))
                found = True
        if found:
            self.row("sources", path, "markdown", "threat_model", CANONICAL, None)

    def load_contract(self, doc, path, lines):
        s = CANONICAL
        page = text(doc.get("page"))
        self.row("page_contracts", page, text(doc.get("nom")), path)
        self.ref(s, page, "contract_role", doc.get("acces"), path)
        entry = doc.get("entree") if isinstance(doc.get("entree"), dict) else {}
        for kind, key in (("parameter", "parametres"), ("condition", "conditions")):
            for v in as_list(entry.get(key)):
                self.row("page_entries", page, kind, text(v), path)
        for c in self.items(doc, "composants", path):
            cid = self.define(s, c.get("id"), "component", path, c.get("nom_accessible"), c)
            if not cid:
                continue
            self.row("components", cid, page, text(c.get("nom_accessible")), text(c.get("type")),
                     text(c.get("feature")), text(c.get("primitive")), path)
            self.row("refs", s, cid, "component_page", page, path)
            self.ref(s, cid, "component_feature", c.get("feature"), path)
            self.ref(s, cid, "component_primitive", c.get("primitive"), path)
            for mode, key in (("read", "lit"), ("write", "ecrit")):
                for col in as_list(c.get(key)):
                    self.row("component_columns", cid, text(col), mode)
                    self.ref(s, cid, "component_table", [x for x in ids_in(col) if kind_of(x) == "table"], path)
            self.ref(s, cid, "component_data_flow", c.get("flux"), path)
            for mode, key in (("visible", "visible_si"), ("enabled", "actif_si")):
                for cond in as_list(c.get(key)):
                    self.row("component_conditions", cid, mode, text(cond))
                    self.ref(s, cid, "component_condition", ids_in(cond), path)
                    for col in sorted(set(COLUMN_REF_RE.findall(text(cond) or ""))):
                        self.row("condition_columns", cid, col)
                    if mode == "visible":
                        # The roles a visible_si names are the only ones that see the component (L10-07).
                        self.ref(s, cid, "component_visible_role", [x for x in ids_in(cond) if kind_of(x) == "role"], path)
        for n, line in enumerate(lines, 1):
            if "MANQUANT" in line:
                self.row("missing", path, n, line.strip())

    # -- reading the code's names -------------------------------------------------------------
    def scan_infra(self):
        """The files and folders right under infra/ that are named after a resource (IR-02-jobs-queue.tf)."""
        base = self.root / INFRA_DIR
        if not self.code or not base.is_dir():
            return
        count = 0
        for entry in sorted(base.iterdir()):
            if entry.name.startswith("IR-"):
                m = INFRA_FILE_RE.match(entry.name)
                path = self.rel(entry) + ("/" if entry.is_dir() else "")
                self.row("code", "infra_file", m.group(1) if m else None, path, None, entry.name, None)
                count += 1
        self.row("sources", INFRA_DIR + "/", "names", "infra_code", None, f"{count} names that carry a resource ID, or should")

    def scan_code(self):
        """Names only, never what the code does. `code.id` is empty for a folder that should carry an ID
        and does not; `code.feature` is the feature folder the name sits in."""
        self.scan_infra()
        if not self.code or not (self.root / self.code).is_dir():
            return
        base, count = self.root / self.code, 0

        def name(kind, id_, path, line, written, feature=None):
            nonlocal count
            self.row("code", kind, id_, path, line, written, feature)
            count += 1

        for folder, dirs, files in code_walk(self.root, self.code):
            rel = folder.relative_to(base).parts
            feature = None
            if len(rel) >= 3 and rel[0] in ("ui", "server") and rel[1] == "features":
                m = FEATURE_FOLDER_RE.match(rel[2])
                feature = m.group(1) if m else None
            shell = rel[:2] == ("ui", "primitives")
            for d in dirs:
                sub, path = rel + (d,), self.rel(folder / d) + "/"
                if len(sub) == 3 and sub[0] in ("ui", "server") and sub[1] == "features":
                    m = FEATURE_FOLDER_RE.match(d)
                    name("feature_folder", m.group(1) if m else None, path, None, d, m.group(1) if m else None)
                m = JOB_FOLDER_RE.match(d)
                if (len(sub) == 3 and sub[:2] == ("server", "jobs")) or (sub[0] == "platform" and m):
                    name("job_folder", m.group(1) if m else None, path, None, d)
                if len(sub) == 3 and sub[:2] == ("server", "entities"):
                    m = ENTITY_FOLDER_RE.match(d)
                    name("entity_folder", m.group(1) if m else None, path, None, d)
                if shell:
                    for m in ROUTE_RE.finditer(d):
                        name("route", m.group(1), path, None, m.group(0))
                if len(sub) == 3 and sub[:2] == ("ui", "primitives") and d.startswith("UI-"):
                    m = PRIMITIVE_FOLDER_RE.match(d)
                    name("primitive_folder", m.group(1) if m else None, path, None, d)
            for f in files:
                p, path = folder / f, self.rel(folder / f)
                is_test = ".test." in f
                names = rel[:1] == ("ui",) and not is_test and ".fixture." not in f
                if rel[:1] == ("shared",):
                    m = CONTRACT_FILE_RE.match(f)
                    if m:
                        name("contract_file", m.group(1), path, None, f)
                if shell and names:
                    for m in ROUTE_RE.finditer(f):
                        name("route", m.group(1), path, None, m.group(0))
                if not (is_test or names) or p.stat().st_size > CODE_MAX_BYTES:
                    continue
                try:
                    lines = p.read_text(encoding="utf-8").splitlines()
                except (UnicodeDecodeError, OSError):
                    continue
                for n, line in enumerate(lines, 1):
                    if is_test:
                        for m in TEST_NAME_RE.finditer(line):
                            name("test_name", m.group(1), path, n, f"{m.group(1)}: {m.group(2).strip()}", feature)
                        for m in BOUNDARY_TEST_RE.finditer(line):
                            name("boundary_test", m.group(1), path, n, f"{m.group(1)}: {m.group(2).strip()}", feature)
                        continue
                    if shell:
                        for m in ROUTE_RE.finditer(line):
                            name("route", m.group(1), path, n, m.group(0))
                    for m in COMPONENT_RE.finditer(line):
                        name("test_identifier", m.group(0), path, n, m.group(0), feature)
        self.row("sources", self.code + "/", "names", "code", None, f"{count} names that carry an ID, or should")


# -- commands -----------------------------------------------------------------------------------

def open_db(args):
    db_path = args.root / DB_REL
    fp, fresh = fingerprint(args.root, args.docs, args.code), False
    if db_path.exists():
        try:
            con = sqlite3.connect(f"file:{db_path}?mode=ro", uri=True)
            row = con.execute("SELECT value FROM meta WHERE key='fingerprint'").fetchone()
            fresh = row is not None and row[0] == fp
            con.close()
        except sqlite3.Error:
            fresh = False
    if not fresh:
        Builder(args.root, args.docs, db_path, fp, args.code).build()
    con = read_only(db_path)
    # L0-03 compares the fingerprint the database was built with to the docs as they are now.
    con.create_function("docs_fingerprint", 0, lambda: fp)
    return con


def read_only(db_path):
    return prepare(sqlite3.connect(f"file:{db_path}?mode=ro", uri=True))


def prepare(con):
    con.row_factory = sqlite3.Row
    # ORDER BY id COLLATE idnum sorts IDs by number (D-200 before D-1000).
    con.create_collation("idnum", lambda a, b: (id_key(a) > id_key(b)) - (id_key(a) < id_key(b)))
    # idnum(id) is the ID as a number, as defs.number holds it: idnum('D-001') = 'D-1'.
    con.create_function("idnum", 1, lambda s: id_number(s) if s else None, deterministic=True)
    # names_rpo_rto(text) is 1 when the text names the RPO or the RTO as a word (not "purpose").
    con.create_function("names_rpo_rto", 1, lambda s: int(bool(MENTIONS_RPO_RTO_RE.search(s or ""))), deterministic=True)
    # The fingerprint of the docs as they are now; open_db knows it, a bare connection does not.
    con.create_function("docs_fingerprint", 0, lambda: None)
    return con


def build_previous(root, docs, rev, tmp):
    """Build the docs as they were at git revision `rev` into tmp/previous.db, for the checks that need: previous."""
    snap = Path(tmp) / "previous"
    snap.mkdir(parents=True)
    git = ["git", "-C", str(root)]
    if subprocess.run([*git, "rev-parse", "--verify", "--quiet", f"{rev}^{{commit}}"], capture_output=True).returncode:
        raise ValueError(f"{rev} is not a commit of this repo")
    present = [d for d in docs if subprocess.run([*git, "cat-file", "-e", f"{rev}:{d}"], capture_output=True).returncode == 0]
    if present:
        tar = subprocess.run([*git, "archive", "--format=tar", rev, *present], capture_output=True, check=True).stdout
        with tarfile.open(fileobj=io.BytesIO(tar)) as t:
            t.extractall(snap, filter="data")
    db_path = Path(tmp) / "previous.db"
    Builder(snap, docs, db_path).build()
    return db_path


def md_table(rows, cols=None, limit=None):
    if not rows:
        return "(no rows)\n"
    cols = cols or list(rows[0].keys())
    out = ["| " + " | ".join(cols) + " |", "|" + " --- |" * len(cols)]
    shown = rows if limit is None else rows[:limit]
    for r in shown:
        out.append("| " + " | ".join("" if r[c] is None else str(r[c]).replace("|", "\\|").replace("\n", " ") for c in cols) + " |")
    if limit is not None and len(rows) > limit:
        out.append(f"\n… and {len(rows) - limit} more rows (add --all to see them)")
    return "\n".join(out) + "\n"


def cmd_build(args):
    meta = Builder(args.root, args.docs, args.root / DB_REL, code=args.code).build()
    con = read_only(args.root / DB_REL)
    print(f"Built {DB_REL} from {', '.join(args.docs)} at commit {meta['commit'] or '-'} (fingerprint {meta['fingerprint']}).")
    rows = con.execute("SELECT scope, kind, COUNT(DISTINCT id) AS n FROM defs GROUP BY scope, kind ORDER BY scope, kind").fetchall()
    print(md_table(rows))
    rows = con.execute("SELECT path, content, scope, note FROM sources WHERE content != 'other' ORDER BY path").fetchall()
    print("Read as data:\n" + md_table(rows))
    rows = con.execute("SELECT kind, COUNT(*) AS names, COUNT(id) AS with_an_id FROM code GROUP BY kind ORDER BY kind").fetchall()
    if rows:
        print("Names in the code:\n" + md_table(rows))
    probs = con.execute("SELECT path, line, message FROM problems").fetchall()
    if probs:
        print("Problems:\n" + md_table(probs))
        return 1
    return 0


def load_checks():
    """The blocks of checks.sql, each opened by its `-- check:` header."""
    checks = []
    for block in re.split(r"(?m)^(?=--\s*check:)", CHECKS_FILE.read_text(encoding="utf-8")):
        meta, sql = {}, []
        for line in block.splitlines():
            m = re.match(r"--\s*(\w+):\s*(.*)$", line)
            if m and not sql:
                meta[m.group(1)] = m.group(2).strip()
            elif line.strip() and not line.startswith("--"):
                sql.append(line)
        if "check" in meta:
            meta["id"] = meta["check"]
            meta["sql"] = "\n".join(sql).rstrip().rstrip(";")
            checks.append(meta)
    return sorted(checks, key=lambda c: check_order(c["id"]))


def check_order(cid):
    m = re.match(r"([A-Z]+)(\d*)-(\d+)", cid)
    if not m:
        return (9, 0, 0, cid)
    # The letter layers keep every numbered ID in place: DS right after L1, INF right after L10; on the way up,
    # BINF right after B11 and BDS right after B2.
    letter = {"DS": ("L", 1.5), "INF": ("L", 10.5), "BDS": ("B", 1.5), "BINF": ("B", 10.5)}
    prefix, layer = letter.get(m.group(1), (m.group(1), int(m.group(2) or 0)))
    group = {"BUILD": 0, "L": 1, "B": 2, "G": 3}.get(prefix, 4)
    return (group, -layer if prefix == "B" else layer, int(m.group(3)), cid)


def contents(con):
    return {r[0] for r in con.execute("SELECT DISTINCT content FROM sources")}


def run_checks(con, wanted=None):
    have = contents(con)
    if any(r[1] == "prev" for r in con.execute("PRAGMA database_list")):
        have.add("previous")
    multi = con.execute("SELECT value FROM meta WHERE key='multi_platform'").fetchone()[0] == "1"
    # Flows are written one at a time (prompt 5); step 8 starts once they all exist.
    if "flows" in have and have & {"data_model", "data_flows"}:
        have.add("flows_done")
    if con.execute("SELECT 1 FROM production").fetchone():
        have.add("production")
    checks = load_checks()
    by_id = {c["id"]: c for c in checks}
    done = {}

    def run_one(c):
        needs = [n.strip() for n in c.get("needs", "").split(",") if n.strip()]
        reason = None
        special = ("multi_platform", "previous", "flows_done", "production")
        for n in needs:
            if n == "multi_platform" and not multi:
                reason = "the app has one platform"
            elif n == "previous" and n not in have:
                reason = "no previous version to compare with: pass --since <git revision>"
            elif n == "flows_done" and n not in have:
                reason = ("no flows in the docs yet" if "flows" not in have else
                          "step 5 is in progress: the flows are complete once the data model or the data flows exist")
            elif n == "production" and n not in have:
                reason = "the app is not in production yet: no mise_en_production in the registry"
            elif n == "code" and n not in have:
                reason = "no code yet: no src/ folder"
            elif n == "specs" and n not in have:
                reason = "no feature spec or cross-cutting page in the docs yet"
            elif n not in special and n not in have:
                reason = f"no {n.replace('_', ' ')} in the docs yet"
        if reason:
            return "not reached", reason, []
        try:
            rows = con.execute(c["sql"]).fetchall()
        except sqlite3.Error as e:
            return "error", str(e), []
        if c["id"].startswith("L3-"):
            # An archived registry passed L3 before the merge, by the rules then (L4-01): L3 is canonical only.
            rows = [r for r in rows if not gates_not(r)]
        if c.get("summarizes"):
            # G-05: the canonical findings of the checks it sums up, each as one row, then its own.
            own, rows = rows, []
            for sid in (s.strip() for s in c["summarizes"].split(",")):
                if sid not in by_id:
                    continue
                if sid not in done:
                    done[sid] = run_one(by_id[sid])
                status, _, found = done[sid]
                for r in found:
                    if gates_not(r):
                        continue
                    cols = [k for k in r.keys() if k not in ("path", "line", "scope")]
                    rest = " · ".join(str(r[k]) for k in cols[1:] if r[k] is not None)
                    path = r["path"] if "path" in r.keys() else None
                    rows.append(con.execute("SELECT ? AS check_id, ? AS item, ? AS problem, ? AS path",
                                            (sid, None if r[cols[0]] is None else str(r[cols[0]]), rest, path)).fetchone())
            rows += own
        return ("findings" if rows else "passed"), None, rows

    results = []
    for c in checks:
        # A name is a check (L3-02) or every check of a group (L3, CODE).
        if wanted and c["id"] not in wanted and c["id"].split("-")[0] not in wanted:
            continue
        if c["id"] not in done:
            done[c["id"]] = run_one(c)
        results.append((c, *done[c["id"]]))
    return results


def gates_not(row):
    """A row from a frozen per-platform archive is shown but never fails the build."""
    return "scope" in row.keys() and row["scope"] != CANONICAL


def cmd_check(args):
    con = open_db(args)
    meta = dict(con.execute("SELECT key, value FROM meta").fetchall())
    with tempfile.TemporaryDirectory() as tmp:
        if args.since:
            try:
                prev = build_previous(args.root, args.docs, args.since, tmp)
            except (ValueError, subprocess.CalledProcessError) as e:
                print(f"--since {args.since}: {e}", file=sys.stderr)
                return 2
            con.execute("ATTACH DATABASE ? AS prev", (f"file:{prev}?mode=ro",))
        results = run_checks(con, set(args.checks) or None)
        con.close()
    failed = False
    print(f"# Registry checks\n\nDatabase built from the docs at commit {meta.get('commit') or '-'}, "
          f"fingerprint {meta.get('fingerprint')}.\n")
    if args.since:
        print(f"Compared with the docs at {args.since} for the checks that need the previous version.\n")
    print("| Check | How | Severity | Result |\n| --- | --- | --- | --- |")
    for c, status, reason, rows in results:
        res = {"passed": "passed", "not reached": f"not reached: {reason}", "error": f"error: {reason}"}.get(status, f"{len(rows)} rows")
        archived = sum(1 for r in rows if gates_not(r))
        if archived:
            res += f" ({archived} from archived registries)"
        print(f"| {c['id']} | {c.get('how', '')} | {c.get('severity', '')} | {res} |")
        if status == "error" or (status == "findings" and c.get("how") == "Query" and archived < len(rows)):
            failed = True
    for c, status, reason, rows in results:
        if status != "findings":
            continue
        print(f"\n## {c['id']} · {c.get('severity', '')} · {c.get('title', '')}\n")
        if c.get("how") != "Query":
            print("Each row is a lead to read, not yet a finding.\n")
        print(md_table(rows, limit=None if args.all else args.limit))
    ran = {c["id"] for c, *_ in results} | {c["id"].split("-")[0] for c, *_ in results}
    unshipped = [x for x in (args.checks or []) if x not in ran]
    if unshipped:
        print(f"\nNo query is shipped for {', '.join(unshipped)}: check it by reading.")
    if args.no_fail:
        return 0
    return 1 if failed else 0


def cmd_impact(args):
    con = open_db(args)
    seen = {i: 0 for i in args.ids}
    frontier = list(args.ids)
    depth = 0
    while frontier and (args.depth is None or depth < args.depth):
        depth += 1
        nxt = []
        q = "SELECT DISTINCT target FROM links WHERE source IN (%s)" % ",".join("?" * len(frontier))
        for (t,) in con.execute(q, frontier):
            if t not in seen:
                seen[t] = depth
                nxt.append(t)
        frontier = nxt
    rows = []
    for id_, d in sorted(seen.items(), key=lambda x: (x[1], kind_of(x[0]) or "", id_key(x[0]))):
        r = con.execute("SELECT kind, path, line, name FROM ids WHERE scope='canonical' AND id=?", (id_,)).fetchone()
        rows.append({"depth": d, "id": id_, "kind": r["kind"] if r else kind_of(id_), "name": r["name"] if r else "(not defined)",
                     "where": f"{r['path']}:{r['line'] or ''}" if r else ""})
    print(f"# Impact of {', '.join(args.ids)}\n\nDepth 0 is what you change; depth 1 is linked to it directly, and so on.\n")
    print(md_table(rows, ["depth", "id", "kind", "name", "where"]))
    q = "SELECT path, COUNT(*) AS lines, GROUP_CONCAT(DISTINCT id) AS ids FROM mentions WHERE scope='canonical' AND id IN (%s) GROUP BY path ORDER BY lines DESC" % ",".join("?" * len(seen))
    print("Files that cite them:\n" + md_table(con.execute(q, list(seen)).fetchall()))
    return 0


def cmd_where(args):
    con = open_db(args)
    for id_ in args.ids:
        print(f"## {id_}\n")
        print("Defined in:\n" + md_table(con.execute("SELECT scope, kind, path, line, name FROM defs WHERE id=?", (id_,)).fetchall()))
        print("Linked to:\n" + md_table(con.execute(
            "SELECT scope, rel, target AS id FROM refs WHERE source=? UNION ALL SELECT scope, rel || ' (from)', source FROM refs WHERE target=?",
            (id_, id_)).fetchall()))
        print("Cited on:\n" + md_table(con.execute("SELECT path, GROUP_CONCAT(line) AS lines FROM mentions WHERE id=? GROUP BY path", (id_,)).fetchall()))
        print("In the code:\n" + md_table(con.execute(
            "SELECT kind, written, path, line FROM code WHERE id=? OR feature=? ORDER BY kind, path, line", (id_, id_)).fetchall()))
    return 0


def cmd_query(args):
    con = open_db(args)
    try:
        rows = con.execute(args.sql).fetchall()
    except sqlite3.Error as e:
        print(f"SQL error: {e}", file=sys.stderr)
        return 2
    print(md_table(rows))
    return 0


AUTO_DECISIONS = ("SELECT id, path, line, data FROM defs WHERE scope = 'canonical' AND kind = 'decision' "
                  "AND json_extract(data, '$.auto.statut') = 'a_revoir' ORDER BY id COLLATE idnum")


def cmd_auto_decisions(args):
    """The decisions chosen on autopilot that wait for the owner's review. An archived registry is frozen: left out."""
    rows = open_db(args).execute(AUTO_DECISIONS).fetchall()
    if args.count:
        print(len(rows))
    else:
        print(md_table(rows), end="")
    return 0


def cmd_schema(args):
    con = open_db(args)
    for name, typ in con.execute("SELECT name, type FROM sqlite_master WHERE type IN ('table','view') ORDER BY type, name"):
        cols = [r[1] for r in con.execute(f"PRAGMA table_info({name})")]
        n = con.execute(f"SELECT COUNT(*) FROM {name}").fetchone()[0]
        print(f"{typ} {name}({', '.join(cols)}) · {n} rows")
    return 0


def cmd_diff(args):
    out = {}
    with tempfile.TemporaryDirectory() as tmp:
        for side in ("base", "head"):
            folder = Path(getattr(args, side))
            if not folder.is_absolute():
                folder = args.root / folder
            if not folder.is_dir():
                print(f"{folder} is not a folder", file=sys.stderr)
                return 2
            db_path = Path(tmp) / side / "registry.db"
            Builder(folder.parent, [folder.name], db_path).build()
            con = sqlite3.connect(db_path)
            defs = {}
            for scope, id_, kind, name, data in con.execute("SELECT scope, id, kind, name, data FROM defs"):
                defs[(scope, id_)] = (kind, name, json.loads(data) if data else {})
            refs = set(con.execute("SELECT scope, source, rel, target FROM refs"))
            out[side] = (defs, refs)
            con.close()
        # G-03 on the head, with the base as its previous version: IDs gone without being retired.
        con = prepare(sqlite3.connect(Path(tmp) / "head" / "registry.db"))
        con.execute("ATTACH DATABASE ? AS prev", (str(Path(tmp) / "base" / "registry.db"),))
        (g03, status, reason, gone), = run_checks(con, {"G-03"})
        con.close()
    (bd, br), (hd, hr) = out["base"], out["head"]
    print(f"# Registry diff: {args.base} → {args.head}\n")
    added = sorted(set(hd) - set(bd), key=lambda k: (k[0], id_key(k[1])))
    removed = sorted(set(bd) - set(hd), key=lambda k: (k[0], id_key(k[1])))
    changed = []
    for k in sorted(set(bd) & set(hd)):
        b, h = bd[k][2], hd[k][2]
        keys = sorted(x for x in set(b) | set(h) if b.get(x) != h.get(x))
        if keys:
            changed.append((k, keys))
    def line(k, d):
        return f"- `{k[1]}` ({d[k][0]}, {k[0]}): {d[k][1] or ''}"
    print(f"## Added IDs ({len(added)})\n" + "\n".join(line(k, hd) for k in added) + "\n")
    print(f"## Removed IDs ({len(removed)})\n" + "\n".join(line(k, bd) for k in removed) + "\n")
    print(f"## Changed IDs ({len(changed)})\n" + "\n".join(f"- `{k[1]}` ({k[0]}): {', '.join(keys)}" for k, keys in changed) + "\n")
    la, lr = sorted(hr - br), sorted(br - hr)
    print(f"## Added links ({len(la)})\n" + "\n".join(f"- {s} {src} —{rel}→ {t}" for s, src, rel, t in la) + "\n")
    print(f"## Removed links ({len(lr)})\n" + "\n".join(f"- {s} {src} —{rel}→ {t}" for s, src, rel, t in lr) + "\n")
    if status == "error":
        print(f"G-03 could not run: {reason}", file=sys.stderr)
        return 2
    print(f"## {g03['id']}: removed without being retired ({len(gone)})\n")
    if gone:
        print("An ID is never reused: each one must be listed in the registry's ids_retires with the decision"
              " that retired it, or come back. Ask the owner which.\n")
        print(md_table(gone))
        return 1
    return 0


# The prompt (describe.md) that writes each kind of ID, and its step: what to run again when something it
# depends on changed. An empty prompt is a step written by hand (6, 7); "build" is the feature spec, the backlog
# or the code, which 4-build-next-task follows. Notes (Q, W) follow nothing.
PROMPT_OF = {
    "role": ("4", 3), "page": ("4", 3), "page_state": ("4", 3), "feature": ("4", 3), "variant": ("4", 3),
    "entity": ("4", 3), "decision": ("4", 3),
    "token": ("15", 2), "primitive": ("15", 2),
    "flow": ("5", 5),
    "state_model": ("", 6),
    "table": ("11", 8), "node": ("12", 8), "data_flow": ("12", 8), "component": ("13", 8),
    "infra_resource": ("16", 8),
    "task": ("build", 10),
}


def prompt_of(id_, rel=None):
    """The prompt that writes `id_`, reached through `rel`; None for what follows nothing."""
    if rel and rel.startswith("sizing_"):
        return ("16", 8)                       # a node's sizing entry is the infrastructure's
    kind = kind_of(id_)
    if kind in ("rule", "criterion", "nfr"):
        return ("", 7) if "-X-" in id_ else ("build", 10)
    return PROMPT_OF.get(kind)


def id_contents(con):
    """What each canonical ID says, to compare two versions: its definition, and a table's columns too."""
    out = {}
    for id_, kind, name, data in con.execute("SELECT id, kind, name, data FROM defs WHERE scope = 'canonical'"):
        content = json.loads(data) if data else {}
        if kind == "decision" and isinstance(content, dict):
            # `auto` only says who chose it and whether the owner reviewed it (2-do-next-docs-task's autopilot,
            # 3-check-autopilot-choices): marking it reviewed changes nothing the next layers read.
            content.pop("auto", None)
        out.setdefault(id_, (kind, name, content))
    for row in con.execute("SELECT table_id, name, type, key, reference, required, reason FROM table_columns"):
        if row[0] in out:
            out[row[0]][2].setdefault("colonnes", []).append(list(row[1:]))
    return out


# A sizing entry has no ID of its own: it is compared by its node, field by field, under the infrastructure's names.
SIZING_FIELDS = ["instances", "mise_a_l_echelle", "zones", "derriere", "primaires", "replicas", "bascule", "bascule_en",
                 "sauvegarde.frequence", "sauvegarde.retention", "raison"]


def sizing_contents(con):
    """What each node's sizing entry says, to compare two versions: {node: (path, {field: value})}."""
    out = {}
    for row in con.execute("SELECT node, instances, scaling, zones, behind, primaries, replicas, failover, failover_time,"
                           " backup_frequency, backup_retention, reason, path FROM infra_sizing"):
        out.setdefault(row[0], (row[-1], dict(zip(SIZING_FIELDS, row[1:-1]))))
    for node, target in con.execute("SELECT source, target FROM refs WHERE rel = 'sizing_read_replica' ORDER BY target"):
        if node in out:
            out[node][1].setdefault("lecture_replica", []).append(target)
    return out


VALUE_WIDTH = 160


def value_change(old, new):
    """A field's change in a line: old → new, or for two lists the items one lost (−) and gained (+)."""
    def show(v):
        if v is None:
            return "(none)"
        s = v if isinstance(v, str) else json.dumps(v, ensure_ascii=False)
        return s if len(s) <= VALUE_WIDTH else s[:VALUE_WIDTH - 1] + "…"
    if isinstance(old, list) and isinstance(new, list):
        key = lambda v: json.dumps(v, ensure_ascii=False, sort_keys=True)
        o, n = {key(v) for v in old}, {key(v) for v in new}
        parts = [f"− {show(v)}" for v in old if key(v) not in n] + [f"+ {show(v)}" for v in new if key(v) not in o]
        return "; ".join(parts) or "the same items, in another order"
    return f"{show(old)} → {show(new)}"


def cmd_questions(args):
    """The open questions a task on these IDs can settle: each ID's questions_ouvertes (its variants' too), the
    register's questions that cite it, then the register's questions that cite no ID, for a reading."""
    con = open_db(args)
    wanted = sorted(set(args.ids), key=id_key)
    def matches(id_):
        return any(id_ == w or id_.startswith(w + ".") for w in wanted)
    own = []
    for id_, data in con.execute("SELECT id, data FROM defs WHERE scope = 'canonical' AND json_valid(data)"
                                 " AND json_type(data, '$.questions_ouvertes') = 'array'"):
        if matches(id_):
            for q in json.loads(data)["questions_ouvertes"]:
                own.append((id_, q.get("question", text(q)) if isinstance(q, dict) else text(q)))
    cited, uncited = [], []
    for nid, path, line, body in con.execute("SELECT id, path, line, text FROM notes WHERE kind = 'question'"):
        targets = [t for (t,) in con.execute("SELECT target FROM refs WHERE scope = 'canonical' AND rel = 'note_cites'"
                                             " AND source = ?", (nid,))]
        one_line = " ".join((body or "").split())
        one_line = one_line if len(one_line) <= 200 else one_line[:199] + "…"
        entry = f"- `{nid}` ({path}:{line}): {one_line}"
        if any(matches(t) for t in targets):
            cited.append((id_key(nid), entry))
        elif not targets:
            uncited.append((id_key(nid), entry))
    own.sort(key=lambda r: id_key(r[0]))
    print(f"## Open questions of {', '.join(wanted)} ({len(own)})\n" + "".join(f"\n- `{i}`: {q}" for i, q in own) + "\n")
    print(f"## Register questions that cite them ({len(cited)})\n" + "".join(f"\n{e}" for _, e in sorted(cited)) + "\n")
    print(f"## Register questions that cite no ID ({len(uncited)})\n\nRead whether one is on the task's subject.\n"
          + "".join(f"\n{e}" for _, e in sorted(uncited)) + "\n")
    return 0


def cmd_changes(args):
    """What changed in the docs since a git revision, and what each change reaches in the next layers: the
    prompts to run again, and the code to follow."""
    con = open_db(args)
    with tempfile.TemporaryDirectory() as tmp:
        try:
            prev_path = build_previous(args.root, args.docs, args.rev, tmp)
        except (ValueError, subprocess.CalledProcessError) as e:
            print(f"changes {args.rev}: {e}", file=sys.stderr)
            return 2
        prev = sqlite3.connect(prev_path)
        before = id_contents(prev)
        sizing_before = sizing_contents(prev)
        prev.close()
        # Once in production, a one-way change no migration step under way lists (G-06): prompt 17 plans it.
        con.execute("ATTACH DATABASE ? AS prev", (f"file:{prev_path}?mode=ro",))
        (_, one_way_status, one_way_reason, one_way), = run_checks(con, {"G-06"})
        con.execute("DETACH DATABASE prev")
    after = id_contents(con)
    sizing_after = sizing_contents(con)
    # A sizing entry changed, added or removed: infra/ reads it, so the build applies it to the environments.
    sizing = {}
    for node in set(sizing_before) | set(sizing_after):
        b = sizing_before.get(node, (None, {}))[1]
        h = sizing_after.get(node, (None, {}))[1]
        keys = sorted(k for k in set(b) | set(h) if b.get(k) != h.get(k))
        if node not in sizing_before:
            sizing[node] = "added"
        elif node not in sizing_after:
            sizing[node] = "removed"
        elif keys:
            sizing[node] = ", ".join(keys)
    changed = {}
    for id_ in set(before) & set(after):
        b, h = before[id_][2], after[id_][2]
        keys = sorted(k for k in set(b) | set(h) if b.get(k) != h.get(k))
        if keys:
            changed[id_] = keys
    added = sorted(set(after) - set(before), key=id_key)
    removed = sorted(set(before) - set(after), key=id_key)
    moved = set(changed) | set(added)

    reach, build = [], []
    def code_names(src, id_):
        for k in con.execute("SELECT kind, written, path FROM code WHERE id IS NOT NULL AND idnum(id) = idnum(?)", (id_,)):
            build.append({"changed": src, "reaches": id_, "name": f"{k['kind']} {k['written']}", "path": k["path"]})
    for src in sorted(changed, key=id_key):
        own = prompt_of(src)
        # Walk the links on through the changed ID's own layer (a token to the primitives that use it), and stop
        # at the first item of another layer: that layer's prompt runs again for it.
        seen, frontier = {src}, [src]
        code_names(src, src)
        while frontier:
            nxt = []
            for s in frontier:
                for t, rel in con.execute("SELECT DISTINCT target, rel FROM links WHERE source = ? ORDER BY target", (s,)):
                    if t in seen:
                        continue
                    seen.add(t)
                    p = prompt_of(t, rel)
                    if p is None:
                        continue
                    if p == own:
                        nxt.append(t)
                        code_names(src, t)
                        continue
                    # Its code follows once its own prompt changes it: a later run lists it then.
                    row = {"step": p[1], "prompt": p[0], "changed": src, "reaches": t, "kind": kind_of(t), "through": rel,
                           "via": "" if s == src else s, "also_changed": "yes" if t in moved else ""}
                    if p[0] == "build":
                        r = con.execute("SELECT path FROM ids WHERE scope = 'canonical' AND id = ?", (t,)).fetchone()
                        build.append({"changed": src, "reaches": t, "name": kind_of(t), "path": r[0] if r else ""})
                    else:
                        reach.append(row)
            frontier = nxt
    # A new app-wide requirement reaches nothing yet: the infrastructure is sized from it once it exists.
    if con.execute("SELECT 1 FROM sources WHERE content = 'infrastructure'").fetchone():
        for id_ in added:
            if kind_of(id_) == "nfr" and "-X-" in id_:
                reach.append({"step": 8, "prompt": "16", "changed": id_, "reaches": "(new)", "kind": "nfr",
                              "through": "an app-wide requirement the infrastructure may be sized from", "via": "",
                              "also_changed": ""})
    for node in sorted(sizing, key=id_key):
        path = (sizing_after.get(node) or sizing_before[node])[0]
        build.append({"changed": node, "reaches": node, "name": f"sizing entry ({sizing[node]})", "path": path})
    reach.sort(key=lambda r: (r["step"], int(r["prompt"]) if r["prompt"].isdigit() else 99, id_key(r["changed"]), id_key(r["reaches"])))

    def label(id_, d):
        return f"- `{id_}` ({d[id_][0]}): {d[id_][1] or ''}"

    def values(b, h, keys):
        return "".join(f"\n  - {k}: {value_change(b.get(k), h.get(k))}" for k in keys)
    print(f"# Changes since {args.rev}\n\nThe docs at {args.rev} compared with the docs as they are now, committed or not."
          " Under each changed ID or sizing entry, each field's change: old → new, or the items a list lost (−) and"
          " gained (+).\n")
    print(f"## Changed IDs ({len(changed)})\n" + "\n".join(
        f"- `{i}` ({after[i][0]}): {', '.join(changed[i])}" + values(before[i][2], after[i][2], changed[i])
        for i in sorted(changed, key=id_key)) + "\n")
    if one_way_status == "not reached":
        print(f"## One-way changes no migration carries (0)\n\nNot checked: {one_way_reason}.\n")
    else:
        print(f"## One-way changes no migration carries ({len(one_way)})\n\nThe app is in production: each one needs"
              " a migration (prompt 17), and the docs stay as production runs until the step that lists it.\n")
        print(md_table([dict(r) for r in one_way], ["item", "change", "path"]) if one_way else "None.\n")
    def sizing_values(n):
        if n not in sizing_before or n not in sizing_after:
            return ""
        b, h = sizing_before[n][1], sizing_after[n][1]
        return values(b, h, sorted(k for k in set(b) | set(h) if b.get(k) != h.get(k)))
    print(f"## Changed sizing entries ({len(sizing)})\n\nA sizing entry has no ID: it is named by its node.\n"
          + "\n".join(f"- `{n}` (sizing entry): {sizing[n]}" + sizing_values(n) for n in sorted(sizing, key=id_key)) + "\n")
    print(f"## Added IDs ({len(added)})\n" + "\n".join(label(i, after) for i in added) + "\n")
    print(f"## Removed IDs ({len(removed)})\n" + "\n".join(label(i, before) for i in removed) + "\n")
    print(f"## Prompts to run again ({len(reach)})\n\nEach row: a changed ID, and an item of a later layer it reaches"
          " (`via` the item of its own layer it went through). `also_changed`: that item changed too.\n")
    print(md_table(reach, ["step", "prompt", "changed", "reaches", "kind", "through", "via", "also_changed"]) if reach else "None.\n")
    print(f"## For the build ({len(build)})\n\nThe code names that carry a changed ID or an item of its own layer it"
          " reaches, the feature specs and tasks it reaches, and the sizing entries that changed, which infra/ reads.\n")
    print(md_table(build, ["changed", "reaches", "name", "path"]) if build else "None.\n")
    return 0


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--root", type=Path, default=None, help="the app repo (default: the git repo around the current folder)")
    ap.add_argument("--docs", nargs="+", default=DEFAULT_DOCS, help="docs folders, relative to the root (default: docs claude_docs)")
    ap.add_argument("--code", default=DEFAULT_CODE, help="the code folder, relative to the root, read for its names only (default: src)")
    sub = ap.add_subparsers(dest="cmd", required=True)
    sub.add_parser("build")
    c = sub.add_parser("check")
    c.add_argument("checks", nargs="*")
    c.add_argument("--limit", type=int, default=50, help="rows shown per check (default 50)")
    c.add_argument("--all", action="store_true", help="show every row")
    c.add_argument("--no-fail", action="store_true", help="exit 0 even when a check finds rows")
    c.add_argument("--since", metavar="REV", help="git revision of the previous version of the docs, for G-03 (IDs gone without being retired)")
    i = sub.add_parser("impact")
    i.add_argument("ids", nargs="+")
    i.add_argument("--depth", type=int, default=None)
    w = sub.add_parser("where")
    w.add_argument("ids", nargs="+")
    q = sub.add_parser("query")
    q.add_argument("sql")
    sub.add_parser("schema")
    d = sub.add_parser("diff")
    d.add_argument("base")
    d.add_argument("head")
    ch = sub.add_parser("changes")
    ch.add_argument("rev", help="git revision of the docs to compare with, e.g. the commit of the last docs list")
    a = sub.add_parser("auto-decisions")
    a.add_argument("--count", action="store_true", help="print only how many")
    qs = sub.add_parser("questions")
    qs.add_argument("ids", nargs="+", help="the IDs a task touches")
    args = ap.parse_args()
    args.root = (args.root or repo_root()).resolve()
    cmds = {"build": cmd_build, "check": cmd_check, "impact": cmd_impact, "where": cmd_where,
            "query": cmd_query, "schema": cmd_schema, "diff": cmd_diff, "changes": cmd_changes,
            "auto-decisions": cmd_auto_decisions, "questions": cmd_questions}
    return cmds[args.cmd](args)


if __name__ == "__main__":
    sys.exit(main())
