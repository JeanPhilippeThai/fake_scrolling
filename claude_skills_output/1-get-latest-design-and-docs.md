# Design and docs: incoming vs current

Compared on 2026-12-16. Only "Conception système" changed: prompt 5 was redone on FL-27, FL-28 and FL-29 for F-087's mobile-data switch (D-387) and for the share image of a catalogue video (D-379, D-382 (4), D-386). The design is unchanged.

## Docs

### Conception système – Fake scrolling, onglet « Tab 1 » (`conception-systeme/01-tab-1.md`, rev 907 -> 924)
- **FL-27 Enregistrer et partager un post**: the image sent by « Partager ailleurs » is, for a video post of an invented account, a frame of its catalogue video taken from the cache, else the art of its seed (D-379, D-382 (4)). Step 8 now reads E-04 « pour une vidéo du catalogue, son fichier dans le cache ». The background work adds the frame capture by expo-video. The share sheet row and the P-07 / P-07.b row (« Partager ailleurs » greyed) now speak of « l'image à l'écran » not being ready, its art or its catalogue-video frame. The P-17 / P-40 tile and the P-09 card show, for an invented account's video, the image of its catalogue video, else the art of its seed (D-386). Decisions list adds D-379, D-382, D-386.
- **FL-28 Régler l'appli**: step 4 bis spells out the switch « Télécharger les vidéos avec les données mobiles », under « Carrousels de pause », grey at first, with « Sinon, seulement en Wi-Fi. » under its name (D-387). Step 2 reads E-17 « le thème et les deux interrupteurs ». F-087 now writes E-17 alongside F-066 and F-067. The end of the flow adds that the setting applies at once to catalogue downloads (FL-31). The switch of P-23 that hides pause carousels is now named « Carrousels de pause ». Decisions list adds D-387.
- **FL-29 Regarder un post en entier**: the P-30 / P-42 row names the switch « Carrousels de pause » (wording only).

## Unchanged

Design canvas "Fake scrolling — app" (56 files); Registre canonique (rev 1293); inventaire des écrans (rev 292); Conception système tabs « Modèle de menaces » and « Infrastructure » (rev 13).
