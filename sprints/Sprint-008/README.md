# Sprint-008: Proof and Experiment Cycle

## Status

Complete

## Goal

Run one bounded proof-and-experiment cycle against an admitted candidate statement.

## Entry Criteria

- Sprint-007 has admitted a suitable bounded candidate.
- Its assumptions, dependencies, and falsification conditions are explicit.

## Deliverables

- [x] Proof strategy and decomposed obligations.
- [x] Reproducible experiment or counterexample-search protocol where relevant.
- [x] Recorded failed approaches and reusable observations.
- [x] Evidence summary separating deductive proof from empirical support.
- [x] Write and inspect canonical checkpoint `manuscript/checkpoints/Sprint-008.md`.
- [x] Update every canonical repository surface under the checkpoint protocol.
- [x] Retrospective and backlog update.

## Exit Criteria

The candidate has an evidence-backed disposition: advance to audit, remain unresolved, revise, or withdraw.

## Non-Goals

- Upgrading experimental confirmation to proof.
- Promoting unaudited work.

## Evidence Summary

- `proofs/C-001.md` gives the direct finite-sum proof and discharges O-001–O-003.
- `experiments/E-001.md` records an exhaustive retained-family check over 834 deterministic rational cases.
- `failed-proofs.md` records that no failed attempt occurred.

The proof is deductive evidence. E-001 is a counterexample search and is not used as proof.

## Retrospective

The candidate's narrow scope made the distinction between proof and experiment explicit. The experiment exercised boundary cases including an empty label set and empty or full retained families.

## Completion

Sprint-008 is complete. C-001 is marked Proof complete and awaits audit.

## Canonical Manuscript Checkpoint

The canonical Sprint-008 snapshot contains the proof draft and experiment result, clearly marked as awaiting audit.
