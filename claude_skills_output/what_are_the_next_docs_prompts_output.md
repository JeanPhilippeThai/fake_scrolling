# Next docs prompts

2026-12-01 · commit 825b952 · fingerprint ff5f66698934

Doc tests: all passed. The docs are at step 8, System design: the data model, the data flows, the threat model and the page contracts are written; D-193 settled which name the screen reader says, and applying it to the contracts left two Major findings.

## Doc tests
| Doc test | Output | Result |
| --- | --- | --- |
| test-design-and-docs-conformity | `claude_skills_output/design_and_docs_check_output.md` | Passed: 0 blocking, 2 Major, 24 Minor |

## Where the docs are
| Step | Status | Evidence |
| --- | --- | --- |
| 1 Design | Done | L1 passed; B1: 1 Minor |
| 2 Raw extraction | Done | L2, B2 passed |
| 3 Registry, 4 Check and arbitrate | Done | L3, B3 passed; L4, B4 not run (one platform) |
| 5 Flows | Done | L5, B5 passed |
| 6 Entities and states | Done | L6: 1 Minor (L6-05 passed: TLC green on every model); B6 passed |
| 7 NFRs | Done | L7, B7: 1 Minor each |
| 8 System design | Not done | L8, B8, B9, B10 passed; L9: 1 Minor; L10: 2 Major (L10-10, findings #4 and #5) |

## Next prompts
1. **Prompt 8: sort the check's findings** (step 8), on findings #4 and #5 (L10-10) of `claude_skills_output/design_and_docs_check_output.md`. #5 (class B) first: D-193 says a name contains the words its element shows, but not whether that covers data (pseudo, légende, album name) and words that change with the state (« plus »/« moins », « Envoi du code… »); it decides 29 components; the report's question 2 offers three options (recommended: b, the fixed words in every state, data left out). Then #4 (class A): nine names miss the fixed words their element shows (C-01-06, C-27-06, C-12-13, C-28-02, C-32-02, C-17-05, C-22-03, C-22-04, C-22-05), fixed in `docs/pages/`. It produces: a decision in the registry, and the contracts corrected. Open questions: C-12-04: the album button shows « Récents » : son nom accessible doit-il le contenir (D-193) ?
