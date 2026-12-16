# Design and docs: incoming vs current

Compared on 2026-12-16. D-375 settles Q-18, which held the details of the downloaded video feed (D-374). It adds the feature F-087, the mobile-data switch on P-23, which is still to be drawn. The design did not change.

## Docs

### Registre canonique – Fake scrolling (`registry.md`, rev 1273 -> 1278)
- **D-375 « Le fil de vidéos téléchargées : cache, réglage, hébergeur, catalogue »** (added). It settles Q-18:
  - The video cache takes 100 MB at most. When it is full, the video watched longest ago goes first.
  - The switch « Télécharger les vidéos avec les données mobiles » is off at first and sits on P-23.
  - The host is Cloudflare R2, behind our own domain, paid by the beta at the latest. Before that, a fake host on the computer is enough.
  - The catalogue at launch holds 1,000 to 2,000 loops of 5–15 s, 720 × 1280, about 1 MB each. The phone reads its list again at each opening.
  - The photos of the invented accounts stay drawn by the phone.
  - Each catalogue video has a seed, which places it in search. Without the file, the phone draws art from the same seed.
  - The videos of kept posts stay in the cache first.
- **F-087 « Télécharger les vidéos avec les données mobiles »** (added). It is on P-23, reads and writes E-17, and its states are green when on and grey when off. It carries `design_a_mettre_a_jour: true`.
- **P-23**: lists F-087.
- **E-17**: new field « vidéos avec les données mobiles (oui/non, non au départ) »; it is used by F-087.
- **E-04**: new field « vidéo du catalogue, pour un compte fictif : son identifiant ; la graine est alors celle de la vidéo du catalogue ».

### Conception système – Fake scrolling, onglet « Tab 1 » (`conception-systeme/01-tab-1.md`, rev 787 -> 801)
- **FL-28 Régler l'appli**: P-23 now also sets the download of videos with mobile data (F-087). New step « 4 bis. Interrupteur « Télécharger les vidéos avec les données mobiles » », which reads and writes E-17. D-375 is added to its decisions.
- **TB-57 preferences**: new column `videos_donnees_mobiles` (`INTEGER CHECK (videos_donnees_mobiles IN (0, 1))`). The entities table says « Trois réglages (F-066, F-067, F-087) ».
- **DF-93 to DF-100** (screen, touch and base flows of the two apps): also carry F-087.

## Unchanged

Design canvas `fake-scrolling-app` (56 files); `inventaire-des-ecrans.md`; `conception-systeme/` « Modèle de menaces » and « Infrastructure » (reused).
