---- MODULE SM_E_14 ----
(***************************************************************************)
(* SM-E-14 Minuteur de couleur (E-14). Diagram and rules: "Conception      *)
(* système", sections "Diagrammes d'états", SM-E-14, and FL-23.             *)
(*                                                                         *)
(* One phone plays (D-227, D-230): no server, no sync. The timer counts    *)
(* the time spent with the app in the foreground on a page of F-024,      *)
(* system windows included (D-075, D-287); it stops in the background,    *)
(* app closed, and while P-36 is open (D-278); P-27 has no timer yet      *)
(* (D-261, FL-18). At the end of each cycle the app loses 10 % of colour  *)
(* (F-024), down to black and white after 10 cycles (F-059).              *)
(*                                                                         *)
(* Abstractions:                                                           *)
(*  - Time is counted in whole minutes: one Tick is one minute of play.   *)
(*    The lengths F-060 offers (1 to 30 min) are whole minutes, so no     *)
(*    cycle end falls between two ticks.                                   *)
(*  - "Arrêté" is not stored (D-353): the timer counts when Counting      *)
(*    holds, and a Tick in any other state changes nothing.               *)
(*  - The grey is not stored either: it is cycles x 10 % (Grey); the time *)
(*    left is the length minus the time spent (Left).                     *)
(*  - The moment the app left the foreground (D-288) and the phone's      *)
(*    clock are abstracted: on each return, 4 h or more may have passed  *)
(*    or not, and the model tries both. Changing the phone's time is one  *)
(*    of these returns (FL-23).                                            *)
(*  - The free time (E-19) is abstracted: P-36 may open at any time from  *)
(*    the app (end of the free time, or from P-20, F-083) and close at    *)
(*    any time (purchase, restoration, its cross). SM_E_19 models it.     *)
(*  - With no profile (before "Commencer", after "Effacer mes données")   *)
(*    there is no timer: its values are kept at their start values and    *)
(*    no rule reads them.                                                  *)
(*                                                                         *)
(* Each rule is named after the business rule (BR) it will carry in the   *)
(* feature specs (BR-024-1 -> BR_024_1). The specs do not exist yet       *)
(* (step 9); "Conception système", SM-E-14, lists which BR each rule      *)
(* becomes.                                                                *)
(***************************************************************************)
EXTENDS Naturals

CONSTANTS
    Lengths,        \* the cycle lengths F-060 offers, in minutes
    StartLength,    \* the length of a new timer (2 min, D-114, D-243)
    MaxCycles       \* cycles to black and white (10, F-024)

VARIABLES
    profile,  \* TRUE once "Commencer" made the profile (E-01), so the timer
    cycles,   \* E-14 cycles écoulés, 0..MaxCycles
    spent,    \* E-14 temps passé appli ouverte dans le cycle en cours, minutes
    length,   \* E-14 durée du cycle, minutes
    screen    \* "P27" (no profile yet), "Jeu" (foreground on a page of F-024,
              \* system windows included, D-287), "P36" (P-36 open, covering
              \* the app or opened from P-20), "Fond" (background or closed)

vars == <<profile, cycles, spent, length, screen>>

Screens == {"P27", "Jeu", "P36", "Fond"}

Grey == cycles * 10                       \* E-14 pourcentage de gris
Left == length - spent                    \* E-14 temps restant
BlackAndWhite == cycles = MaxCycles       \* SM-E-14 "Noir et blanc"

\* SM-E-14 "En marche": the only state in which time counts.
Counting == profile /\ screen = "Jeu" /\ ~BlackAndWhite

TypeOK ==
    /\ profile \in BOOLEAN
    /\ cycles \in 0..MaxCycles
    /\ spent \in Nat
    /\ length \in Lengths
    /\ screen \in Screens

\* The first opening: P-27, no profile, no timer (FL-18).
Init ==
    /\ profile = FALSE
    /\ cycles = 0
    /\ spent = 0
    /\ length = StartLength
    /\ screen = "P27"

----------------------------------------------------------------------------
(* The profile *)

\* F-070 "Commencer": the timer is made, stopped, no cycle passed, 2 min
\* (D-114, D-243). P-03 shows, or P-36 covers it at once when the free time
\* is already over (D-261).
Start ==
    /\ ~profile
    /\ screen = "P27"
    /\ profile' = TRUE
    /\ cycles' = 0
    /\ spent' = 0
    /\ length' = StartLength
    /\ screen' \in {"Jeu", "P36"}

\* F-063 "Effacer mes données", on P-21: the timer goes with everything
\* else; the next profile makes a new one (D-114, D-226).
EraseAll ==
    /\ profile
    /\ screen = "Jeu"
    /\ profile' = FALSE
    /\ cycles' = 0
    /\ spent' = 0
    /\ length' = StartLength
    /\ screen' = "P27"

----------------------------------------------------------------------------
(* The timer *)

\* One minute passes, whatever the app does. The timer adds it to the
\* current cycle only when it counts (D-075, D-278, D-287); at the end of a
\* cycle the app loses one step of colour (F-024).
Tick ==
    /\ IF Counting
         THEN IF spent + 1 >= length
                THEN /\ cycles' = cycles + 1
                     /\ spent' = 0
                ELSE /\ spent' = spent + 1
                     /\ UNCHANGED cycles
         ELSE UNCHANGED <<cycles, spent>>
    /\ UNCHANGED <<profile, length, screen>>

\* F-060 on P-17: the arrows step through the lengths, and at 1 and 30 min
\* the arrow is greyed (F-060); the model lets one change reach any length,
\* which covers the arrows' steps. The cycles passed stay (D-076); the time spent in
\* the cycle counts: if it already reaches the new length, the cycle ends at
\* once, one step of grey, never more (D-286). In black and white the length
\* changes and the grey stays (D-288).
SetLength(l) ==
    /\ profile
    /\ screen = "Jeu"
    /\ l \in Lengths
    /\ l # length
    /\ length' = l
    /\ IF ~BlackAndWhite /\ spent >= l
         THEN /\ cycles' = cycles + 1
              /\ spent' = 0
         ELSE UNCHANGED <<cycles, spent>>
    /\ UNCHANGED <<profile, screen>>

\* F-061 "Réinitialiser" on P-17: cycle 1, 0 % grey, at once; the length
\* stays (F-061, D-077).
Reset ==
    /\ profile
    /\ screen = "Jeu"
    /\ cycles' = 0
    /\ spent' = 0
    /\ UNCHANGED <<profile, length, screen>>

----------------------------------------------------------------------------
(* The app *)

\* To the background, or closed, from anywhere: the time of the cycle and
\* the moment of leaving are kept (F-024, D-288).
Leave ==
    /\ screen # "Fond"
    /\ screen' = "Fond"
    /\ UNCHANGED <<profile, cycles, spent, length>>

\* Back to the foreground, or opened. With no profile, P-27 again. With a
\* profile, P-03 or the page left, or P-36 if the free time is over (D-259,
\* D-280). If 4 h or more passed since the app left the foreground, the
\* timer starts again at cycle 1 before the first page shows, the length
\* stays, P-36 or not (D-288); otherwise the cycle goes on where it was
\* (D-075).
Return ==
    /\ screen = "Fond"
    /\ IF ~profile
         THEN /\ screen' = "P27"
              /\ UNCHANGED <<cycles, spent>>
         ELSE /\ screen' \in {"Jeu", "P36"}
              /\ \E longAbsence \in BOOLEAN :
                    IF longAbsence
                      THEN /\ cycles' = 0
                           /\ spent' = 0
                      ELSE UNCHANGED <<cycles, spent>>
    /\ UNCHANGED <<profile, length>>

\* P-36 opens: the free time ends (F-083), or the player opens it from P-20.
\* The timer stops (D-278). A system window still open when the free time
\* ends is part of "Jeu" until the player finishes it (D-299).
OpenOffer ==
    /\ profile
    /\ screen = "Jeu"
    /\ screen' = "P36"
    /\ UNCHANGED <<profile, cycles, spent, length>>

\* P-36 closes: the purchase or the restoration is confirmed (F-083,
\* F-084), or its cross, when opened from P-20. The app is as grey as when
\* P-36 opened (D-278).
CloseOffer ==
    /\ screen = "P36"
    /\ screen' = "Jeu"
    /\ UNCHANGED <<profile, cycles, spent, length>>

----------------------------------------------------------------------------

Next ==
    \/ Start \/ EraseAll
    \/ Tick
    \/ \E l \in Lengths : SetLength(l)
    \/ Reset
    \/ Leave \/ Return \/ OpenOffer \/ CloseOffer

Spec == Init /\ [][Next]_vars

----------------------------------------------------------------------------
(* Rules. Each is named after the business rule it will carry. *)

\* BR-024-1 (F-024; D-076, D-286, D-288): the grey never rises more than one
\* step at a time, and it only goes down back to 0 %: with "Réinitialiser",
\* after 4 h without playing, or with a new profile.
BR_024_1 ==
    [][ /\ cycles' <= cycles + 1
        /\ cycles' < cycles => cycles' = 0 ]_vars

\* BR-024-2 (F-024, F-059): 10 cycles at most; in black and white the timer
\* no longer counts.
BR_024_2 ==
    /\ cycles <= MaxCycles
    /\ BlackAndWhite => spent = 0

\* BR-024-3 (F-024; D-075, D-261, D-278, D-287): the timer counts only with
\* the app in the foreground on a page of F-024, system windows included:
\* never in the background, app closed, on P-27 or with P-36 open.
BR_024_3 ==
    [][ (spent' > spent \/ cycles' > cycles) =>
            /\ profile /\ profile'
            /\ screen = "Jeu" /\ screen' = "Jeu" ]_vars

\* BR-060-1 (F-060; D-286): the cycle length is always one of the lengths
\* from 1 to 30 min, and the time spent in a cycle stays below its length:
\* a cycle a new length has already passed ends at once.
BR_060_1 ==
    /\ length \in Lengths
    /\ spent < length

\* BR-061-1 (F-061; D-077, D-288): when the timer goes back to cycle 1 with
\* a profile kept, by "Réinitialiser" or after 4 h without playing, the
\* length the player chose stays.
BR_061_1 ==
    [][ ( /\ profile /\ profile'
          /\ cycles' = 0 /\ spent' = 0
          /\ (cycles # 0 \/ spent # 0) ) => length' = length ]_vars
====
