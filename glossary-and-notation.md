# Glossary and Notation Register

This register is initialized in Sprint-001. It records working terminology and notation without asserting mathematical results.

## Status Vocabulary

- **Provisional:** under discussion and subject to change.
- **Working:** accepted for current laboratory use.
- **Stable:** reviewed and suitable for use in promoted material.
- **Deprecated:** retained for history but no longer used.

## Glossary

| Term | Working meaning | Status | Scope and notes |
| --- | --- | --- | --- |
| Interaction decomposition | A component family satisfying the reconstruction condition in D-004. | Working | Defined only for the finite vector-space baseline; no existence or uniqueness claim is implied. |
| System value | The element of `V` reconstructed by an exact decomposition. | Working | D-001. |
| Interaction index | A subset of the finite label set `N`. | Working | D-002; order is cardinality. |
| Component family | A `V`-valued family indexed by `P(N)`. | Working | D-003. |
| Truncation | The sum of components over a retained index family. | Working | D-005. |
| Truncation remainder | The difference between the system value and a truncation. | Working | D-006; defined without assuming exactness. |
| Candidate statement | A precise, falsifiable mathematical statement admitted for investigation but not established. | Working | Candidate status is not evidence of truth. |
| Dependency | A definition, assumption, statement, source, computation, or earlier result required by an item. | Working | Dependencies must be explicit and traceable. |
| Experiment | A reproducible computation or finite check used to explore a candidate or search for counterexamples. | Working | Experimental support is not deductive proof. |
| Proof obligation | A discrete claim or logical step that must be discharged for a proof to be complete. | Working | Unresolved obligations remain visible. |
| Audit | A structured review of a statement, its dependencies, evidence, and proof obligations. | Working | Audit status is recorded in the theorem ledger. |
| Promotion | Transfer of stable, audited material from the laboratory to the canonical manuscript. | Working | Promotion requires an explicit readiness decision. |
| Sprint | A bounded unit of work with entry criteria, deliverables, exit criteria, and a retrospective. | Working | Only one sprint is active at a time. |

## Notation

| Symbol or identifier | Meaning | Type or domain | Status | Scope and notes |
| --- | --- | --- | --- | --- |
| `Sprint-nnn` | Sprint identifier. | Repository workflow identifier | Working | `nnn` is a zero-padded nonnegative integer. |
| `D-nnn` | Definition identifier. | Ledger identifier | Working | Assigned only to recorded definitions. |
| `C-nnn` | Candidate-statement identifier. | Ledger identifier | Working | Does not confer theorem status or a theorem name. |
| `O-nnn` | Proof-obligation identifier. | Ledger identifier | Working | Scoped to its parent candidate unless stated otherwise. |
| `E-nnn` | Experiment identifier. | Evidence identifier | Working | Must point to a reproducible protocol and result. |
| `F` | Ground field. | Field | Working | Standing assumption in `definitions.md`. |
| `V` | Ambient vector space over `F`. | Vector space | Working | Standing assumption in `definitions.md`. |
| `N` | Finite interaction-label set. | Finite set | Working | Standing assumption in `definitions.md`. |
| `P(N)` | Power set of `N`. | Finite set of subsets | Working | Index set for component families. |
| `u` | System value. | Element of `V` | Working | D-001. |
| `A` | Interaction index. | Element of `P(N)` | Working | D-002. |
| `u_A` | Component indexed by `A`. | Element of `V` | Working | D-003. |
| `K` | Retained index family. | Subset of `P(N)` | Working | D-005. |
| `t_K` | Truncation over `K`. | Element of `V` | Working | D-005. |
| `r_K` | Truncation remainder. | Element of `V` | Working | D-006. |
| `K_k` | Indices of order at most `k`. | Subset of `P(N)` | Working | D-007. |

## Entry Requirements

Every new or revised entry should:

- use one preferred term or symbol;
- state its meaning without relying on an unstated theorem;
- identify its type, domain, or scope where applicable;
- expose ambiguity or overloading;
- record dependencies on other entries; and
- use a status from the vocabulary above.

## Open Questions

- Which application-specific objects should instantiate `V` and `u`?
- Which construction rule, if any, should determine the component family?
- Which concepts require distinct exploratory and stable terminology?
- Under what additional assumptions can existence, uniqueness, or error bounds be studied?

## Sprint-001 Inventory Review

The repository-wide review found workflow terms but no established mathematical notation. The terms above cover the current architecture, ledgers, experiments, audit, and promotion process. Mathematical symbols remain intentionally unassigned until Sprint-006 records their objects, domains, and assumptions.

## Change Process

1. Add or revise an entry with a status and scope.
2. Record any ambiguity, collision, or dependency.
3. Note changes affecting definitions or candidate statements in the research journal.
4. Audit stable entries before using them in promoted material.
