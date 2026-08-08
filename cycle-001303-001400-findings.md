# Cycle 001303-001400 findings

## C-063 - certificate Laplacian energy

For a finite simple graph with signed edge-vertex incidence matrix `B` and strictly positive diagonal conductance matrix `R`, set `L=B^T R B`. Then `L` is symmetric positive semidefinite and

`x^T L x = sum_e r_e (x_tail(e)-x_head(e))^2`.

Its kernel is the vectors constant on connected components, independently of orientation. Isolated vertices contribute free kernel directions.

## C-064 - resolvent hard-constraint limit

For any finite-dimensional symmetric PSD `L`, the resolvent `Q_alpha=(I+alpha L)^{-1}` converges as `alpha` tends to infinity to the orthogonal projector `P_ker` onto `ker L`. On the orthogonal complement, the exact spectral error is `1/(1+alpha lambda_min^+)`, where `lambda_min^+` is the least positive eigenvalue. Disconnected graphs converge to componentwise consensus, not global consensus.

## C-065 - fiberwise penalty decomposition

If certificate graphs are confined to occurrence fibers, their Laplacian is a direct sum `L=directsum L_x`. Therefore the resolvent and its hard-constraint limit decompose blockwise. When every fiber graph is connected, the limit is exactly the compatibility projector. The global convergence error is the maximum of the block errors; singleton blocks are already identities.

## C-066 - tree resistance certificate

Give a tree edge `e` conductance `r_e>0` and resistance `1/r_e`. The effective resistance between two vertices is the sum of edge resistances along their unique path. This follows because the unit flow is forced along that path. Cyclic graphs generally have parallel routes and do not obey path additivity. A bridge exposes a unique finite route between its separated sides.

## Status

These are standard spectral graph, quadratic penalty, block-diagonal, and electrical-network facts. Their synthesis explains how soft equality penalties approach exact compatibility and how graph geometry controls the rate. No standalone novelty or causal claim is made.
