# Design and docs: newest vs current

Compared on 2026-11-29. Sign-in is hardened by ten new decisions (D-171 to D-180): no passkeys, session tokens that expire, a « Déconnecter tous les appareils » button, an email alert on a new phone, the phone's unlock before deleting an account, one account per verified email, and limits on login codes. The repo drew the four features this touches (F-003, F-007, F-008 and the new F-076) and published them to claude.ai; D-181 records it and no feature waits for a drawing.

## Docs

### Registre canonique – Fake scrolling (`registry.md`, rev 563 -> 587)
- **D-171** added, « Connexion : pas de passkeys »: sign-in stays the email code, Google or Apple; no passkey, no password, no second factor.
- **D-172** added, « Jetons de session »: a 15-minute access token and a refresh token that changes at each use; an old refresh token presented more than 30 s after its replacement closes that phone's session. Tokens are kept hashed on the server.
- **D-173** added, « Session fermée après 90 jours sans usage »: the app then opens on P-01, with no message; what was waiting to be sent is kept (D-104).
- **D-174** added, « Déconnecter tous les appareils »: new feature **F-076** on P-21, under « Se déconnecter »; one tap, no confirmation, closes every session of the account, this phone included, and opens P-01. New page state **P-21.b**, « La déconnexion n’a pas abouti. Vérifie ta connexion et réessaie. ». Drawn (D-181).
- **D-175** added, « Alerte par e-mail : connexion sur un nouveau téléphone »: subject « Nouvelle connexion à ton compte »; the phone is recognised by a random identifier kept in its secure storage. Nothing to draw.
- **D-176** added, « Supprimer son compte : déverrouillage du téléphone »: « Supprimer définitivement » (F-063) first asks for Face ID, fingerprint or the phone's code; cancelled or failed, nothing is deleted and no message shows. F-063 gains this in its description and a UI state.
- **D-177** added, « Un compte par adresse e-mail vérifiée »: the email code, Google (verified address) and Apple (real address) open the same account; an Apple relay address never links.
- **D-178** added, « Vérifications du serveur à la connexion »: Google and Apple identity tokens are checked (signature, aud, iss, exp, nonce); a code is used once and compared in constant time; the security target is OWASP MASVS level 1.
- **D-179** added, « Limites sur les codes de connexion »: 5 codes per hour per address, 10 per phone, 30 per IP address; after 10 wrong codes in a row an address waits 15 min, then 1 h, then 24 h. The app shows « Trop de demandes. Réessaie dans 15 min. » with the real wait: new page states **P-01.f** and **P-02.c**. The server keeps only fingerprints, 24 h at most, which makes D-149 more precise. **F-003**, **F-007** and **F-008** gain the state. Drawn (D-181).
- **D-180** added, « Modèle de données : sessions, téléphones connus, limites »: the model grows to 36 tables.
- **D-181** added, « Prompt 9 : états de connexion et « Déconnecter tous les appareils » dessinés »: artboards `Etat-P01-code-limite.dc.html` (P-01.f), `Etat-P02-code-attente.dc.html` (P-02.c), `Etat-P21-deconnexion-echec.dc.html` (P-21.b) and the new button in `Profile.dc.html`; F-076 has no sending state.
- **E-02** gains four fields (tokens, last use of the session, phones already used and alert address, counters and imposed wait) and is used by F-076; **E-14** is used by F-076; **P-21** lists F-076.

### Conception système – Fake scrolling (`conception-systeme.md`, rev 256 -> 300)
- **FL-01**: six new cases (too many codes → P-01.f; 10 wrong codes or too many resends → P-02.c; identity token refused → P-01.b; verified address already tied to an account → same account; known account on a new phone → alert email; session closed by the server → P-01 without a message).
- **FL-11**: new step 8a' « Déconnecter tous les appareils » (F-076); the phone's unlock before deletion; four new cases (unlock cancelled, P-21.b, pending sends kept, other phones go to P-01).
- **FL-16**: two new steps, closing sessions unused for 90 days and erasing limit counters after 24 h.
- **SM-E-02**: Session ouverte → Déconnecté also on F-076, 90 days without use, or an old token; a row for P-02.c. No new state.
- **NFR-X-8** now says a code is used once and compared in constant time. **NFR-X-18** (code limits), **NFR-X-19** (tokens and 90 days), **NFR-X-20** (identity token checks) and **NFR-X-21** (MASVS level 1) added.
- **Data model**: **TB-05** gains `acces_hash`, `acces_expire_le`, `ancien_hash`, `remplace_le`, `telephone_id`, `utilisee_le`; **TB-32** gains `jeton_acces`; **TB-02** gains `adresse_email`; new tables **TB-34** `telephones_connus`, **TB-35** `limites_connexion`, **TB-36** `identifiant_telephone`.
- **Data flows**: F-076 added to DF-06, DF-08, DF-10, DF-12, DF-71, DF-75, DF-76, DF-77, DF-81 to DF-84; F-001 and F-007 added to DF-05 and DF-66 (the alert email). No new flow.

### Fake scrolling — inventaire des écrans (`inventaire-des-ecrans.md`, rev 170 -> 176)
- 64 page states instead of 61: **P-01.f**, **P-02.c** and **P-21.b** added to the tables of their pages, with their artboards.
- **P-21**: new element « Déconnecter tous les appareils »; « Supprimer définitivement » now asks for the phone's unlock first (D-176).
- **P-01**, **P-02**: « Recevoir un code », « Se connecter » and « Renvoyer le code » list the new state.

## Unchanged

Canvas `fake-scrolling-app`: claude.ai holds the repo's drawings, published in this round.
