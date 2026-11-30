# Design and docs: newest vs current

Compared on 2026-11-30. The docs now describe removing a friend, blocking and unblocking an account, and cancelling a sent friend request (D-190 to D-192): two new pages (P-31, P-32), six new states, three new features (F-077 to F-079) and a variant (F-034.a). The design on claude.ai is the one the repo just published: no difference.

## Docs

### Registre canonique – Fake scrolling (`registry.md`, rev 590 -> 621)
- **D-190** « Retirer un ami, bloquer, débloquer : où et comment » : « ⋯ » in the conversation (P-09) and on each account found (P-11) opens the panel P-31, with a confirmation; the other account is never told; blocking erases the blocked account's likes and comments on the person's posts, the tags between them and the pending requests; removing a friend keeps them; the blocked account sees the person as if gone; « Bloqué » greyed in the blocker's search; unblocking from « Comptes bloqués » (P-32), without confirmation, friendship not restored.
- **D-191** « Annuler une demande d'ami » : a tap on « Demandé » cancels the request and the recipient's invitation, without telling them; failure P-11.e.
- **D-192**: prompt 9 on the redraw, lists the new IDs.
- New features **F-077** Retirer un ami (on the panel P-31 only: the « ⋯ » of P-09 and P-11 belongs to F-078), **F-078** Bloquer un compte, **F-079** Débloquer un compte; new variant **F-034.a** (cancel a request).
- New pages **P-31** « Messages — panneau Retirer ou bloquer » (state P-31.a) and **P-32** « Comptes bloqués » (states P-32.a to P-32.d); new state **P-11.e** « Annulation de la demande : erreur ».
- **F-034**: no longer flagged `design_a_mettre_a_jour`; its five open questions are settled; « Demandé » is now tappable.
- **F-043**: an account that blocked the signed-in one is not found; « Bloqué » shown for an account one blocked; its open question on blocked accounts is narrowed to private accounts.
- **F-052**: posts of an account that blocked the signed-in one never show in post search (D-190).
- New open questions: F-077 (what the other friend sees if the conversation is open when removed), F-078 (whether the blocker still sees the blocked account's public posts in search).
- **E-09** gains the status « bloqué par l'un des deux »; usage lists of E-01, E-03, E-04, E-05, E-06, E-08, E-09, E-10, E-11 and page lists of F-005, F-024, F-027, F-073, P-09, P-11, P-21 updated to match.

### Conception système – Fake scrolling (`conception-systeme.md`, rev 314 -> 354)
- **FL-04**: steps 3'' (cancel), 7 (block), 7' (remove), 8 (unblock), the new entry from Mon compte, and decision points for P-11, P-31, P-32.
- **FL-07**: step 8' (remove or block from the conversation) and its decision point.
- **SM-E-09**: new state Bloquée and transitions (F-034.a, F-077, F-078, F-079); a block goes one way only. **SM-E-10**: the conversation ends on F-077 or F-078.
- TLA+ rules row of SM-E-09 gains `D190_NothingBetweenBlocked` and `D190_OneWayBlock`.
- API group « Amis et notifications » carries F-077 to F-079 and FL-07; **DF-06 to DF-09, DF-22 to DF-25, DF-83, DF-84** list them. No new flow or table.
- **TB-15**: `statut` gains `bloquee`; `demandeur_id` is the one who blocked.
- **SM-E-08**: a notification is also deleted when its request is cancelled (F-034.a) or on a block (F-078). **NFR-X-7**: nothing of an account that blocked you is ever served; its test adds a blocked account.
- Threat model rows point to D-190 and F-077 to F-079; page contracts now run P-01 to P-32.

### Fake scrolling — inventaire des écrans (`inventaire-des-ecrans.md`, rev 176 -> 183)
- 32 screens and 71 states. New rows on P-09 (« ⋯ »), P-11 (« Bloqué », « ⋯ », « Demandé » cancels, P-11.e), P-21 (« Comptes bloqués »); new sections P-31 and P-32 with their states.

## Unchanged

Design canvas « Fake scrolling — app » (same 81 files as the repo).
