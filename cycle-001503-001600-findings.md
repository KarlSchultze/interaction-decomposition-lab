# Cycle 001503-001600 findings

All spaces below are finite-dimensional real Euclidean spaces. Every Laplacian is symmetric and positive semidefinite. The parameter `alpha` is nonnegative and every declared bridge conductance `epsilon` is positive.

## C-071 â€” the surviving scale

Let

`L_epsilon = epsilon [[1,-1],[-1,1]]`,  `Q_{alpha,epsilon}=(I+alpha L_epsilon)^{-1}`.

With `P=(1/2)[[1,1],[1,1]]` and `P_perp=I-P`, direct diagonalization gives

`Q_{alpha,epsilon}=P+(1+2 alpha epsilon)^{-1}P_perp`.

Thus every joint limit is governed by `tau=alpha epsilon`. If `tau -> 0`, the limit is `I`; if `tau -> t` in `(0,infinity)`, the limit is `P+(1+2t)^{-1}P_perp`; if `tau -> infinity`, the limit is `P`. These exhaust convergent scale regimes. If `tau` has no limit, the resolvent need not have one. The earlier noncommuting sequential limits are only the two endpoint paths `tau -> infinity` and `tau -> 0`.

## C-072 â€” exact resolvent update for one bridge

Let `L>=0`, `A=I+alpha L`, and `L'=L+epsilon b b^T`. Then `A` is positive definite and, for `alpha epsilon>=0`,

`(I+alpha L')^{-1}=A^{-1} - [alpha epsilon A^{-1}bb^T A^{-1}]/[1+alpha epsilon b^T A^{-1}b]`.

The denominator is at least one. Multiplication by `A+alpha epsilon bb^T` proves the identity without assuming that `L` and `bb^T` commute. The update is negative semidefinite, has rank at most one, and vanishes exactly when `alpha epsilon=0` or `b=0`. Its spectral norm is

`alpha epsilon ||A^{-1}b||^2 / (1+alpha epsilon b^T A^{-1}b)`.

The formula remains valid when `L` is singular because the shifted matrix `A` is positive definite.

## C-073 â€” first-order gap opened by a weak bridge

Let `L_0=L_1 direct-sum L_2`, where each `L_j` is the Laplacian of a connected graph on `n_j>=1` vertices. Add one bridge between vertices in different components:

`L_epsilon=L_0+epsilon b b^T`.

At `epsilon=0`, the kernel is spanned by the normalized component constants `u_1=1_{n_1}/sqrt(n_1)` and `u_2=1_{n_2}/sqrt(n_2)`. The compression of `bb^T` to this kernel has matrix

`[[1/n_1, -1/sqrt(n_1 n_2)],[-1/sqrt(n_1 n_2),1/n_2]]`.

Its eigenvalues are zero and `1/n_1+1/n_2`. Standard finite-dimensional symmetric perturbation, or a Schur-complement expansion separated from the positive internal gaps, therefore yields

`lambda_2(L_epsilon)=epsilon(1/n_1+1/n_2)+O(epsilon^2)` as `epsilon -> 0+`.

The coefficient is independent of the chosen endpoints; the second-order term is not. Connectedness of each component is essential: otherwise the zero eigenspace is larger and a single bridge need not leave only one zero mode.

## C-074 â€” the bridge penalty threshold

For any fixed connected `L`, the hard projector is `P_ker`, and

`||(I+alpha L)^{-1}-P_ker||_2 = 1/(1+alpha lambda_2(L))`.

Consequently the error is at most `delta in (0,1)` exactly when

`alpha lambda_2(L) >= delta^{-1}-1`.

For the weak two-component bridge of C-073,

`alpha epsilon(1/n_1+1/n_2)`

is the leading contrast scale. In particular, along any joint path with `epsilon -> 0`, hard merging requires `alpha epsilon -> infinity`; bounded `alpha epsilon` leaves a nonzero component-contrast response. This asymptotic statement also requires `alpha` to dominate the fixed internal gaps if one wants all nonconstant internal modes suppressed. The exact two-vertex threshold is `2 alpha epsilon >= delta^{-1}-1`.

## Status and boundary

C-071 and C-072 are exact identities. C-073 is a first-order asymptotic with a finite-dimensional spectral-gap hypothesis. C-074 combines an exact fixed-graph norm identity with a weak-bridge consequence. All underlying tools are classical; the contribution here is their coordinated use to distinguish absent, weak, and hard constraints. No independent novelty claim is made.
