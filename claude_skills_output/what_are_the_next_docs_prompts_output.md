# Next docs prompts

2026-12-02 · commit dbca7ac · fingerprint 2ac9a879a4cc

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
1. **Redraw F-081, then prompt 9** (step 4 of the design cycle). D-214: Mon compte (P-21) gets a « Clés d’accès » row: the account's keys, each with the manager that keeps it and its creation date, « Retirer » on each, and « Créer une clé d’accès », on iPhone and Android. Draw it in `claude_design/`, run prompt 9 on it (new IDs, F-081's flag cleared), then `publish-claude-design`. Open questions: F-081: Retirer une clé dans Mon compte : demander de confirmer ? Envoyer un e-mail d'alerte, comme pour une clé ajoutée (D-203) ?; F-081: TB-38 ne garde pas le gestionnaire de chaque clé (son AAGUID) : colonne à ajouter avec le dessin.
