# Registry database: how it reads the docs

The details behind [SKILL.md](SKILL.md). Read this when a row looks wrong, or before writing a query on `mentions`, `aliases` or a flow.

## What it reads

- `docs/` (the method's paths) and `claude_docs/` (the Claude Docs as imported): every `*.yaml` file, and the ```` ```yaml ```` blocks of every `*.md` file, joined in order, because an exported doc often splits one YAML over several blocks.
- By its sections, each YAML is a registry (`roles`, `pages`, `features`, `entites`, `decisions`), a data model (`tables`), data flows (`noeuds`, `flux`), a page contract (`page`, `composants`), the design system (`tokens`, `primitives`) or the infrastructure (`regions`, `dimensionnement`, `ressources`).
- The design system gives `tokens`, `primitives` and `primitive_platforms`, and links each primitive to its tokens (`primitive_token`). A component's `primitive` is in `components.primitive`, linked by `component_primitive`.
- The infrastructure gives `infra_regions`, `infra_sizing` (one row per entry of `dimensionnement`, by its node, with `sauvegarde` split into frequency and retention, `bascule_en` in `failover_time`, and both durations in seconds in `backup_seconds` and `failover_seconds`) and `infra_resources`. A sizing entry has no ID of its own: its links start from its node, `sizing_cites` (the NFRs and decisions of its `raison`), `sizing_behind` (`derriere`, a load balancer) and `sizing_read_replica` (`lecture_replica`). A resource links to the NFRs and decisions of its `raison` (`resource_cites`), its `flows` (`resource_flow`), the queue it reads (`lit`, `resource_reads`), its dead-letter queue (`echecs`, `resource_dead_letter`), and any other node, flow or resource it names (`resource_serves`). A MANQUANT in the file lands in `missing`, like a page contract's.
- A flow (`FL`, prompt 5) is prose, not YAML. In any `*.md` file, a heading that starts with a flow's ID defines it (`## FL-01 Connexion`, or `## Flow FL-01 : Connexion`), and the rest of the heading is its name. Its section runs to the next heading of the same or a higher level, subsections included. Every ID cited in the section links to the flow, one link name per kind: `flow_page`, `flow_feature` (variants included), `flow_entity`, `flow_role`, `flow_decision`, `flow_flow`, and `flow_cites` for any other kind. A heading inside a fenced block is not a heading.
- A rule, a criterion or a requirement (`BR`, `AC`, `NFR`) is defined by the first line that starts with its ID, in a feature spec (any `*.md` file of a `features/` folder) or the cross-cutting page (`cross-cutting*.md`). The line may be a list item, a heading or a table row, and the rest of the line is its wording. A later line that starts with the same ID cites it.
- Specs, more closely:
  - `spec_files` holds each spec with the feature its file name starts with (`F-012-apply-coupon.md`), empty when it starts with none.
  - `spec_lines` holds every line that starts with an ID, for L7-02 and L11-02, and `spec_bad_ids` every line that starts like one but breaks the format (`BR-12-3`).
  - Under a criterion, its proof block runs to the next ID line or heading. `proof_blocks` holds its `Reach`, `Do` (`act`), `Expect…` and `Proof` lines. `no_screen` is 1 when the criterion says it has nothing on screen ("nothing on screen", "no proof block", "rien à l'écran").
  - `proof_items` holds the quoted names the `Do` line clicks or fills, not what it types (`type "OLD10" in "Coupon code"` gives `Coupon code`), and the screenshots its `Proof` line lists (`AC-012-1.ios.png`).
- A requirement whose wording starts with a measure the database knows (charge, volume, disponibilite, rpo, rto, residence), then its operator and its value, gives a row of `nfr_measures`: `NFR-X-3: rpo ≤ 15 min, we lose…` is `rpo`, `≤`, `15 min`. The value runs to the first comma, semicolon or dash followed by a space. For the RPO and the RTO, `seconds` holds it as a duration: a number and a unit (`30 s`, `15 min`, `2 h`, `1 j`), `0`, or `continue` for a backup; anything else is NULL, an L7-07 finding.
- A TLA+ model (`*.tla`) gives `model_rules`: each `BR_007_2 ==` is the rule `BR-007-2`.
- The backlog (`backlog.md`) is the table whose header has a `Serves` column. `tasks` holds each row: its task ID (from the column that holds `T` IDs), feature, title, `Serves` and status. A well-formed `T` ID is defined, and linked to its feature (`task_feature`) and to what it serves (`task_serves`).
- In the questions register (`questions.md`) and the workarounds log (`workarounds.md`), an entry starts with its `Q` or `W` ID. It runs to the next entry, the next heading or a blank line, or to the next heading when the ID is a heading. `notes` holds each one, which is defined, and each ID it cites is linked to it (`note_cites`).
- In the threat model (a `*.md` whose name has "threat" or "menace"), each top-level list item and each table row is a finding: `threat_findings`.
- In a page contract, `page_entries` holds what `entree` lists (`parameter`, `condition`). `condition_columns` holds each `TB-xx.column` that a `visible_si` or an `actif_si` tests.
- An archived per-platform registry is one with "archive" in its file name or title. It is loaded in its own scope (`web`, `desktop` or `mobile`), next to the `canonical` registry, so that aliases can be checked. Its platform comes from its file name, its title or its pages. Every other doc is canonical, even one named after a platform.
- A format template copied from a prompt (`stockage: N-xx`, or every `nom:` empty) is skipped, never read as data.
- Every ID cited anywhere, even in prose, is recorded in `mentions` with its file and line.

## What it reads in the code

Names only, from `src/`, as the method's Reference part names them ("Where the IDs go"). Dependencies (`node_modules`), build output and hidden folders are skipped. One row of `code` per name:

| `kind` | A row for | `id` |
| --- | --- | --- |
| `feature_folder` | Each folder of `src/ui/features/` and `src/server/features/` | Its feature (`F-012-apply-coupon/`), or empty when its name carries none |
| `route` | Each `P-03-cart` in a file of `src/ui/primitives/`, or in the name of a file or folder there | Its page. A page state (`P-21.b`) has no route |
| `test_identifier` | Each component ID in a file of `src/ui/` | The component. `feature` is the feature folder it sits in, empty outside `src/ui/features/` |
| `contract_file` | Each file of `src/shared/` named `DF-07-….ts` | Its data flow |
| `job_folder` | Each folder of `src/server/jobs/`, and each folder of `src/platform/` named `FL-09-…` | Its background flow, or empty for a folder of `src/server/jobs/` whose name carries none |
| `entity_folder` | Each folder of `src/server/entities/` (`E-03-cart/`) | Its entity, or empty when its name carries none |
| `test_name` | Each test title that starts with a `BR`, `AC` or `NFR` ID and a colon, in a `.test.` file | The rule, criterion or requirement. `feature` is the feature folder it sits in |
| `boundary_test` | Each test title that starts with a `DF` ID and a colon, in a `.test.` file (`it("DF-07: refuses a malformed request")`) | Its data flow. `feature` is the feature folder it sits in |
| `primitive_folder` | Each folder of `src/ui/primitives/` whose name starts with `UI-` (`UI-03-button/`); the navigation shell and the tokens file carry no ID | Its primitive, or empty when the name breaks the format |
| `infra_file` | Each file or folder right under `infra/`, at the repo's root, whose name starts with `IR-` (`IR-02-jobs-queue.tf`); `main.tf` and the like carry no ID | Its resource, or empty when the name breaks the format. Read even when `--code` names another folder |

- `written` is the name as the code writes it, and `line` its line, empty for the name of a file or folder.
- A `.test.` or `.fixture.` file gives no route and no test identifier: a test that looks a component up by its ID does not make the component exist.
- Proof screenshots and event names are not read yet.

## The tables, in detail

- `defs`: `defs.number` holds an ID as a number (`D-1` for `D-01` and `D-001`). For a flow, `data` is `{"nom", "texte"}`, the section's text, so that `diff` sees a flow change.
- `refs`: every link as the doc writes it, for example `feature_page`, `page_feature`, `feature_role`, `flow_feature`, `table_entity`, `data_flow_feature` or `component_table`.
- `mentions`: an ID followed by "…" is a format example and is left out; a range ("R-01 à R-07") cites every ID in it. After the merge, every live doc, screen inventories included, must cite canonical IDs: a per-platform ID left in one is an L4-13 finding. A doc with "archive" in its file name or title is frozen history: L4-13 and G-02 skip it (`docs.archived`).
- `aliases(kind, id, platform, alias, path, partial, retired)`: `partial` marks a split declared in `alias_partiel`; `retired` marks an old ID whose item is in `ids_retires` (its `id` is empty when the old ID was retired before the merge and never became canonical). `alias_decisions` and `retired` hold `alias_decision` and `ids_retires`.
- `flows` holds the first and last `line` of each flow's section.

## Special cases of the checks

- Flows are written one at a time, so L5-07 (every feature used across pages is in a flow) waits for the end of step 5: it runs once a data model or data flows exist, since prompts 11 and 12 run once every flow is written. Until then it is "not reached", and the checker reads it with a query of its own if needed. L5-01 and L5-06 hold for each flow as soon as it is written.
- G-03 compares two versions of the docs: an ID that disappeared must be in `ids_retires` with the decision that retired it, or live on as an alias, since an ID is never reused. The CI passes `check --since` the base of the pull request, or the commit before the push. Without a previous version it is "not reached". An ID is compared as a number, so `D-1` retires `D-01`.
- Migrations, once the app is in production:
  - The registry's top-level `mise_en_production` lands in `production`; until it is there, G-06 is "not reached".
  - A YAML with a `migration` section is a migration doc (prompt 17), `MIG-NN`. It gives `migrations`, `migration_steps` (in order, each with its task, `sans_retour` as `no_return`) and `migration_items`: what each step changes in the official docs, an ID, `TB-xx.column` or `regions`. Links: `migration_decision` and `migration_task`. G-02 skips the IDs a migration doc names, since its later steps add them.
  - A step's status is its task's, in the backlog (`done` and `in progress…`, case aside).
  - G-06 compares two versions, as G-03 does, for the one-way changes: a table, a column or a store removed, a column's type, a table's store, a store's engine (`modele`) or number of primaries changed, a region removed or its use changed. A rename is a removal. Each must be listed by the step under way of a migration: its first step whose task was not done in the previous version (or, for a task new since, now). A step that lists a table covers its columns.
- The CODE checks hold a feature as built once it has a folder: in `src/ui/features/` for its pages' routes and its components' test identifiers, on either side for its data flows' contract files and its tests. Until then, what the docs say about it is not expected in the code, and CODE-02 lists it as not built yet.
- Rows from an archived per-platform registry are shown, but never fail the build: archives are frozen. L3 rows from an archive are not shown at all, because an archive passed L3 before the merge (L4-01).
- L0-03 compares the fingerprint the database was built with to the docs as they are now (the SQL function `docs_fingerprint()`). Every command rebuilds a stale database first, so it fails only on a database opened some other way.
- G-05 sums up the method's checks that run on every pull request. Its header lists them (`-- summarizes:`), and the script adds one row per canonical finding of each, with that check's ID in `check_id`, then G-05's own rows: a column no component reads or writes, that no condition tests, and whose own `raison` does not say what uses it (the server, a job `FL-xx`, a rule). It lists only the `Query` checks. The leads of L10-10 (two components with the same name) and L11-04 (a criterion with no proof block) are read, and the checks on the code are CODE checks.
- No doc says which column holds which field: a field is often a phrase ("date de dernière connexion"), its column a code name (`last_seen_at`).
  - L8-03 matches a field and a column by name, case, spaces, dashes and underscores aside, and counts the rest. A finding is an entity with more unmatched fields than unmatched columns left to hold them, the primary key aside.
  - A field that says it is computed ("calculé", "computed", "derived"), or that the table's `raison` names, needs no column. A column with a `raison` of its own is used by the server, not a field: it holds none, and B8-02 and G-05 skip it.
  - B8-02 gives one lead per table: its columns that no field matches by name, unless a decision explains the table (its `raison` cites one, or one cites the table). It also flags a `raison` that keeps something "for later".
- A backlog task with a dash in its feature column serves no feature on purpose (the walking skeleton). A rule, criterion or requirement that a task or a note cites is looked up only once its spec exists (its feature's, or the cross-cutting page for `X`): before, it cannot be.
- A decision's `auto` (`statut: a_revoir` or `revue`, `question`, `options`) says it was chosen on autopilot by `tackle-first-docs-prompt` and whether the owner has reviewed it (`review-auto-decisions`). It stays in `defs.data`, for `json_extract(data, '$.auto.statut')`, and `auto-decisions` lists those still waiting in the canonical registry; `changes` ignores it: reviewing a decision is not a change to it.
- The app-wide questions may sit in the registry, as a top-level `questions_ouvertes` of `Q` items (`id`, `question`, `statut`, `decision`): they are read as the register.
- B9-02: a file store (`modele: fichiers`) holds no table. A decision explains a third party by citing its node, or by naming it: the start of the node's name, before a colon or a parenthesis.
- B4-02, like B4-01, accepts a platform a feature gained after the merge when a decision taken since (one with no alias) cites the feature.
- L10-04 and L10-05 compare a feature's components across its platforms, through the platform of each component's page. A variant of the feature on either platform explains a difference.
- `changes REV` compares each canonical ID's definition at REV with now, a table's columns included. From a changed ID it walks the `links` view on through its own layer (a token to the primitives that use it) and stops at the first item of another layer, named with the prompt that writes it: a table 11, a node or a data flow 12, a component 13, a token or a primitive 15, a resource or a node's sizing entry (`sizing_*` links) 16, a flow 5, a registry item 4. A rule, criterion or requirement of a feature, and a task, are the build's; an app-wide one is step 7's. A new app-wide requirement reaches nothing yet: it is listed for prompt 16 once the infrastructure exists. A sizing entry has no ID: `changes` compares it by its node, field by field under the file's names (`sauvegarde.frequence`, `bascule_en`, `lecture_replica`), and lists one changed, added or removed under "Changed sizing entries" and as a line for the build, since `infra/` reads it. It reaches no prompt: prompt 16 wrote it.
- The letter layers keep every numbered check ID in place: the checks run DS right after L1 and INF right after L10, and on the way up BINF right after B11 and BDS right after B2.
- L10-12 reads the MANQUANT of the page contracts only; those of the infrastructure file are INF-02's.
- INF-01: the data-flow file cannot tell the server from an app, both `infra`, so one `infra` node with a sizing entry counts as the server.
- INF-04: a queue that only holds the messages another queue gave up on (another queue's `echecs`) needs no worker pool, order, retries or dead-letter queue of its own. INF-05 leaves out a background flow that a decision cites, to read that the decision says why no queue carries it.
- INF-10 compares each store with every app-wide RPO and RTO (`NFR-X`), and with those its sizing entry cites in `raison`: the backup interval must be at most the RPO, the failover time (`bascule_en`) at most the RTO. A duration it cannot read is a finding; a missing one is INF-03's. L7-07 asks for an app-wide RPO and RTO once the infrastructure file exists, and flags an app-wide requirement that names the RPO or the RTO without starting with it.
- BINF-01: a resource serves what it carries (`flows`), reads (`lit`) or names besides its `raison`, the node whose sizing entry puts it in front (`derriere`), and the queue whose failed messages it holds.
- CODE-12 lists the primitives and resources not built yet, once a first primitive folder, or a first resource file, exists.
- CODE-14 lists the entities of every feature with a server folder that have no folder in `src/server/entities/` yet, with no wait for a first one: an app built before the entity layer gets one row per entity to move there. A feature's entities are its `entites` in the registry; a variant's count as its feature's.
- L10-09 and B10-03 list what a page needs to open (`entree`) when no flow cites the page. L10-09 is a lead, to read which page or flow provides it.
