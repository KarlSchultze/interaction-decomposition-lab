# Application Contract — Feature-Coalition Evaluation

## Status

Working application contract introduced in Sprint-051. No theorem is asserted.

## Data

- `N` is a finite set of feature labels.
- `V` is a real vector space of reported outputs.
- `x` is a fixed target instance or system state.
- `P` is a fully specified coalition-evaluation protocol.
- `v_P,x(S)` in `V` is the output recorded when `P` evaluates coalition
  `S contained in N` at `x`.

The protocol must state how absent features are handled. Examples include a
fixed reference value, averaging against a declared reference distribution,
or a domain-specific intervention. Different protocols generally define
different set functions and therefore different coefficients.

## Algebraic Interaction

For this contract, the interaction coefficient associated with `A` is the
Boolean-lattice Möbius coefficient

```text
m_P,x(A)
= sum over B contained in A
  (-1)^(|A|-|B|) v_P,x(B).
```

The adjective “interaction” means only the inclusion-exclusion increment
relative to the declared protocol. It does not by itself mean:

- a causal effect;
- a statistical interaction parameter;
- an intrinsic property of a predictive model;
- invariance under a different masking or reference protocol; or
- practical importance.

## Required Provenance

Every worked application must record:

1. the feature set and target instance;
2. the codomain and units;
3. the complete coalition-evaluation protocol;
4. any reference values or distributions;
5. whether evaluations are exact or estimated;
6. numerical uncertainty, if applicable; and
7. the intended and excluded interpretations.

## Sprint-051 Decision

This contract is sufficiently precise to generate fixtures in Sprint-052. It
is not yet validated on a real application and is not promoted as canonical
application semantics.
