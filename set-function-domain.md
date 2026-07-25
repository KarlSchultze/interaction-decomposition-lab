# Finite Set-Function Domain

## Scope

Let `N` be a finite set, `F` a field, and `V` a vector space over `F`.
A set function is a map `f : P(N) -> V`. The Boolean lattice is `P(N)`
ordered by inclusion.

For each `A` in `P(N)`, define the Boolean-lattice Möbius coefficient

```text
m_f(A) = sum over B contained in A of (-1)^(|A|-|B|) f(B).
```

This rule uses only `f`, the subset order, and the additive structure of
`V`; it does not require arbitrary weights or a supplied direct-sum
decomposition.

## Interpretation Boundary

The coefficient family records inclusion-exclusion increments relative to the
empty-set baseline. Calling a coefficient an application-specific interaction
requires a separate semantic contract. This project does not claim novelty for
Möbius inversion.

## Sources

- Gian-Carlo Rota, “On the Foundations of Combinatorial Theory I: Theory of
  Möbius Functions,” 1964.
- Michel Grabisch, “Interaction Transform of Set Functions over a Finite Set,”
  Information Sciences 121 (1999), 149–170,
  https://doi.org/10.1016/S0020-0255(99)00099-7.
