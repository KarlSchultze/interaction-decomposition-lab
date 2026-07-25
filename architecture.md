# Project Architecture

## Components

- Sprint records coordinate bounded research work.
- The theorem ledger tracks statement status without presuming validity.
- The conjecture log separates open ideas from established results.
- Failed-proof records preserve useful negative information.
- The research journal records decisions and observations.
- Experiments and notes support exploration.
- Stable, reviewed material is promoted to the manuscript repository.

## Dependency Graph

```text
Definitions and notation
        |
        v
Candidate statements
        |
        v
Proof attempts and experiments
        |
        v
Dependency and proof audit
        |
        v
Stable manuscript material
```

This graph describes workflow dependencies, not mathematical claims.

The current mathematical definition graph is maintained in `definitions.md`.

## Current Evidence Flow

```text
D-001–D-007 finite baseline
        |
        v
C-001 candidate intake
        |
        v
O-001–O-003 direct proof + E-001 counterexample search
        |
        v
C-001 artifact-level audit: Pass
        |
        v
Sprint-010 promotion review: Deferred
        |
        v
Independent review and model-scope decision
```
