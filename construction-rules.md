# Construction-Rule Design

## Requirements

A construction rule must specify its input data, produce a component family, expose all normalization choices, and state whether it targets reconstruction, uniqueness, or both.

## R-001: Weighted Allocation

Input: `u` in `V` and scalars `(alpha_A)_(A in P(N))` with

```text
sum over A in P(N) of alpha_A = 1.
```

Output:

```text
u_A = alpha_A u.
```

This always reconstructs `u`. It is not canonical because the weights are extra data.

## R-002: Direct-Sum Components

Input: subspaces `(V_A)_(A in P(N))` satisfying

```text
V = direct sum over A in P(N) of V_A.
```

Output: the unique direct-sum coordinates `u_A` in `V_A`.

This rule supports existence and uniqueness relative to the chosen direct-sum structure. The structure itself is extra data and need not be canonical.

## R-003: Baseline Allocation

Input: `u` and a chosen index `B` in `P(N)`.

Output: `u_B = u` and `u_A = 0` for `A != B`.

This is a degenerate special case of R-001. It demonstrates that D-004 alone has abundant non-unique decompositions.

## Decisions

- Select R-001 for the first bounded existence candidate.
- Select R-002 for later uniqueness and identifiability work.
- Retain R-003 as a counterexample generator.
- Reject any claim that one of these rules is canonical without additional evidence.
