# Next docs prompts

2026-12-02 · commit dbca7ac · fingerprint b06bac9e70d5

Doc tests: all passed (0 blocking, 3 Major, 29 Minor). The docs are at step 5, Flows: FL-11 does not yet erase the passkeys that D-208 erases (#31). Steps 6 and 7 have only Minor findings, and step 8 has one Major (#36), plus one Major trace (#32).

## Where the docs are
| Step | Status | Evidence |
| --- | --- | --- |
| 1 Design | Done | L1 passed; B1 1 Minor |
| 2 Raw extraction | Done | L2, B2 passed |
| 3 Registry, 4 Check and arbitrate | Done | L3, B3 passed; L4, B4 not run, one platform |
| 5 Flows | Not done | L5: 1 Major (#31); B5 passed |
| 6 Entities and states | Done | L6: 1 Minor; B6 passed |
| 7 NFRs | Done | L7: 1 Minor; B7: 2 Minor |
| 8 System design | Not done | L10: 1 Major (#36); L8, L9 (1 Minor), B8, B9, B10 passed |

## Next prompts
1. **Prompt 8: sort the check's findings** (step 5), on #31 (Major, class A) of `claude_skills_output/design_and_docs_check_output.md`. In the flows Claude Doc, FL-11's step 8a' also writes « E-18 (toutes les clés d'accès du compte effacées, D-208) », step 8b adds E-18 to the entities erased, and D-208 joins FL-11's decisions. The same pass can add E-14 to step 8a' (a lead of the report: F-076 lists it, FL-11 does not).
2. **Prompt 8: sort the check's findings** (step 8), on #32 and #36 (Major, class A). #32: D-177 ends « Complétée par D-202 : un code envoyé à l'adresse de relais ouvre le compte Apple qui l'a », FL-01 line 50 and the threat model line 2242 say the same, and TB-02's `raison` says where F-007 finds the account from the relay address. #36: P-34's « Voir l'Accueil derrière » gets a comment in `P-34.yaml` or leaves the inventory. Open questions: F-007: Remplissage automatique depuis l'e-mail selon le téléphone.
3. **Prompt 8: sort the check's findings** (step 8), on the owner's questions 6 and 7 (#35, #38, Minor, class B), with the Minor class A fixes of the same sign-in work (#33, #34, #37). Question 6: what Android's back does on P-33, and what back, the handle and the dimmed feed do on P-34 (the check recommends quit on P-33, and « Plus tard » on P-34). Question 7: record « défi de 32 octets » in D-201, or drop the size from NFR-X-28. Open questions: F-081: Créer, voir ou retirer ses clés d'accès plus tard depuis Mon compte (P-21) ?
