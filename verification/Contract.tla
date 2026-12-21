---- MODULE Contract ----
\* sync: 41c9e7ae47f3eebd998a6e209e7ecaac83c27357
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@41c9e7a
\* anchor accepted: verification/model.k:5@41c9e7a
\* anchor post: verification/model.k:5@41c9e7a
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {1,3}
Observed == {1,3}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@41c9e7a
Evaluate == /\ sample = 0
            /\ \E i \in 1..Cases :
                /\ sample' = i
                /\ accepted' = (i \in Observed)
                /\ post' = (i \in PostOK)
\* anchor Done: model-only — terminal observation
Done == /\ sample > 0
        /\ UNCHANGED vars
Next == Evaluate \/ Done
ContractHolds == (sample = 0) \/ ((accepted = (sample \in Expected)) /\ post)
====
