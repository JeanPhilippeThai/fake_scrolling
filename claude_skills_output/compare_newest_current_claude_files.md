# Design and docs: newest vs current

Compared on 2026-12-07. One new decision, D-233: the app launches in five languages (French, English, German, Spanish, Simplified Chinese).

## Docs

### Registre canonique – Fake scrolling (`registry.md`, rev 816 -> 817)
- **D-233 added**: « Cinq langues au lancement ». The app follows the phone's language, and falls back to English when that language is not one of the five; no language setting in the app. All interface text is translated; charabia (D-083, D-098, D-118), the bots' included (D-222), stays charabia in every language. The docs and the design stay in French, the reference language; the other four exist only in the code's translation files. The design does not change.

## Unchanged

Design canvas `fake-scrolling-app` (99 files); `conception-systeme.md`; `inventaire-des-ecrans.md`.
