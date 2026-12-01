# Next docs prompts

2026-12-01 · commit b79a00c · fingerprint 183b312719b5

Doc tests: all passed. The docs are at step 8, System design: D-194 settled which words a spoken name holds, and reading every contract by it left one Major finding on four contracts the change did not reach.

## Doc tests
| Doc test | Output | Result |
| --- | --- | --- |
| test-design-and-docs-conformity | `claude_skills_output/design_and_docs_check_output.md` | Passed: 0 blocking, 1 Major, 25 Minor |

## Where the docs are
| Step | Status | Evidence |
| --- | --- | --- |
| 1 Design | Done | L1 passed; B1: 1 Minor |
| 2 Raw extraction | Done | L2, B2 passed |
| 3 Registry, 4 Check and arbitrate | Done | L3, B3 passed; L4, B4 not run (one platform) |
| 5 Flows | Done | L5, B5 passed |
| 6 Entities and states | Done | L6: 1 Minor (L6-05 passed: TLC green on every model); B6 passed |
| 7 NFRs | Done | L7, B7: 1 Minor each |
| 8 System design | Not done | L8, B8, B9, B10 passed; L9: 1 Minor; L10: 1 Major, 1 Minor (L10-10, findings #4 and #5) |

## Next prompts
1. **Prompt 8: sort the check's findings** (step 8), on findings #4 (Major) and #5 (Minor) (L10-10) of `claude_skills_output/design_and_docs_check_output.md`, both class A, applying D-194 in `docs/pages/`. #4: give C-13-08 and C-13-12 the state name « Publication… » (P-13.a, P-13.c) and C-27-05 « Création du compte… » (P-27.a) in their `etats`, and name C-02-05 « Renvoyer le code dans <n> s ». #5: write « Réessayer » as `nom « Réessayer »` in C-21-05, C-22-06 and C-27-05, as C-01-05 does. Also, two leads from the same report that are not findings yet: C-01-06's straight apostrophe in « t'envoie », where the design has « t’envoie », which a test that searches by text would miss; and `<durée>` in C-22-03 and C-17-08, where D-194 writes `<n>`. It produces: the contracts corrected, then `registry_db.py check`.
