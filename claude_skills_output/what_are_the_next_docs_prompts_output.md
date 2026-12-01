# Next docs prompts

2026-12-01 · commit 266e772 · fingerprint 12363afb64cc

Doc tests: all passed. The docs are at step 8, System design: D-197 to D-200 settled how iOS and Android share the mobile design, and carrying them through the docs left one Major finding (#27, T-04, on L9's data flows) and three Minor ones (#28 to #30).

## Doc tests
| Doc test | Output | Result |
| --- | --- | --- |
| test-design-and-docs-conformity | `claude_skills_output/design_and_docs_check_output.md` | Passed: 0 blocking, 1 Major, 27 Minor |

## Where the docs are
| Step | Status | Evidence |
| --- | --- | --- |
| 1 Design | Done | L1 passed (D-197 answers L1-01); B1: 1 Minor |
| 2 Raw extraction | Done | L2, B2 passed |
| 3 Registry, 4 Check and arbitrate | Done | L3, B3 passed; L4, B4 not run (one platform) |
| 5 Flows | Done | L5, B5 passed |
| 6 Entities and states | Done | L6: 1 Minor; B6 passed |
| 7 NFRs | Done | L7, B7: 1 Minor each |
| 8 System design | Not done | L8, L10, B8, B9, B10 passed; L9: 1 Minor; T-04 #27 (Major) reaches L9's flows DF-62, DF-63 and the threat model |

## Next prompts
1. **Prompt 8: sort the check's findings** (step 8), on findings #27 (Major, class B) and #28 to #30 (Minor, class A) of `claude_skills_output/design_and_docs_check_output.md`. #27: how Apple's sign-in in a browser page (D-198) comes back to the Android app: question 5 of the report (recommended: Apple answers the server, which hands the session to the app through an Android App Link; new flow, DF-62 and DF-63 updated, a threat-model row). #28: mark as system windows, not drawn (D-197), the provider screens and the photo-access request in F-001's and F-044's questions, inventory lines 25 and 313, « Conception système » lines 38 and 70. #29: add P-12.c beside P-12.b on inventory line 313. #30: carry D-200 (Android back gesture) into F-005. Leads to settle with them: P-12.b's name now means the iPhone state; F-058's open question on a refused gallery (if it reuses F-044's state, P-18 needs D-199's words). It produces: the Claude Docs edited, imported and promoted, then `registry_db.py check`. Open questions: F-058: Autorisation d'accès à la galerie ; si elle est refusée, même état que F-044 (D-034) ?
