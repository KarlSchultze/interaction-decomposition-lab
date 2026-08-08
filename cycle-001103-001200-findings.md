# Cycle 001103-001200 findings

## C-055 - pointwise projection blocks

The repeated-observation space is the weighted orthogonal direct sum of occurrence fibers H_x. Compatibility projection is the direct sum of blocks P_x=1 w_x^T/(1^T w_x). Each block is idempotent and self-adjoint in its weighted inner product. Its spectrum is {1,0} when a fiber has more than one occurrence, with rank one and weighted operator norm one. Singleton fibers have the identity block.

## C-056 - associative weighted consensus

Partition the occurrences of one point into groups. If each group passes both its weighted mean and total weight, taking the weighted mean of group means equals the one-stage weighted mean. The identity follows by expanding the two sums. Discarding group totals makes the statement false for unequal totals. Thus compatible projection may be computed hierarchically without changing its result only when aggregate weights travel with aggregate values.

## C-057 - global quadratic error operator

Let Pi be compatibility projection and let M be the direct sum of typed local Mobius matrices. The corrected primitive error is A e with A=M Pi. Hence ||Ae||<=||A||||e|| in any declared induced norm, and in Euclidean coordinates ||Ae||_2^2=e^T A^T A e. Replacing ||A|| by ||M||||Pi|| is a computable but possibly loose upper bound. No claim of a new spectral theorem is made.

## C-058 - minimal pairwise graph certificates

For each point x, build a graph whose vertices are its occurrences and whose edges compare equality. Equality on every edge forces equality throughout the fiber exactly when the graph is connected. A connected graph on m_x vertices has at least m_x-1 edges, and every tree attains the bound. Summed over fibers, the minimum within this pairwise graph-certificate model is N-|P|. This is narrower than a universal information-theoretic or randomized lower bound.

## Status

All four results are standard finite linear algebra, weighted averaging, and graph connectivity consequences. Executable checks cover idempotence, weighted self-adjointness, spectrum, grouped averaging, the exact quadratic form, and certificate counts. Novelty, empirical validity, and causal interpretation remain unclaimed.
