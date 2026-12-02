# Design and docs: newest vs current

Compared on 2026-12-02. Only « Conception système » changed: signing out on every phone (FL-11, F-076) now erases the account's passkeys (E-18, D-208), and both sign-outs erase the timer the phone keeps (E-14, D-150). The design did not change.

## Docs

### Conception système – Fake scrolling (`conception-systeme.md`, rev 437 -> 442)
- FL-11: decisions now include D-150 and D-208.
- FL-11 step 8a « Se déconnecter » (F-071) also writes « E-14 (dernier minuteur gardé sur ce téléphone effacé ; celui du compte reste sur le serveur, D-074, D-150) ».
- FL-11 step 8a' « Déconnecter tous les appareils » (F-076) also writes the same E-14 line and « E-18 (toutes les clés d'accès du compte effacées, D-208) ».
- FL-11 step 8b « Supprimer son compte » (F-063): E-18 joins the entities erased.
- TB-31 `minuteur_connu`: its `raison` says it is erased at sign-out by F-071 and F-076, not F-071 alone.

## Unchanged

Design canvas « Fake scrolling — app » (93 files); « Registre canonique – Fake scrolling » (rev 676); « Fake scrolling — inventaire des écrans » (rev 205).
