# Finite Semilattice Projection Systems

**Checkpoint:** Sprint-120  
**Status:** Audited classical extension

## Definitions

Let `L` be a finite meet-semilattice with greatest element `1`. Let `H` be a
Hilbert space and let `(E_x)_(x in L)` be bounded operators such that

```text
E_1 = I,
E_x E_y = E_(x meet y),
E_x* = E_x.
```

Let `mu_L` be the incidence-algebra Möbius function. Define

```text
Q_x = sum_(y <= x) mu_L(y,x) E_y.
```

## C-016 — Semilattice Projection Decomposition

For every system above:

1. `E_x = sum_(y <= x) Q_y`;
2. `Q_x Q_y = 0` when `x != y`;
3. `Q_x^2=Q_x` and `Q_x*=Q_x`;
4. `sum_(x in L) Q_x=I`;
5. `H` is the orthogonal direct sum of the ranges of the nonzero `Q_x`;
6. the `Q_x` are uniquely determined by the filtration `(E_x)`.

The result remains algebraically true for a representation by commuting
idempotents without self-adjointness, but orthogonality and positivity then do
not follow.

## Examples

- Boolean lattice: `mu(B,A)=(-1)^(|A|-|B|)`; recovers C-012.
- Chain: components are the incidence-algebra differences between filtration
  levels.
- Partition lattice: components are indexed by partitions; an interaction
  order requires a separately chosen rank interpretation.
- Diamond/non-distributive lattice: the incidence formula still works.
  Distributivity is unnecessary.

## Boundary

This is the image, under an operator representation, of the classical
primitive-idempotent decomposition of a finite semilattice algebra. It is not
a defensible novelty claim.
