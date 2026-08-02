# Sprints 501-502 findings

The review gate confirmed the retained-zeta quotient after requiring its
coefficient space and linearity to be explicit. It also produced a minimal
example showing why signature collisions do not describe the full kernel.

On the Boolean rank-two lattice, retain the rows {1}, {2}, and top. All four
columns are distinct, yet

column(empty) - column({1}) - column({2}) + column(top) = 0.

The subspace formula is an absolute Möbius sum. It is not the unweighted number
of subspaces. For a codimension-j lower subspace, the magnitude is
q^(j choose 2), producing the weighted q-binomial product.

Novelty and final naming remain deferred.
