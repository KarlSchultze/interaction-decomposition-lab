# Universal Splitting of Exact Information Systems — Sprints 141–150

**Status:** Audited categorical reformulation; novelty deferred

## Categories

Fix a finite meet-semilattice `L` with top.

- `Proj(L)` has exact self-adjoint representations `(H,E_x)` with
  `E_xE_y=E_(x meet y)`; morphisms are bounded maps `T` satisfying
  `TE_x=E'_xT`.
- `Gr(L)` has Hilbert spaces with an orthogonal decomposition
  `H=direct-sum_(x in L) H_x`; morphisms preserve every grade.

## C-019 — Functorial Splitting

Möbius inversion defines a functor

```text
S(H,E) = (H, range(Q_x))_(x in L).
```

Conversely, a grading defines

```text
E_x = sum_(y<=x) projection onto H_y.
```

These constructions are mutually inverse with the stated concrete objects and
morphisms. In particular, every intertwiner satisfies `TQ_x=Q'_xT`.

For systems on `L` and `M`, the tensor-product system on `L x M` has

```text
Q_(x,y)=Q_x tensor R_y.
```

Restriction to an arbitrary subsemilattice need not preserve individual
components: recomputed Möbius components can merge omitted grades.
Marginalization is functorial only when represented by an intertwiner.

## Gate

C-019 is a useful universal-language consolidation of classical semilattice
algebra. The Sprint-150 gate admits it for bounded exposition but defers any
novelty or grand-synthesis claim.
