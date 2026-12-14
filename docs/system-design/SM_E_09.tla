---- MODULE SM_E_09 ----
(***************************************************************************)
(* SM-E-09 Relation d'amitié, with the bots' expected gestures of SM-E-20  *)
(* (E-20 Geste attendu, D-352). Diagrams and rules: "Conception système",  *)
(* sections "Diagrammes d'états", SM-E-09 and SM-E-20.                      *)
(*                                                                         *)
(* One phone plays (D-227, D-230): no server, no sync. The player acts on  *)
(* the relation while the bots' gestures arrive in the background; with   *)
(* the app in the background, closed or covered by P-36, nothing runs and *)
(* the gestures whose moment passed are played on return (D-255, D-272).  *)
(*                                                                         *)
(* Abstractions:                                                           *)
(*  - An account with no relation is "Inconnu" (the diagram's "—"): the    *)
(*    phone keeps nothing of it (D-258).                                   *)
(*  - The gestures are of four kinds: "Accepter" (accept the player's      *)
(*    request, D-264), "Inviter" (invite the player, D-273), "DAmi" (any   *)
(*    gesture only a friend makes: reply, write first, react to a story,   *)
(*    publish, tag, send a post, D-270, D-271, D-273, D-346) and "Autre"   *)
(*    (a gesture any account the player has not blocked can make, such as  *)
(*    liking the player's comment on its post, D-271).                    *)
(*  - The random moment of a gesture is abstracted: any planned gesture   *)
(*    can come due at any time (Arrive).                                   *)
(*  - Gesture slots are reused once played or cancelled, so the state      *)
(*    space is finite while behaviours are unbounded.                      *)
(*  - "Ami proche" (D-060) and the notifications (E-08) are left out: no   *)
(*    rule below reads them.                                               *)
(*                                                                         *)
(* Each rule is named after the business rule (BR) it checks:              *)
(* BR_034_1 checks BR-034-1, written in the feature's spec                 *)
(* (docs/features/), and BR_X_1 checks BR-X-1, in the cross-cutting page   *)
(* (docs/cross-cutting.md). "Conception système", SM-E-09, lists them.     *)
(***************************************************************************)
EXTENDS Naturals, FiniteSets, TLC

CONSTANTS
    Accounts,      \* the fake accounts the model plays with
    Slots,         \* gesture slots of E-20, 1..n
    MaxPending     \* invitations waiting at once, at most (3, D-273)

VARIABLES
    rel,      \* E-09 statut: rel[a] for account a (SM-E-09)
    conv,     \* E-10: conv[a] TRUE when the conversation with a exists
    gState,   \* E-20 slot life: "Libre", "Prevu", "Echu" (moment passed, not yet
              \* played), and the two exits of SM-E-20, "Joue" and "Annule"
    gKind,    \* E-20 geste: "Accepter", "Inviter", "DAmi", "Autre", or "Aucun"
    gAcc,     \* E-20 compte fictif: the account that makes the gesture, or "Aucun"
    plays,    \* ghost: how many times the gesture in each slot was played
    app       \* "Ouverte" (foreground, P-36 not shown), "Fond" (background or
              \* closed), "Couverte" (P-36 covers it), "Retour" (catching up)

vars == <<rel, conv, gState, gKind, gAcc, plays, app>>

Statuses == {"Inconnu", "Demande", "EnAttente", "Ami", "Bloque"}
Kinds == {"Accepter", "Inviter", "DAmi", "Autre"}
AppStates == {"Ouverte", "Fond", "Couverte", "Retour"}

Live == {s \in Slots : gState[s] \in {"Prevu", "Echu"}}     \* SM-E-20 "Prévu"
Free == {s \in Slots : gState[s] \in {"Libre", "Joue", "Annule"}}
GesturesOf(a) == {s \in Live : gAcc[s] = a}
Pending == {a \in Accounts : rel[a] = "EnAttente"}

\* The number of friends on the profile is counted, never stored (D-159, D-353).
FriendCount == Cardinality({a \in Accounts : rel[a] = "Ami"})

TypeOK ==
    /\ rel \in [Accounts -> Statuses]
    /\ conv \in [Accounts -> BOOLEAN]
    /\ gState \in [Slots -> {"Libre", "Prevu", "Echu", "Joue", "Annule"}]
    /\ gKind \in [Slots -> Kinds \cup {"Aucun"}]
    /\ gAcc \in [Slots -> Accounts \cup {"Aucun"}]
    /\ plays \in [Slots -> 0..2]
    /\ app \in AppStates

Init ==
    /\ rel = [a \in Accounts |-> "Inconnu"]
    /\ conv = [a \in Accounts |-> FALSE]
    /\ gState = [s \in Slots |-> "Libre"]
    /\ gKind = [s \in Slots |-> "Aucun"]
    /\ gAcc = [s \in Slots |-> "Aucun"]
    /\ plays = [s \in Slots |-> 0]
    /\ app = "Ouverte"

----------------------------------------------------------------------------
(* E-20 helpers *)

\* The lowest free slot: TLC need not try every free slot.
NextSlot == CHOOSE s \in Free : \A t \in Free : s <= t

\* Plan gesture k of account a in slot s.
PlanIn(s, k, a) ==
    /\ gState' = [gState EXCEPT ![s] = "Prevu"]
    /\ gKind' = [gKind EXCEPT ![s] = k]
    /\ gAcc' = [gAcc EXCEPT ![s] = a]
    /\ plays' = [plays EXCEPT ![s] = 0]

\* Close the planned gestures: those in P are played (SM-E-20 "Prévu -> —
\* (joué)"), those in C are cancelled ("Prévu -> — (annulé)").
Settle(P, C) ==
    /\ gState' = [s \in Slots |-> IF s \in P THEN "Joue"
                                  ELSE IF s \in C THEN "Annule"
                                  ELSE gState[s]]
    /\ gKind' = [s \in Slots |-> IF s \in P \cup C THEN "Aucun" ELSE gKind[s]]
    /\ gAcc' = [s \in Slots |-> IF s \in P \cup C THEN "Aucun" ELSE gAcc[s]]
    /\ plays' = [s \in Slots |-> IF s \in P THEN plays[s] + 1 ELSE plays[s]]

CancelAll(S) == Settle({}, S)

----------------------------------------------------------------------------
(* The player's moves: only with the app open, P-36 not shown. *)

\* F-034 "Ajouter" on an unknown account: "Demandé", and the bot's "Accepter"
\* gesture planned 5 s to 5 min later (D-264, D-352). The account's planned
\* "Inviter" gesture, if any, is cancelled: it is no longer unknown (D-355).
Ask(a) ==
    /\ app = "Ouverte"
    /\ rel[a] = "Inconnu"
    /\ Free # {}
    /\ LET s == NextSlot
           inv == {t \in GesturesOf(a) : gKind[t] = "Inviter"}
       IN /\ gState' = [t \in Slots |-> IF t = s THEN "Prevu"
                                        ELSE IF t \in inv THEN "Annule"
                                        ELSE gState[t]]
          /\ gKind' = [t \in Slots |-> IF t = s THEN "Accepter"
                                       ELSE IF t \in inv THEN "Aucun"
                                       ELSE gKind[t]]
          /\ gAcc' = [t \in Slots |-> IF t = s THEN a
                                      ELSE IF t \in inv THEN "Aucun"
                                      ELSE gAcc[t]]
          /\ plays' = [plays EXCEPT ![s] = 0]
    /\ rel' = [rel EXCEPT ![a] = "Demande"]
    /\ UNCHANGED <<conv, app>>

\* F-034.a: a tap on "Demandé" forgets the request and cancels its "Accepter"
\* gesture: the bot never accepts it (D-256, D-352).
CancelRequest(a) ==
    /\ app = "Ouverte"
    /\ rel[a] = "Demande"
    /\ rel' = [rel EXCEPT ![a] = "Inconnu"]
    /\ CancelAll({s \in GesturesOf(a) : gKind[s] = "Accepter"})
    /\ UNCHANGED <<conv, app>>

\* F-028 "Accepter" on P-04, or F-034 "Ajouter" on P-11 for an account that
\* invited the player (D-073): friends at once, empty conversation (D-071).
AcceptInvitation(a) ==
    /\ app = "Ouverte"
    /\ rel[a] = "EnAttente"
    /\ rel' = [rel EXCEPT ![a] = "Ami"]
    /\ conv' = [conv EXCEPT ![a] = TRUE]
    /\ UNCHANGED <<gState, gKind, gAcc, plays, app>>

\* F-028.a "Refuser".
RefuseInvitation(a) ==
    /\ app = "Ouverte"
    /\ rel[a] = "EnAttente"
    /\ rel' = [rel EXCEPT ![a] = "Inconnu"]
    /\ UNCHANGED <<conv, gState, gKind, gAcc, plays, app>>

\* F-077 "Retirer de mes amis": the conversation is erased and the friend's
\* gestures are cancelled (D-186, D-352).
RemoveFriend(a) ==
    /\ app = "Ouverte"
    /\ rel[a] = "Ami"
    /\ rel' = [rel EXCEPT ![a] = "Inconnu"]
    /\ conv' = [conv EXCEPT ![a] = FALSE]
    /\ CancelAll({s \in GesturesOf(a) : gKind[s] = "DAmi"})
    /\ UNCHANGED app

\* F-078 "Bloquer", from any state but "Bloqué": request, invitation,
\* friendship, conversation and every expected gesture of the account are
\* erased (D-190, D-276, D-352).
Block(a) ==
    /\ app = "Ouverte"
    /\ rel[a] # "Bloque"
    /\ rel' = [rel EXCEPT ![a] = "Bloque"]
    /\ conv' = [conv EXCEPT ![a] = FALSE]
    /\ CancelAll(GesturesOf(a))
    /\ UNCHANGED app

\* F-079 "Débloquer": the relation is erased, the account is unknown again
\* (D-340, D-353).
Unblock(a) ==
    /\ app = "Ouverte"
    /\ rel[a] = "Bloque"
    /\ rel' = [rel EXCEPT ![a] = "Inconnu"]
    /\ UNCHANGED <<conv, gState, gKind, gAcc, plays, app>>

\* F-063 "Effacer mes données": everything goes, and every expected gesture
\* is cancelled (D-226, D-352). A new game starts at FL-18.
EraseAll ==
    /\ app = "Ouverte"
    /\ rel' = [a \in Accounts |-> "Inconnu"]
    /\ conv' = [a \in Accounts |-> FALSE]
    /\ CancelAll(Live)
    /\ UNCHANGED app

----------------------------------------------------------------------------
(* The phone plans the bots' gestures (SM-E-20 "— -> Prévu").              *)
(* Called by a gesture of the player, or by time (D-273): time runs in any *)
(* app state, so planning is allowed in all of them.                       *)

\* A gesture only a friend makes: a reply (D-270), a reaction to the
\* player's post or story (D-271), a first message after a new friendship,
\* a post, a story, a tag, a post sent (D-273, D-346).
PlanFriendGesture(a) ==
    /\ rel[a] = "Ami"
    /\ Free # {}
    /\ PlanIn(NextSlot, "DAmi", a)
    /\ UNCHANGED <<rel, conv, app>>

\* A gesture of any account not blocked, such as liking the comment the
\* player wrote on its post (F-030, D-271).
PlanOtherGesture(a) ==
    /\ app = "Ouverte"
    /\ rel[a] # "Bloque"
    /\ Free # {}
    /\ PlanIn(NextSlot, "Autre", a)
    /\ UNCHANGED <<rel, conv, app>>

\* An unknown account will invite the player (D-273).
PlanInvitation(a) ==
    /\ rel[a] = "Inconnu"
    /\ Free # {}
    /\ PlanIn(NextSlot, "Inviter", a)
    /\ UNCHANGED <<rel, conv, app>>

----------------------------------------------------------------------------
(* Playing a gesture (SM-E-20 "Prévu -> — (joué)"). The phone plays the    *)
(* player's feature that makes the same gesture (D-275): what it does     *)
(* depends only on the gesture's kind, not on the relation.               *)

Play(s) ==
    LET a == gAcc[s]
        otherInvites == {t \in GesturesOf(a) : gKind[t] = "Inviter"} \ {s}
    IN
    CASE gKind[s] = "Inviter" /\ Cardinality(Pending) >= MaxPending ->
            \* Already 3 invitations waiting: cancelled (D-273, D-352).
            /\ Settle({}, {s})
            /\ UNCHANGED <<rel, conv>>
      [] gKind[s] = "Inviter" ->
            \* F-034 played by the bot (D-275): "En attente". The account is
            \* no longer unknown: its other "Inviter" gestures are cancelled
            \* (D-355).
            /\ rel' = [rel EXCEPT ![a] = "EnAttente"]
            /\ Settle({s}, otherInvites)
            /\ UNCHANGED conv
      [] gKind[s] = "Accepter" ->
            \* F-034 played: friends, empty conversation (D-071, D-255).
            /\ rel' = [rel EXCEPT ![a] = "Ami"]
            /\ conv' = [conv EXCEPT ![a] = TRUE]
            /\ Settle({s}, {})
      [] OTHER ->
            \* A message lands in the friend's conversation, a like on a
            \* post: nothing of E-09 or of E-10's existence changes.
            /\ Settle({s}, {})
            /\ UNCHANGED <<rel, conv>>

\* The gesture's moment comes. App open: played at once, and the screen
\* changes without a gesture of the player (D-265). Otherwise it waits for
\* the return (D-255, D-272, D-352).
Arrive(s) ==
    /\ gState[s] = "Prevu"
    /\ IF app = "Ouverte"
         THEN Play(s)
         ELSE /\ gState' = [gState EXCEPT ![s] = "Echu"]
              /\ UNCHANGED <<rel, conv, gKind, gAcc, plays>>
    /\ UNCHANGED app

\* On return, every gesture whose moment passed is played, each dated of its
\* own moment (D-255, D-257). Their order is left free: the model tries all.
CatchUp(s) ==
    /\ app = "Retour"
    /\ gState[s] = "Echu"
    /\ Play(s)
    /\ UNCHANGED app

----------------------------------------------------------------------------
(* The app *)

\* To the background or closed, from the app or from P-36.
Leave ==
    /\ app \in {"Ouverte", "Couverte"}
    /\ app' = "Fond"
    /\ UNCHANGED <<rel, conv, gState, gKind, gAcc, plays>>

\* Back to the foreground or opened. If the free time is over, P-36 covers
\* the app and the gestures keep waiting (D-253, D-259, D-352).
Return ==
    /\ app = "Fond"
    /\ \E to \in {"Retour", "Couverte"} : app' = to
    /\ UNCHANGED <<rel, conv, gState, gKind, gAcc, plays>>

\* The free time ends while the app is open (F-083): P-36 covers it.
Cover ==
    /\ app = "Ouverte"
    /\ app' = "Couverte"
    /\ UNCHANGED <<rel, conv, gState, gKind, gAcc, plays>>

\* The game is unlocked on P-36 (F-084): back to the app, after catching up.
Uncover ==
    /\ app = "Couverte"
    /\ app' = "Retour"
    /\ UNCHANGED <<rel, conv, gState, gKind, gAcc, plays>>

\* Catching up done: the player sees the app again.
CaughtUp ==
    /\ app = "Retour"
    /\ \A s \in Slots : gState[s] # "Echu"
    /\ app' = "Ouverte"
    /\ UNCHANGED <<rel, conv, gState, gKind, gAcc, plays>>

----------------------------------------------------------------------------

Next ==
    \/ \E a \in Accounts :
          \/ Ask(a) \/ CancelRequest(a) \/ AcceptInvitation(a)
          \/ RefuseInvitation(a) \/ RemoveFriend(a) \/ Block(a) \/ Unblock(a)
          \/ PlanFriendGesture(a) \/ PlanOtherGesture(a) \/ PlanInvitation(a)
    \/ EraseAll
    \/ \E s \in Slots : Arrive(s) \/ CatchUp(s)
    \/ Leave \/ Return \/ Cover \/ Uncover \/ CaughtUp

Spec == Init /\ [][Next]_vars

\* The accounts are interchangeable: TLC checks one state of each permutation.
Symmetry == Permutations(Accounts)

----------------------------------------------------------------------------
(* Rules. Each is named after the business rule it will carry. *)

\* BR-034-1 (F-034; D-256, D-264, D-352): an account is "Demandé" if and only
\* if exactly one "Accepter" gesture is planned for it, and no "Accepter"
\* gesture is planned for any other account. So a cancelled request is never
\* accepted, and a request is accepted once.
BR_034_1 ==
    \A a \in Accounts :
        (rel[a] = "Demande") <=>
            (Cardinality({s \in GesturesOf(a) : gKind[s] = "Accepter"}) = 1)
    /\ \A s \in Live : gKind[s] = "Accepter" => rel[gAcc[s]] = "Demande"

\* BR-034-2 (F-034; D-265, D-255): with the app open, no gesture whose moment
\* passed is still waiting: P-11 shows the relation as it is, so a tap on
\* "Demandé" never targets a request already accepted.
BR_034_2 ==
    app = "Ouverte" => \A s \in Slots : gState[s] # "Echu"

\* BR-034-3 (F-034, F-028; D-273): never more than 3 invitations waiting.
BR_034_3 ==
    Cardinality(Pending) <= MaxPending

\* BR-034-4 (F-034; D-273, D-355): an "Inviter" gesture is only planned for an
\* account the player does not know: a bot never invites a player it is
\* already friends with, waiting for, or blocked by.
BR_034_4 ==
    \A s \in Live : gKind[s] = "Inviter" => rel[gAcc[s]] = "Inconnu"

\* BR-077-1 (F-077; D-071, D-186, D-352): a conversation exists exactly with
\* a friend, and only a friend has friend gestures planned.
BR_077_1 ==
    /\ \A a \in Accounts : conv[a] <=> rel[a] = "Ami"
    /\ \A s \in Live : gKind[s] = "DAmi" => rel[gAcc[s]] = "Ami"

\* BR-078-1 (F-078; D-190, D-352): a blocked account has no conversation and
\* no expected gesture. It has no request and no invitation either: an
\* account has one status at a time.
BR_078_1 ==
    \A a \in Accounts :
        rel[a] = "Bloque" => ~conv[a] /\ GesturesOf(a) = {}

\* BR-X-1 (E-20; D-352): a gesture is played once at most, and never after
\* it is cancelled.
BR_X_1 ==
    \A s \in Slots :
        /\ plays[s] <= 1
        /\ gState[s] \in {"Prevu", "Echu", "Annule"} => plays[s] = 0
====
