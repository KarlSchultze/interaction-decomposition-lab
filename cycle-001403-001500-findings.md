# Cycle 001403-001500 findings

## C-067 - positive-edge spectral monotonicity

Adding an edge of conductance `c>0` updates a real symmetric graph Laplacian by `L'=L+cbb^T`. Thus `L' >= L` in Loewner order and every ordered eigenvalue is nondecreasing. The kernel can only shrink. In particular, once the graph is connected, its algebraic connectivity cannot decrease when positive edges are added. Redundant edges may leave some eigenvalues unchanged.

## C-068 - resolvent inverse monotonicity

If `0<=L1<=L2` and `alpha>=0`, then `(I+alpha L2)^-1 <= (I+alpha L1)^-1`. This is the order-reversing property of inversion on SPD matrices. It holds without requiring `L1` and `L2` to commute. Added positive constraints therefore reduce every resolvent quadratic response.

## C-069 - effective-dimension monotonicity

Define `d_alpha(L)=tr((I+alpha L)^-1)`. It equals `sum_i(1+alpha lambda_i)^-1`, decreases with `alpha`, and decreases under positive-edge additions by C-068 and trace monotonicity. As `alpha` tends to infinity it converges to `dim ker L`, the number of graph components for a positive weighted Laplacian.

## C-070 - noncommuting hard and vanishing-edge limits

For two vertices joined by conductance `epsilon>0`, let `L_epsilon=epsilon[[1,-1],[-1,1]]` and `Q=(I+alpha L_epsilon)^-1`. Taking `alpha` to infinity first gives the consensus projector for every positive epsilon, and then epsilon down to zero leaves that projector. Taking epsilon to zero first gives `L=0`, hence `Q=I` for every alpha, and the later hard limit remains identity. The limits do not commute. More generally, a kernel-dimension jump marks a topology boundary where hard projectors can be discontinuous.

## Status

C-067 through C-069 are standard matrix monotonicity consequences. C-070 is a standard singular-limit observation used here to expose a load-bearing distinction: a weak constraint is not the same object as an absent constraint after the hard limit. Novelty remains unclaimed.
