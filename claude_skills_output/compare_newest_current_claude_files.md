# Design and docs: newest vs current

Compared on 2026-12-07. The registry records four owner choices about a bot accepting an invitation (D-255 to D-258), and F-043 loses its question on whether the same @ gives the same accounts. The design was not imported: it is left as it is.

## Docs

### Registre canonique – Fake scrolling (`registry.md`, rev 920 -> 927)
- New D-255 « Le délai d'un bot court aussi appli fermée »: the delay before a bot accepts runs with the app closed or in the background; at the next opening the notification and the new conversation are already there, dated from the acceptance. No system notification outside the app. The color timer still counts only open-app time (D-075).
- New D-256 « Demander à nouveau après une annulation »: a cancelled request is forgotten for good, the bot never accepts it; a new « Ajouter » starts a new random delay of a few seconds to a few minutes.
- New D-257 « La conversation vide d'un nouvel ami dans Messages »: the new empty conversation shows at the top of P-08, in normal type, with no blue dot.
- New D-258 « La même saisie donne les mêmes comptes fictifs »: the same letters on P-11 always give the same made-up accounts; requested ones show « Demandé », accepted ones « Ami ». Settles F-043's first open question, which is removed.
- F-022: the « invitation acceptée » state adds that, with the app closed, the line is there at the next opening, dated from the acceptance (D-255).
- F-034: the description adds « même appli fermée (D-255) ». F-034.a: adds « Le bot n'accepte jamais une demande annulée ; un nouvel « Ajouter » tire un nouveau délai (D-256) ».
- F-037: new state « nouvel ami : conversation vide en haut de la liste, sans gras ni point bleu (D-071, D-257) ».
- F-043: the description adds « La même saisie donne toujours les mêmes comptes (D-258) ».

## Unchanged

Fake scrolling — inventaire des écrans (`inventaire-des-ecrans.md`, rev 217); Conception système (`conception-systeme.md`, rev 481). Design canvas `fake-scrolling-app`: not imported this time, so not compared.
