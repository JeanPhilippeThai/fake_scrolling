# Design and docs: newest vs current

Compared on 2026-12-02. The docs now hold the « Clés d’accès » page of Mon compte (P-35, F-082, D-215, D-216) that the repo drew and published in this round; the design on claude.ai is the repo's, unchanged.

## Docs

### Registre canonique – Fake scrolling (`registry.md`, rev 685 -> 696)
- New page P-35 « Clés d'accès » and its states P-35.a to P-35.f; P-21 gains F-082; F-005, F-024 and F-073 cover P-35.
- New feature F-082 « Voir et retirer ses clés d'accès »: list with manager and creation date, « Retirer » after « Retirer cette clé ? », e-mail « Clé d’accès retirée de ton compte ».
- F-081 is also created from P-35 (P-35.e error, P-35.f « Ce téléphone a déjà une clé d’accès pour ton compte. »); its two questions are closed and it no longer carries design_a_mettre_a_jour.
- E-18 gains the manager of each key (AAGUID); E-01 and E-18 are used by F-082.
- D-215 (owner's choices: own page, confirmation, alert e-mail, one drawing for both phones, message when the key exists), D-216 (prompt 9) and D-217: a key from a manager the app does not know is named « Autre gestionnaire ».

### Fake scrolling — inventaire des écrans (`inventaire-des-ecrans.md`, rev 206 -> 209)
- 35 screens and 87 states; P-21 gets the « Voir ses clés d'accès » row; new section P-35 with its six states.

### Conception système – Fake scrolling (`conception-systeme.md`, rev 449 -> 473)
- FL-11 steps 7', 7'' and 7''' and seven P-35 error rows; FL-01's F-081 gap closed.
- TB-38 gains `aaguid`; F-082 on DF-05, DF-10 to DF-13, DF-66, DF-83, DF-84; NFR-X-29 and the threat rows cover the removal e-mail; the page contracts run to P-35.

## Unchanged

Design canvas « Fake scrolling — app » (claude.ai holds the repo's version, published in this round).
