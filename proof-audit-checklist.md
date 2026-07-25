# Proof-Audit Checklist

An audit evaluates a recorded statement and its evidence. It does not infer correctness from confidence, naming, computational support, or author intent.

## Audit Metadata

- Candidate identifier and version:
- Auditor:
- Audit date:
- Evidence snapshot:
- Outcome: `Pass`, `Remediation required`, `Unresolved`, or `Withdraw`

## Checklist

### Statement

- [ ] All variables and quantifiers are explicit.
- [ ] Domains, assumptions, and exclusions are explicit.
- [ ] Terms and symbols resolve to registered definitions.
- [ ] The conclusion is unambiguous and falsifiable.
- [ ] Edge and degenerate cases are addressed.

### Dependencies

- [ ] Every logical dependency is listed.
- [ ] Every cited result has verified provenance and applicable hypotheses.
- [ ] No circular dependency is present.
- [ ] Computational dependencies have reproducible inputs and procedures.

### Proof

- [ ] The proof strategy is stated.
- [ ] Every proof obligation is enumerated.
- [ ] Each inference follows from stated premises or a verified dependency.
- [ ] Case splits are exhaustive and disjoint where required.
- [ ] Constructions are well defined.
- [ ] Existence, uniqueness, convergence, and regularity claims are proved when asserted.
- [ ] No experimental observation is used as deductive proof.

### Adversarial Review

- [ ] Boundary cases have been tested.
- [ ] Hidden assumptions and type mismatches have been sought.
- [ ] Small examples and counterexample searches have been reviewed where relevant.
- [ ] Alternative interpretations of notation have been excluded.

### Record Integrity

- [ ] Failed approaches and material negative evidence are retained.
- [ ] The ledger, dependency graph, and evidence links agree.
- [ ] The status history is complete.
- [ ] Promotion status is explicit.

## Finding Severity

| Severity | Meaning | Required disposition |
| --- | --- | --- |
| Blocking | Invalidates the statement, proof, or applicability. | Fix and re-audit, narrow, or withdraw. |
| Major | Leaves a material obligation unsupported. | Fix and re-audit. |
| Minor | Does not affect validity but impairs precision or traceability. | Fix before promotion. |
| Note | Optional clarification or future improvement. | Record disposition. |

## Outcome Rules

- `Pass`: no blocking or major findings; all minor findings are resolved.
- `Remediation required`: at least one fixable blocking, major, or minor finding remains.
- `Unresolved`: available evidence cannot settle a required point.
- `Withdraw`: a counterexample, contradiction, or fatal scope problem defeats the candidate as stated.

An item is re-audited against a new evidence snapshot after remediation. The re-audit records which earlier findings were resolved and whether new findings arose.
