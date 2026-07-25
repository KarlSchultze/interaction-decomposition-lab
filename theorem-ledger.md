# Theorem Ledger

## Status Vocabulary

- Candidate
- In development
- Proof complete
- Audited
- Promoted
- Withdrawn
- Superseded

Statuses describe workflow state, not importance. `Proof complete` records an author's assessment; only `Audited` records that the proof-audit checklist has passed.

## Required Entry Fields

Every entry must contain:

| Field | Requirement |
| --- | --- |
| Identifier | Stable `C-nnn` identifier. |
| Statement | Fully quantified mathematical statement. |
| Status | One status from the vocabulary above. |
| Definitions | Referenced `D-nnn` definitions. |
| Assumptions | Complete, explicit assumptions and domains. |
| Dependencies | Statements, sources, computations, or earlier results used. |
| Proof obligations | Enumerated `O-nnn` obligations and dispositions. |
| Evidence | Links to proof attempts, experiments, counterexamples, or audits. |
| History | Dated status changes with reasons. |
| Promotion | `Not assessed`, `Deferred`, `Ready`, or a canonical location. |

## Status Transitions

```text
Candidate -> In development -> Proof complete -> Audited -> Promoted
    |              |                 |              |
    +--------------+-----------------+--------------+-> Withdrawn
                           |
                           +-> In development

Any non-promoted entry -> Superseded
```

- Admission as `Candidate` requires a well-formed statement and explicit assumptions.
- `In development` requires recorded proof obligations or a counterexample plan.
- `Proof complete` requires every proof obligation to be marked discharged by the author.
- `Audited` requires a completed proof audit with no blocking finding.
- `Promoted` requires an explicit promotion-readiness decision and canonical trace.
- `Withdrawn` and `Superseded` require a reason and preserve history.

## Entry Template

```markdown
### C-nnn: Descriptive working label

- **Status:** Candidate
- **Statement:** ...
- **Definitions:** D-nnn
- **Assumptions:** ...
- **Dependencies:** ...
- **Proof obligations:** O-nnn
- **Evidence:** ...
- **History:** YYYY-MM-DD — admitted as Candidate; reason.
- **Promotion:** Not assessed
```

## Validation Fixture

The following is a non-mathematical schema fixture, not a ledger entry:

- Identifier matches `C-nnn`.
- Every required field is present.
- Status belongs to the vocabulary.
- Each dependency resolves to a repository record.
- Every status change has a reason.

## Current Ledger

### C-001: Finite truncation remainder identity

- **Status:** Audited
- **Statement:** For every exact decomposition under D-001–D-006 and every retained index family `K`, `r_K` equals the sum of components indexed by `P(N) \ K`.
- **Definitions:** D-001, D-002, D-003, D-004, D-005, D-006.
- **Assumptions:** `F` is a field; `V` is a vector space over `F`; `N` is finite; exact reconstruction holds.
- **Dependencies:** finite-set partition and vector-space addition/subtraction.
- **Proof obligations:** O-001, O-002, O-003.
- **Evidence:** `candidate-intake.md`; `proofs/C-001.md`; `experiments/E-001.md`; `experiments/check_c001.py`; `audits/C-001.md`.
- **History:** 2026-07-24 — admitted as Candidate in Sprint-007 because the statement is well formed and bounded to the finite baseline. 2026-07-24 — moved to In development in Sprint-008 when proof obligations and the experiment were opened. 2026-07-24 — moved to Proof complete after O-001–O-003 were discharged and E-001 passed 834 cases. 2026-07-24 — moved to Audited after the Sprint-009 checklist passed with no blocking, major, or minor findings.
- **Promotion:** Deferred. Sprint-011 classified the finite model and C-001 as Illustrative after external AI review; C-001 should appear only as a supporting identity unless later scope evidence justifies reconsideration.

### C-002: Weighted allocation existence

- **Status:** Audited
- **Statement:** Every normalized weight family constructs an exact decomposition by `u_A = alpha_A u`.
- **Definitions:** D-001, D-002, D-003, D-004, D-008, D-009.
- **Assumptions:** finite `N`; `V` over `F`; supplied scalars sum to one.
- **Dependencies:** finite distributivity.
- **Proof obligations:** O-004, O-005, O-006.
- **Evidence:** `construction-rules.md`; `candidates/C-002.md`; `proofs/C-002.md`; `experiments/E-002.md`; `experiments/check_c002.py`.
- **History:** 2026-07-24 — admitted as Candidate in Sprint-014. 2026-07-24 — moved to Proof complete after O-004–O-006 were discharged in Sprint-015. 2026-07-24 — moved to Audited after the Sprint-016 audit passed.
- **Promotion:** Deferred; the weighted construction is Illustrative and depends on arbitrary supplied weights.

### C-003: Direct-sum existence and uniqueness

- **Status:** Audited
- **Statement:** Relative to an indexed direct-sum structure, every system value has exactly one admissible exact component family.
- **Definitions:** D-001–D-004, D-010–D-013.
- **Assumptions:** a supplied indexed direct-sum structure.
- **Dependencies:** direct-sum existence and uniqueness as specified in D-010.
- **Proof obligations:** O-007, O-008, O-009.
- **Evidence:** `candidates/C-003.md`; `proofs/C-003.md`; `experiments/E-003.md`.
- **History:** 2026-07-24 — admitted and moved to Proof complete in Sprint-018 after O-007–O-009 were discharged. 2026-07-24 — moved to Audited after integrated review in Sprint-020.
- **Promotion:** Deferred; classified Temporary because it restates supplied direct-sum structure.

### C-004: Finite truncation bound

- **Status:** Audited
- **Statement:** In a normed finite exact decomposition, the norm of the truncation remainder is at most the sum of omitted component norms.
- **Definitions:** D-001–D-006, D-014, D-015.
- **Assumptions:** finite exact decomposition and a norm on `V`.
- **Dependencies:** audited C-001 and the finite triangle inequality.
- **Proof obligations:** apply C-001, then the finite triangle inequality.
- **Evidence:** `approximation-framework.md`; `proofs/C-004.md`; `experiments/E-004.md`.
- **History:** 2026-07-24 — admitted and moved to Proof complete in Sprint-019. 2026-07-24 — moved to Audited after integrated review in Sprint-020.
- **Promotion:** Deferred; classified Illustrative because it is the standard finite triangle-inequality bound.

## Naming Policy

“The LRAK Theorem” is reserved for the final grand theorem and must not be used elsewhere.
