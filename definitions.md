# Definitions and Assumptions Baseline

This baseline defines a deliberately abstract finite model. It does not assert that a decomposition exists uniquely, arises canonically, or models any particular application.

## Finite Set-Function Extension (Sprint-022)

- **D-016 — Finite set function:** a map `f : P(N) -> V`.
- **D-017 — Boolean-lattice Möbius coefficient:**
  `m_f(A) = sum_(B contained in A) (-1)^(|A|-|B|) f(B)`.
- **D-018 — Subset-sum reconstruction:** the identity
  `f(S) = sum_(A contained in S) m_f(A)`.
- **D-019 — Möbius interaction order:** the cardinality `|A|` attached to
  coefficient `m_f(A)`.
- **D-020 — Relabeling transport:** for a bijection `sigma : N -> N'`,
  `(sigma_*f)(T) = f(sigma^{-1}(T))`.

These definitions are stable within the finite set-function model after the
Sprint-050 integrated audit. They do not impose application semantics.

## Application Extension (Sprint-051)

- **D-021 — Coalition-evaluation protocol:** complete instructions assigning an
  output to every retained feature coalition, including handling of absent
  features.
- **D-022 — Protocol-relative set function:** `v_P,x(S)`, the output produced
  by protocol `P` for coalition `S` at target `x`.
- **D-023 — Protocol-relative algebraic interaction:** the Möbius coefficient
  of `v_P,x`, interpreted only relative to `P`.

These entries have Working status. They do not define causal effects.

## Stability and Product-Space Extension

- **D-024:** uniform set-function perturbation norm.
- **D-025:** finite product probability space.
- **D-026:** its finite `L^2` Hilbert space.
- **D-027:** coordinate-retention averaging projection `E_A`.
- **D-028:** pure projection `Pi_A` by operator Möbius inversion.
- **D-029:** order truncation `T_k`.
- **D-030:** observable-information set function `A -> E_Af`.

## Semilattice Extension

- **D-031 — Finite meet-semilattice with top:** a finite poset `L` with every
  binary meet and a greatest element `1`.
- **D-032 — Semilattice projection system:** self-adjoint operators satisfying
  `E_1=I` and `E_xE_y=E_(x meet y)`.
- **D-033 — Semilattice Möbius function:** the convolution inverse of the zeta
  function in the incidence algebra of `L`.
- **D-034 — Pure semilattice projection:**
  `Q_x=sum_(y<=x)mu_L(y,x)E_y`.

## Approximate, Dependent, and Categorical Extensions

- **D-035 — Operator defect triple:** the maximum idempotence,
  self-adjointness, and meet-composition errors.
- **D-036 — Reference-close system:** an operator family uniformly within
  `epsilon` of a specified exact semilattice representation.
- **D-037 — Meet-admissible information family:** conditional expectations
  satisfying the exact meet-composition law.
- **D-038 — Exact-system intertwiner:** a bounded map commuting with every
  indexed projection.
- **D-039 — Orthogonal L-grading:** an orthogonal direct-sum decomposition
  indexed by the semilattice.

## Computational and Approximation Extensions

- **D-040 — Dense coalition-table model:** all `2^n` values are explicitly
  available.
- **D-041 — Value-oracle model:** an algorithm obtains `f(A)` only by querying
  subsets.
- **D-042 — Möbius sparsity:** the number of nonzero transform coefficients.
- **D-043 — Best s-term error:** distance, in a declared norm, to the closest
  transform supported on at most `s` subsets.
- **D-044 — Order-k orthogonal truncation:** the sum of components indexed by
  subsets of size at most `k`.

## Standing Assumptions

- `F` is a field.
- `V` is a vector space over `F`.
- `N` is a finite set of interaction labels.
- `P(N)` is the power set of `N`.
- All sums indexed by `P(N)` are finite.

Finiteness avoids convergence and ordering questions. Those questions must be introduced explicitly before extending the model to infinite index sets.

## D-001: System Value

A **system value** is an element `u` of `V`.

## D-002: Interaction Index

An **interaction index** is a subset `A` of `N`. Its order is the cardinality `|A|`.

The empty index is permitted and may represent a baseline component. This is an indexing convention, not an interpretation imposed on applications.

## D-003: Component Family

A **component family** is a family `(u_A)_(A in P(N))` with each `u_A` in `V`.

## D-004: Exact Interaction Decomposition

An **exact interaction decomposition** of `u` is a component family satisfying

```text
u = sum over A in P(N) of u_A.
```

This definition is a reconstruction condition only. It does not provide a construction rule or imply uniqueness.

## D-005: Retained Index Family and Truncation

A **retained index family** is any subset `K` of `P(N)`. Its associated truncation is

```text
t_K = sum over A in K of u_A.
```

No closure property is assumed for `K`.

## D-006: Truncation Remainder

For a system value `u`, component family, and retained index family `K`, the **truncation remainder** is

```text
r_K = u - t_K.
```

The remainder is defined whether or not the component family is an exact decomposition. Any further identity requires stated assumptions.

## D-007: Order Truncation

For a nonnegative integer `k`, define

```text
K_k = { A in P(N) : |A| <= k }.
```

The corresponding `t_(K_k)` and `r_(K_k)` are the order-`k` truncation and remainder.

## D-008: Weight Family

A **weight family** is a scalar family `(alpha_A)_(A in P(N))` in `F` satisfying

```text
sum over A in P(N) of alpha_A = 1.
```

## D-009: Weighted Component Family

Given `u` and a weight family, define `u_A = alpha_A u`.

## D-010: Indexed Direct-Sum Structure

An **indexed direct-sum structure** is a family of subspaces `(V_A)_(A in P(N))`, with zero subspaces permitted, such that every `u` in `V` has a unique representation as a finite sum of vectors `u_A` in `V_A`.

Definitions D-011–D-013 for family equality, admissibility, and relative identifiability are maintained in `uniqueness-framework.md`.

## Dependency Graph

```text
Standing assumptions
        |
        +--> D-001 System value
        +--> D-002 Interaction index
                  |
                  +--> D-003 Component family
                           |
                           +--> D-004 Exact decomposition
                           +--> D-005 Truncation
                                      |
                                      +--> D-006 Remainder
                                      +--> D-007 Order truncation
```

## Explicit Exclusions

The baseline makes no claim about:

- existence of a component family satisfying D-004;
- uniqueness or identifiability;
- a canonical construction;
- topology, norms, convergence, probability, measure, or regularity;
- approximation quality or error bounds;
- interpretation in a particular scientific domain.

The later definitions D-008–D-010 introduce optional construction data; they do not make that data canonical.

## Consistency Review

- Every sum is finite and therefore algebraically well defined in `V`.
- Subtraction in D-006 is available because `V` is a vector space.
- D-004 and D-006 are distinct: reconstruction is an assumption on the family, while the remainder is always defined.
- D-007 is well defined because `N` is finite and cardinality is defined for every interaction index.
