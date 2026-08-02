# Cycle 403-500 findings

## C-029: retained-zeta quotient

For a finite poset L and retained rows R, let Z_R be the retained zeta matrix.
The complete observable object is the image Z_R q. Two primitive vectors are
observationally equivalent exactly when their difference lies in ker(Z_R).
The identifiable quotient is therefore V^L/ker(Z_R), canonically isomorphic to
im(Z_R). Equal-signature merging describes repeated columns, but arbitrary
linear dependencies among distinct columns can create additional ambiguity.
This corrects the earlier suggestion that signature classes always describe
the entire kernel.

## C-030: rank-dependent amplification products

For a Boolean interval of rank k, every Möbius magnitude is one and the sum is
2^k. For a rank-k subspace interval over F_q, grouping lower subspaces by
codimension j gives the Gaussian-binomial identity

sum_j [k choose j]_q q^(j choose 2) = product_(i=0)^(k-1)(1+q^i).

These are exact amplification sums. No optimality claim is made for a specific
noise model.

## C-031: input-sensitive finite-poset cost

With the full order relation and topological order supplied, recurrence
inversion uses O(N^2) operator additions. With a Hasse DAG of N vertices and E
cover edges, repeated graph search builds reachability in O(N(N+E)) time and
O(N^2) bits before inversion. An implicit poset requires a separate oracle-cost
model. These are separate contracts, not one headline bound.

## Counterexample outcome

Distinct retained-zeta columns need not be linearly independent. Thus equality
of signatures is a sufficient visible source of merging but does not, by
itself, characterize every ambiguity for arbitrary retained families. The
manuscript and future exercises must use the kernel/image formulation as the
general statement.

## Evidence gate

Deterministic enumeration checks C-029 on all nonempty retained-row sets of
small Boolean lattices and verifies C-030 for small q and k. Novelty, external
application utility, sharp constants, and final naming remain open.
