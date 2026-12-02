# Design and docs: newest vs current

Compared on 2026-12-02. Two new decisions: closing the Google or Apple window brings the person back to the sign-in page with no message (D-209), and the profile photo is chosen in the phone's own photo window, which never asks for gallery access (D-210). The rest carries D-197, D-199 and D-200 into the documents they reach (findings #28 to #30).

## Docs

### Registre canonique (`registry.md`, rev 669 -> 676)
- D-209 added: if the person closes the Google or Apple window (F-001, F-001.a), they're back on P-01 or P-33 as before the tap, with no message and every button working. The design doesn't change.
- D-210 added: « Choisir dans ta galerie » (F-058, P-18) opens the phone's photo window (PHPicker on iPhone, Android's photo picker), which never asks for gallery access. P-18 has no "access refused" state. The file error (P-18.a) stays. The design doesn't change.
- F-001: new UI state « fenêtre du fournisseur fermée par la personne : retour à P-01 ou P-33, sans message (D-209) ». The open question « Écran d'autorisation du fournisseur non dessiné » is closed.
- F-005: the description adds « ; sur Android, aussi le geste ou le bouton retour du système, sur toute page (D-200) ».
- F-044: the open question becomes « Vraie galerie (la demande d'accès est une fenêtre du système, D-197) ».
- F-058: the description adds that the gallery opens in the phone's photo window, without an access request (D-210). Its open question about gallery access is closed.

### Fake scrolling — inventaire des écrans (`inventaire-des-ecrans.md`, rev 197 -> 205)
- P-12.b's row is now named « Accès aux photos refusé (iPhone) », as in the registry, beside P-12.c (Android).
- P-01 Google and Apple, P-33 Google: the account is « choisi dans une fenêtre du système non dessinée (D-197) ; fenêtre fermée : retour sans message (D-209) », in place of « à confirmer ».
- P-12 « Choisir une photo ou une vidéo »: « la demande d'accès est une fenêtre du système, D-197 », and « accès refusé (P-12.b ; sur Android P-12.c, D-199) ».
- P-18 « Choisir dans sa galerie »: « choisie dans la fenêtre photo du téléphone, sans demande d'accès (D-210) ». « accès refusé non dessiné » is gone.

### Conception système (`conception-systeme.md`, rev 429 -> 437)
- FL-01: D-209 joins its decisions. The row for P-01.a now says that the person closes the provider window (not drawn, D-197) → back to P-01 or P-33, no message (D-209). In the list of open points, F-001 is marked settled.
- FL-03: the open point on F-044 and F-045 no longer lists gallery access, which is a system window (D-197).
- FL-11: D-210 joins its decisions. « Accès à la galerie refusé » on P-18 is now « Ne peut pas arriver » (D-210), and F-058 is marked settled.

## Unchanged

Design canvas `fake-scrolling-app`: all 93 files are the same as on claude.ai.
