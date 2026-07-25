# Approximate Operator Systems — Sprints 121–130

**Status:** Audited bounded perturbation result; no novelty claim

## Defects

For a finite meet-semilattice `L` with top, an operator family `(E_x)` has

```text
d_idem = max_x ||E_x^2-E_x||,
d_star = max_x ||E_x-E_x*||,
d_meet = max_(x,y) ||E_xE_y-E_(x meet y)||.
```

Its formal components are always well-defined:

```text
Q_x(E)=sum_(y<=x) mu_L(y,x)E_y.
```

Möbius inversion reconstructs `E_x=sum_(y<=x)Q_y(E)` exactly for every family;
operator defects do not create a reconstruction defect. They create
idempotence, orthogonality, and positivity defects.

## C-017 — Reference-Model Perturbation Bound

Let `(P_x)` be an exact self-adjoint semilattice projection system, and suppose
`max_x ||E_x-P_x|| <= epsilon`. Put

```text
M_x = sum_(y<=x) |mu_L(y,x)|,
R_x = Q_x(P),  Q_x = Q_x(E),  eta_x=M_x epsilon.
```

Then

```text
||Q_x-R_x|| <= eta_x,
||Q_x^2-Q_x|| <= 3 eta_x + eta_x^2,
||Q_x-Q_x*|| <= 2 eta_x,
||Q_xQ_z|| <= eta_x+eta_z+eta_x eta_z  (x != z).
```

If every `E_x` is self-adjoint, then every `Q_x` is self-adjoint exactly.

## Obstruction

Small internal defects alone do not identify a nearby exact system uniformly
without an additional stability theorem. Almost-commuting versus
near-commuting questions depend on norm, dimension, and operator class.
C-017 therefore assumes an explicit exact reference family; it does not solve
the general correction problem.

## Gate

C-017 is an elementary finite perturbation estimate suitable for bounded
supporting use. It is not a novelty target.
