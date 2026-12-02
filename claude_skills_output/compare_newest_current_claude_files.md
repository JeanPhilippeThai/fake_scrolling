# Design and docs: newest vs current

Compared on 2026-12-02. Three new decisions on the passkey sign-in: Android's back on P-33 and P-34 (D-212), a 32-byte challenge (D-213), and passkeys to create, list and remove in Mon compte (D-214, to draw). The design is unchanged.

## Docs

### Registre canonique – Fake scrolling (`registry.md`, rev 680 -> 685)
- **D-212** (new): on P-33, Android's back quits the app; on P-34, the back, a tap on the dimmed feed and a swipe down on the handle do what « Plus tard » does, except during the creation (P-34.a). The design does not change.
- **D-213** (new): the passkey challenge is 32 bytes (WebAuthn asks for at least 16).
- **D-214** (new): Mon compte (P-21) gets a « Clés d’accès » row: the account's keys, each with the manager that keeps it and its creation date, « Retirer » on each, and « Créer une clé d’accès ». To draw on both phones. Settles F-081's question.
- **F-081**: its « Plus tard » state names the gestures of D-212; its question is replaced by two new ones (confirm and alert on « Retirer »; the key manager's column in TB-38); `design_a_mettre_a_jour: true`.
- **D-197**: ends with « Précisée par D-202 : P-01 et ses états ont aussi leur version Android, P-33 ; Apple n'est plus sur Android. »
- **D-202**: ends with « Partout où un document renvoie à la connexion (P-01), Android ouvre P-33. »
- **P-34**: renamed « Accueil — panneau Proposition de clé d'accès », like the other panels over the feed.

### Fake scrolling — inventaire des écrans (`inventaire-des-ecrans.md`, rev 205 -> 206)
- **P-34**, « Remettre à plus tard »: the back, the dimmed feed and the handle do the same, except during the creation (D-212).

### Conception système – Fake scrolling (`conception-systeme.md`, rev 445 -> 449)
- **FL-01** and **FL-05**: P-33 joins the pages never greyed (P-01, P-33, P-02, P-27).
- **NFR-X-28**: sources « D-201, D-213 ».

## Unchanged

Design canvas `fake-scrolling-app` (93 files).
