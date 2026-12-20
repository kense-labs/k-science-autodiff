---- MODULE Contract ----
\* sync: 82f1fbf6eb3ea93d7f11f1c95e41eb1bd69036f0
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:6@82f1fbf
\* anchor accepted: verification/model.k:6@82f1fbf
\* anchor post: verification/model.k:6@82f1fbf
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {1,2,3,4,5,6,8,9,10,11,12}
Observed == {1,2,3,4,5,6,8,9,10,11,12}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:6@82f1fbf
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
