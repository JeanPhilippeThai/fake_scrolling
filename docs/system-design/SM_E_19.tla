---- MODULE SM_E_19 ----
(***************************************************************************)
(* SM-E-19 Déblocage du jeu (E-19). Diagram and rules: "Conception        *)
(* système", sections "Diagrammes d'états", SM-E-19, and FL-21.             *)
(*                                                                         *)
(* One phone plays (D-227, D-230): no server, no sync. The only network   *)
(* is the phone's store, App Store or Google Play (D-253). The player     *)
(* plays 30 min for free, counted with the app in the foreground on any   *)
(* page but P-27, system windows included (D-075, D-261, D-287); then     *)
(* P-36 covers the app until the game is bought (F-083) or a purchase is  *)
(* restored (F-084). At each opening the app asks the store whether the   *)
(* game is bought, and follows its answer; with no answer, the last       *)
(* known state stays (D-280).                                              *)
(*                                                                         *)
(* Abstractions:                                                           *)
(*  - Time is counted in whole minutes: one Tick is one minute.           *)
(*  - The states of SM-E-19 are not stored: "Essai", "Essai fini" and     *)
(*    "Débloqué" follow from the two fields of E-19, the free time spent  *)
(*    and the unlock (Trial, TrialOver, Unlocked below).                   *)
(*  - A pending payment (P-36.c) is not kept in E-19 (D-280, D-353): it   *)
(*    is the store's, in the variable store, which E-19 never copies.     *)
(*  - The store is the environment: a purchase made on another phone or  *)
(*    by the family (D-259), a refund, a pending payment that ends, at    *)
(*    any time. The app learns it only when the store answers: at an      *)
(*    opening, on P-36 (purchase, restoration), or when a pending payment *)
(*    is confirmed with the app open (P-36.c).                             *)
(*  - A store that does not answer, a purchase cancelled in the store's   *)
(*    window, or a restoration that finds nothing (P-36.b, P-36.d) change *)
(*    nothing: they are stutter steps, left out.                           *)
(*  - "Jeu" is any page of the game with a profile but P-36; the store's  *)
(*    window of P-36.a is part of "P36". Leaving the app closes P-36      *)
(*    opened from P-20 and any system window: the model comes back to     *)
(*    "Jeu", or to P-36 if it must cover the app.                         *)
(*  - A reinstallation without the phone's backup (D-227) loses the       *)
(*    profile and the unlock, which the store gives back at the next     *)
(*    opening (D-280); on iPhone the free time spent stays, on Android it *)
(*    goes back to 0 (D-253). The model tries both.                        *)
(*                                                                         *)
(* Each rule is named after the business rule (BR) it will carry in the   *)
(* feature specs (BR-083-1 -> BR_083_1). The specs do not exist yet       *)
(* (step 9); "Conception système", SM-E-19, lists which BR each rule      *)
(* becomes.                                                                *)
(***************************************************************************)
EXTENDS Naturals

CONSTANTS
    FreeMinutes     \* the free time, in minutes (30, D-253)

VARIABLES
    used,     \* E-19 temps de jeu gratuit passé, minutes, 0..FreeMinutes
    unlocked, \* E-19 débloqué (oui/non), the last answer of the store
    profile,  \* TRUE once "Commencer" made the profile (E-01)
    screen,   \* "P27" (no profile), "Jeu" (a page of the game with a
              \* profile, P-36 aside), "P36" (P-36 open, P-36.a included),
              \* "Fenetre" (a system window over the game: camera, photos,
              \* share sheet, unlocking, D-287, D-299), "Fond" (background
              \* or closed)
    cross,    \* P-36 opened from P-20 shows its cross (F-083, D-259)
    asking,   \* the question of the opening waits for the store (D-280)
    store     \* the store's own state for the phone's store account:
              \* "none", "pending" (P-36.c) or "bought"

vars == <<used, unlocked, profile, screen, cross, asking, store>>

Screens == {"P27", "Jeu", "P36", "Fenetre", "Fond"}
StoreStates == {"none", "pending", "bought"}

\* The states of SM-E-19, from the fields of E-19.
Unlocked  == unlocked                                 \* "Débloqué"
TrialOver == ~unlocked /\ used = FreeMinutes          \* "Essai fini"
Trial     == ~unlocked /\ used < FreeMinutes          \* "Essai"

\* P-36 covers the app: open, without its cross.
Covers == screen = "P36" /\ ~cross

\* The free time counts: the app in the foreground with a profile, on a page
\* of the game, on P-36 or in a system window, never on P-27 (D-075, D-261,
\* D-279, D-287); and only while the game is not unlocked.
Counting == profile /\ screen \in {"Jeu", "P36", "Fenetre"} /\ Trial

TypeOK ==
    /\ used \in 0..FreeMinutes
    /\ unlocked \in BOOLEAN
    /\ profile \in BOOLEAN
    /\ screen \in Screens
    /\ cross \in BOOLEAN
    /\ asking \in BOOLEAN
    /\ store \in StoreStates

\* What shows once E-19 has changed, the app open: a page of the game
\* becomes P-36 when the free time is over (F-083, D-280); P-36 closes when
\* the game is unlocked (F-083, F-084), and loses its cross when the free
\* time ends while it is open (D-279). P-27 is never covered (D-261), and
\* a system window stays open until the player finishes it (D-299).
Fit(s, u, n) ==
    LET over == ~u /\ n = FreeMinutes IN
    CASE s = "Jeu" /\ over -> <<"P36", FALSE>>
      [] s = "P36" /\ u    -> <<"Jeu", FALSE>>
      [] s = "P36" /\ over -> <<"P36", FALSE>>
      [] OTHER             -> <<s, cross>>

\* The app is not installed yet. The store may already hold a purchase:
\* a new phone, the family's purchase (D-259, D-280).
Init ==
    /\ used = 0
    /\ unlocked = FALSE
    /\ profile = FALSE
    /\ screen = "Fond"
    /\ cross = FALSE
    /\ asking = FALSE
    /\ store \in {"none", "bought"}

----------------------------------------------------------------------------
(* The app *)

\* Opened, or back to the foreground: the app asks the store, without
\* showing anything (D-280). With no profile, P-27, never covered (D-261);
\* with one, the game, or P-36 over P-03 if the free time is over (D-259).
Return ==
    /\ screen = "Fond"
    /\ asking' = TRUE
    /\ screen' = IF ~profile THEN "P27"
                 ELSE IF TrialOver THEN "P36" ELSE "Jeu"
    /\ cross' = FALSE
    /\ UNCHANGED <<used, unlocked, profile, store>>

\* To the background, or closed, from anywhere; on P-36 that covers the app,
\* Android's back gesture does the same (D-259). A question still waiting
\* is asked again at the next opening.
Leave ==
    /\ screen # "Fond"
    /\ screen' = "Fond"
    /\ cross' = FALSE
    /\ asking' = FALSE
    /\ UNCHANGED <<used, unlocked, profile, store>>

\* The app is deleted and installed again, without the phone's backup
\* (D-227): no profile, no unlock until the store answers; the free time
\* spent stays on iPhone and comes back to 0 on Android (D-253).
Reinstall ==
    /\ screen = "Fond"
    /\ profile' = FALSE
    /\ unlocked' = FALSE
    /\ used' \in {used, 0}
    /\ UNCHANGED <<screen, cross, asking, store>>

\* F-070 "Commencer" on P-27: P-03 shows, or P-36 covers it at once when the
\* free time is already over (D-261).
Start ==
    /\ screen = "P27"
    /\ ~profile
    /\ profile' = TRUE
    /\ screen' = IF TrialOver THEN "P36" ELSE "Jeu"
    /\ cross' = FALSE
    /\ UNCHANGED <<used, unlocked, asking, store>>

\* F-063 "Effacer mes données", on P-21: the game's data goes, P-27 opens
\* for a new game (D-226); the free time spent and the unlock stay (D-253).
EraseAll ==
    /\ screen = "Jeu"
    /\ profile
    /\ profile' = FALSE
    /\ screen' = "P27"
    /\ UNCHANGED <<used, unlocked, cross, asking, store>>

\* A system window opens over the game, and closes: what P-36 must cover
\* shows at its close (D-287, D-299).
OpenWindow ==
    /\ screen = "Jeu"
    /\ screen' = "Fenetre"
    /\ UNCHANGED <<used, unlocked, profile, cross, asking, store>>

CloseWindow ==
    /\ screen = "Fenetre"
    /\ screen' = IF TrialOver THEN "P36" ELSE "Jeu"
    /\ cross' = FALSE
    /\ UNCHANGED <<used, unlocked, profile, asking, store>>

----------------------------------------------------------------------------
(* The free time *)

\* One minute passes, whatever the app does. The free time counts it only
\* when Counting holds; at 30 min, P-36 covers the page (F-083, D-259),
\* keeps P-36 opened from P-20 open without its cross (D-279), or waits
\* behind a system window (D-299).
Tick ==
    /\ IF Counting
         THEN /\ used' = used + 1
              /\ LET f == Fit(screen, unlocked, used + 1) IN
                   /\ screen' = f[1]
                   /\ cross' = f[2]
         ELSE UNCHANGED <<used, screen, cross>>
    /\ UNCHANGED <<unlocked, profile, asking, store>>

----------------------------------------------------------------------------
(* P-36 *)

\* The line « Débloquer le jeu complet » of P-20, before the end of the free
\* time: P-36 with its cross (F-083, D-259).
OpenOffer ==
    /\ screen = "Jeu"
    /\ Trial
    /\ screen' = "P36"
    /\ cross' = TRUE
    /\ UNCHANGED <<used, unlocked, profile, asking, store>>

\* Its cross, or Android's back gesture, when P-36 has one (D-259).
CloseOffer ==
    /\ screen = "P36"
    /\ cross
    /\ screen' = "Jeu"
    /\ cross' = FALSE
    /\ UNCHANGED <<used, unlocked, profile, asking, store>>

\* « Débloquer pour 2,99 € » (F-083) and the store's window (P-36.a). The
\* store confirms the purchase: the game is unlocked, P-36 closes. Or the
\* payment is pending (P-36.c): nothing changes in E-19 (D-280, D-353).
\* No new purchase while a payment is pending: P-36.c replaces the button.
Buy ==
    /\ screen = "P36"
    /\ store # "pending"
    /\ \/ /\ store' = "bought"
          /\ unlocked' = TRUE
          /\ screen' = "Jeu"
          /\ cross' = FALSE
       \/ /\ store = "none"
          /\ store' = "pending"
          /\ UNCHANGED <<unlocked, screen, cross>>
    /\ UNCHANGED <<used, profile, asking>>

\* « Restaurer l'achat » (F-084): the store finds the purchase, the game is
\* unlocked, P-36 closes. Finding nothing (P-36.d) changes nothing.
Restore ==
    /\ screen = "P36"
    /\ store = "bought"
    /\ unlocked' = TRUE
    /\ screen' = "Jeu"
    /\ cross' = FALSE
    /\ UNCHANGED <<used, profile, asking, store>>

----------------------------------------------------------------------------
(* The store *)

\* The store answers the question of the opening, whenever it comes: the
\* game is unlocked if and only if the store holds the purchase; a refund
\* locks it again, and P-36 covers the app if the free time is over
\* (D-280). A pending payment is not a purchase. With no answer, the last
\* known state stays (D-280).
Answer ==
    /\ asking
    /\ screen # "Fond"
    /\ asking' = FALSE
    /\ \/ /\ unlocked' = (store = "bought")
          /\ LET f == Fit(screen, store = "bought", used) IN
               /\ screen' = f[1]
               /\ cross' = f[2]
       \/ UNCHANGED <<unlocked, screen, cross>>
    /\ UNCHANGED <<used, profile, store>>

\* The store confirms a pending payment while the app is open: the game is
\* unlocked at once, and P-36 closes (F-083, P-36.c).
ConfirmPending ==
    /\ store = "pending"
    /\ screen # "Fond"
    /\ store' = "bought"
    /\ unlocked' = TRUE
    /\ LET f == Fit(screen, TRUE, used) IN
         /\ screen' = f[1]
         /\ cross' = f[2]
    /\ UNCHANGED <<used, profile, asking>>

\* What the store does without telling the app now: a pending payment ends
\* (confirmed or failed); a purchase made on another phone or by the
\* family; a refund. The app learns it at an opening (D-280).
StoreChanges ==
    /\ \/ store = "pending" /\ store' \in {"none", "bought"}
       \/ store = "none" /\ store' = "bought"
       \/ store = "bought" /\ store' = "none"
    /\ UNCHANGED <<used, unlocked, profile, screen, cross, asking>>

----------------------------------------------------------------------------

Next ==
    \/ Return \/ Leave \/ Reinstall
    \/ Start \/ EraseAll \/ OpenWindow \/ CloseWindow
    \/ Tick
    \/ OpenOffer \/ CloseOffer \/ Buy \/ Restore
    \/ Answer \/ ConfirmPending \/ StoreChanges

Spec == Init /\ [][Next]_vars

----------------------------------------------------------------------------
(* Rules. Each is named after the business rule it will carry. *)

\* BR-083-1 (F-083; D-259, D-261, D-279, D-299): with the app open on a page
\* of the game, P-36 covers it if and only if the state is "Essai fini";
\* P-27 is never covered; P-36 is never open once the game is unlocked.
\* A system window keeps the end of the free time behind it (D-299).
BR_083_1 ==
    /\ (profile /\ screen \in {"Jeu", "P36"}) => (Covers <=> TrialOver)
    /\ screen \in {"Jeu", "P36", "Fenetre"} => profile
    /\ ~profile /\ screen # "Fond" => screen = "P27"
    /\ screen = "P36" => ~Unlocked
    /\ cross => screen = "P36"

\* BR-083-2 (F-083; D-075, D-253, D-261, D-287): the free time counts one
\* minute at a time, only with the app in the foreground with a profile,
\* never on P-27, in the background or closed, and only while the game is
\* not unlocked; it never goes past 30 min.
BR_083_2 ==
    /\ used <= FreeMinutes
    /\ [][ used' > used =>
             /\ used' = used + 1
             /\ profile /\ screen \in {"Jeu", "P36", "Fenetre"}
             /\ ~unlocked ]_vars

\* BR-083-3 (F-083; D-253): the free time spent never goes back, but for a
\* reinstallation on Android, which gives back the 30 min.
BR_083_3 ==
    [][ used' < used => /\ used' = 0
                        /\ screen = "Fond" /\ screen' = "Fond"
                        /\ ~profile' ]_vars

\* BR-083-4 (F-083, F-084; D-280, D-353): the game is unlocked only when
\* the store holds the purchase: a pending payment never unlocks it, and
\* the game locks again only when the store says the purchase is gone, or
\* on a reinstallation, until the store answers.
BR_083_4 ==
    /\ [][ unlocked' /\ ~unlocked => store' = "bought" ]_vars
    /\ [][ ~unlocked' /\ unlocked =>
             \/ store # "bought"
             \/ (screen = "Fond" /\ ~profile') ]_vars

\* BR-063-1 (F-063; D-226, D-253): « Effacer mes données » changes nothing
\* in E-19: the free time spent and the unlock stay.
BR_063_1 ==
    [][ (profile /\ ~profile' /\ screen' = "P27") =>
            /\ used' = used
            /\ unlocked' = unlocked ]_vars
====
