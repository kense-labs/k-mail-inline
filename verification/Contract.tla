---- MODULE Contract ----
\* sync: de67d3a32faae46e1fd9e071ef01053ecb13faaf
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@de67d3a
\* anchor accepted: verification/model.k:5@de67d3a
\* anchor post: verification/model.k:5@de67d3a
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {1,2,3}
Observed == {1,2,3}
PostOK == {1,2,3,4,5,6,7}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@de67d3a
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
