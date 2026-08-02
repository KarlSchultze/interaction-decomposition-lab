# Cycle 703-800 findings

## C-039 — representative sensitivity, not approximate descent

Let `A` and `B` be observation maps and `T` linear. If `||BTk|| <= epsilon ||k||` for every `k` in `ker A`, then changing a representative from `v` to `v+k` changes its observed image by at most `epsilon ||k||`. Unless `epsilon=0`, this does not define a map on the quotient. The claim is a sensitivity inequality, not approximate functoriality.

## C-040 — perturbations of finite tensor products

For compatible bounded operators, the difference between `A_1⊗...⊗A_n` and `B_1⊗...⊗B_n` is a telescoping sum. Any multiplicative operator norm therefore bounds it by the sum, over `j`, of the product of preceding `||A_i||`, the factor difference `||A_j-B_j||`, and following `||B_i||`.

## C-041 — inherited-subposet recomputation

For an inherited finite subposet, form its own zeta matrix and invert it. Its Möbius matrix need not be a principal submatrix of the original inverse. The deleted Boolean-square example is the minimal witness.

## C-042 — Boolean down-set transforms

If `D` is a down-set of the Boolean cube, the usual coordinatewise zeta loop restricted to masks in `D` is closed: whenever `x` is in `D` and contains a bit, `x` with that bit removed is also in `D`. Reversing additions to subtractions gives the inverse. The exact update count is the number of cover pairs internal to `D`, at most `r|D|`.

These are finite standard consequences and algorithmic boundaries, not novelty claims.
