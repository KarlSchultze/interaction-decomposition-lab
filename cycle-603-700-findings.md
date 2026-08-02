# Cycle 603-700 findings

## Status

This packet records four finite claims proved or falsified by explicit calculation. It does not establish novelty or broad external validity and does not promote the reserved final title.

## C-035 — composition of quotient descent

Let all spaces be over one scalar field. If `T:A→B` maps `ker Z_A` into `ker Z_B`, and `U:B→C` maps `ker Z_B` into `ker Z_C`, then `U∘T` maps `ker Z_A` into `ker Z_C`. The induced quotient maps satisfy `[U∘T]=[U]∘[T]`; the identity induces the identity. This is a functoriality statement about well-defined maps, not an injectivity or surjectivity theorem.

## C-036 — finite many-factor product law

For a full Cartesian product of finite posets with coordinatewise order, the zeta matrix and Möbius inverse are Kronecker products of the factor matrices. Induction on the number of factors proves the statement. Consequently the absolute row budget `M_x=Σ_{y≤x}|μ(y,x)|` is the product of the factor budgets.

## C-037 — deletion obstruction

Delete `(0,1)` from the Boolean square `{0,1}²`, retaining `(0,0)<(1,0)<(1,1)`. Its zeta matrix is 3-by-3, so it cannot equal the 4-by-4 tensor product of the two two-point-chain zeta matrices. More substantively, the remaining interval has Möbius value `μ((0,0),(1,1))=0`, whereas the full product has value `1`. Full-product factorization therefore does not survive arbitrary deletion.

## C-038 — Boolean direct and fast counts

On the Boolean lattice of rank `r`, the displayed direct recurrence visits one term for each strict subset pair, exactly `3^r-2^r`. The standard in-place fast zeta transform (and its inverse) performs `r·2^(r-1)` additions (or subtractions). These are exact counts for the named algorithms, not an optimality theorem for all representations or machines.

## Evidence

`experiments/check_cycle_603_700.py` verifies quotient-map composition on finite matrices, n-factor Kronecker identities, the deletion obstruction, and both Boolean transform counts through rank eight.
