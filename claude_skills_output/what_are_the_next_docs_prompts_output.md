# Next docs prompts

2026-11-27 · commit 6d380a1 · fingerprint 5e4e3e21d5e7

Doc tests: all passed. The docs are at step 8, System design: the data model and the data-flow graph are written; the page contracts and the threat model are next.

## Doc tests
| Doc test | Output | Result |
| --- | --- | --- |
| test-design-and-docs-conformity | `claude_skills_output/design_and_docs_check_output.md` | Passed: 0 blocking, 0 Major, 24 Minor |

## Where the docs are
| Step | Status | Evidence |
| --- | --- | --- |
| 1 Design | Done | L1 passed; B1: 1 Minor (leftover design code) |
| 2 Raw extraction | Done | L2, B2 passed |
| 3 Registry, 4 Check and arbitrate | Done | L3, B3 passed; L4, B4 not run (one platform) |
| 5 Flows | Done | FL-01 to FL-17 (FL-10 retired); L5, B5 passed |
| 6 Entities and states | Done | L6: 1 Minor (SM-E-02's table has no row for FL-16); B6 passed |
| 7 NFRs | Done | NFR-X-1 to NFR-X-21 (NFR-X-18 to NFR-X-21 added by D-178, D-179); L7, B7: 1 Minor each |
| 8 System design | Not done | Data model TB-01 to TB-36 (D-144, D-180) and data flows N-01 to N-14, DF-01 to DF-84 (D-151): L8, B8, B9 passed, L9 1 Minor; L9's threat-model half, L10 and B10 not reached |

## Next prompts
1. **Threat model** (step 8, no prompt). Write it in « Conception système », from the 82 sensitive flows of « Flux sensibles » (D-151, D-166), the crash-report path to N-14 (NFR-X-5), the stores N-01 to N-03, NFR-X-1 to NFR-X-9 and NFR-X-18 to NFR-X-21, and the sign-in decisions D-171 to D-180: for each sensitive flow and store, the threats, the protection and the NFR or decision that holds it. Open questions: L9-08 (check report question 1): keep the two dotted edges to N-14 outside the DF flows, as D-151 says, or add flows with no entity.
