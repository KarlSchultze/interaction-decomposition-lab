# Definitions and Assumptions Baseline

This baseline defines a deliberately abstract finite model. It does not assert that a decomposition exists uniquely, arises canonically, or models any particular application.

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
