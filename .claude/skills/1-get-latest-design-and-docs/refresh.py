#!/usr/bin/env python3
"""The refresh of 1-get-latest-design-and-docs: import again what the current copy came from, check, promote.

Run from the app repo's root, in this order. Its SKILL.md says what Claude does between the commands.

    refresh.py plan [--no-design]     empty the incoming folders, copy the frozen docs, print what to import
    refresh.py reuse <path>           a tab unchanged since the current copy: copy its file as it is
    refresh.py put <path> --rev R (--saved FILE | --b64 FILE --bytes N)
                                      write an exported tab to claude_docs_incoming/<path>, with its source line
    refresh.py finish [--listed]      build and stamp the import, write INDEX.md, then run G-03 and undone
    refresh.py promote                the checks that stop a promotion, then replace the current folders

`plan` reads the canvas URLs in claude_design/<canvas>/.claude-ai.json, and the docs and pages in
claude_docs/: a tab by its source line, a page by its INDEX.md line, a tab of another app by an INDEX.md line
`Skipped tab "<name>" of <doc URL>`. It exits 3 with `LIST: <why>` when the copy cannot say what to import:
then list the artifacts as the full import does, and run `finish --listed`, which only checks.

`finish` exits 0 when nothing stops the promotion, 1 when something does or waits for judgment, 2 when the
import is incomplete. `promote` prints `PROMOTED: …` and exits 0, or `STOPPED: …` and exits 1.
"""
import argparse
import base64
import datetime
import difflib
import hashlib
import json
import re
import shutil
import subprocess
import sys
import tempfile
from pathlib import Path

HERE = Path(__file__).resolve().parent
SYNC = HERE.parent / "shared_scripts" / "claude_sync.py"
REGISTRY = HERE.parent / "tool-id-database" / "registry_db.py"
VIEWER = HERE / "build_viewer.py"
DESIGN, DESIGN_IN = Path("claude_design"), Path("claude_design_incoming")
DOCS, DOCS_IN = Path("claude_docs"), Path("claude_docs_incoming")
EXCLUDE = Path(".claude/import-exclude.txt")
STAMP = ".claude-ai.json"
SOURCE = re.compile(r'^<!-- Source: (\S+), tab "(.*)", rev (\S+), exported \S+ -->$')
URL = re.compile(r"https://claude\.ai/[^\s|)`,>]+")
SKIPPED = re.compile(r'Skipped tab "(.+?)" of (https://claude\.ai/[^\s|)`,>]+)')
DIFF_LINES = 60


def art_id(url):
    """An artifact's id, whatever the shape of its URL."""
    m = re.search(r"/artifact/([^/?#\s]+)", url)
    return m.group(1) if m else url.strip().rstrip("/")


def plan_file():
    key = hashlib.sha1(str(Path.cwd().resolve()).encode()).hexdigest()[:12]
    return Path(tempfile.gettempdir()) / f"refresh-plan-{key}.json"


def load_plan():
    path = plan_file()
    if not path.is_file():
        sys.exit("no plan: run `refresh.py plan` first")
    return json.loads(path.read_text(encoding="utf-8"))


def save_plan(plan):
    plan_file().write_text(json.dumps(plan, indent=1, ensure_ascii=False), encoding="utf-8")


def exclusions():
    """(frozen ids, dropped ids) from the app's exclusion list."""
    frozen, drop = set(), set()
    if EXCLUDE.is_file():
        for line in EXCLUDE.read_text(encoding="utf-8").splitlines():
            line = line.split("#", 1)[0].strip()
            if line.startswith("drop "):
                drop.add(art_id(line[5:].strip()))
            elif line:
                frozen.add(art_id(line))
    return frozen, drop


def first_line(path):
    try:
        with path.open(encoding="utf-8") as f:
            return f.readline().rstrip("\n")
    except UnicodeDecodeError:
        return ""


def tree(root):
    """Relative path -> hash of every file under root."""
    root = Path(root)
    if not root.is_dir():
        return {}
    return {p.relative_to(root).as_posix(): hashlib.sha256(p.read_bytes()).hexdigest()
            for p in sorted(root.rglob("*")) if p.is_file()}


def run(*cmd):
    return subprocess.run([sys.executable, *map(str, cmd)], capture_output=True, text=True)


def cmd_plan(args):
    frozen_ids, drop_ids = exclusions()
    plan = {"design": not args.no_design, "canvases": [], "docs": {}, "pages": [], "frozen": [], "dropped": [],
            "index": [], "done": {}}

    def stop(why):
        print(f"LIST: {why}")
        return 3

    if not args.no_design:
        if not DESIGN.is_dir():
            return stop("no claude_design/ to take the canvases from")
        for unit in sorted(p for p in DESIGN.iterdir() if (p / "project").is_dir()):
            stamp = unit / STAMP
            url = json.loads(stamp.read_text(encoding="utf-8")).get("url") if stamp.is_file() else None
            if not url:
                return stop(f"{unit} has no canvas URL in its {STAMP}")
            if art_id(url) not in frozen_ids | drop_ids:
                plan["canvases"].append({"name": unit.name, "url": url})
    if not DOCS.is_dir():
        return stop("no claude_docs/ to take the docs from")
    index = DOCS / "INDEX.md"
    if not index.is_file():
        return stop("claude_docs/INDEX.md is missing")
    lines = index.read_text(encoding="utf-8").splitlines()
    pages, skipped = {}, {}
    for line in lines:
        m = SKIPPED.search(line)
        if m:
            skipped.setdefault(art_id(m.group(2)), []).append(m.group(1))
            continue
        paths, urls = re.findall(r"`([^`]+)`", line), URL.findall(line)
        if len(paths) == 1 and len(urls) == 1:
            pages[paths[0]] = urls[0]
    for path in sorted(p for p in DOCS.rglob("*") if p.is_file() and p.name not in ("INDEX.md", STAMP)):
        rel = path.relative_to(DOCS).as_posix()
        m = SOURCE.match(first_line(path))
        url = m.group(1) if m else pages.get(rel)
        if not url:
            return stop(f"claude_docs/{rel} has neither a source line nor a line in INDEX.md")
        if art_id(url) in drop_ids:
            plan["dropped"].append(rel)
        elif art_id(url) in frozen_ids:
            plan["frozen"].append(rel)
        elif m:
            doc = plan["docs"].setdefault(url, {"id": art_id(url), "tabs": [], "skipped": skipped.get(art_id(url), [])})
            doc["tabs"].append({"name": m.group(2), "rev": m.group(3), "path": rel})
        else:
            plan["pages"].append({"path": rel, "url": url, "out": rel.rsplit(".", 1)[0]})
    plan["index"] = [l for l in lines if not any(f"`{rel}`" in l for rel in plan["dropped"])
                     and not any(art_id(u) in drop_ids for u in URL.findall(l))]

    for folder in (DESIGN_IN, DOCS_IN):
        shutil.rmtree(folder, ignore_errors=True)
        folder.mkdir()
    for rel in plan["frozen"]:
        (DOCS_IN / rel).parent.mkdir(parents=True, exist_ok=True)
        shutil.copy2(DOCS / rel, DOCS_IN / rel)
    save_plan(plan)

    print("Design: skipped" if args.no_design else f"Design: {len(plan['canvases'])} canvases")
    for c in plan["canvases"]:
        print(f"CANVAS {c['name']} {c['url']}")
    for url, doc in plan["docs"].items():
        print(f"DOC {url} (id {doc['id']})")
        for t in doc["tabs"]:
            print(f'  TAB "{t["name"]}" rev {t["rev"]} -> {t["path"]}')
        for name in doc["skipped"]:
            print(f'  SKIPPED "{name}"')
    for p in plan["pages"]:
        print(f"PAGE {p['url']} -> {p['out']}")
    for rel in plan["frozen"]:
        print(f"FROZEN {rel} (copied as it is)")
    for rel in plan["dropped"]:
        print(f"DROPPED {rel}")
    return 0


def find_tab(plan, rel):
    for url, doc in plan["docs"].items():
        for t in doc["tabs"]:
            if t["path"] == rel:
                return url, t
    sys.exit(f"{rel} is not a tab of the plan")


def cmd_reuse(args):
    plan = load_plan()
    find_tab(plan, args.path)
    (DOCS_IN / args.path).parent.mkdir(parents=True, exist_ok=True)
    shutil.copy2(DOCS / args.path, DOCS_IN / args.path)
    plan["done"][args.path] = "reused"
    save_plan(plan)
    print(f"reused {args.path}")
    return 0


def cmd_put(args):
    plan = load_plan()
    url, tab = find_tab(plan, args.path)
    if args.saved:
        sys.path.insert(0, str(HERE))
        from decode_export import find
        raw = Path(args.saved).read_text(encoding="utf-8")
        try:
            data = find(json.loads(raw))
        except ValueError:
            data = find(raw)
        if not data:
            sys.exit(f"no bytes_b64 in {args.saved}")
        content, expected = base64.b64decode(data["bytes_b64"]), data.get("bytes")
    else:
        content, expected = base64.b64decode("".join(Path(args.b64).read_text(encoding="ascii").split())), args.bytes
    if expected is not None and len(content) != expected:
        sys.exit(f"size mismatch: {len(content)} bytes written, the export says {expected}: export again")
    try:
        text = content.decode("utf-8")
    except UnicodeDecodeError:
        sys.exit("not valid UTF-8: export again")
    today = datetime.date.today().isoformat()
    out = DOCS_IN / args.path
    out.parent.mkdir(parents=True, exist_ok=True)
    out.write_bytes(f'<!-- Source: {url}, tab "{tab["name"]}", rev {args.rev}, exported {today} -->\n'.encode() + content)
    plan["done"][args.path] = "exported"
    save_plan(plan)
    print(f"wrote {args.path}: {len(content)} bytes, rev {tab['rev']} -> {args.rev}")
    current = DOCS / args.path
    if args.b64 and current.is_file():
        # Copied by hand: a copy error can keep the length. Show the change for a reading.
        old = current.read_text(encoding="utf-8").split("\n", 1)[-1].splitlines(keepends=True)
        diff = list(difflib.unified_diff(old, text.splitlines(keepends=True), "current", "export", n=0))
        print(f"Diff with the current copy ({len(diff)} lines): it must read as edits a person made, whole words,"
              " sentences or blocks. A garbled character or a broken word is a copy error: export again.")
        sys.stdout.writelines(diff[:DIFF_LINES])
        if len(diff) > DIFF_LINES:
            print(f"... {len(diff) - DIFF_LINES} more lines")
    return 0


def section(text, heading):
    """The lines of a `## heading` section of a report, without its heading."""
    out, inside = [], False
    for line in text.splitlines():
        if line.startswith("## "):
            inside = line.startswith(f"## {heading}")
            continue
        if inside and line.strip():
            out.append(line)
    return out


def build(plan):
    """Build and stamp the design, write INDEX.md and stamp the docs. Returns what is missing."""
    missing = [f"canvas {c['name']}" for c in plan["canvases"]
               if not any((DESIGN_IN / c["name"] / "project").rglob("*"))]
    for doc in plan["docs"].values():
        missing += [f"tab {t['path']}" for t in doc["tabs"] if t["path"] not in plan["done"]]
    paths = {}
    for p in plan["pages"]:
        found = [f for f in (DOCS_IN / f"{p['out']}.md", DOCS_IN / f"{p['out']}.yaml") if f.is_file()]
        if found:
            paths[p["path"]] = found[0].relative_to(DOCS_IN).as_posix()
        else:
            missing.append(f"page {p['path']}")
    if missing:
        return missing
    if plan["canvases"]:
        blobs = run(VIEWER, DESIGN_IN, "--missing-blobs").stdout.split()
        if blobs:
            return [f"asset /_blob/{b}" for b in blobs]
        for cmd in ([VIEWER, DESIGN_IN],
                    [SYNC, "stamp", DESIGN_IN, *[a for c in plan["canvases"] for a in ("--url", f"{c['name']}={c['url']}")]]):
            r = run(*cmd)
            if r.returncode:
                return [f"{Path(str(cmd[0])).name}: {(r.stdout + r.stderr).strip()}"]
        today = datetime.date.today().isoformat()
        (DESIGN_IN / "README.md").write_text(
            "# Design\n\nImported from claude.ai on " + today + ":\n\n"
            + "".join(f"- {c['name']}: {c['url']}\n" for c in plan["canvases"])
            + "\nFrom this folder, run `python3 -m http.server 8000`, then open http://localhost:8000."
              " A server is required: the artboards fetch their own source, so `file://` shows nothing.\n",
            encoding="utf-8")
    index = []
    for line in plan["index"]:
        for old, new in paths.items():
            line = line.replace(f"`{old}`", f"`{new}`")
        index.append(line)
    (DOCS_IN / "INDEX.md").write_text("\n".join(index) + "\n", encoding="utf-8")
    r = run(SYNC, "stamp", DOCS_IN)
    return [f"claude_sync.py stamp: {r.stdout.strip()}"] if r.returncode else []


def cmd_finish(args):
    design_in = DESIGN_IN.is_dir() and any(DESIGN_IN.rglob("*"))
    if not args.listed:
        plan = load_plan()
        missing = build(plan)
        if missing:
            print("STOPPED: the import is incomplete: " + "; ".join(missing))
            return 2
        reused = sum(1 for v in plan["done"].values() if v == "reused")
        print(f"Imported: {len(plan['canvases'])} canvases, {len(plan['done'])} tabs ({reused} unchanged),"
              f" {len(plan['pages'])} pages; {len(plan['frozen'])} frozen, {len(plan['dropped'])} dropped files.")
        design_in = bool(plan["canvases"])
    stop = False
    diff = run(REGISTRY, "diff", DOCS, DOCS_IN)
    if diff.returncode == 2:
        print(f"G-03: could not run ({diff.stderr.strip().splitlines()[-1] if diff.stderr.strip() else 'no reason given'})")
    else:
        gone = [l for l in section(diff.stdout, "G-03") if l.startswith("|")][2:]
        print(f"G-03: {len(gone)} IDs removed without being retired" + (": stop" if gone else ""))
        for l in gone:
            print(f"  {l}")
        stop = bool(gone)
    undone = []
    if design_in:
        r = run(SYNC, "undone")
        undone = [l.strip() for l in r.stdout.splitlines() if re.match(r"\s+(back|removed|changed)\s", l)]
    print(f"Undone: {len(undone)} of the things the repo drew in the last round")
    for l in undone:
        print(f"  {l}")
    if undone:
        decisions = [l for l in section(diff.stdout, "Added IDs") if "(decision," in l]
        print(f"Decisions added since the current registry ({len(decisions)}):")
        for l in decisions:
            print(f"  {l}")
    if stop:
        print("STOP")
        return 1
    if undone:
        print("JUDGE")
        return 1
    print("READY")
    return 0


def cmd_promote(args):
    st = subprocess.run(["git", "status", "--porcelain", "--", str(DESIGN), str(DOCS)], capture_output=True, text=True)
    if st.returncode or st.stdout.strip():
        print("STOPPED: changes not committed in claude_design/ or claude_docs/ would be lost:\n" + (st.stdout or st.stderr))
        return 1
    r = run(SYNC, "check-promote")
    if r.returncode:
        print("STOPPED: the promotion would undo repo changes never sent to claude.ai:\n" + r.stdout.strip())
        return 1
    done = []
    for cur, new in ((DESIGN, DESIGN_IN), (DOCS, DOCS_IN)):
        incoming = tree(new)
        if not incoming:
            continue
        before = tree(cur)
        for _ in range(2):
            shutil.rmtree(cur, ignore_errors=True)
            shutil.copytree(new, cur)
            if tree(cur) == incoming:
                break
        else:
            print(f"STOPPED: {cur}/ does not match {new}/ after copying it twice")
            return 1
        n = sum(1 for p in set(before) | set(incoming) if before.get(p) != incoming.get(p))
        done.append(f"{cur}/ ({n} files changed)")
    print("PROMOTED: " + (", ".join(done) if done else "nothing imported"))
    return 0


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    sub = ap.add_subparsers(dest="cmd", required=True)
    p = sub.add_parser("plan")
    p.add_argument("--no-design", action="store_true", help="leave the design as it is: import the docs only")
    p = sub.add_parser("reuse")
    p.add_argument("path", help="the tab's path under claude_docs/")
    p = sub.add_parser("put")
    p.add_argument("path", help="the tab's path under claude_docs/")
    p.add_argument("--rev", required=True, help="the tab's revision, from the read that found it changed")
    src = p.add_mutually_exclusive_group(required=True)
    src.add_argument("--saved", help="the export's result, saved to a file by the client")
    src.add_argument("--b64", help="a file holding the export's bytes_b64, copied from a result shown inline")
    p.add_argument("--bytes", type=int, help="the export's data.bytes (required with --b64)")
    p = sub.add_parser("finish")
    p.add_argument("--listed", action="store_true", help="the artifacts were listed and imported by hand: only check")
    sub.add_parser("promote")
    args = ap.parse_args()
    if args.cmd == "put" and args.b64 and args.bytes is None:
        ap.error("--b64 needs --bytes")
    return {"plan": cmd_plan, "reuse": cmd_reuse, "put": cmd_put, "finish": cmd_finish, "promote": cmd_promote}[args.cmd](args)


if __name__ == "__main__":
    sys.exit(main())
