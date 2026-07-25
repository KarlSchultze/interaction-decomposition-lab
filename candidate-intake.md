# Candidate-Statement Intake

## Admission Template

- **Identifier:** `C-nnn`
- **Working label:** descriptive and non-honorific
- **Statement:** explicit variables, quantifiers, domains, assumptions, and conclusion
- **Definitions:** all referenced `D-nnn` entries
- **Falsification condition:** what would refute the statement
- **Dependencies:** prior statements, algebraic facts, sources, or computations
- **Proof obligations:** enumerated `O-nnn` items
- **Investigation plan:** proof strategy and counterexample or experiment plan

## Triage Rules

- Reject or revise a statement with undefined terms, missing quantifiers, or ambiguous scope.
- Merge a duplicate while preserving provenance.
- Narrow an unsupported statement before admission.
- Record an out-of-scope statement in the backlog rather than the ledger.
- Admit only statements that are falsifiable and have explicit obligations.
- Do not infer truth, importance, or theorem status from admission.

## Sprint-007 Intake Exercise

### C-001: Finite truncation remainder identity

- **Statement:** Let `F` be a field, `V` a vector space over `F`, `N` a finite set, `u` an element of `V`, and `(u_A)_(A in P(N))` an exact interaction decomposition of `u` in the sense of D-004. For every retained index family `K` contained in `P(N)`, the remainder from D-006 satisfies

  ```text
  r_K = sum over A in P(N) \setminus K of u_A.
  ```

- **Definitions:** D-001 through D-006.
- **Falsification condition:** one admissible finite instance in which exact reconstruction holds but the displayed remainder identity fails.
- **Dependencies:** finite-set partition and vector-space addition/subtraction.
- **Proof obligations:**
  - `O-001`: partition the finite index set into `K` and its complement.
  - `O-002`: split the exact finite sum across that partition.
  - `O-003`: subtract the retained sum and identify the remainder.
- **Investigation plan:** give a direct finite-sum proof and exhaustively check deterministic small finite instances.

## Triage Decision

C-001 is admitted. It is well formed, bounded to the finite baseline, falsifiable, and does not assert decomposition existence, uniqueness, canonicity, or an error bound.
