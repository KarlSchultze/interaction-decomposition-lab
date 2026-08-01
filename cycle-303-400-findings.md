# Cycle 303-400 findings

This record distinguishes proved statements, executable checks, and open claims.

## C-025: observation-signature coarsening

Let a finite poset have top element `1`, exact cumulative operators
`P_x = sum_{y <= x} Q_y`, and a retained family `R` containing `1`. Define
`s_R(y) = (1[y <= x])_(x in R)`. The retained observations determine exactly
the sums `Q_[a] = sum_{s_R(y)=a} Q_y`: each retained `P_x` is the sum of those
signature classes whose `x` coordinate is one, and equal signatures cannot be
separated by any retained equation. This is an identifiability statement, not
a claim that arbitrary retained families inherit a lattice.

For approximate components with `||Q_y(E)-Q_y(P)|| <= eta_y`, every exact
signature class `A` obeys

`||sum_(y in A) Q_y(E) - sum_(y in A) Q_y(P)|| <= sum_(y in A) eta_y`.

There is no notion of a nearly equal binary signature in this claim.

## C-026: finite branch stars

Let `Z,U_1,...,U_m` be mutually independent finite random variables. Put
`G_0=sigma(Z)`, `G_i=sigma(Z,U_i)`, and `G_top=sigma(Z,U_1,...,U_m)`. Conditional
expectations satisfy `E_i E_j = E_0` for distinct branches. Comparable pairs
are automatic from nesting. The proof checks product functions and extends by
linearity; independence integrates out `U_i` and `U_j` separately. This is a
star-system theorem, not a classification of all commuting information
systems.

## C-027: useful stability budgets

If component perturbations are bounded by `epsilon_y`, inversion gives the
target-dependent budget `sum_(y<=x) |mu(y,x)| epsilon_y <= delta`. Under a
uniform error this becomes `epsilon <= delta/M_x`, where
`M_x=sum_(y<=x)|mu(y,x)|`. Thus the top thresholds are `delta/2` on a nontrivial
chain, `delta/2^r` on a Boolean lattice of rank `r`, and
`delta/prod_(i=0)^(r-1)(1+q^i)` on the rank-`r` subspace lattice over `F_q`.
The inequality is useful only when the required premise can be met.

## C-028: explicit-poset inversion cost

Given `N` elements in topological order and a materialized order-relation
matrix, the recurrence
`Q_x=P_x-sum_(y<x)Q_y` uses `O(N^2)` operator additions and `O(N)` extra operator
storage beyond input and output. If only a Hasse diagram is supplied, computing
reachability is a separate preprocessing cost and must not be hidden in that
bound.

## Executable evidence

`experiments/check_cycle_303_400.py` checks signature merging, perturbation
budgets, branch stars through six branches, and explicit-poset inversion.
`experiments/validate_uci_wine_robustness.py` reruns the existing descriptive
Wine vignette across five deterministic folds. Neither experiment establishes
novelty or external validity.

## Sprint-400 disposition

Internal algebraic coherence and reproducibility pass. Broad classification,
sharp perturbation constants, novelty, and domain-general empirical claims
remain open. The reserved final title is not promoted.
