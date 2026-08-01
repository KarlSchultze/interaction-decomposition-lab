# Sprint-401 independent review — Claude

## Verdict

Claude judged the packet not publishable as stated. It found the main finite
algebra correct but classical, the complexity headline incomplete, and the
empirical evidence narrower than a robustness claim.

## Claim audit

- Finite-poset inversion is correct and classical. State finite/local-finite
  scope and never confuse the full-poset Möbius function with a retained
  subposet's Möbius function.
- Signature merging is elementary linear algebra. Define the operator norm and
  component error `eta_y` before using the triangle bound.
- The finite independent-branch result is correct. Foreground that it does not
  classify general DAGs, non-star trees, or dependent branches.
- Define `M_x` explicitly. The Boolean top formula is correct. For a subspace
  element of rank `k`, use `prod_(i=0)^(k-1)(1+q^i)`; the rank-`r` formula is
  only the full-space top case.
- Report inversion cost only after specifying how the poset is supplied, and
  report reachability/comparability preprocessing alongside it.
- Small deterministic checks are unit tests. The Wine vignette checks exact
  implementation behavior on one small dataset and does not validate the
  approximate regime.

## Strongest counterexample warnings

- If `eta_y` denotes pre-inversion cumulative error, Möbius weights are needed;
  the unweighted class sum is valid only for already formed primitive-component
  errors. The manuscript must keep those two bounds separate.
- Pairwise or marginal independence does not replace the stated joint
  independence in the branch construction.
- Applying the ambient-rank subspace formula to a lower-rank element gives a
  wrong threshold; the formula must use `rank(x)`.

## Required revisions

Define every error object and norm, prove the triangle bound, state finite
scope, distinguish restriction from subposet inversion, give the general-rank
subspace formula, state total input-sensitive cost, foreground exclusions, add
controlled-noise checks, and retain novelty deferral.
