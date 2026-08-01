# Sprint-401 independent review — Gemini

## Packet

Gemini reviewed the Sprint-400 statement set: finite-poset inversion,
observation-signature coarsening, finite independent branch stars, useful
Möbius stability budgets, explicit-order computational cost, deterministic
checks, and the UCI Wine vignette. It was instructed to be adversarial and to
separate correctness, scope, novelty, and publication obligations.

## Verdict

Gemini recommended major revision before publication. It did not produce a
decisive counterexample to the stated algebra, but judged much of it classical
and the terminology too ambitious.

## Actionable findings

- Ground the finite-poset material explicitly in incidence-algebra literature.
- Avoid presenting the finite branch-star lemma as a broad classification.
- Give formal derivations of the Boolean and subspace-lattice amplification
  factors and do not imply the resulting sufficient bounds are sharp.
- State total computational cost as inversion after a materialized order
  relation plus a separately reported reachability/preprocessing cost.
- Keep the Wine exercise as implementation evidence only.
- Search lattice-valued cooperative games and feature-attribution literature,
  including work associated with Grabisch and Fujimoto.

## Findings requiring rejection or correction

Gemini asserted that signature-class identifiability requires automorphism
invariance. That condition is not needed for the stated linear observation
map: identical columns of the retained zeta submatrix are indistinguishable,
and their class sum is the identifiable coordinate. The manuscript will make
this elementary linear-algebra proof explicit.

Gemini also described growth of the Möbius budget as “violating” the uniform
threshold. Growth makes the sufficient premise stringent; it does not violate
the inequality. The revision will state that distinction plainly.

## Status

Archived independently. Claude review remains separate and pending.
