---- MODULE Contract ----
\* sync: 00c0992a5c4ba9671fd7afadb29aa586c40e2a11
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@00c0992
\* anchor accepted: verification/model.k:5@00c0992
\* anchor post: verification/model.k:5@00c0992
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {6,7}
Observed == {6,7}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@00c0992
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
