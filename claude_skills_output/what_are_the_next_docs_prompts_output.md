# Next docs prompts

2026-12-09 · commit 0489831 · fingerprint baa3ca8807a9

Doc tests: all passed (0 blocking, 5 Major, 13 Minor). The docs are at step 1, Design: the « Vue par » panel P-37 has no loading or error state and no decision says it has none (#68). Step 5, Flows, follows: FL-18 to FL-23 are written, two of them have Major findings (#69, #70), and 33 features and 15 pages are in no flow yet.

## Doc tests
| Doc test | Output | Result |
| --- | --- | --- |
| test-design-and-docs-conformity | `claude_skills_output/design_and_docs_check_output.md` | Passed: ready for the code check, 0 blocking, 5 Major (#51, #68 to #71), 13 Minor |

## Where the docs are
| Step | Status | Evidence |
| --- | --- | --- |
| 1 Design | Not done | L1: #68 (Major, class B, question 12); L1-04 passed (D-289); B1 passed |
| 2 Raw extraction | Done | L2, B2 passed |
| 3 Registry, 4 Check and arbitrate | Done | L3, B3 passed; L4, B4 not run, one platform |
| 5 Flows | Not done | L5: #69, #70 (Major, FL-22); L5-05 passed (FL-19 to FL-23); B5 passed; 33 features and 15 pages in no flow |
| 6 Entities and states | Not done | L6, B6 not reached (D-220) |
| 7 NFRs | Not done | L7, B7 not reached (D-220) |
| 8 System design | Not done | L8 to L10, B8 to B10 not reached (D-220) |

## Next prompts
1. **Prompt 8 on #68** (step 1). Give it: finding #68 of `claude_skills_output/design_and_docs_check_output.md`, class B: P-37 « Vue par » (F-036) shows friends' generated photos (D-224), D-239 keeps loading and error states for lists and images, and P-37 has none and no decision says so. The owner's question is question 12 of the report (a: no state, a decision says so, recommended; b: P-28's states, D-067, written with no new artboard; c: two new drawn states, F-036 flagged `design_a_mettre_a_jour`). It produces: a decision, and F-036 and the inventory's P-37 section updated.
2. **Prompt 8 on #69, #70, #71** (step 5, and L12). Give it: those three findings of the report, all class A: F-036 gets E-08 in `entites` and « suppression » in `operations`, and FL-22's prose « F-036 lit, écrit et supprime » (#69); FL-22 step 3 writes « E-12 (revue par le joueur, à la fermeture de P-10, D-284) », and D-284 joins FL-22's decision list (#70, which also settles #74's D-284 part); F-078's question answered by D-276 is removed, and F-078 and F-052 say what D-276 decided (#71). It produces: the registry and « Conception système » fixed, imported and promoted.
3. **Prompt 5: flow FL-24 « Publier un post »** (step 5). Give it: P-12 (F-044, F-045, F-046, states P-12.a to P-12.c) → P-13 (F-047, F-068, F-049 through P-25, F-050 through P-26, F-072 through P-28, F-048 through P-24) → the post published on P-17 and in the feed; D-224 for the generated art, D-288 and FL-23 for the grey. It produces: the flow, its cases and the registry's gaps. Open questions: F-045: liste des albums; F-047: limite de longueur; F-048: liste limitée à 8 amis de démo, et seuls des amis peuvent être identifiés (E-09); F-072: liste vide quand on choisit « Amis proches » : P-28 s'ouvre-t-il, ou le choix est-il refusé ?
4. **Prompt 5: flow FL-25 « Rechercher des posts »** (step 5). Give it: P-14 (F-053, states P-14.a, P-14.b) → F-052 → P-15 (states P-15.a to P-15.c) → F-054 → P-16 (F-017, F-018, F-021), with D-139's search by seed, D-158 for the suggestions and D-276 for blocked accounts. It produces: the flow, its cases and the registry's gaps. Open questions: F-052: règle de la recherche par graine (D-139) : comment un texte devient une graine, ce que « proche » veut dire, et un post trop loin est-il écarté (P-15.b) ?
5. **Prompt 5: flow FL-26 « Modifier son profil »** (step 5). Give it: P-17 → F-056 → P-19, and P-17 → F-058 → P-18 (state P-18.a), back to P-17 (F-057, F-062). It produces: the flow, its cases and the registry's gaps.
