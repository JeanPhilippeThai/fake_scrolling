-- The checks of workflow_docs/design_and_docs_check.md that a query can answer, then, under CODE-xx, the checks
-- of the code against the docs (.claude/skills/4a-check-code-matches-docs): the names in the code that carry an ID.
-- Each block starts with its header; each row it returns is a finding (how: Query)
-- or a lead to read before it becomes one (how: Query, then read).
-- needs: the docs content the check reads; without it the check is "not reached".
-- Scopes: 'canonical' is the registry in force; 'web', 'desktop', 'mobile' are archived per-platform registries.
-- A row whose `scope` column is not 'canonical' comes from a frozen archive: it is shown, and never fails the build.
-- L3 rows from an archive are not shown at all: an archive passed L3 before the merge (L4-01).

-- check: L0-03
-- title: Mode B: the database was built from the same commit as the documents
-- how: Query
-- severity: Blocking
-- needs:
-- docs_fingerprint() is the fingerprint of the docs (and of this script) as they are now.
SELECT 'fingerprint' AS item,
  'the database was built from docs whose fingerprint is ' || m.value || ', the docs now give ' || docs_fingerprint()
    || ': rebuild it (registry_db.py build)' AS problem
FROM meta m
WHERE m.key = 'fingerprint' AND docs_fingerprint() IS NOT NULL AND m.value != docs_fingerprint();

-- check: L0-04
-- title: Every doc the database reads parses, and every item in it has an ID
-- how: Query
-- severity: Blocking
-- needs:
SELECT path, line, message FROM problems ORDER BY path, line;

-- check: L0-05
-- title: The registry is at its fixed path: docs/registry.yaml, or claude_docs/registry.md, the import of its Claude Doc (never a plain page); each archived per-platform registry is claude_docs/registry-<platform>-archive.md (or .yaml)
-- how: Query
-- severity: Major
-- needs: registry
-- The column is `registry`, not `scope`: an archive's file name is set by the import, so it fails the build too.
SELECT DISTINCT path, scope AS registry,
  CASE scope WHEN 'canonical' THEN 'the registry must be docs/registry.yaml, or claude_docs/registry.md imported from a Claude Doc'
       ELSE 'an archived ' || scope || ' registry must be claude_docs/registry-' || scope || '-archive.md (or .yaml)' END AS problem
FROM sources
WHERE content = 'registry'
  AND ((scope = 'canonical' AND path NOT IN ('docs/registry.yaml', 'claude_docs/registry.md'))
    OR (scope != 'canonical' AND path NOT IN ('claude_docs/registry-' || scope || '-archive.md',
                                              'claude_docs/registry-' || scope || '-archive.yaml')))
ORDER BY 1;

-- check: L1-04
-- title: No feature is marked design_a_mettre_a_jour: true. A flagged feature is redrawn in the repo's claude_design/ (step 4 of the design cycle), then prompt 9 clears the flag; a feature whose design already matches only has its flag cleared
-- how: Query, then read
-- severity: Major
-- needs: registry
-- Each row is a redraw decided and not yet drawn. Read the design to tell a redraw from a flag to clear.
-- Not a plain Query: an app's CI stays green between the decision and the redraw. Archives are frozen, so canonical only.
SELECT d.id, d.name, d.path, d.line
FROM defs d
WHERE d.scope = 'canonical' AND d.kind = 'feature'
  AND (json_extract(d.data, '$.design_a_mettre_a_jour') = 1
       OR lower(CAST(json_extract(d.data, '$.design_a_mettre_a_jour') AS TEXT)) IN ('true', 'oui', 'yes'))
ORDER BY d.id COLLATE idnum;

-- check: DS-01
-- title: Every token has an ID (TK-NN), a code name, a type and a value; every primitive has an ID (UI-NN), a name, its states and the tokens it uses, and every token it cites exists
-- how: Query
-- severity: Major
-- needs: design_system
SELECT t.id AS item, 'the token has no ' || TRIM(
    CASE WHEN COALESCE(t.name, '') = '' THEN 'nom ' ELSE '' END ||
    CASE WHEN COALESCE(t.type, '') = '' THEN 'type ' ELSE '' END ||
    CASE WHEN COALESCE(t.value, '') = '' THEN 'valeur' ELSE '' END) AS problem, t.path
FROM tokens t
WHERE COALESCE(t.name, '') = '' OR COALESCE(t.type, '') = '' OR COALESCE(t.value, '') = ''
UNION ALL
SELECT p.id, 'the primitive has no ' || TRIM(
    CASE WHEN COALESCE(p.name, '') = '' THEN 'nom ' ELSE '' END ||
    CASE WHEN COALESCE(p.states, '') = '' THEN 'etats ' ELSE '' END ||
    CASE WHEN u.id IS NULL THEN 'tokens' ELSE '' END), p.path
FROM primitives p
LEFT JOIN (SELECT DISTINCT source AS id FROM refs WHERE scope = 'canonical' AND rel = 'primitive_token') u ON u.id = p.id
WHERE COALESCE(p.name, '') = '' OR COALESCE(p.states, '') = '' OR u.id IS NULL
UNION ALL
SELECT r.source, 'cites ' || r.target || ', which is not a token of the design system', r.path
FROM refs r
WHERE r.scope = 'canonical' AND r.rel = 'primitive_token'
  AND NOT EXISTS (SELECT 1 FROM tokens t WHERE idnum(t.id) = idnum(r.target))
ORDER BY 1;

-- check: DS-05
-- title: Every primitive lists its states (focus, disabled, loading, error) and its platforms, and each state is drawn in the design
-- how: Query, then read
-- severity: Minor
-- needs: design_system
-- A primitive nobody can act on (a text, a divider) has no focus or disabled state: read before it becomes a finding.
WITH s AS (SELECT id, name, path, ', ' || LOWER(COALESCE(states, '')) || ',' AS st FROM primitives)
SELECT p.id AS primitive, p.name, 'lists no platforms (plateformes)' AS problem, p.path
FROM primitives p
WHERE NOT EXISTS (SELECT 1 FROM primitive_platforms x WHERE x.primitive = p.id)
UNION ALL
SELECT s.id, s.name, 'its states (etats) lack ' || TRIM(
    CASE WHEN instr(s.st, 'focus') = 0 THEN 'focus ' ELSE '' END ||
    CASE WHEN instr(s.st, 'sactiv') = 0 THEN 'desactive ' ELSE '' END ||
    CASE WHEN instr(s.st, 'chargement') = 0 THEN 'chargement ' ELSE '' END ||
    CASE WHEN instr(s.st, 'erreur') = 0 THEN 'erreur' ELSE '' END), s.path
FROM s
WHERE instr(s.st, 'focus') = 0 OR instr(s.st, 'sactiv') = 0 OR instr(s.st, 'chargement') = 0 OR instr(s.st, 'erreur') = 0
ORDER BY 1;

-- check: L3-01
-- title: Every ID has its kind's format and is unique; every page state's page exists and is on the same platform; no ID in ids_retires is defined again; no two IDs share a number (D-01 and D-001)
-- how: Query
-- severity: Major
-- needs: registry
SELECT scope, id, problem, path, line FROM id_problems WHERE registry
UNION ALL
SELECT s.scope, s.id,
  CASE WHEN p.id IS NULL THEN 'a page state whose page ' || substr(s.id, 1, instr(s.id, '.') - 1) || ' is not defined'
       ELSE 'a page state on ' || COALESCE(s.platform, '(none)') || ' whose page is on ' || COALESCE(p.platform, '(none)') END,
  s.path, NULL
FROM pages s
LEFT JOIN pages p ON p.scope = s.scope AND p.id = substr(s.id, 1, instr(s.id, '.') - 1)
WHERE instr(s.id, '.') > 0
  AND (p.id IS NULL OR s.platform IS NOT p.platform)
UNION ALL
SELECT d.scope, d.id, 'listed in ids_retires (' || COALESCE(r.decision, 'no decision') || ') and defined again', d.path, d.line
FROM defs d JOIN retired r ON r.scope = d.scope AND r.id = d.id
ORDER BY 1, 2;

-- check: L3-02
-- title: Pages list their features and features list their pages, both ways (a variant counts for its feature; a page state counts as a page of its own)
-- how: Query
-- severity: Major
-- needs: registry
WITH pairs AS (
  SELECT scope, source AS page, target AS written, 'page' AS side, path FROM refs WHERE rel = 'page_feature'
  UNION ALL
  SELECT scope, target, source, 'feature', path FROM refs WHERE rel IN ('feature_page', 'variant_page')
), fam AS (
  SELECT *, CASE WHEN instr(written, '.') > 0 THEN substr(written, 1, instr(written, '.') - 1) ELSE written END AS feature
  FROM pairs
)
SELECT DISTINCT a.scope, a.page, a.written AS feature,
  CASE a.side WHEN 'page' THEN 'the page lists it; neither its feature nor a variant lists the page'
              ELSE 'it lists the page; the page lists neither its feature nor a variant' END AS problem,
  a.path
FROM fam a
WHERE EXISTS (SELECT 1 FROM defs d WHERE d.scope = a.scope AND d.id = a.written)
  AND EXISTS (SELECT 1 FROM defs d WHERE d.scope = a.scope AND d.id = a.page)
  AND NOT EXISTS (SELECT 1 FROM fam b WHERE b.scope = a.scope AND b.page = a.page AND b.feature = a.feature AND b.side != a.side)
ORDER BY 1, 2, 3;

-- check: L3-03
-- title: No feature without a page or a role; no entity, role or variant without its feature; every role cited exists
-- how: Query
-- severity: Major
-- needs: registry
SELECT f.scope, f.id, 'feature with no page' AS problem, f.path
FROM features f
WHERE NOT EXISTS (SELECT 1 FROM refs r WHERE r.scope = f.scope AND r.rel = 'feature_page' AND r.source = f.id)
  AND NOT EXISTS (SELECT 1 FROM refs r WHERE r.scope = f.scope AND r.rel = 'page_feature' AND r.target = f.id)
UNION ALL
SELECT f.scope, f.id, 'feature with no role in acces', f.path
FROM features f
WHERE EXISTS (SELECT 1 FROM roles o WHERE o.scope = f.scope)
  AND NOT EXISTS (SELECT 1 FROM refs r WHERE r.scope = f.scope AND r.rel = 'feature_role' AND r.source = f.id)
UNION ALL
SELECT e.scope, e.id, 'entity no feature uses', e.path
FROM entities e
WHERE NOT EXISTS (SELECT 1 FROM refs r WHERE r.scope = e.scope AND r.rel = 'entity_feature' AND r.source = e.id)
  AND NOT EXISTS (SELECT 1 FROM refs r WHERE r.scope = e.scope AND r.rel = 'feature_entity' AND r.target = e.id)
UNION ALL
SELECT o.scope, o.id, 'role no feature gives access to', o.path
FROM roles o
WHERE NOT EXISTS (SELECT 1 FROM refs r WHERE r.scope = o.scope AND r.rel IN ('feature_role','variant_role') AND r.target = o.id)
UNION ALL
SELECT v.scope, v.id, 'variant listed under ' || v.feature || ', not under its own feature', v.path
FROM variants v WHERE substr(v.id, 1, instr(v.id, '.') - 1) != v.feature
UNION ALL
SELECT DISTINCT r.scope, r.source, 'cites role ' || r.target || ', which is not in roles', r.path
FROM refs r
WHERE r.rel IN ('feature_role','variant_role')
  AND NOT EXISTS (SELECT 1 FROM roles o WHERE o.scope = r.scope AND o.id = r.target)
ORDER BY 1, 2;

-- check: L3-04
-- title: Features and entities list each other both ways (entites, utilisee_par)
-- how: Query
-- severity: Major
-- needs: registry
SELECT r.scope, r.source AS feature, r.target AS entity, 'the feature lists the entity; the entity does not list it in utilisee_par' AS problem, r.path
FROM refs r
WHERE r.rel = 'feature_entity'
  AND EXISTS (SELECT 1 FROM entities e WHERE e.scope = r.scope AND e.id = r.target)
  AND NOT EXISTS (SELECT 1 FROM refs x WHERE x.scope = r.scope AND x.rel = 'entity_feature' AND x.source = r.target AND x.target = r.source)
UNION ALL
SELECT r.scope, r.target, r.source, 'the entity lists the feature in utilisee_par; the feature does not list it', r.path
FROM refs r
WHERE r.rel = 'entity_feature'
  AND EXISTS (SELECT 1 FROM features f WHERE f.scope = r.scope AND f.id = r.target)
  AND NOT EXISTS (SELECT 1 FROM refs x WHERE x.scope = r.scope AND x.rel = 'feature_entity' AND x.source = r.target AND x.target = r.source)
ORDER BY 1, 2, 3;

-- check: L3-08
-- title: Every variant has its platform and pages, and its own acces only when it differs from its feature's
-- how: Query, then read
-- severity: Minor
-- needs: registry
SELECT v.scope, v.id, 'no plateforme' AS problem, v.path
FROM variants v
WHERE EXISTS (SELECT 1 FROM pages p WHERE p.scope = v.scope AND p.platform IS NOT NULL)
  AND NOT EXISTS (SELECT 1 FROM variant_platforms x WHERE x.scope = v.scope AND x.variant = v.id)
UNION ALL
SELECT v.scope, v.id, 'no pages', v.path
FROM variants v
WHERE NOT EXISTS (SELECT 1 FROM refs r WHERE r.scope = v.scope AND r.rel = 'variant_page' AND r.source = v.id)
UNION ALL
SELECT v.scope, v.id, 'its own acces is the same as its feature''s', v.path
FROM variants v
WHERE v.own_access = 1
  AND NOT EXISTS (SELECT 1 FROM refs a WHERE a.scope = v.scope AND a.rel = 'variant_role' AND a.source = v.id
                  AND NOT EXISTS (SELECT 1 FROM refs b WHERE b.scope = v.scope AND b.rel = 'feature_role' AND b.source = v.feature AND b.target = a.target))
  AND NOT EXISTS (SELECT 1 FROM refs b WHERE b.scope = v.scope AND b.rel = 'feature_role' AND b.source = v.feature
                  AND NOT EXISTS (SELECT 1 FROM refs a WHERE a.scope = v.scope AND a.rel = 'variant_role' AND a.source = v.id AND a.target = b.target))
ORDER BY 1, 2;

-- check: L3-10
-- title: Every decision has an ID, a subject, a choice and a reason
-- how: Query
-- severity: Minor
-- needs: registry
SELECT scope, id,
  TRIM((CASE WHEN COALESCE(subject, '') = '' THEN 'no sujet ' ELSE '' END)
    || (CASE WHEN COALESCE(choice, '') = '' THEN 'no choix ' ELSE '' END)
    || (CASE WHEN COALESCE(reason, '') = '' THEN 'no raison' ELSE '' END)) AS problem,
  path
FROM decisions
WHERE COALESCE(subject, '') = '' OR COALESCE(choice, '') = '' OR COALESCE(reason, '') = ''
ORDER BY 1, 2;

-- check: L4-02
-- title: Every item of every per-platform registry appears in the canonical registry through its alias, or in ids_retires
-- how: Query, then read
-- severity: Blocking
-- needs: registry, multi_platform
WITH a AS (
  SELECT al.id, al.alias, COALESCE(al.platform, p.platform) AS platform
  FROM aliases al LEFT JOIN pages p ON p.scope = 'canonical' AND p.id = al.id
)
SELECT d.scope AS platform, d.id, d.kind, 'no canonical item has it as alias: check the merge notes' AS problem, d.path
FROM defs d
WHERE d.scope NOT IN ('canonical', 'unknown')
  AND d.expected_kind IN ('role','page','feature','variant','entity','decision')
  AND NOT EXISTS (SELECT 1 FROM a WHERE a.alias = d.id AND a.platform = d.scope)
ORDER BY 1, 3, 2;

-- check: L4-03
-- title: No per-platform ID is the alias of two canonical IDs, and no canonical ID has two aliases from the same platform, unless the split (alias_partiel) or the merge (alias_decision) is declared; an old variant counts with its own feature
-- how: Query
-- severity: Major
-- needs: registry, multi_platform
WITH a AS (
  SELECT al.kind, al.id, al.alias, al.partial, COALESCE(al.platform, p.platform) AS platform
  FROM aliases al LEFT JOIN pages p ON p.scope = 'canonical' AND p.id = al.id
  WHERE al.retired = 0
), split AS (
  SELECT platform, alias, kind, COUNT(DISTINCT id) AS n,
    COUNT(DISTINCT CASE WHEN partial = 0 THEN id END) AS plain, GROUP_CONCAT(DISTINCT id) AS ids
  FROM a GROUP BY platform, alias, kind
), folded AS (
  -- an old variant whose own feature is an alias of the same item counts with that feature
  SELECT * FROM a x
  WHERE NOT (instr(x.alias, '.') > 0
             AND EXISTS (SELECT 1 FROM a y WHERE y.id = x.id AND y.platform IS x.platform
                         AND y.alias = substr(x.alias, 1, instr(x.alias, '.') - 1)))
), merged AS (
  SELECT platform, id, COUNT(DISTINCT alias) AS n,
    COUNT(DISTINCT CASE WHEN partial = 0 THEN alias END) AS plain, GROUP_CONCAT(DISTINCT alias) AS aliases
  FROM folded GROUP BY platform, id, kind
)
SELECT platform AS alias_platform, alias AS id,
  'alias of ' || n || ' canonical IDs (' || ids || '), ' || plain || ' of them without it in alias_partiel' AS problem
FROM split WHERE n > 1 AND plain > 1
UNION ALL
SELECT platform, id, 'has ' || n || ' aliases from ' || platform || ' (' || aliases || ') and no alias_decision naming an existing decision'
FROM merged m
WHERE n > 1 AND plain > 1
  AND NOT EXISTS (SELECT 1 FROM alias_decisions ad JOIN decisions d ON d.scope = ad.scope AND d.id = ad.decision
                  WHERE ad.scope = 'canonical' AND ad.id = m.id)
UNION ALL
SELECT 'canonical', ad.id, 'alias_decision names ' || ad.decision || ', which is not a decision'
FROM alias_decisions ad
WHERE ad.scope = 'canonical' AND NOT EXISTS (SELECT 1 FROM decisions d WHERE d.scope = 'canonical' AND d.id = ad.decision)
ORDER BY 1, 2;

-- check: L4-04
-- title: Pages carry their platform prefix and their plateforme matches it; a feature's plateformes equals the platforms of its pages
-- how: Query
-- severity: Major
-- needs: registry, multi_platform
WITH pp AS (
  SELECT DISTINCT r.source AS feature, p.platform
  FROM refs r JOIN pages p ON p.scope = r.scope AND p.id = r.target
  WHERE r.scope = 'canonical' AND r.rel = 'feature_page' AND p.platform IS NOT NULL
)
SELECT id, 'page prefix and plateforme ' || COALESCE(platform, '(none)') || ' do not match' AS problem, path
FROM pages
WHERE scope = 'canonical'
  AND NOT ((id GLOB 'P-W[0-9]*' AND platform = 'web') OR (id GLOB 'P-D[0-9]*' AND platform = 'desktop')
        OR (id GLOB 'P-M[0-9]*' AND platform = 'mobile'))
UNION ALL
SELECT fp.feature, 'lists platform ' || fp.platform || ' but has no page on it', f.path
FROM feature_platforms fp JOIN features f ON f.scope = fp.scope AND f.id = fp.feature
WHERE fp.scope = 'canonical' AND NOT EXISTS (SELECT 1 FROM pp WHERE pp.feature = fp.feature AND pp.platform = fp.platform)
UNION ALL
SELECT pp.feature, 'has a page on ' || pp.platform || ' but does not list that platform', f.path
FROM pp JOIN features f ON f.scope = 'canonical' AND f.id = pp.feature
WHERE NOT EXISTS (SELECT 1 FROM feature_platforms fp WHERE fp.scope = 'canonical' AND fp.feature = pp.feature AND fp.platform = pp.platform)
ORDER BY 1;

-- check: L4-08
-- title: One entity model: each entity's fields are the union of every platform's fields
-- how: Query, then read
-- severity: Major
-- needs: registry, multi_platform
-- A field is compared by its name before " (", against every canonical entity that has the
-- platform entity as alias, partial or not.
WITH fam AS (
  SELECT DISTINCT platform, alias, id FROM aliases WHERE kind = 'entity' AND retired = 0
), fields AS (
  SELECT scope, entity, field,
    LOWER(TRIM(CASE WHEN instr(field, ' (') > 0 THEN substr(field, 1, instr(field, ' (') - 1) ELSE field END)) AS name
  FROM entity_fields
), canon AS (
  SELECT f.platform, f.alias, c.name
  FROM fam f JOIN fields c ON c.scope = 'canonical' AND c.entity = f.id
)
SELECT GROUP_CONCAT(DISTINCT f.id) AS entities, f.platform, f.alias, pf.field AS platform_field,
  'no field of that name in the canonical entities that have it as alias' AS problem
FROM fam f
JOIN fields pf ON pf.scope = f.platform AND pf.entity = f.alias
WHERE NOT EXISTS (
  SELECT 1 FROM canon c WHERE c.platform = f.platform AND c.alias = f.alias AND c.name = pf.name)
GROUP BY f.platform, f.alias, pf.field
ORDER BY 2, 3, 4;

-- check: L4-13
-- title: No later document still uses a per-platform ID instead of the canonical one
-- how: Query
-- severity: Major
-- needs: registry, multi_platform
SELECT m.path, m.line, m.id, 'per-platform ID, not defined in the canonical registry' AS problem
FROM mentions m
WHERE m.scope = 'canonical'
  AND m.path NOT IN (SELECT path FROM sources WHERE content = 'registry')
  AND m.path NOT IN (SELECT path FROM docs WHERE archived = 1)
  AND m.kind IN ('role','page','page_state','feature','variant','entity','decision')
  AND NOT EXISTS (SELECT 1 FROM defs d WHERE d.scope = 'canonical' AND d.id = m.id)
  AND EXISTS (SELECT 1 FROM defs d WHERE d.scope != 'canonical' AND d.id = m.id)
ORDER BY 1, 2;

-- check: L5-01
-- title: Every flow uses only canonical registry IDs (P, F, E, and the roles and decisions it cites)
-- how: Query
-- severity: Major
-- needs: registry, flows
-- A flow is a heading that starts with its FL ID; `lines` are the lines of its section that cite the ID.
SELECT r.source AS flow, r.target AS id,
  CASE WHEN EXISTS (SELECT 1 FROM aliases a WHERE a.alias = r.target AND a.id IS NOT NULL AND a.retired = 0)
         THEN 'a per-platform ID: cite its canonical ID ' || (SELECT MIN(a.id) FROM aliases a WHERE a.alias = r.target AND a.id IS NOT NULL AND a.retired = 0)
       WHEN EXISTS (SELECT 1 FROM retired t WHERE t.scope = r.scope AND t.id = r.target)
         THEN 'retired by ' || COALESCE((SELECT MIN(t.decision) FROM retired t WHERE t.scope = r.scope AND t.id = r.target), 'no decision')
       ELSE 'not in the canonical registry' END AS problem,
  r.path,
  (SELECT GROUP_CONCAT(m.line) FROM mentions m WHERE m.path = r.path AND m.id = r.target
     AND m.line > f.line AND m.line <= f.end_line) AS lines
FROM refs r
JOIN flows f ON f.scope = r.scope AND f.id = r.source AND f.path = r.path
WHERE r.scope = 'canonical'
  AND r.rel IN ('flow_page', 'flow_feature', 'flow_entity', 'flow_role', 'flow_decision')
  AND NOT EXISTS (SELECT 1 FROM defs d WHERE d.scope = 'canonical' AND d.id = r.target)
GROUP BY r.source, r.target, r.path
ORDER BY r.source COLLATE idnum, r.target COLLATE idnum;

-- check: L5-06
-- title: A feature on several platforms that a flow cites is reachable by a flow on each: one that cites the feature (or one of its variants) and a page of that platform
-- how: Query, then read
-- severity: Major
-- needs: registry, flows
-- A feature in no flow yet is left to L5-07, so that the leads hold while step 5 is in progress.
WITH ff AS (
  SELECT r.source AS flow, COALESCE(v.feature, r.target) AS feature
  FROM refs r LEFT JOIN variants v ON v.scope = r.scope AND v.id = r.target
  WHERE r.scope = 'canonical' AND r.rel = 'flow_feature'
), fp AS (
  SELECT r.source AS flow, p.platform
  FROM refs r JOIN pages p ON p.scope = r.scope AND p.id = r.target
  WHERE r.scope = 'canonical' AND r.rel = 'flow_page'
)
SELECT f.feature, f.platform,
  'on ' || f.platform || ', but no flow cites it with a ' || f.platform || ' page' AS problem
FROM feature_platforms f
WHERE f.scope = 'canonical'
  AND (SELECT COUNT(DISTINCT g.platform) FROM feature_platforms g WHERE g.scope = 'canonical' AND g.feature = f.feature) > 1
  AND EXISTS (SELECT 1 FROM ff WHERE ff.feature = f.feature)
  AND NOT EXISTS (SELECT 1 FROM ff JOIN fp ON fp.flow = ff.flow WHERE ff.feature = f.feature AND fp.platform = f.platform)
ORDER BY f.feature COLLATE idnum, f.platform;

-- check: L5-07
-- title: Every feature used across pages (on two pages or more, a page's states counting as that page) appears in at least one flow, itself or through one of its variants
-- how: Query
-- severity: Minor
-- needs: registry, flows_done
-- Flows are written one at a time: this runs once step 8 has started (a data model or data flows
-- exist), since prompts 11 and 12 run once every flow is written.
WITH fpages AS (
  SELECT scope, source AS feature, target AS page FROM refs WHERE rel = 'feature_page'
  UNION SELECT scope, target, source FROM refs WHERE rel = 'page_feature'
  UNION SELECT r.scope, v.feature, r.target FROM refs r JOIN variants v ON v.scope = r.scope AND v.id = r.source
        WHERE r.rel = 'variant_page'
), across AS (
  SELECT feature,
    GROUP_CONCAT(DISTINCT CASE WHEN instr(page, '.') > 0 THEN substr(page, 1, instr(page, '.') - 1) ELSE page END) AS pages,
    COUNT(DISTINCT CASE WHEN instr(page, '.') > 0 THEN substr(page, 1, instr(page, '.') - 1) ELSE page END) AS n
  FROM fpages WHERE scope = 'canonical' GROUP BY feature
)
SELECT f.id AS feature, f.name, a.pages, 'on ' || a.n || ' pages, but in no flow' AS problem, f.path
FROM features f JOIN across a ON a.feature = f.id
WHERE f.scope = 'canonical' AND a.n > 1
  AND NOT EXISTS (SELECT 1 FROM refs r LEFT JOIN variants v ON v.scope = r.scope AND v.id = r.target
                  WHERE r.scope = 'canonical' AND r.rel = 'flow_feature' AND COALESCE(v.feature, r.target) = f.id)
ORDER BY f.id COLLATE idnum;

-- check: L6-04
-- title: Every rule a model checks is named after a business rule (`BR_007_2` for `BR-007-2`), and that rule exists in a feature spec or the cross-cutting page
-- how: Query
-- severity: Major
-- needs: models, specs
SELECT m.written AS model_rule, m.rule AS business_rule, 'no such rule in a feature spec or the cross-cutting page' AS problem,
  m.path, m.line
FROM model_rules m
WHERE NOT EXISTS (SELECT 1 FROM defs d WHERE d.scope = 'canonical' AND d.expected_kind = 'rule' AND d.number = idnum(m.rule))
ORDER BY 2 COLLATE idnum;

-- check: L7-02
-- title: App-wide NFRs are in the cross-cutting page with `NFR-X` IDs; feature-level ones exist only where they are specific
-- how: Query, then read
-- severity: Minor
-- needs: specs
SELECT s.id, 'an app-wide requirement outside the cross-cutting page' AS problem, s.path, s.line
FROM spec_lines s JOIN spec_files f ON f.path = s.path
WHERE s.id GLOB 'NFR-X-*' AND f.cross_cutting = 0
UNION ALL
SELECT s.id, 'a feature''s requirement in the cross-cutting page: app-wide, it is an NFR-X; else it goes in its feature''s spec', s.path, s.line
FROM spec_lines s JOIN spec_files f ON f.path = s.path
WHERE s.id GLOB 'NFR-[0-9]*' AND f.cross_cutting = 1
ORDER BY 1 COLLATE idnum;

-- check: L7-07
-- title: Every requirement of L7-05 starts with a measure the database knows and a number it can read (rpo ≤ 15 min, a duration for the RPO and the RTO); once the infrastructure exists, an app-wide RPO and an app-wide RTO exist
-- how: Query
-- severity: Major
-- needs: specs
-- The measures: charge, volume, disponibilite, rpo, rto, residence. An app-wide NFR that names the RPO or the RTO
-- without starting with it is one written before this format.
SELECT m.nfr AS item, m.measure || ' ' || m.op || ' ' || m.value AS written,
  CASE WHEN m.measure IN ('rpo', 'rto') THEN 'not a duration the database reads (15 min, 1 h, 30 s, 0)'
       ELSE 'no value after the measure' END AS problem, m.path, m.line
FROM nfr_measures m
WHERE (m.measure IN ('rpo', 'rto') AND m.seconds IS NULL) OR TRIM(COALESCE(m.value, '')) = ''
UNION ALL
SELECT d.id, d.name, 'names the RPO or the RTO but does not start with it: write rpo ≤ <duration> or rto ≤ <duration> first', d.path, d.line
FROM defs d
WHERE d.scope = 'canonical' AND d.expected_kind = 'nfr' AND d.id GLOB 'NFR-X-*'
  AND names_rpo_rto(d.name)
  AND NOT EXISTS (SELECT 1 FROM nfr_measures m WHERE m.nfr = d.id)
UNION ALL
SELECT 'NFR-X', NULL, 'no app-wide ' || UPPER(w.measure) || ': write one as rpo ≤ <duration> or rto ≤ <duration>, the infrastructure is sized from it',
  (SELECT MIN(path) FROM sources WHERE content = 'infrastructure'), NULL
FROM (SELECT 'rpo' AS measure UNION ALL SELECT 'rto') w
WHERE EXISTS (SELECT 1 FROM sources WHERE content = 'infrastructure')
  AND NOT EXISTS (SELECT 1 FROM nfr_measures m WHERE m.measure = w.measure AND m.nfr GLOB 'NFR-X-*')
ORDER BY 1, 5;

-- check: L8-01
-- title: Every table has an ID, a name, a type, a store (N-xx) and the entity it stores, or "aucune" with a reason
-- how: Query
-- severity: Major
-- needs: data_model
SELECT id,
  TRIM((CASE WHEN COALESCE(name, '') = '' THEN 'no nom ' ELSE '' END)
    || (CASE WHEN COALESCE(type, '') NOT IN ('table', 'collection') THEN 'type is not table or collection ' ELSE '' END)
    || (CASE WHEN COALESCE(store, '') NOT GLOB 'N-[0-9]*' THEN 'no stockage N-xx ' ELSE '' END)
    || (CASE WHEN COALESCE(entity, '') = '' THEN 'no entite ' ELSE '' END)
    || (CASE WHEN LOWER(COALESCE(entity, '')) LIKE 'aucune%' AND COALESCE(reason, '') = '' THEN 'aucune without raison' ELSE '' END)) AS problem,
  path
FROM data_tables
WHERE COALESCE(name, '') = '' OR COALESCE(type, '') NOT IN ('table', 'collection')
   OR COALESCE(store, '') NOT GLOB 'N-[0-9]*' OR COALESCE(entity, '') = ''
   OR (LOWER(COALESCE(entity, '')) LIKE 'aucune%' AND COALESCE(reason, '') = '')
ORDER BY 1;

-- check: L8-02
-- title: Every canonical entity is stored in at least one table, and every table cites the entity it stores
-- how: Query
-- severity: Blocking
-- needs: registry, data_model
SELECT e.id, 'no table stores it' AS problem, e.path
FROM entities e
WHERE e.scope = 'canonical'
  AND NOT EXISTS (SELECT 1 FROM refs r WHERE r.scope = 'canonical' AND r.rel = 'table_entity' AND r.target = e.id)
UNION ALL
SELECT t.id, 'stores ' || t.entity || ', which is not a canonical entity', t.path
FROM data_tables t
WHERE LOWER(COALESCE(t.entity, '')) NOT LIKE 'aucune%'
  AND NOT EXISTS (SELECT 1 FROM entities e WHERE e.scope = 'canonical' AND e.id = t.entity)
ORDER BY 1;

-- check: L8-03
-- title: Every entity field has a column or is explained as computed; every column has a field or is explained
-- how: Query
-- severity: Major
-- needs: registry, data_model
-- The docs do not say which column holds which field (a field is often a phrase, its column a code name), so the
-- query finds only what is certain: more fields than columns to hold them. A field and a column match when their
-- names do, case, spaces, dashes and underscores aside; the others are compared by count. A field that says it is
-- computed, or that the table's raison names, needs no column; a primary key holds no field, a foreign key may
-- (an "auteur" field in an author_id column); a column with its own raison is the server's, not a field's.
-- Which column has no field is B8-02's lead.
WITH f AS (
  SELECT ef.entity, ef.field, LOWER(REPLACE(REPLACE(REPLACE(TRIM(ef.field), '_', ''), '-', ''), ' ', '')) AS n
  FROM entity_fields ef WHERE ef.scope = 'canonical'
), c AS (
  SELECT t.id AS table_id, t.entity, t.reason, c.name,
    LOWER(REPLACE(REPLACE(REPLACE(TRIM(c.name), '_', ''), '-', ''), ' ', '')) AS n
  FROM data_tables t JOIN table_columns c ON c.table_id = t.id
  WHERE LOWER(COALESCE(c.key, '')) NOT IN ('primaire', 'primary') AND TRIM(COALESCE(c.reason, '')) = ''
), uf AS (
  SELECT f.entity, f.field FROM f
  WHERE EXISTS (SELECT 1 FROM data_tables t WHERE t.entity = f.entity)
    AND NOT EXISTS (SELECT 1 FROM c WHERE c.entity = f.entity AND c.n = f.n)
    AND NOT (LOWER(f.field) LIKE '%calcul%' OR LOWER(f.field) LIKE '%comput%' OR LOWER(f.field) LIKE '%deriv%' OR LOWER(f.field) LIKE '%dériv%')
    AND NOT EXISTS (SELECT 1 FROM data_tables t WHERE t.entity = f.entity AND LOWER(COALESCE(t.reason, '')) LIKE '%' || LOWER(TRIM(f.field)) || '%')
), uc AS (
  SELECT c.entity, COUNT(*) AS n FROM c WHERE NOT EXISTS (SELECT 1 FROM f WHERE f.entity = c.entity AND f.n = c.n) GROUP BY c.entity
)
SELECT uf.entity AS item, GROUP_CONCAT(uf.field, '; ') AS fields,
  COUNT(*) || ' fields match no column by name, and only ' || COALESCE(uc.n, 0)
    || ' other columns are left to hold them: at least ' || (COUNT(*) - COALESCE(uc.n, 0)) || ' have no column, and nothing says they are computed' AS problem
FROM uf LEFT JOIN uc ON uc.entity = uf.entity
GROUP BY uf.entity HAVING COUNT(*) > COALESCE(MAX(uc.n), 0)
ORDER BY 1;

-- check: L8-04
-- title: Every foreign key points to an existing TB-xx.column
-- how: Query
-- severity: Major
-- needs: data_model
SELECT c.table_id, c.name AS column_name, c.reference, 'no such table column' AS problem
FROM table_columns c
WHERE COALESCE(c.reference, '') != ''
  AND NOT EXISTS (SELECT 1 FROM table_columns t WHERE t.table_id || '.' || t.name = c.reference)
ORDER BY 1, 2;

-- check: L9-01
-- title: One actor node per role
-- how: Query
-- severity: Major
-- needs: registry, data_flows
SELECT o.id, 'role with no actor node' AS problem, o.path
FROM roles o
WHERE o.scope = 'canonical'
  AND NOT EXISTS (SELECT 1 FROM nodes n WHERE n.type = 'acteur' AND n.role = o.id)
UNION ALL
SELECT n.id, 'actor node whose role ' || COALESCE(n.role, '(none)') || ' is not in roles', n.path
FROM nodes n
WHERE n.type = 'acteur' AND NOT EXISTS (SELECT 1 FROM roles o WHERE o.scope = 'canonical' AND o.id = n.role)
UNION ALL
SELECT n.role, 'role with ' || COUNT(*) || ' actor nodes: ' || GROUP_CONCAT(n.id), MIN(n.path)
FROM nodes n WHERE n.type = 'acteur' GROUP BY n.role HAVING COUNT(*) > 1
ORDER BY 1;

-- check: L9-02
-- title: Every flow goes one way and cites the entities it carries and the features that trigger it, or the flow (FL) of a background job
-- how: Query
-- severity: Major
-- needs: data_flows
SELECT f.id, 'no de or no vers' AS problem, f.path
FROM data_flows f WHERE COALESCE(f.source, '') = '' OR COALESCE(f.target, '') = ''
UNION ALL
SELECT f.id, 'carries no entity (donnees)', f.path
FROM data_flows f
WHERE NOT EXISTS (SELECT 1 FROM refs r WHERE r.scope = 'canonical' AND r.rel = 'data_flow_entity' AND r.source = f.id)
UNION ALL
SELECT f.id, 'cites no feature and no flow FL', f.path
FROM data_flows f
WHERE NOT EXISTS (SELECT 1 FROM refs r WHERE r.scope = 'canonical' AND r.rel IN ('data_flow_feature', 'data_flow_flow') AND r.source = f.id)
ORDER BY 1;

-- check: L9-03
-- title: A flow that leaves an actor cites only features that actor's role may use
-- how: Query
-- severity: Blocking
-- needs: registry, data_flows
SELECT f.id AS flow, n.id AS actor, n.role, r.target AS feature, 'the role is not in the feature''s acces' AS problem
FROM data_flows f
JOIN nodes n ON n.id = f.source AND n.type = 'acteur'
JOIN refs r ON r.scope = 'canonical' AND r.rel = 'data_flow_feature' AND r.source = f.id
WHERE NOT EXISTS (SELECT 1 FROM refs a WHERE a.scope = 'canonical' AND a.rel IN ('feature_role', 'variant_role')
                  AND a.source = r.target AND a.target = n.role)
ORDER BY 1, 4;

-- check: L9-04
-- title: No actor talks to a store directly (the query cannot tell an app from the server: both are infra)
-- how: Query
-- severity: Major
-- needs: data_flows
SELECT f.id, a.id || ' (' || a.type || ') -> ' || b.id || ' (' || b.type || ')' AS problem, f.path
FROM data_flows f JOIN nodes a ON a.id = f.source JOIN nodes b ON b.id = f.target
WHERE (a.type = 'acteur' AND b.type IN ('stockage', 'acteur')) OR (a.type = 'stockage' AND b.type = 'acteur')
ORDER BY 1;

-- check: L9-05
-- title: Every feature that reads or writes data appears in a flow; every store is reached by a flow
-- how: Query
-- severity: Major
-- needs: registry, data_flows
SELECT f.id, 'reads or writes data (' || f.operations || ') but no flow cites it' AS problem, f.path
FROM features f
WHERE f.scope = 'canonical' AND (f.operations LIKE '%lecture%' OR f.operations LIKE '%criture%')
  AND NOT EXISTS (SELECT 1 FROM refs r WHERE r.scope = 'canonical' AND r.rel = 'data_flow_feature' AND r.target = f.id)
UNION ALL
SELECT n.id, 'store no flow reaches', n.path
FROM nodes n
WHERE n.type = 'stockage' AND NOT EXISTS (SELECT 1 FROM data_flows f WHERE n.id IN (f.source, f.target))
ORDER BY 1;

-- check: L10-01
-- title: Every page of every platform has a contract, and every contract's page exists in the canonical registry
-- how: Query
-- severity: Blocking
-- needs: registry, page_contract
-- A page state (P-01.a) has no contract of its own: its page's contract describes it.
SELECT p.id, 'no page contract' AS problem, p.path
FROM pages p
WHERE p.scope = 'canonical' AND instr(p.id, '.') = 0
  AND NOT EXISTS (SELECT 1 FROM page_contracts c WHERE c.page = p.id)
UNION ALL
SELECT c.page,
  CASE WHEN instr(c.page, '.') > 0 THEN 'contract of a page state, not of a page: its page''s contract describes it'
       ELSE 'contract of a page that is not in the canonical registry' END, c.path
FROM page_contracts c
WHERE instr(c.page, '.') > 0
   OR NOT EXISTS (SELECT 1 FROM pages p WHERE p.scope = 'canonical' AND p.id = c.page)
ORDER BY 1;

-- check: L10-03
-- title: Every component's feature is listed on its page in the registry, and every feature of the page has a component
-- how: Query
-- severity: Major
-- needs: registry, page_contract
-- A page's contract also describes its states (P-01.a): a feature a state lists counts as listed on its page.
WITH page_features AS (
  SELECT DISTINCT CASE WHEN instr(r.source, '.') > 0 THEN substr(r.source, 1, instr(r.source, '.') - 1) ELSE r.source END AS page,
         r.target AS feature
  FROM refs r WHERE r.scope = 'canonical' AND r.rel = 'page_feature')
SELECT c.id, c.page, c.feature, 'neither the page nor one of its states lists this feature in the registry' AS problem, c.path
FROM components c
WHERE NOT EXISTS (SELECT 1 FROM page_features f WHERE f.page = c.page AND f.feature = c.feature)
UNION ALL
SELECT NULL, f.page, f.feature, 'listed on the page or one of its states in the registry, but no component of its contract', pc.path
FROM page_features f JOIN page_contracts pc ON pc.page = f.page
WHERE NOT EXISTS (SELECT 1 FROM components c WHERE c.page = f.page AND c.feature = f.feature)
ORDER BY 2, 3;

-- check: L10-04
-- title: A feature on several platforms has its components on each platform's pages; a difference between them matches a variant
-- how: Query, then read
-- severity: Major
-- needs: registry, page_contract
-- cp: each component with its base feature (a variant counts for its feature) and its page's platform.
WITH cp AS (
  SELECT c.id, c.type, c.feature AS written, p.platform,
    CASE WHEN instr(c.feature, '.') > 0 THEN substr(c.feature, 1, instr(c.feature, '.') - 1) ELSE c.feature END AS feature
  FROM components c JOIN pages p ON p.scope = 'canonical' AND p.id = c.page
), fp AS (SELECT feature, platform FROM feature_platforms WHERE scope = 'canonical')
SELECT fp.feature AS item, fp.platform, 'the feature has components, none on a page of this platform' AS problem
FROM fp
WHERE (SELECT COUNT(*) FROM fp g WHERE g.feature = fp.feature) > 1
  AND EXISTS (SELECT 1 FROM cp WHERE cp.feature = fp.feature)
  AND NOT EXISTS (SELECT 1 FROM cp WHERE cp.feature = fp.feature AND cp.platform = fp.platform)
UNION ALL
SELECT cp.id, cp.platform, 'cites the variant ' || cp.written || ', which is for ' || GROUP_CONCAT(vp.platform) || ' only'
FROM cp JOIN variant_platforms vp ON vp.scope = 'canonical' AND vp.variant = cp.written
GROUP BY cp.id, cp.platform, cp.written HAVING SUM(vp.platform = cp.platform) = 0
UNION ALL
SELECT a.feature, a.platform, 'a ' || a.type || ' here, none on ' || b.platform || ', and no variant of the feature says why'
FROM (SELECT DISTINCT feature, platform, type FROM cp WHERE written = feature) a
JOIN (SELECT DISTINCT feature, platform FROM cp) b ON b.feature = a.feature AND b.platform != a.platform
WHERE NOT EXISTS (SELECT 1 FROM cp x WHERE x.feature = a.feature AND x.platform = b.platform AND x.type = a.type)
  AND NOT EXISTS (SELECT 1 FROM variants v JOIN variant_platforms vp ON vp.scope = v.scope AND vp.variant = v.id
                  WHERE v.scope = 'canonical' AND v.feature = a.feature AND vp.platform IN (a.platform, b.platform))
ORDER BY 1, 2;

-- check: L10-05
-- title: The same component on two platforms keeps the same accessible name, unless a variant says otherwise
-- how: Query, then read
-- severity: Minor
-- needs: registry, page_contract
-- A name a feature shows on one platform and not on another where the feature has components too.
WITH cp AS (
  SELECT c.id, c.accessible_name, c.feature AS written, p.platform,
    CASE WHEN instr(c.feature, '.') > 0 THEN substr(c.feature, 1, instr(c.feature, '.') - 1) ELSE c.feature END AS feature
  FROM components c JOIN pages p ON p.scope = 'canonical' AND p.id = c.page
)
SELECT a.feature AS item, a.accessible_name, a.platform,
  'no component of the feature on ' || b.platform || ' has this accessible name, and no variant says why' AS problem
FROM (SELECT DISTINCT feature, platform, accessible_name FROM cp WHERE written = feature AND COALESCE(accessible_name, '') != '') a
JOIN (SELECT DISTINCT feature, platform FROM cp) b ON b.feature = a.feature AND b.platform != a.platform
WHERE NOT EXISTS (SELECT 1 FROM cp x WHERE x.feature = a.feature AND x.platform = b.platform AND x.accessible_name = a.accessible_name)
  AND NOT EXISTS (SELECT 1 FROM variants v JOIN variant_platforms vp ON vp.scope = v.scope AND vp.variant = v.id
                  WHERE v.scope = 'canonical' AND v.feature = a.feature AND vp.platform IN (a.platform, b.platform))
ORDER BY 1, 2, 3;

-- check: L10-06
-- title: Every column read or written exists, and a flow cited by the component carries its entity
-- how: Query
-- severity: Major
-- needs: data_model, page_contract
SELECT cc.component, cc.column_ref, cc.mode, 'no such table column' AS problem
FROM component_columns cc
WHERE NOT EXISTS (SELECT 1 FROM table_columns t WHERE t.table_id || '.' || t.name = cc.column_ref)
UNION ALL
SELECT cc.component, cc.column_ref, cc.mode, 'none of the flows it cites carries ' || t.entity
FROM component_columns cc
JOIN data_tables t ON cc.column_ref LIKE t.id || '.%'
WHERE t.entity GLOB 'E-[0-9]*'
  AND NOT EXISTS (SELECT 1 FROM refs f JOIN refs e ON e.scope = 'canonical' AND e.rel = 'data_flow_entity' AND e.source = f.target AND e.target = t.entity
                  WHERE f.scope = 'canonical' AND f.rel = 'component_data_flow' AND f.source = cc.component)
ORDER BY 1, 2;

-- check: L10-07
-- title: Every role that can see a component may use its feature (acces): the roles its visible_si names, else every role that can open the page
-- how: Query
-- severity: Blocking
-- needs: registry, page_contract
-- A visible_si that names roles shows the component to those of the page's roles only.
WITH seen AS (
  SELECT c.id AS component, a.target AS role, 'the page is open to this role, the feature is not' AS problem
  FROM components c
  JOIN refs a ON a.scope = 'canonical' AND a.rel = 'contract_role' AND a.source = c.page
  WHERE NOT EXISTS (SELECT 1 FROM refs v WHERE v.scope = 'canonical' AND v.rel = 'component_visible_role' AND v.source = c.id)
  UNION
  SELECT c.id, v.target, 'its visible_si shows it to this role, the feature is not open to it'
  FROM components c
  JOIN refs v ON v.scope = 'canonical' AND v.rel = 'component_visible_role' AND v.source = c.id
  JOIN refs a ON a.scope = 'canonical' AND a.rel = 'contract_role' AND a.source = c.page AND a.target = v.target
)
SELECT c.id, c.page, c.feature, s.role, s.problem
FROM seen s
JOIN components c ON c.id = s.component
WHERE NOT EXISTS (
  SELECT 1 FROM refs r WHERE r.scope = 'canonical' AND r.target = s.role
    AND ((r.rel = 'variant_role' AND r.source = c.feature)
      OR (r.rel = 'feature_role' AND r.source = c.feature)
      OR (r.rel = 'feature_role' AND instr(c.feature, '.') > 0 AND r.source = substr(c.feature, 1, instr(c.feature, '.') - 1)
          AND NOT EXISTS (SELECT 1 FROM variants v WHERE v.scope = 'canonical' AND v.id = c.feature AND v.own_access = 1))))
ORDER BY 1, 4;

-- check: L10-08
-- title: Every condition tests a role, a state of an `SM-E-xx`, a flag or a column that exists
-- how: Query
-- severity: Major
-- needs: page_contract
-- A state model exists when a doc is named after it (SM-E-03.tla) or a doc other than a page contract cites it.
SELECT r.source AS component, r.target AS tested, 'the condition tests ' || r.target || ', which does not exist' AS problem
FROM refs r
WHERE r.scope = 'canonical' AND r.rel = 'component_condition'
  AND CASE WHEN r.target GLOB 'SM-E-*' THEN
        NOT EXISTS (SELECT 1 FROM docs d WHERE d.path LIKE '%' || r.target || '%')
        AND NOT EXISTS (SELECT 1 FROM mentions m WHERE m.id = r.target AND m.path NOT IN (SELECT path FROM page_contracts))
      ELSE NOT EXISTS (SELECT 1 FROM defs d WHERE d.scope = 'canonical' AND d.id = r.target) END
UNION ALL
SELECT k.component, k.column_ref, 'the condition tests a column that is not in the data model'
FROM condition_columns k
WHERE NOT EXISTS (SELECT 1 FROM table_columns t WHERE t.table_id || '.' || t.name = k.column_ref)
ORDER BY 1, 2;

-- check: L10-09
-- title: Every entry parameter of a page is provided by another page or a flow
-- how: Query, then read
-- severity: Major
-- needs: page_contract, flows
-- Each row is a parameter of a page no flow reaches: read which page or flow provides it.
SELECT e.page, e.value AS parameter, 'no flow reaches this page: nothing shows where the parameter comes from' AS problem, e.path
FROM page_entries e
WHERE e.kind = 'parameter'
  AND NOT EXISTS (SELECT 1 FROM refs r WHERE r.scope = 'canonical' AND r.rel = 'flow_page' AND (r.target = e.page OR r.target LIKE e.page || '.%'))
ORDER BY 1, 2;

-- check: L10-10
-- title: Accessible names are unique on each page
-- how: Query, then read
-- severity: Major
-- needs: page_contract
SELECT page, accessible_name, GROUP_CONCAT(id) AS components, 'same accessible name' AS problem
FROM components WHERE COALESCE(accessible_name, '') != ''
GROUP BY page, accessible_name HAVING COUNT(*) > 1
ORDER BY 1, 2;

-- check: L10-12
-- title: No MANQUANT is left
-- how: Query
-- severity: Blocking
-- needs: page_contract
-- The infrastructure file's MANQUANT are INF-02's.
SELECT path, line, text FROM missing WHERE path IN (SELECT path FROM page_contracts) ORDER BY 1, 2;

-- check: L10-13
-- title: Every component names the primitive that draws it (primitive: UI-xx), which exists in the design system and is on the platform of the component's page
-- how: Query
-- severity: Major
-- needs: page_contract, design_system
-- A primitive written MANQUANT is L10-12's.
SELECT c.id AS component, c.page, 'names no primitive (primitive: UI-xx)' AS problem, c.path
FROM components c
WHERE COALESCE(c.primitive, '') = ''
UNION ALL
SELECT c.id, c.page, 'names ' || c.primitive || ', which is not a primitive of the design system', c.path
FROM components c
WHERE COALESCE(c.primitive, '') != '' AND c.primitive NOT LIKE '%MANQUANT%'
  AND NOT EXISTS (SELECT 1 FROM primitives p WHERE idnum(p.id) = idnum(c.primitive))
UNION ALL
SELECT c.id, c.page, p.id || ' is not on ' || pg.platform || ', the platform of the page', c.path
FROM components c
JOIN pages pg ON pg.scope = 'canonical' AND pg.id = c.page
JOIN primitives p ON idnum(p.id) = idnum(c.primitive)
WHERE COALESCE(pg.platform, '') != ''
  AND EXISTS (SELECT 1 FROM primitive_platforms x WHERE x.primitive = p.id)
  AND NOT EXISTS (SELECT 1 FROM primitive_platforms x WHERE x.primitive = p.id AND x.platform = pg.platform)
ORDER BY 1;

-- check: INF-01
-- title: The server and every store of the data-flow file have a sizing entry, and every entry's node exists and is the server or a store
-- how: Query
-- severity: Major
-- needs: infrastructure, data_flows
-- The data-flow file cannot tell the server from an app (both are infra): one infra node with a sizing entry is the server.
SELECT n.id AS node, n.name, 'store with no sizing entry in dimensionnement' AS problem, n.path
FROM nodes n
WHERE n.type = 'stockage' AND NOT EXISTS (SELECT 1 FROM infra_sizing s WHERE s.node = n.id)
UNION ALL
SELECT 'server', NULL, 'no infra node (the server) has a sizing entry in dimensionnement',
  (SELECT MIN(path) FROM sources WHERE content = 'infrastructure')
WHERE NOT EXISTS (SELECT 1 FROM infra_sizing s JOIN nodes n ON n.id = s.node WHERE n.type = 'infra')
UNION ALL
SELECT s.node, NULL, 'the sizing entry names a node that is not in the data-flow file', s.path
FROM infra_sizing s
WHERE NOT EXISTS (SELECT 1 FROM nodes n WHERE n.id = s.node)
UNION ALL
SELECT s.node, n.name, 'the sizing entry names a node of type ' || COALESCE(n.type, '?') || ', not the server or a store', s.path
FROM infra_sizing s JOIN nodes n ON n.id = s.node
WHERE COALESCE(n.type, '') NOT IN ('infra', 'stockage')
ORDER BY 1;

-- check: INF-02
-- title: Every sizing entry and every resource (IR-NN) cites in raison the NFR or the decision its numbers come from, and each one exists; no MANQUANT is left in the infrastructure file
-- how: Query
-- severity: Major
-- needs: infrastructure
SELECT s.node AS item, 'the sizing entry cites no NFR and no decision in raison' AS problem, s.path, NULL AS line
FROM infra_sizing s
WHERE NOT EXISTS (SELECT 1 FROM refs r WHERE r.scope = 'canonical' AND r.rel = 'sizing_cites' AND r.source = s.node)
UNION ALL
SELECT x.id, 'the resource cites no NFR and no decision in raison', x.path, NULL
FROM infra_resources x
WHERE NOT EXISTS (SELECT 1 FROM refs r WHERE r.scope = 'canonical' AND r.rel = 'resource_cites' AND r.source = x.id)
UNION ALL
SELECT r.source, 'cites ' || r.target || ', which does not exist', r.path, NULL
FROM refs r
WHERE r.scope = 'canonical' AND r.rel IN ('sizing_cites', 'resource_cites')
  AND NOT EXISTS (SELECT 1 FROM defs d WHERE d.scope = 'canonical' AND idnum(d.id) = idnum(r.target))
UNION ALL
SELECT 'MANQUANT', m.text, m.path, m.line
FROM missing m
WHERE m.path IN (SELECT path FROM sources WHERE content = 'infrastructure')
ORDER BY 1, 4;

-- check: INF-03
-- title: Every store states its primary, its replicas, its failover with the time it takes (bascule_en) and its backups (frequency, retention)
-- how: Query
-- severity: Blocking
-- needs: infrastructure, data_flows
-- Whether the numbers meet the RPO and the RTO is INF-10's.
SELECT s.node AS store, n.name, 'states no ' || TRIM(
    CASE WHEN COALESCE(s.primaries, '') = '' THEN 'primaires ' ELSE '' END ||
    CASE WHEN COALESCE(s.replicas, '') = '' THEN 'replicas ' ELSE '' END ||
    CASE WHEN COALESCE(s.failover, '') = '' THEN 'bascule ' ELSE '' END ||
    CASE WHEN COALESCE(s.failover_time, '') = '' THEN 'bascule_en ' ELSE '' END ||
    CASE WHEN COALESCE(s.backup_frequency, '') = '' THEN 'sauvegarde.frequence ' ELSE '' END ||
    CASE WHEN COALESCE(s.backup_retention, '') = '' THEN 'sauvegarde.retention' ELSE '' END) AS problem, s.path
FROM infra_sizing s JOIN nodes n ON n.id = s.node AND n.type = 'stockage'
WHERE COALESCE(s.primaries, '') = '' OR COALESCE(s.replicas, '') = '' OR COALESCE(s.failover, '') = ''
   OR COALESCE(s.failover_time, '') = '' OR COALESCE(s.backup_frequency, '') = '' OR COALESCE(s.backup_retention, '') = ''
ORDER BY 1;

-- check: INF-04
-- title: Every queue states its order, its delivery guarantee, its retries and where a message goes after the last retry, and a worker pool reads it, except a queue that only holds the messages another queue gave up on; every worker pool reads a queue; every load balancer stands in front of a node
-- how: Query
-- severity: Major
-- needs: infrastructure
WITH dead AS (SELECT DISTINCT target AS id FROM refs WHERE scope = 'canonical' AND rel = 'resource_dead_letter'),
queues AS (SELECT * FROM infra_resources WHERE type = 'file' AND id NOT IN (SELECT id FROM dead))
SELECT q.id AS resource, 'the queue states no ' || TRIM(
    CASE WHEN COALESCE(q.ordering, '') = '' THEN 'ordre ' ELSE '' END ||
    CASE WHEN q.ordering = 'fifo_par_cle' AND COALESCE(q.order_key, '') = '' THEN 'cle ' ELSE '' END ||
    CASE WHEN COALESCE(q.delivery, '') = '' THEN 'livraison ' ELSE '' END ||
    CASE WHEN COALESCE(q.retries, '') = '' THEN 'tentatives ' ELSE '' END ||
    CASE WHEN COALESCE(q.dead_letter, '') = '' THEN 'echecs' ELSE '' END) AS problem, q.path
FROM queues q
WHERE COALESCE(q.ordering, '') = '' OR (q.ordering = 'fifo_par_cle' AND COALESCE(q.order_key, '') = '')
   OR COALESCE(q.delivery, '') = '' OR COALESCE(q.retries, '') = '' OR COALESCE(q.dead_letter, '') = ''
UNION ALL
SELECT x.id, 'its echecs, ' || x.dead_letter || ', is not a queue (type: file) of the infrastructure file', x.path
FROM infra_resources x
WHERE COALESCE(x.dead_letter, '') != ''
  AND NOT EXISTS (SELECT 1 FROM infra_resources q WHERE q.id = x.dead_letter AND q.type = 'file')
UNION ALL
SELECT q.id, 'no worker pool reads this queue (lit)', q.path
FROM queues q
WHERE NOT EXISTS (SELECT 1 FROM refs r JOIN infra_resources w ON w.id = r.source AND w.type = 'workers'
                  WHERE r.scope = 'canonical' AND r.rel = 'resource_reads' AND r.target = q.id)
UNION ALL
SELECT w.id, 'the worker pool reads no queue (lit)', w.path
FROM infra_resources w
WHERE w.type = 'workers'
  AND NOT EXISTS (SELECT 1 FROM refs r JOIN infra_resources q ON q.id = r.target AND q.type = 'file'
                  WHERE r.scope = 'canonical' AND r.rel = 'resource_reads' AND r.source = w.id)
UNION ALL
SELECT b.id, 'no sizing entry stands behind this load balancer (derriere)', b.path
FROM infra_resources b
WHERE b.type = 'reparteur'
  AND NOT EXISTS (SELECT 1 FROM refs r WHERE r.scope = 'canonical' AND r.rel = 'sizing_behind' AND r.target = b.id)
ORDER BY 1;

-- check: INF-05
-- title: Every background flow (FL) that a data flow cites goes through a queue, or a decision says why it does not
-- how: Query, then read
-- severity: Major
-- needs: infrastructure, data_flows
-- A flow a decision cites is left out: read that the decision says why no queue carries it.
SELECT r.target AS flow, GROUP_CONCAT(DISTINCT r.source) AS cited_by, 'no queue carries it (flows of a resource of type file)' AS problem
FROM refs r
WHERE r.scope = 'canonical' AND r.rel = 'data_flow_flow'
  AND NOT EXISTS (SELECT 1 FROM refs q JOIN infra_resources x ON x.id = q.source AND x.type = 'file'
                  WHERE q.scope = 'canonical' AND q.rel = 'resource_flow' AND idnum(q.target) = idnum(r.target))
  AND NOT EXISTS (SELECT 1 FROM refs d WHERE d.scope = 'canonical' AND d.rel = 'decision_cites' AND idnum(d.target) = idnum(r.target))
GROUP BY r.target
ORDER BY r.target COLLATE idnum;

-- check: L11-01
-- title: Every spec belongs to a canonical feature and cites its `F`, `FL`, `E` and `D` IDs
-- how: Query
-- severity: Major
-- needs: registry, specs
-- Its IDs: the feature itself, the entities the feature lists, and the flows and decisions that cite the feature or a variant of it.
WITH spec AS (
  SELECT s.path, f.id AS feature FROM spec_files s
  JOIN features f ON f.scope = 'canonical' AND idnum(f.id) = idnum(s.feature)
  WHERE s.cross_cutting = 0
), owed AS (
  SELECT path, feature, feature AS id FROM spec
  UNION SELECT s.path, s.feature, r.target FROM spec s
    JOIN refs r ON r.scope = 'canonical' AND r.rel = 'feature_entity' AND r.source = s.feature
  UNION SELECT s.path, s.feature, r.source FROM spec s
    JOIN refs r ON r.scope = 'canonical' AND r.rel IN ('flow_feature', 'decision_cites')
     AND (r.target = s.feature OR r.target LIKE s.feature || '.%')
)
SELECT s.path, s.feature AS id, 'the file is not named after a canonical feature (F-012-apply-coupon.md)' AS problem
FROM spec_files s
WHERE s.cross_cutting = 0 AND NOT EXISTS (SELECT 1 FROM spec WHERE spec.path = s.path)
UNION ALL
SELECT o.path, o.id, 'the spec of ' || o.feature || ' does not cite it'
FROM owed o
WHERE NOT EXISTS (SELECT 1 FROM mentions m WHERE m.path = o.path AND m.id = o.id)
ORDER BY 1, 2 COLLATE idnum;

-- check: L11-02
-- title: Every rule (`BR`), criterion (`AC`) and requirement (`NFR`) has an ID in its format, unique
-- how: Query
-- severity: Major
-- needs: specs
-- The feature in an ID (BR-012-3) is the feature of the spec it starts a line in; X is for the cross-cutting page.
WITH sl AS (
  SELECT s.id, s.path, s.line, f.feature, f.cross_cutting,
    substr(substr(s.id, instr(s.id, '-') + 1), 1, instr(substr(s.id, instr(s.id, '-') + 1), '-') - 1) AS owner
  FROM spec_lines s JOIN spec_files f ON f.path = s.path
)
SELECT b.written AS id, 'not in its kind''s format (BR-012-3, AC-X-2, NFR-012-1)' AS problem, b.path, b.line
FROM spec_bad_ids b
UNION ALL
SELECT MIN(id), 'starts a line in ' || COUNT(DISTINCT path) || ' specs: one ID, one spec', GROUP_CONCAT(DISTINCT path), MIN(line)
FROM sl GROUP BY idnum(id) HAVING COUNT(DISTINCT path) > 1
UNION ALL
SELECT id, 'an ID of F-' || owner || ' in the spec of ' || feature, path, line
FROM sl WHERE cross_cutting = 0 AND feature IS NOT NULL AND owner != 'X' AND idnum('F-' || owner) != idnum(feature)
UNION ALL
SELECT id, 'an app-wide ID in a feature spec: it belongs in the cross-cutting page', path, line
FROM sl WHERE cross_cutting = 0 AND owner = 'X' AND id NOT GLOB 'NFR-*'
ORDER BY 1 COLLATE idnum;

-- check: L11-04
-- title: Every criterion a user can see has a proof block (Reach, Do, Expect, Proof); a criterion with nothing on screen says so
-- how: Query, then read
-- severity: Major
-- needs: specs
-- Each row is a criterion to read: one with nothing on screen says so on its line or under it ("nothing on screen").
SELECT d.id AS criterion, 'no proof block under it, and it does not say it has nothing on screen' AS problem, d.path, d.line
FROM defs d
LEFT JOIN proof_blocks b ON b.path = d.path AND b.line = d.line
WHERE d.scope = 'canonical' AND d.expected_kind = 'criterion'
  AND COALESCE(b.no_screen, 0) = 0 AND COALESCE(b.reach, b.act, b.expect, b.proof) IS NULL
UNION ALL
SELECT b.criterion, 'its proof block has no '
  || TRIM((CASE WHEN b.reach IS NULL THEN 'Reach ' ELSE '' END) || (CASE WHEN b.act IS NULL THEN 'Do ' ELSE '' END)
  || (CASE WHEN b.expect IS NULL THEN 'Expect ' ELSE '' END) || (CASE WHEN b.proof IS NULL THEN 'Proof' ELSE '' END)),
  b.path, b.line
FROM proof_blocks b
WHERE b.no_screen = 0 AND COALESCE(b.reach, b.act, b.expect, b.proof) IS NOT NULL
  AND (b.reach IS NULL OR b.act IS NULL OR b.expect IS NULL OR b.proof IS NULL)
ORDER BY 1 COLLATE idnum;

-- check: L11-05
-- title: Proof blocks use only accessible names from the page contracts, follow an existing flow, and list one screenshot per platform the feature is on, named `<criterion>.<platform>.png`
-- how: Query, then read
-- severity: Major
-- needs: specs, page_contract
-- A name in Do is a quoted text, unless it is what is typed (type "OLD10" in "Coupon code"). Mobile is ios and android.
WITH plat AS (
  SELECT feature, CASE platform WHEN 'mobile' THEN 'ios' ELSE platform END AS platform FROM feature_platforms WHERE scope = 'canonical'
  UNION SELECT feature, 'android' FROM feature_platforms WHERE scope = 'canonical' AND platform = 'mobile'
), blocks AS (
  SELECT b.*, s.feature FROM proof_blocks b LEFT JOIN spec_files s ON s.path = b.path
  WHERE b.no_screen = 0 AND COALESCE(b.reach, b.act, b.expect, b.proof) IS NOT NULL
)
SELECT b.criterion, b.reach AS detail, 'Reach follows no flow (FL)' AS problem, b.path, b.line
FROM blocks b WHERE b.reach IS NOT NULL AND b.reach NOT GLOB '*FL-[0-9][0-9]*'
UNION ALL
SELECT i.criterion, i.value, 'Do names something that is no accessible name of a page contract', i.path, i.line
FROM proof_items i
WHERE i.kind = 'name' AND NOT EXISTS (SELECT 1 FROM components c WHERE LOWER(c.accessible_name) = LOWER(i.value))
UNION ALL
SELECT b.criterion, b.criterion || '.' || p.platform || '.png', 'Proof lists no screenshot for this platform of ' || b.feature, b.path, b.line
FROM blocks b JOIN plat p ON idnum(p.feature) = idnum(b.feature)
WHERE NOT EXISTS (SELECT 1 FROM proof_items i WHERE i.path = b.path AND i.line = b.line AND i.kind = 'screenshot'
                  AND i.platform = p.platform AND idnum(i.value) = idnum(b.criterion))
UNION ALL
SELECT i.criterion, i.value || '.' || i.platform || '.png', 'a screenshot named after another criterion', i.path, i.line
FROM proof_items i WHERE i.kind = 'screenshot' AND idnum(i.value) != idnum(i.criterion)
ORDER BY 1 COLLATE idnum, 2;

-- check: L12-01
-- title: Every backlog task has a `T` ID, its feature, and a `Serves` column that cites existing rules, criteria or decisions
-- how: Query
-- severity: Major
-- needs: backlog
-- A dash in the feature column says the task serves no feature on purpose (the walking skeleton). A rule,
-- criterion or requirement is checked once its spec exists: its feature's, or the cross-cutting page for X.
WITH served AS (
  SELECT r.source AS task, r.target AS id, t.path, t.line FROM refs r JOIN tasks t ON t.id = r.source
  WHERE r.scope = 'canonical' AND r.rel = 'task_serves'
    AND (r.target GLOB 'D-[0-9]*' OR EXISTS (
      SELECT 1 FROM spec_files s
      WHERE CASE WHEN r.target GLOB '*-X-*' THEN s.cross_cutting = 1
                 ELSE idnum(s.feature) = idnum('F-' || substr(substr(r.target, instr(r.target, '-') + 1), 1,
                        instr(substr(r.target, instr(r.target, '-') + 1), '-') - 1)) END))
)
SELECT COALESCE(NULLIF(t.id, ''), '(none)') AS task, 'its ID is not T-NNN' AS problem, t.path, t.line
FROM tasks t WHERE COALESCE(t.id, '') NOT GLOB 'T-[0-9][0-9][0-9]*' OR substr(t.id, 3) GLOB '*[^0-9]*'
UNION ALL
SELECT t.id, 'its feature column cites no feature (F-NNN)', t.path, t.line
FROM tasks t
WHERE COALESCE(t.feature, '') NOT GLOB '*F-[0-9][0-9][0-9]*'
  AND NOT (COALESCE(t.feature, '') != '' AND TRIM(t.feature, ' -–—') = '')
UNION ALL
SELECT t.id, 'Serves cites no rule, criterion or decision', t.path, t.line
FROM tasks t
WHERE COALESCE(t.serves, '') NOT GLOB '*BR-*' AND COALESCE(t.serves, '') NOT GLOB '*AC-*'
  AND COALESCE(t.serves, '') NOT GLOB '*NFR-*' AND COALESCE(t.serves, '') NOT GLOB '*D-[0-9]*'
UNION ALL
SELECT s.task, 'Serves cites ' || s.id || ', which does not exist', s.path, s.line
FROM served s
WHERE NOT EXISTS (SELECT 1 FROM defs d WHERE d.scope = 'canonical' AND d.number = idnum(s.id))
ORDER BY 1 COLLATE idnum, 2;

-- check: L12-03
-- title: Every open question sits in one place (the feature's `questions_ouvertes` or the register), and a settled one links to its decision
-- how: Query, then read
-- severity: Major
-- needs: registry
WITH feat AS (
  SELECT id, path, data FROM defs WHERE scope = 'canonical' AND expected_kind IN ('feature', 'variant') AND json_valid(data)
), open_q AS (
  SELECT f.id AS feature, q.value AS question, f.path FROM feat f, json_each(f.data, '$.questions_ouvertes') q
)
SELECT n.id AS item, 'reads as settled but cites no decision (D-xx)' AS problem, n.path, n.line
FROM notes n
WHERE n.kind = 'question'
  AND (LOWER(n.text) LIKE '%settled%' OR LOWER(n.text) LIKE '%resolved%' OR LOWER(n.text) LIKE '%closed%'
    OR LOWER(n.text) LIKE '%tranch%' OR LOWER(n.text) LIKE '%résolu%' OR LOWER(n.text) LIKE '%réglé%')
  AND NOT EXISTS (SELECT 1 FROM refs r WHERE r.scope = 'canonical' AND r.rel = 'note_cites' AND r.source = n.id AND r.target GLOB 'D-[0-9]*')
UNION ALL
SELECT m.id, 'cited, but the questions register does not hold it', m.path, MIN(m.line)
FROM mentions m
WHERE m.kind = 'question' AND m.scope = 'canonical'
  AND NOT EXISTS (SELECT 1 FROM notes n WHERE n.kind = 'question' AND n.id = m.id)
GROUP BY m.id, m.path
UNION ALL
SELECT o.feature, 'an open question of the feature reads as settled: '
  || CASE WHEN o.question GLOB '*D-[0-9][0-9]*' THEN 'its decision settles it, so it leaves questions_ouvertes'
          ELSE 'it cites no decision (D-xx)' END, o.path, NULL
FROM open_q o
WHERE LOWER(o.question) LIKE '%settled%' OR LOWER(o.question) LIKE '%resolved%' OR LOWER(o.question) LIKE '%tranch%'
   OR LOWER(o.question) LIKE '%résolu%' OR LOWER(o.question) LIKE '%réglé%'
UNION ALL
SELECT o.feature, 'an open question of the feature is in the register too: one place only', o.path, NULL
FROM open_q o WHERE o.question GLOB '*Q-[0-9][0-9]*'
ORDER BY 1 COLLATE idnum, 2;

-- check: L12-08
-- title: Every migration (MIG-NN) cites an existing decision and states what production runs now and its target; every step names a backlog task that exists and whose Serves cites the migration, the state production runs once it is done, what it changes in the docs, its proof, and its way back or sans_retour: true
-- how: Query
-- severity: Major
-- needs: migrations
WITH bare AS (
  SELECT s.*,
    TRIM(CASE WHEN TRIM(COALESCE(s.task, '')) = '' THEN 'tache ' ELSE '' END ||
         CASE WHEN TRIM(COALESCE(s.state, '')) = '' THEN 'etat ' ELSE '' END ||
         CASE WHEN NOT EXISTS (SELECT 1 FROM migration_items i WHERE i.migration = s.migration AND i.n = s.n)
              THEN 'docs ' ELSE '' END ||
         CASE WHEN TRIM(COALESCE(s.proof, '')) = '' THEN 'preuve ' ELSE '' END ||
         CASE WHEN TRIM(COALESCE(s.back, '')) = '' AND s.no_return = 0 THEN 'retour (or sans_retour: true)' ELSE '' END) AS lacks
  FROM migration_steps s
)
SELECT m.id AS migration, NULL AS step, 'cites no decision (D-NN) that exists' AS problem, m.path
FROM migrations m
WHERE NOT EXISTS (SELECT 1 FROM refs r JOIN defs d ON d.scope = 'canonical' AND d.expected_kind = 'decision'
                  AND d.number = idnum(r.target)
                  WHERE r.rel = 'migration_decision' AND r.source = m.id)
UNION ALL
SELECT m.id, NULL, 'states no ' || TRIM(CASE WHEN TRIM(COALESCE(m.start, '')) = '' THEN 'depart ' ELSE '' END ||
                                        CASE WHEN TRIM(COALESCE(m.target, '')) = '' THEN 'cible' ELSE '' END), m.path
FROM migrations m
WHERE TRIM(COALESCE(m.start, '')) = '' OR TRIM(COALESCE(m.target, '')) = ''
UNION ALL
SELECT m.id, NULL, 'has no step (etapes)', m.path
FROM migrations m
WHERE NOT EXISTS (SELECT 1 FROM migration_steps s WHERE s.migration = m.id)
UNION ALL
SELECT b.migration, b.n, 'states no ' || b.lacks, b.path
FROM bare b
WHERE b.lacks != ''
UNION ALL
SELECT s.migration, s.n, 'its task ' || s.task || ' is not in the backlog', s.path
FROM migration_steps s
WHERE TRIM(COALESCE(s.task, '')) != '' AND NOT EXISTS (SELECT 1 FROM tasks t WHERE idnum(t.id) = idnum(s.task))
UNION ALL
SELECT s.migration, s.n, 'its task ' || t.id || ' does not cite ' || s.migration || ' in Serves', s.path
FROM migration_steps s JOIN tasks t ON idnum(t.id) = idnum(s.task)
WHERE NOT EXISTS (SELECT 1 FROM refs r WHERE r.rel = 'task_serves' AND r.source = t.id AND idnum(r.target) = idnum(s.migration))
ORDER BY 1, 2, 3;

-- check: L12-09
-- title: A migration's steps go in order: a step's task is Done only once every earlier step's task is, at most one of them is In progress, and at most one step has no way back
-- how: Query
-- severity: Major
-- needs: migrations, backlog
-- A step's status is its task's, in the backlog: To do, In progress, Blocked: …, Done.
WITH st AS (
  SELECT s.migration, s.n, s.task, s.no_return, s.path, LOWER(TRIM(COALESCE(t.status, ''))) AS status
  FROM migration_steps s LEFT JOIN tasks t ON idnum(t.id) = idnum(s.task)
)
SELECT a.migration, a.n AS step, 'its task ' || a.task || ' is Done, but the task of an earlier step is not' AS problem, a.path
FROM st a
WHERE a.status = 'done'
  AND EXISTS (SELECT 1 FROM st b WHERE b.migration = a.migration AND b.n < a.n AND b.status != 'done')
UNION ALL
SELECT migration, NULL, COUNT(*) || ' steps are In progress at once: one at a time', MIN(path)
FROM st WHERE status LIKE 'in progress%'
GROUP BY migration HAVING COUNT(*) > 1
UNION ALL
SELECT migration, NULL, COUNT(*) || ' steps have no way back: a migration has one point of no return', MIN(path)
FROM st WHERE no_return = 1
GROUP BY migration HAVING COUNT(*) > 1
ORDER BY 1, 2, 3;

-- check: BDS-01
-- title: Every token is used by a primitive, or its raison says what uses it
-- how: Query
-- severity: Minor
-- needs: design_system
SELECT t.id AS token, t.name, 'no primitive uses this token, and its raison does not say what uses it' AS problem, t.path
FROM tokens t
WHERE TRIM(COALESCE(t.reason, '')) = ''
  AND NOT EXISTS (SELECT 1 FROM refs r WHERE r.scope = 'canonical' AND r.rel = 'primitive_token' AND idnum(r.target) = idnum(t.id))
ORDER BY t.id COLLATE idnum;

-- check: BDS-02
-- title: Every primitive is used by a component of a page contract
-- how: Query
-- severity: Minor
-- needs: design_system, page_contract
SELECT p.id AS primitive, p.name, 'no component of a page contract names this primitive' AS problem, p.path
FROM primitives p
WHERE NOT EXISTS (SELECT 1 FROM components c WHERE idnum(c.primitive) = idnum(p.id))
ORDER BY p.id COLLATE idnum;

-- check: B4-01
-- title: Every canonical item has an alias in at least one per-platform registry, or a decision created it after the merge
-- how: Query, then read
-- severity: Blocking
-- needs: registry, multi_platform
-- A decision with no alias was taken after the merge: one that cites the item explains it.
SELECT d.kind, d.id, 'no alias, and no decision taken after the merge cites it' AS problem, d.path
FROM defs d
WHERE d.scope = 'canonical' AND d.expected_kind IN ('role', 'page', 'feature', 'variant', 'entity')
  AND NOT EXISTS (SELECT 1 FROM aliases a WHERE a.id = d.id)
  AND NOT EXISTS (SELECT 1 FROM refs r JOIN decisions x ON x.scope = 'canonical' AND x.id = r.source
                  WHERE r.scope = 'canonical' AND r.rel = 'decision_cites' AND r.target = d.id
                    AND NOT EXISTS (SELECT 1 FROM aliases a WHERE a.id = x.id))
ORDER BY 1, 2;

-- check: B4-02
-- title: Every platform a feature lists is backed by a page of that platform in its per-platform registry
-- how: Query
-- severity: Major
-- needs: registry, multi_platform
-- old: each canonical feature's alias, in the archived registry of its platform. As in B4-01, a decision taken
-- after the merge (one with no alias) that cites the feature explains a platform it gained since.
WITH fp AS (
  SELECT feature, platform FROM feature_platforms f
  WHERE scope = 'canonical' AND platform IN (SELECT scope FROM docs WHERE scope != 'canonical')
    AND NOT EXISTS (SELECT 1 FROM refs r JOIN decisions x ON x.scope = 'canonical' AND x.id = r.source
                    WHERE r.scope = 'canonical' AND r.rel = 'decision_cites' AND r.target = f.feature
                      AND NOT EXISTS (SELECT 1 FROM aliases a WHERE a.id = x.id))
), old AS (
  SELECT a.id AS feature, d.scope AS platform, d.id AS old_id
  FROM aliases a JOIN defs d ON d.id = a.alias AND d.scope != 'canonical' AND d.expected_kind = 'feature'
   AND (a.platform IS NULL OR a.platform = d.scope)
  WHERE a.kind = 'feature'
)
SELECT fp.feature, fp.platform, 'no feature of the ' || fp.platform || ' registry is its alias' AS problem
FROM fp
WHERE NOT EXISTS (SELECT 1 FROM old o WHERE o.feature = fp.feature AND o.platform = fp.platform)
UNION ALL
SELECT fp.feature, fp.platform, 'its alias ' || o.old_id || ' is on no page of the ' || fp.platform || ' registry'
FROM fp JOIN old o ON o.feature = fp.feature AND o.platform = fp.platform
WHERE NOT EXISTS (SELECT 1 FROM refs r WHERE r.scope = o.platform
                  AND ((r.rel = 'feature_page' AND r.source = o.old_id) OR (r.rel = 'page_feature' AND r.target = o.old_id)))
ORDER BY 1, 2;

-- check: B8-01
-- title: Every table stores an entity, or is a link or technical table that a decision explains
-- how: Query
-- severity: Major
-- needs: data_model
-- A decision explains a table when its raison cites the decision, or the decision cites the table.
SELECT t.id, 'stores no entity, and no decision (D-xx) explains it' AS problem, t.path
FROM data_tables t
WHERE COALESCE(t.entity, '') NOT GLOB 'E-[0-9]*'
  AND COALESCE(t.reason, '') NOT GLOB '*D-[0-9][0-9]*'
  AND NOT EXISTS (SELECT 1 FROM refs r WHERE r.scope = 'canonical' AND r.rel = 'decision_cites' AND r.target = t.id)
ORDER BY 1 COLLATE idnum;

-- check: B8-02
-- title: Every column matches an entity field, a foreign key or a decision; no column is kept "for later"
-- how: Query, then read
-- severity: Major
-- needs: registry, data_model
-- One lead per table: its columns that no field matches by name (a field is often a phrase, its column a code
-- name) and that have no raison of their own, unless a decision explains the table (its raison cites one, or
-- one cites the table). Then any table whose raison keeps something for later.
WITH f AS (
  SELECT entity, LOWER(REPLACE(REPLACE(REPLACE(TRIM(field), '_', ''), '-', ''), ' ', '')) AS n
  FROM entity_fields WHERE scope = 'canonical'
)
SELECT c.table_id, GROUP_CONCAT(c.name, ', ') AS columns,
  'no field of ' || t.entity || ' has these names: read which ones a field, a key or a decision explains' AS problem
FROM table_columns c JOIN data_tables t ON t.id = c.table_id
WHERE t.entity GLOB 'E-[0-9]*'
  AND LOWER(COALESCE(c.key, '')) NOT IN ('primaire', 'primary') AND COALESCE(c.reference, '') = ''
  AND TRIM(COALESCE(c.reason, '')) = ''
  AND NOT EXISTS (SELECT 1 FROM f WHERE f.entity = t.entity AND f.n = LOWER(REPLACE(REPLACE(REPLACE(TRIM(c.name), '_', ''), '-', ''), ' ', '')))
  AND COALESCE(t.reason, '') NOT GLOB '*D-[0-9][0-9]*'
  AND NOT EXISTS (SELECT 1 FROM refs r WHERE r.scope = 'canonical' AND r.rel = 'decision_cites' AND r.target = t.id)
GROUP BY c.table_id, t.entity
UNION ALL
SELECT t.id, NULL, 'its raison keeps something for later: ' || t.reason
FROM data_tables t
WHERE LOWER(COALESCE(t.reason, '')) LIKE '%for later%' OR LOWER(COALESCE(t.reason, '')) LIKE '%pour plus tard%'
   OR LOWER(COALESCE(t.reason, '')) LIKE '%future use%' OR LOWER(COALESCE(t.reason, '')) LIKE '%usage futur%'
   OR LOWER(COALESCE(t.reason, '')) LIKE '%pour le futur%'
ORDER BY 1 COLLATE idnum;

-- check: B8-03
-- title: Every store is a node in the data-flow file
-- how: Query
-- severity: Major
-- needs: data_model, data_flows
SELECT t.id, t.store, 'its store is not a stockage node' AS problem, t.path
FROM data_tables t
WHERE NOT EXISTS (SELECT 1 FROM nodes n WHERE n.id = t.store AND n.type = 'stockage')
ORDER BY 1;

-- check: B9-01
-- title: Every flow is triggered by a feature or by a background flow (`FL`)
-- how: Query
-- severity: Major
-- needs: registry, data_flows
-- L9-02 finds a flow that cites no trigger; this finds one whose trigger is not a feature, a variant or a flow.
SELECT r.source AS data_flow, r.target AS trigger, 'in features, but not a canonical feature or variant' AS problem, r.path
FROM refs r
WHERE r.scope = 'canonical' AND r.rel = 'data_flow_feature'
  AND NOT EXISTS (SELECT 1 FROM features f WHERE f.scope = 'canonical' AND f.id = r.target)
  AND NOT EXISTS (SELECT 1 FROM variants v WHERE v.scope = 'canonical' AND v.id = r.target)
UNION ALL
SELECT r.source, r.target, 'in flows, but not a flow (FL) of the docs', r.path
FROM refs r
WHERE r.scope = 'canonical' AND r.rel = 'data_flow_flow'
  AND NOT EXISTS (SELECT 1 FROM flows f WHERE f.scope = 'canonical' AND f.id = r.target)
ORDER BY 1 COLLATE idnum, 2;

-- check: B9-02
-- title: Every node has an origin: an actor is a role, an app is a platform of the registry, a store is in the data model, a third party is a decision
-- how: Query
-- severity: Major
-- needs: registry, data_flows, data_model
-- An infra node is an app or the server: the type does not tell them apart, so it is read, not queried. A file
-- store (modele: fichiers) holds no table. A decision explains a third party by citing its node or by naming it:
-- the start of the node's name, before a colon or a parenthesis ("Google" for "Google : connexion (Sign-In)").
WITH third AS (
  SELECT n.*, TRIM(CASE WHEN instr(n1, '(') > 0 THEN substr(n1, 1, instr(n1, '(') - 1) ELSE n1 END) AS short
  FROM (SELECT *, CASE WHEN instr(name, ':') > 0 THEN substr(name, 1, instr(name, ':') - 1) ELSE name END AS n1
        FROM nodes WHERE type = 'tiers') n
)
SELECT n.id, n.type, 'an actor whose role ' || COALESCE(n.role, '(none)') || ' is not a canonical role' AS problem, n.path
FROM nodes n
WHERE n.type = 'acteur' AND NOT EXISTS (SELECT 1 FROM roles o WHERE o.scope = 'canonical' AND o.id = n.role)
UNION ALL
SELECT n.id, n.type, 'a store no table of the data model uses (stockage)', n.path
FROM nodes n
WHERE n.type = 'stockage' AND NOT EXISTS (SELECT 1 FROM data_tables t WHERE t.store = n.id)
  AND LOWER(COALESCE(n.model, '')) NOT IN ('fichiers', 'files', 'objets', 'objects')
UNION ALL
SELECT n.id, n.type, 'a third party no decision cites or names', n.path
FROM third n
WHERE NOT EXISTS (SELECT 1 FROM refs r WHERE r.scope = 'canonical' AND r.rel = 'decision_cites' AND r.target = n.id)
  AND NOT (LENGTH(COALESCE(n.short, '')) >= 3 AND EXISTS (
    SELECT 1 FROM decisions x WHERE x.scope = 'canonical'
      AND COALESCE(x.subject, '') || ' ' || COALESCE(x.choice, '') || ' ' || COALESCE(x.reason, '') LIKE '%' || n.short || '%'))
ORDER BY 1 COLLATE idnum;

-- check: B9-03
-- title: Every entity a flow carries is used by one of that flow's features
-- how: Query
-- severity: Major
-- needs: registry, data_flows
SELECT e.source AS flow, e.target AS entity, 'none of the flow''s features uses this entity' AS problem
FROM refs e
WHERE e.scope = 'canonical' AND e.rel = 'data_flow_entity'
  AND EXISTS (SELECT 1 FROM refs f WHERE f.scope = 'canonical' AND f.rel = 'data_flow_feature' AND f.source = e.source)
  AND NOT EXISTS (SELECT 1 FROM refs f JOIN refs u ON u.scope = 'canonical' AND u.rel = 'feature_entity' AND u.source = f.target AND u.target = e.target
                  WHERE f.scope = 'canonical' AND f.rel = 'data_flow_feature' AND f.source = e.source)
ORDER BY 1, 2;

-- check: B9-04
-- title: Every threat-model finding concerns a node or a flow that exists
-- how: Query, then read
-- severity: Minor
-- needs: threat_model, data_flows
-- A finding is a top-level list item or a table row of the threat model; each row here cites no node or flow that exists.
SELECT t.path, t.line, t.text, 'cites no node (N-xx) or data flow (DF-xx) of the data-flow file' AS problem
FROM threat_findings t
WHERE NOT EXISTS (SELECT 1 FROM mentions m
                  WHERE m.path = t.path AND m.line = t.line AND m.kind IN ('node', 'data_flow')
                    AND EXISTS (SELECT 1 FROM defs d WHERE d.scope = 'canonical' AND d.id = m.id))
ORDER BY 1, 2;

-- check: B10-02
-- title: Every condition (visible_si, actif_si) tests a role, a state, a flag or a column
-- how: Query, then read
-- severity: Major
-- needs: page_contract
SELECT c.component, c.mode, c.condition, 'cites no ID: nothing says where it comes from' AS problem
FROM component_conditions c
WHERE NOT EXISTS (SELECT 1 FROM refs r WHERE r.scope = 'canonical' AND r.rel = 'component_condition' AND r.source = c.component)
ORDER BY 1;

-- check: B10-03
-- title: Every entry parameter and entry condition comes from a flow or another page
-- how: Query
-- severity: Minor
-- needs: page_contract, flows
-- A page that no flow reaches cannot show where what it needs to open comes from.
SELECT e.page, e.kind, e.value, 'no flow reaches this page' AS problem, e.path
FROM page_entries e
WHERE NOT EXISTS (SELECT 1 FROM refs r WHERE r.scope = 'canonical' AND r.rel = 'flow_page' AND (r.target = e.page OR r.target LIKE e.page || '.%'))
ORDER BY 1, 2, 3;

-- check: INF-10
-- title: Every store's backup interval is at most the RPO, and its failover time (bascule_en) at most the RTO: every app-wide RPO and RTO, and those its sizing entry cites; a duration the database cannot read is a finding
-- how: Query
-- severity: Blocking
-- needs: infrastructure, specs, data_flows
-- A duration is a number and a unit (30 s, 15 min, 2 h, 1 j); a backup may be `continue`. A missing one is INF-03's.
WITH stores AS (SELECT s.* FROM infra_sizing s JOIN nodes n ON n.id = s.node AND n.type = 'stockage'),
limits AS (SELECT s.node, m.nfr, m.measure, m.value, m.seconds
           FROM stores s JOIN nfr_measures m ON m.measure IN ('rpo', 'rto') AND m.seconds IS NOT NULL
           WHERE m.nfr GLOB 'NFR-X-*'
              OR EXISTS (SELECT 1 FROM refs r WHERE r.scope = 'canonical' AND r.rel = 'sizing_cites'
                         AND r.source = s.node AND idnum(r.target) = idnum(m.nfr)))
SELECT s.node AS store, 'its backup interval, ' || s.backup_frequency || ', is not a duration the database reads (15 min, 1 h, continue)' AS problem, s.path
FROM stores s
WHERE COALESCE(s.backup_frequency, '') != '' AND s.backup_seconds IS NULL
UNION ALL
SELECT s.node, 'its failover time, ' || s.failover_time || ', is not a duration the database reads (30 s, 2 min, 1 h)', s.path
FROM stores s
WHERE COALESCE(s.failover_time, '') != '' AND s.failover_seconds IS NULL
UNION ALL
SELECT s.node, 'backups every ' || s.backup_frequency || ', but ' || l.nfr || ' allows at most ' || l.value || ' of data lost (RPO)', s.path
FROM limits l JOIN stores s ON s.node = l.node
WHERE l.measure = 'rpo' AND s.backup_seconds > l.seconds
UNION ALL
SELECT s.node, 'back in ' || s.failover_time || ' after a failure, but ' || l.nfr || ' allows at most ' || l.value || ' down (RTO)', s.path
FROM limits l JOIN stores s ON s.node = l.node
WHERE l.measure = 'rto' AND s.failover_seconds > l.seconds
ORDER BY 1, 2;

-- check: BINF-01
-- title: Every resource (IR) serves a node of the data-flow file, a background flow (FL) or another resource
-- how: Query
-- severity: Major
-- needs: infrastructure
-- A resource serves what it carries (flows), reads (lit) or names besides its raison, the node a sizing entry puts
-- behind it (derriere), and the queue it holds the failed messages of (echecs).
SELECT x.id AS resource, x.type, 'serves no node, no background flow and no other resource' AS problem, x.path
FROM infra_resources x
WHERE NOT EXISTS (SELECT 1 FROM refs r WHERE r.scope = 'canonical' AND r.source = x.id
                  AND r.rel IN ('resource_flow', 'resource_reads', 'resource_serves'))
  AND NOT EXISTS (SELECT 1 FROM refs r WHERE r.scope = 'canonical' AND r.target = x.id
                  AND r.rel IN ('sizing_behind', 'resource_dead_letter', 'resource_serves'))
ORDER BY x.id COLLATE idnum;

-- check: B12-01
-- title: Every backlog task serves a canonical feature and existing rules, criteria or decisions; no task builds something the registry does not hold
-- how: Query
-- severity: Major
-- needs: backlog, registry
SELECT r.source AS task, r.target AS feature, 'not a canonical feature or variant' AS problem, r.path
FROM refs r
WHERE r.scope = 'canonical' AND r.rel = 'task_feature'
  AND NOT EXISTS (SELECT 1 FROM features f WHERE f.scope = 'canonical' AND f.id = r.target)
  AND NOT EXISTS (SELECT 1 FROM variants v WHERE v.scope = 'canonical' AND v.id = r.target)
UNION ALL
SELECT r.source, r.target, 'Serves cites a rule, criterion or decision that does not exist', r.path
FROM refs r
WHERE r.scope = 'canonical' AND r.rel = 'task_serves'
  AND (r.target GLOB 'D-[0-9]*' OR ((r.target GLOB 'BR-*' OR r.target GLOB 'AC-*' OR r.target GLOB 'NFR-*') AND EXISTS (
    -- A rule, criterion or requirement is checked once its spec exists, as in L12-01.
    SELECT 1 FROM spec_files s
    WHERE CASE WHEN r.target GLOB '*-X-*' THEN s.cross_cutting = 1
               ELSE idnum(s.feature) = idnum('F-' || substr(substr(r.target, instr(r.target, '-') + 1), 1,
                      instr(substr(r.target, instr(r.target, '-') + 1), '-') - 1)) END)))
  AND NOT EXISTS (SELECT 1 FROM defs d WHERE d.scope = 'canonical' AND d.number = idnum(r.target))
ORDER BY 1 COLLATE idnum, 2;

-- check: B12-02
-- title: Every open question and workaround concerns an existing ID
-- how: Query
-- severity: Minor
-- needs: notes
SELECT n.id, 'concerns no ID' AS problem, n.path, n.line
FROM notes n
WHERE NOT EXISTS (SELECT 1 FROM refs r WHERE r.scope = 'canonical' AND r.rel = 'note_cites' AND r.source = n.id)
UNION ALL
SELECT n.id, 'cites ' || r.target || ', which does not exist', n.path, n.line
FROM notes n JOIN refs r ON r.scope = 'canonical' AND r.rel = 'note_cites' AND r.source = n.id
WHERE NOT EXISTS (SELECT 1 FROM defs d WHERE d.scope = 'canonical' AND d.number = idnum(r.target))
  AND NOT EXISTS (SELECT 1 FROM retired x WHERE x.id = r.target)
  -- A rule, criterion or requirement is checked once its spec exists, as in L12-01.
  AND (NOT (r.target GLOB 'BR-*' OR r.target GLOB 'AC-*' OR r.target GLOB 'NFR-*') OR EXISTS (
    SELECT 1 FROM spec_files s
    WHERE CASE WHEN r.target GLOB '*-X-*' THEN s.cross_cutting = 1
               ELSE idnum(s.feature) = idnum('F-' || substr(substr(r.target, instr(r.target, '-') + 1), 1,
                      instr(substr(r.target, instr(r.target, '-') + 1), '-') - 1)) END))
ORDER BY 1 COLLATE idnum, 2;

-- check: G-01
-- title: Every ID of the system design and the page contracts has its kind's format and is unique
-- how: Query
-- severity: Major
-- needs:
SELECT scope, id, problem, path, line FROM id_problems WHERE NOT registry ORDER BY 1, 2;

-- check: G-02
-- title: Every ID cited anywhere exists or is in ids_retires (for the kinds the database reads: P, F, E, R, D, TB, N, DF, FL, C, TK, UI, IR); an ID followed by … is an example; a range cites every ID in it; archives are not checked, nor are the IDs a migration doc names for its steps to come
-- how: Query
-- severity: Major
-- needs:
SELECT m.scope, m.id, m.path, GROUP_CONCAT(m.line) AS lines, 'cited, but not defined' AS problem
FROM mentions m
WHERE m.scope = 'canonical'
  AND m.path NOT IN (SELECT path FROM docs WHERE archived = 1)
  AND m.path NOT IN (SELECT path FROM sources WHERE content = 'migrations')
  AND m.kind IN ('role','page','page_state','feature','variant','entity','decision','table','node','data_flow','flow','component',
                 'token','primitive','infra_resource')
  AND EXISTS (SELECT 1 FROM defs k WHERE k.scope = m.scope
              AND k.expected_kind = CASE m.kind WHEN 'page_state' THEN 'page' ELSE m.kind END)
  AND NOT EXISTS (SELECT 1 FROM defs d WHERE d.scope = m.scope AND d.id = m.id)
  AND NOT EXISTS (SELECT 1 FROM retired r WHERE r.scope = m.scope AND r.id = m.id)
  AND NOT EXISTS (SELECT 1 FROM aliases a WHERE a.retired = 1 AND a.id IS NULL AND a.alias = m.id)
  AND NOT (m.path IN (SELECT path FROM sources WHERE content = 'registry')
           AND EXISTS (SELECT 1 FROM aliases a WHERE a.alias = m.id))
GROUP BY m.scope, m.id, m.path
ORDER BY 1, 2, 3;

-- check: G-03
-- title: No ID disappeared since the previous version of the docs unless ids_retires lists it with the decision that retired it, or it lives on as an alias: an ID is never renumbered or reused
-- how: Query
-- severity: Major
-- needs: previous
-- `prev` is the previous version (check --since REV, or the base of diff). Compared as numbers: D-01 and D-001 are one ID.
SELECT p.id, p.kind, p.path AS was_in, p.name,
  'gone since the previous version: list it in the registry''s ids_retires with the decision that retired it, or bring it back' AS problem
FROM prev.defs p
WHERE p.number IS NOT NULL
  AND p.number NOT IN (SELECT number FROM main.defs WHERE number IS NOT NULL)
  AND p.number NOT IN (SELECT idnum(id) FROM main.retired
                       WHERE id IS NOT NULL AND COALESCE(decision, '') != '')
  AND p.number NOT IN (SELECT idnum(alias) FROM main.aliases WHERE alias IS NOT NULL)
GROUP BY p.number
ORDER BY p.id COLLATE idnum;

-- check: G-05
-- title: Mode B: every query in the method's "Checks that run on every pull request" returns no rows, except those that read the code scan
-- how: Query
-- severity: Major
-- needs: registry
-- summarizes: L3-02, L3-03, L10-03, L10-06, L10-07, L10-08, L10-12, L10-13, L12-01, B12-01
-- The script adds one row per canonical finding of the checks it summarizes (the method's list, as queries:
-- the leads of L10-10 and L11-04 are read, not counted), then these rows: a column no screen reads or writes,
-- that no condition tests, and whose raison does not say what uses it (the server, a job FL-xx, a rule).
SELECT 'G-05' AS check_id, c.table_id || '.' || c.name AS item,
  'no component reads or writes this column, no condition tests it, and its raison does not say what uses it' AS problem, t.path
FROM table_columns c JOIN data_tables t ON t.id = c.table_id
WHERE EXISTS (SELECT 1 FROM page_contracts)
  AND LOWER(COALESCE(c.key, '')) NOT IN ('primaire', 'primary') AND COALESCE(c.reference, '') = ''
  AND TRIM(COALESCE(c.reason, '')) = ''
  AND NOT EXISTS (SELECT 1 FROM component_columns k WHERE k.column_ref = c.table_id || '.' || c.name)
  AND NOT EXISTS (SELECT 1 FROM condition_columns k WHERE k.column_ref = c.table_id || '.' || c.name)
ORDER BY 2;

-- check: G-06
-- title: Once the registry has mise_en_production, every one-way change since the previous version of the docs (a table or a column removed, a column's type or a table's store changed, a store removed or its engine or number of primaries changed, a region removed or its use changed) is listed in the docs of the step under way of a migration: its first step whose task was not Done in the previous version
-- how: Query
-- severity: Blocking
-- needs: previous, production
-- A step lists a table (TB-04), a column (TB-04.nom), a node (N-03) or `regions`; a table covers its columns.
-- A step's task new since the previous version counts with its status now.
WITH oneway(item, change, path) AS (
  SELECT p.id, 'table removed', p.path
  FROM prev.data_tables p
  WHERE NOT EXISTS (SELECT 1 FROM main.data_tables t WHERE idnum(t.id) = idnum(p.id))
  UNION ALL
  SELECT t.id, 'moved from store ' || COALESCE(p.store, '-') || ' to ' || COALESCE(t.store, '-'), t.path
  FROM prev.data_tables p JOIN main.data_tables t ON idnum(t.id) = idnum(p.id)
  WHERE COALESCE(p.store, '') != COALESCE(t.store, '')
  UNION ALL
  SELECT t.id || '.' || p.name, 'column removed or renamed', t.path
  FROM prev.table_columns p JOIN main.data_tables t ON idnum(t.id) = idnum(p.table_id)
  WHERE NOT EXISTS (SELECT 1 FROM main.table_columns c WHERE idnum(c.table_id) = idnum(p.table_id) AND c.name = p.name)
  UNION ALL
  SELECT t.id || '.' || c.name, 'type changed from ' || COALESCE(p.type, '-') || ' to ' || COALESCE(c.type, '-'), t.path
  FROM prev.table_columns p
  JOIN main.table_columns c ON idnum(c.table_id) = idnum(p.table_id) AND c.name = p.name
  JOIN main.data_tables t ON t.id = c.table_id
  WHERE COALESCE(p.type, '') != COALESCE(c.type, '')
  UNION ALL
  SELECT p.id, 'store removed', p.path
  FROM prev.nodes p
  WHERE p.type = 'stockage' AND NOT EXISTS (SELECT 1 FROM main.nodes n WHERE idnum(n.id) = idnum(p.id))
  UNION ALL
  SELECT n.id, 'engine changed from ' || COALESCE(p.model, '-') || ' to ' || COALESCE(n.model, '-'), n.path
  FROM prev.nodes p JOIN main.nodes n ON idnum(n.id) = idnum(p.id)
  WHERE p.type = 'stockage' AND COALESCE(p.model, '') != COALESCE(n.model, '')
  UNION ALL
  SELECT s.node, 'primaries changed from ' || COALESCE(p.primaries, '-') || ' to ' || COALESCE(s.primaries, '-'), s.path
  FROM prev.infra_sizing p JOIN main.infra_sizing s ON idnum(s.node) = idnum(p.node)
  WHERE COALESCE(p.primaries, '') != COALESCE(s.primaries, '')
  UNION ALL
  SELECT 'regions', 'region ' || p.name || ' removed', p.path
  FROM prev.infra_regions p
  WHERE NOT EXISTS (SELECT 1 FROM main.infra_regions r WHERE r.name = p.name)
  UNION ALL
  SELECT 'regions', 'region ' || r.name || ': its use changed from ' || COALESCE(p.usage, '-') || ' to ' || COALESCE(r.usage, '-'), r.path
  FROM prev.infra_regions p JOIN main.infra_regions r ON r.name = p.name
  WHERE COALESCE(p.usage, '') != COALESCE(r.usage, '')
),
status_then AS (
  SELECT s.migration, s.n, LOWER(TRIM(COALESCE(
      (SELECT t.status FROM prev.tasks t WHERE idnum(t.id) = idnum(s.task)),
      (SELECT t.status FROM main.tasks t WHERE idnum(t.id) = idnum(s.task)), ''))) AS status
  FROM main.migration_steps s
),
under_way AS (
  SELECT migration, MIN(n) AS n FROM status_then WHERE status != 'done' GROUP BY migration
)
SELECT o.item, o.change,
  'no migration step under way lists it: plan the change with prompt 17, and keep the docs as production runs until its step' AS problem,
  o.path
FROM oneway o
WHERE NOT EXISTS (
  SELECT 1 FROM under_way u JOIN main.migration_items i ON i.migration = u.migration AND i.n = u.n
  WHERE i.item = o.item OR idnum(i.item) = idnum(o.item)
     OR (instr(o.item, '.') > 0 AND idnum(i.item) = idnum(substr(o.item, 1, instr(o.item, '.') - 1))))
ORDER BY 1, 2;

-- check: CODE-01
-- title: Every folder of src/ui/features/ and src/server/features/ is named after a feature of the registry (F-012-apply-coupon), one folder per feature on each side; a variant has no folder of its own
-- how: Query
-- severity: Major
-- needs: code, registry
SELECT k.written AS folder, k.path,
  CASE WHEN k.id IS NULL THEN 'its name does not start with a feature ID (F-012-apply-coupon)'
       ELSE 'names ' || k.id || ', which is not a feature of the registry' END AS problem
FROM code k
WHERE k.kind = 'feature_folder'
  AND (k.id IS NULL OR NOT EXISTS (SELECT 1 FROM features f WHERE f.scope = 'canonical' AND idnum(f.id) = idnum(k.id)))
UNION ALL
SELECT GROUP_CONCAT(written, ', '), GROUP_CONCAT(path, ', '), 'several folders for ' || MIN(id) || ' on the same side'
FROM code
WHERE kind = 'feature_folder' AND id IS NOT NULL
GROUP BY idnum(id), substr(path, 1, instr(path, '/features/'))
HAVING COUNT(*) > 1
ORDER BY 2;

-- check: CODE-02
-- title: Every feature of the registry has its folder in src/ui/features/
-- how: Query, then read
-- severity: Minor
-- needs: code, registry
-- Each row is a feature not built yet: a finding only when the backlog says it is done. Runs once a first feature folder exists.
SELECT f.id AS feature, f.name, 'no folder in src/ui/features/' AS problem
FROM features f
WHERE f.scope = 'canonical'
  AND EXISTS (SELECT 1 FROM code WHERE kind = 'feature_folder' AND id IS NOT NULL)
  AND NOT EXISTS (SELECT 1 FROM code k WHERE k.kind = 'feature_folder' AND k.path LIKE '%/ui/features/%'
                  AND idnum(k.id) = idnum(f.id))
ORDER BY f.id COLLATE idnum;

-- check: CODE-03
-- title: Every page that holds a built feature (one with a folder in src/ui/features/) has a route named after it in the navigation shell (P-03-cart), and every route names a page of the registry; a page state has no route
-- how: Query
-- severity: Major
-- needs: code, registry
WITH built AS (SELECT DISTINCT idnum(id) AS f FROM code
               WHERE kind = 'feature_folder' AND id IS NOT NULL AND path LIKE '%/ui/features/%'),
on_page AS (SELECT r.target AS page, idnum(r.source) AS f FROM refs r
            WHERE r.scope = 'canonical' AND r.rel = 'feature_page'
            UNION
            SELECT r.target, idnum(v.feature) FROM refs r
            JOIN variants v ON v.scope = 'canonical' AND v.id = r.source
            WHERE r.scope = 'canonical' AND r.rel = 'variant_page')
SELECT p.id AS page, 'holds a built feature, and no route is named after it' AS problem, NULL AS path, NULL AS line
FROM pages p
WHERE p.scope = 'canonical' AND instr(p.id, '.') = 0
  AND EXISTS (SELECT 1 FROM on_page o JOIN built b ON b.f = o.f WHERE o.page = p.id)
  AND NOT EXISTS (SELECT 1 FROM code k WHERE k.kind = 'route' AND idnum(k.id) = idnum(p.id))
UNION ALL
SELECT k.id, 'the route ' || k.written || ' names no page of the registry', k.path, k.line
FROM code k
WHERE k.kind = 'route'
  AND NOT EXISTS (SELECT 1 FROM pages p WHERE p.scope = 'canonical' AND idnum(p.id) = idnum(k.id))
ORDER BY 1, 3;

-- check: CODE-04
-- title: Every component of a built feature carries its ID as a test identifier in that feature's UI folder (data-testid="C-D04-03"), and every test identifier names a component, in the folder of its feature; a variant's component sits in its feature's folder
-- how: Query
-- severity: Major
-- needs: code, page_contract
WITH built AS (SELECT DISTINCT idnum(id) AS f FROM code
               WHERE kind = 'feature_folder' AND id IS NOT NULL AND path LIKE '%/ui/features/%'),
comp AS (SELECT id, feature, path,
           idnum(CASE WHEN instr(feature, '.') > 0 THEN substr(feature, 1, instr(feature, '.') - 1) ELSE feature END) AS f
         FROM components)
SELECT c.id AS component, c.feature, 'no test identifier in the UI folder of its feature' AS problem, c.path, NULL AS line
FROM comp c
WHERE c.f IN (SELECT f FROM built)
  AND NOT EXISTS (SELECT 1 FROM code k WHERE k.kind = 'test_identifier' AND idnum(k.id) = idnum(c.id)
                  AND idnum(k.feature) = c.f)
UNION ALL
SELECT k.id, k.feature, 'names no component of a page contract', k.path, k.line
FROM code k
WHERE k.kind = 'test_identifier'
  AND NOT EXISTS (SELECT 1 FROM comp c WHERE idnum(c.id) = idnum(k.id))
UNION ALL
SELECT k.id, c.feature, 'outside the UI folder of its feature', k.path, k.line
FROM code k JOIN comp c ON idnum(c.id) = idnum(k.id)
WHERE k.kind = 'test_identifier' AND idnum(k.feature) IS NOT c.f
ORDER BY 1, 4;

-- check: CODE-05
-- title: Every data flow between an app and the server that a built feature or a built job triggers has a file named after it in src/shared/ (DF-07-coupon-request.ts), and every such file names a data flow between an app and the server
-- how: Query
-- severity: Major
-- needs: code, data_flows
-- An app and the server are both `infra` nodes: a flow between two of them. A feature is built once it has a folder on either side.
WITH built AS (SELECT DISTINCT idnum(id) AS f FROM code WHERE kind = 'feature_folder' AND id IS NOT NULL),
app_server AS (SELECT d.id, d.path FROM data_flows d
               JOIN nodes a ON a.id = d.source AND a.type = 'infra'
               JOIN nodes b ON b.id = d.target AND b.type = 'infra')
SELECT s.id AS data_flow, 'triggered by a built feature or job, and no file of src/shared/ is named after it' AS problem, s.path
FROM app_server s
WHERE (EXISTS (SELECT 1 FROM refs r WHERE r.scope = 'canonical' AND r.rel = 'data_flow_feature' AND r.source = s.id
               AND idnum(CASE WHEN instr(r.target, '.') > 0 THEN substr(r.target, 1, instr(r.target, '.') - 1) ELSE r.target END)
                   IN (SELECT f FROM built))
    OR EXISTS (SELECT 1 FROM refs r JOIN code j ON j.kind = 'job_folder' AND idnum(j.id) = idnum(r.target)
               WHERE r.scope = 'canonical' AND r.rel = 'data_flow_flow' AND r.source = s.id))
  AND NOT EXISTS (SELECT 1 FROM code k WHERE k.kind = 'contract_file' AND idnum(k.id) = idnum(s.id))
UNION ALL
SELECT k.id,
  CASE WHEN d.id IS NULL THEN 'the file names no data flow of the docs'
       ELSE 'the file names a data flow that is not between an app and the server' END, k.path
FROM code k LEFT JOIN data_flows d ON idnum(d.id) = idnum(k.id)
WHERE k.kind = 'contract_file'
  AND NOT EXISTS (SELECT 1 FROM app_server s WHERE idnum(s.id) = idnum(k.id))
ORDER BY 1, 3;

-- check: CODE-06
-- title: Every folder of src/server/jobs/ is named after a flow of the docs (FL-09-expire-coupons), like every FL folder of src/platform/, one folder per flow
-- how: Query
-- severity: Major
-- needs: code, flows
SELECT k.written AS folder, k.path,
  CASE WHEN k.id IS NULL THEN 'its name does not start with a flow ID (FL-09-expire-coupons)'
       ELSE 'names ' || k.id || ', which is not a flow of the docs' END AS problem
FROM code k
WHERE k.kind = 'job_folder'
  AND (k.id IS NULL OR NOT EXISTS (SELECT 1 FROM flows f WHERE f.scope = 'canonical' AND idnum(f.id) = idnum(k.id)))
UNION ALL
SELECT GROUP_CONCAT(written, ', '), GROUP_CONCAT(path, ', '), 'several folders for ' || MIN(id)
FROM code
WHERE kind = 'job_folder' AND id IS NOT NULL
GROUP BY idnum(id)
HAVING COUNT(*) > 1
ORDER BY 2;

-- check: CODE-07
-- title: Every background job (a flow FL that a data flow cites in its `flows`) has its job folder
-- how: Query, then read
-- severity: Minor
-- needs: code, data_flows
-- Each row is a job not built yet: a finding only when the backlog says it is done.
SELECT r.target AS flow, GROUP_CONCAT(DISTINCT r.source) AS cited_by, 'no job folder is named after it' AS problem
FROM refs r
WHERE r.scope = 'canonical' AND r.rel = 'data_flow_flow'
  AND NOT EXISTS (SELECT 1 FROM code k WHERE k.kind = 'job_folder' AND idnum(k.id) = idnum(r.target))
GROUP BY r.target
ORDER BY r.target COLLATE idnum;

-- check: CODE-08
-- title: Every rule (BR), criterion (AC) and requirement (NFR) of a built feature has a test named after it (it("BR-012-3: …")), and every test named after one names an ID of the specs, in the folder of its feature
-- how: Query
-- severity: Major
-- needs: code, specs
-- A feature is built once it has a folder on either side. Hidden tests live in another repo and are not read.
WITH built AS (SELECT DISTINCT idnum(id) AS f FROM code WHERE kind = 'feature_folder' AND id IS NOT NULL),
spec AS (SELECT id, path, line,
           CASE WHEN id LIKE '%-X-%' THEN NULL
                ELSE idnum('F-' || substr(id, instr(id, '-') + 1, instr(substr(id, instr(id, '-') + 1), '-') - 1)) END AS f
         FROM defs WHERE scope = 'canonical' AND expected_kind IN ('rule', 'criterion', 'nfr'))
SELECT s.id, 'its feature is built, and no test is named after it' AS problem, s.path, s.line
FROM spec s
WHERE s.f IN (SELECT f FROM built)
  AND NOT EXISTS (SELECT 1 FROM code k WHERE k.kind = 'test_name' AND idnum(k.id) = idnum(s.id))
UNION ALL
SELECT k.id, 'the test names no rule, criterion or requirement of the specs', k.path, k.line
FROM code k
WHERE k.kind = 'test_name'
  AND NOT EXISTS (SELECT 1 FROM spec s WHERE idnum(s.id) = idnum(k.id))
UNION ALL
SELECT k.id, 'the test sits in the folder of ' || k.feature || ', not of its feature', k.path, k.line
FROM code k JOIN spec s ON idnum(s.id) = idnum(k.id)
WHERE k.kind = 'test_name' AND k.feature IS NOT NULL AND s.f IS NOT NULL AND idnum(k.feature) != s.f
ORDER BY 1, 3;

-- check: CODE-09
-- title: Every app-wide criterion and requirement (AC-X, NFR-X) has a test, a benchmark or a load scenario named after it
-- how: Query, then read
-- severity: Minor
-- needs: code, specs
-- Each row is a lead: one checked outside the code (an audit, a penetration test) or not built yet is not a finding.
SELECT d.id, d.name, 'no test is named after it' AS problem, d.path, d.line
FROM defs d
WHERE d.scope = 'canonical' AND d.expected_kind IN ('rule', 'criterion', 'nfr') AND d.id LIKE '%-X-%'
  AND NOT EXISTS (SELECT 1 FROM code k WHERE k.kind = 'test_name' AND idnum(k.id) = idnum(d.id))
ORDER BY d.id COLLATE idnum;

-- check: CODE-10
-- title: Every contract file of a data flow between an app and the server has a boundary test named after the flow (it("DF-07: refuses a malformed request")), and every test named after a data flow names one that has a contract file
-- how: Query
-- severity: Major
-- needs: code, data_flows
-- The boundary test sends the server malformed requests generated from the contract's schema (the method's Verification part, "Other checks before release").
WITH app_server AS (SELECT d.id FROM data_flows d
                    JOIN nodes a ON a.id = d.source AND a.type = 'infra'
                    JOIN nodes b ON b.id = d.target AND b.type = 'infra')
SELECT k.id AS data_flow, 'its contract file has no boundary test named after the flow' AS problem, k.path, NULL AS line
FROM code k
WHERE k.kind = 'contract_file'
  AND EXISTS (SELECT 1 FROM app_server s WHERE idnum(s.id) = idnum(k.id))
  AND NOT EXISTS (SELECT 1 FROM code t WHERE t.kind = 'boundary_test' AND idnum(t.id) = idnum(k.id))
UNION ALL
SELECT t.id, 'the test names a data flow with no contract file in src/shared/', t.path, t.line
FROM code t
WHERE t.kind = 'boundary_test'
  AND NOT EXISTS (SELECT 1 FROM code k WHERE k.kind = 'contract_file' AND idnum(k.id) = idnum(t.id))
ORDER BY 1, 3;

-- check: CODE-11
-- title: Every UI folder of src/ui/primitives/ is named after a primitive of the design system (UI-03-button), and every IR file or folder of infra/ after a resource of the infrastructure file (IR-02-jobs-queue.tf), one per primitive and one per resource
-- how: Query
-- severity: Major
-- needs: code
-- Other names there carry no ID: the navigation shell, the tokens file, infra/main.tf.
SELECT k.written AS name, k.path,
  CASE WHEN k.id IS NULL THEN 'its name does not start with a primitive ID (UI-03-button)'
       ELSE 'names ' || k.id || ', which is not a primitive of the design system' END AS problem
FROM code k
WHERE k.kind = 'primitive_folder'
  AND (k.id IS NULL OR NOT EXISTS (SELECT 1 FROM primitives p WHERE idnum(p.id) = idnum(k.id)))
UNION ALL
SELECT k.written, k.path,
  CASE WHEN k.id IS NULL THEN 'its name does not start with a resource ID (IR-02-jobs-queue.tf)'
       ELSE 'names ' || k.id || ', which is not a resource of the infrastructure file' END
FROM code k
WHERE k.kind = 'infra_file'
  AND (k.id IS NULL OR NOT EXISTS (SELECT 1 FROM infra_resources x WHERE idnum(x.id) = idnum(k.id)))
UNION ALL
SELECT GROUP_CONCAT(written, ', '), GROUP_CONCAT(path, ', '), 'several names for ' || MIN(id)
FROM code
WHERE kind IN ('primitive_folder', 'infra_file') AND id IS NOT NULL
GROUP BY kind, idnum(id)
HAVING COUNT(*) > 1
ORDER BY 2;

-- check: CODE-12
-- title: Every primitive of the design system has its folder in src/ui/primitives/, and every resource of the infrastructure file its file or folder in infra/
-- how: Query, then read
-- severity: Minor
-- needs: code
-- Each row is a primitive or a resource not built yet: a finding only when the backlog says it is done.
-- Runs once a first primitive folder, or a first resource file, exists.
SELECT p.id AS item, p.name, 'no folder in src/ui/primitives/ is named after it' AS problem
FROM primitives p
WHERE EXISTS (SELECT 1 FROM code WHERE kind = 'primitive_folder' AND id IS NOT NULL)
  AND NOT EXISTS (SELECT 1 FROM code k WHERE k.kind = 'primitive_folder' AND idnum(k.id) = idnum(p.id))
UNION ALL
SELECT x.id, x.name, 'no file or folder of infra/ is named after it'
FROM infra_resources x
WHERE EXISTS (SELECT 1 FROM code WHERE kind = 'infra_file' AND id IS NOT NULL)
  AND NOT EXISTS (SELECT 1 FROM code k WHERE k.kind = 'infra_file' AND idnum(k.id) = idnum(x.id))
ORDER BY 1;

-- check: CODE-13
-- title: Every folder of src/server/entities/ is named after an entity of the registry (E-03-cart), one folder per entity
-- how: Query
-- severity: Major
-- needs: code, registry
SELECT k.written AS folder, k.path,
  CASE WHEN k.id IS NULL THEN 'its name does not start with an entity ID (E-03-cart)'
       ELSE 'names ' || k.id || ', which is not an entity of the registry' END AS problem
FROM code k
WHERE k.kind = 'entity_folder'
  AND (k.id IS NULL OR NOT EXISTS (SELECT 1 FROM entities e WHERE e.scope = 'canonical' AND idnum(e.id) = idnum(k.id)))
UNION ALL
SELECT GROUP_CONCAT(written, ', '), GROUP_CONCAT(path, ', '), 'several folders for ' || MIN(id)
FROM code
WHERE kind = 'entity_folder' AND id IS NOT NULL
GROUP BY idnum(id)
HAVING COUNT(*) > 1
ORDER BY 2;

-- check: CODE-14
-- title: Every entity of the registry that a feature with a folder in src/server/features/ uses (its `entites`) has its folder in src/server/entities/
-- how: Query, then read
-- severity: Minor
-- needs: code, registry
-- Each row is an entity not built yet: a finding only when the backlog says a feature that uses it is done.
WITH server_built AS (SELECT DISTINCT idnum(id) AS f FROM code
                      WHERE kind = 'feature_folder' AND id IS NOT NULL AND path LIKE '%/server/features/%')
SELECT r.target AS entity, GROUP_CONCAT(DISTINCT r.source) AS used_by,
  'no folder in src/server/entities/ is named after it' AS problem
FROM refs r
WHERE r.scope = 'canonical' AND r.rel = 'feature_entity'
  AND idnum(CASE WHEN instr(r.source, '.') > 0 THEN substr(r.source, 1, instr(r.source, '.') - 1) ELSE r.source END)
      IN (SELECT f FROM server_built)
  AND NOT EXISTS (SELECT 1 FROM code k WHERE k.kind = 'entity_folder' AND idnum(k.id) = idnum(r.target))
GROUP BY r.target
ORDER BY r.target COLLATE idnum;
