# Quantitative Approximation — Sprints 161–170

**Status:** Audited conditional tail bound

## C-021 — Dimension-Aware Orthogonal Tail Bound

If `f=sum_A Pi_Af` and `||Pi_Af||_2 <= C rho^|A|`, then

```text
||f-T_kf||_2^2
 <= C^2 sum_(j=k+1)^n binom(n,j) rho^(2j).
```

More generally, bounds `||Pi_Af||_2<=c_A` give a tail bounded by
`sum_(|A|>k)c_A^2`. This is Parseval plus counting. The decay assumption
carries the substantive information.

A parity function is bounded and concentrated in magnitude while all
nonconstant energy lies at top order. Concentration alone therefore does not
force high-order decay. C-021 is conditional exposition, not a structural
decay theorem or novelty target.
