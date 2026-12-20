---- MODULE Contract ----
\* sync: 85bd7dfb84342ba9a0c4511881e167055bb2b00e
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@85bd7df
\* anchor accepted: verification/model.k:5@85bd7df
\* anchor post: verification/model.k:5@85bd7df
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {13,14,15,16}
Observed == {13,14,15,16}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@85bd7df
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
