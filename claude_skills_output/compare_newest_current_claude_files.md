# Design and docs: newest vs current

Compared on 2026-12-01. Android phones get their own version of a screen only where the app's own words differ: P-12.c says « paramètres » where the iPhone says « réglages » (D-199). D-197 to D-200 record how Android and iPhone share the mobile design. The design was drawn in the repo and is not part of this import.

## Docs

### Registre canonique – Fake scrolling (`registry.md`, rev 624 -> 628)
- **D-197 added**: iOS and Android keep one mobile design. A page gets an Android version only where the app's own words or behavior differ. System windows are not drawn; on Android these are the Google account chooser, the Apple page in the browser, the Google Play payment sheet, the share sheet, the photo-access request, the fingerprint or code unlock, and Google Play for updates.
- **D-198 added**: « Continuer avec Apple » stays on P-01 under Android, signing in through a browser page.
- **D-199 added**: on Android, the photo-access-refused state says « …dans les paramètres du téléphone. » with « Ouvrir les paramètres »: new page P-12.c.
- **D-200 added**: Android's back gesture does what the page's back arrow, « Annuler » or « Fermer » does. On a main page without one, it returns to the feed; on the feed and on P-29, it leaves the app.
- **P-12.c added** (Accès aux photos refusé (Android), F-044); F-044 lists it in `pages` and `etats_ui`.

### Fake scrolling — inventaire des écrans (`inventaire-des-ecrans.md`, rev 183 -> 184)
- New row P-12.c, drawn in `Etat-P12-galerie-acces-refuse-android.dc.html`.

### Conception système – Fake scrolling (`conception-systeme.md`, rev 357 -> 358)
- FL-03's « Accès aux photos refusé » row adds « sur Android, P-12.c : « Ouvrir les paramètres » (D-199) ».
