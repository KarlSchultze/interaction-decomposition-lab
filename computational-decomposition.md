# Computational Decomposition — Sprints 151–160

**Status:** Audited classical algorithms; release deferred

For a Boolean ground set of size `n`, dense input has `2^n` values. Exact
recovery from an unrestricted value oracle requires every value in the worst
case: an unqueried entry can change without affecting observations.

## C-020 — Dense Transform Complexity

Fast zeta and Möbius transforms compute all coefficients in `O(n 2^n)`
arithmetic operations and `O(2^n)` storage. Direct evaluation uses
`Theta(3^n)` summands because `sum_A 2^|A|=3^n`.

Coefficient sparsity means at most `s` nonzero coefficients. Sparse recovery
from fewer arbitrary queries is not claimed without a sampling design,
coefficient class, noise model, and identifiability condition.

The implementation and complexity are classical; no software release or novel
recovery theorem is promoted.
