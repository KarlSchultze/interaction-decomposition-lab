# Uniqueness and Identifiability Framework

## D-011: Equality of Component Families

Two component families are equal when their `A`-components agree for every `A` in `P(N)`.

## D-012: Admissible Direct-Sum Family

Given an indexed direct-sum structure `(V_A)`, a component family is admissible when `u_A` belongs to `V_A` for every `A`.

## D-013: Identifiability Relative to Structure

A decomposition is identifiable relative to specified data when no distinct admissible component family reconstructs the same `u`.

## Non-Uniqueness under D-004 Alone

If `P(N)` contains distinct indices `A` and `B` and `v` is nonzero in `V`, then a decomposition can be modified by

```text
u_A' = u_A + v
u_B' = u_B - v
```

with all other components unchanged. Reconstruction is preserved, so D-004 alone does not imply uniqueness.

## Boundary

Direct-sum uniqueness is relative to chosen subspaces. It does not prove those subspaces are canonical or application-identifiable.
