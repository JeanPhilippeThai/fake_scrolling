# Design and docs: newest vs current

Compared on 2026-12-02. A code sent to the Apple relay address of an account now opens that Apple account, in every doc that names the relay (D-202). The code boxes of P-02 fill in one go from the code the phone offers or a pasted code (D-211).

## Docs

### Registre canonique – Fake scrolling (`registry.md`, rev 676 -> 680)
- **D-177**: ends its relay sentence with « Complétée par D-202 : un code envoyé à l'adresse de relais ouvre le compte Apple qui l'a ».
- **D-211** (new): « Code par e-mail : rempli par le téléphone ». On P-02, a tap on the code the phone offers above the keyboard, or a pasted code, fills the 6 boxes at once and turns on « Se connecter ». The app never reads e-mails. The design does not change.
- **F-007**: new UI state « code proposé par le téléphone ou collé : les 6 cases remplies d'un coup, bouton actif (D-211) »; its open question on autofill now gives the answer and links to D-211.

### Conception système – Fake scrolling (`conception-systeme.md`, rev 442 -> 445)
- **FL-01**: the « Adresse vérifiée qui a déjà un compte » row adds « un code envoyé à l'adresse de relais d'un compte Apple ouvre ce compte (D-202) ».
- **TB-02**: `raison` adds « une adresse de relais Apple a aussi sa ligne e-mail, pour son seul compte (D-202) », which is where F-007 finds the account.
- **Threat model**: the « Prendre un compte avec une adresse qu'on n'a pas prouvée » row adds « un code envoyé au relais n'ouvre que le compte Apple qui l'a (D-202) ».

## Unchanged

Design canvas `fake-scrolling-app` (93 files); `inventaire-des-ecrans.md` (rev 205).
