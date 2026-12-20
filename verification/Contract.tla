---- MODULE Contract ----
\* sync: a8a78a3c8082ba9c32436c300ee9e7d93b4cb2fd
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@a8a78a3
\* anchor accepted: verification/model.k:5@a8a78a3
\* anchor post: verification/model.k:5@a8a78a3
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {1,5,9,10,13,14,17,18,19}
Observed == {1,5,9,10,13,14,17,18,19}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@a8a78a3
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
