# Design and docs: newest vs current

Compared on 2026-12-07. New flow FL-19 « Un bot accepte une invitation », with four owner choices: a new friend's empty conversation shows « Nouvel ami » and the time of acceptance in Messages, to be drawn (D-263); a bot accepts 5 s to 5 min after « Ajouter » (D-264); with the app open, the acceptance shows at once everywhere (D-265); the player's own account is never in « Ajouter un ami », and « Aucun compte trouvé. » shows only for a text that cannot be an identifier (D-266). Only the docs were imported: the design was not.

## Needs your answer

Nothing: no ID removed, nothing the repo drew was undone.

## Docs

### Registre canonique (`registry.md`, rev 935 -> 949)
- **D-263 « La ligne d'un nouvel ami dans Messages »** (new): while a new friend's conversation has no message, its P-08 row shows « Nouvel ami » then the time the bot accepted (« Nouvel ami · 14:32 »); app copy in the phone's language, not gibberish. To draw: F-037 now carries `design_a_mettre_a_jour: true`. Settles question 11 (finding #66).
- **D-264 « Le délai avant qu'un bot accepte une invitation »** (new): each « Ajouter » draws a random delay between 5 seconds and 5 minutes; it runs whether the app is open, in the background or closed.
- **D-265 « Un bot qui accepte pendant que l'appli est ouverte »** (new): with the app open, « Demandé » turns to « Ami » on P-11, the bell's badge lights up, the line is added to P-04 if it is open, and the conversation appears at the top of P-08, at once.
- **D-266 « Les résultats de « Ajouter un ami » »** (new): the player's own account never appears; « Aucun compte trouvé. » only when the text cannot start an identifier (a character an identifier never has, or more than 20 characters); a capital counts as its lowercase. Settles F-043's two open questions.
- **F-022**: the « invitation acceptée » state adds that, app open, it arrives at once and the badge lights up (D-265).
- **F-034**: the delay is « tiré au hasard entre 5 secondes et 5 minutes » (D-264), and shows at once with the app open (D-265). **F-034.a**: cancelling « efface la demande, sans prévenir le bot » (the old « et l'invitation du destinataire » was left from the online app), and cites D-264.
- **F-037**: the « nouvel ami » state shows « Nouvel ami » and the time of acceptance (D-263); `design_a_mettre_a_jour: true`.
- **F-043**: the player's account is never in the results (D-266); « Demandé » turns to « Ami » as soon as the bot accepts (D-265); « Aucun compte trouvé. » only for a text that cannot be an identifier (D-266); `questions_ouvertes` is now empty.
- Layout only: the end of `ids_retires` (DF-01 to F-019.b) now sits in its own YAML block, because the Claude Doc caps a code block at 65,536 characters. No ID moved in or out of `ids_retires`.

### Conception système (`conception-systeme.md`, rev 487 -> 489)
- **FL-19 « Un bot accepte une invitation »** (new): P-08 → P-11 → F-043 → « Ajouter » (F-034) → delay → the bot accepts (E-09 « ami », E-10 empty conversation, E-08 « invitation acceptée ») → the badge, P-04, P-08 and P-11. It describes the background job (the moment of acceptance is kept per request, and caught up on return to the foreground), 17 decision points and errors, and four registry gaps: no feature carries the acceptance, E-09 has no field for its moment, the friend count of E-01 is not written by F-034, and the « Nouvel ami » row is not drawn.

### Fake scrolling — inventaire des écrans (`inventaire-des-ecrans.md`, rev 223 -> 224)
- P-11 « Lire l'absence de résultat »: « Affiché seulement si la saisie ne peut pas être un identifiant (D-266) ; le compte du joueur n'est jamais dans les résultats », in place of « Affiché si rien ne correspond ».

## Unchanged

Design canvas `fake-scrolling-app`: not imported this time.
