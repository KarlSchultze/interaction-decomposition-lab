# Analytic Structure and Approximation

## D-014: Normed Baseline

For approximation questions, assume `V` is equipped with a norm `||.||`.

## D-015: Truncation Error Magnitude

The truncation error magnitude for retained family `K` is `||r_K||`.

This definition is distinct from the algebraic remainder identity. Quantitative claims require norm properties and stated component assumptions.

## C-004: Finite Truncation Bound

For an exact finite decomposition,

```text
||r_K|| <= sum over A in P(N) \setminus K of ||u_A||.
```

The statement uses no convergence or completeness assumption because the omitted family is finite.
