# Next docs prompts

2026-12-01 · commit 7e61c5b · fingerprint bfa82b3f6ba1

Doc tests: all passed. The docs are at step 8, System design: the data model, the data flows, the threat model and the page contracts are written; one Major finding on the contracts is left.

## Doc tests
| Doc test | Output | Result |
| --- | --- | --- |
| test-design-and-docs-conformity | `claude_skills_output/design_and_docs_check_output.md` | Passed: 0 blocking, 1 Major, 24 Minor |

## Where the docs are
| Step | Status | Evidence |
| --- | --- | --- |
| 1 Design | Done | L1 passed; B1: 1 Minor |
| 2 Raw extraction | Done | L2, B2 passed |
| 3 Registry, 4 Check and arbitrate | Done | L3, B3 passed; L4, B4 not run (one platform) |
| 5 Flows | Done | L5, B5 passed |
| 6 Entities and states | Done | L6: 1 Minor (L6-05 passed: TLC green on every model); B6 passed |
| 7 NFRs | Done | L7, B7: 1 Minor each |
| 8 System design | Not done | L8, B8, B9, B10 passed; L9: 1 Minor; L10: 1 Major (L10-10) |

## Next prompts
1. **Prompt 8: sort the check's findings** (step 8), on finding #4 (L10-10) of `claude_skills_output/design_and_docs_check_output.md`: 122 of the 311 component names of the page contracts (`docs/pages/P-*.yaml`) are not the design's labels (for example C-03-12 « Liker le post » against « J’aime » in `Main.dc.html`, C-09-01 « Revenir aux discussions » against « Retour aux discussions »; 39 are the unlabelled « Grisage de l'appli » and « Temps d'utilisation »). The owner's question: align the design's labels on the contracts at the next redraw, or record a decision that the contract's name is the one the code uses (NFR-X-14). It produces: a decision in the registry, and either a redraw item or the contracts and design left as they are.
