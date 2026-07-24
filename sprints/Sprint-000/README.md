# Sprint-000: Project Architecture

## Goal

Create a disciplined research workflow connecting exploratory work in the laboratory to stable exposition in the manuscript.

## Agile Development Philosophy

Work proceeds in short, reviewable sprints. Each sprint has a bounded goal, explicit dependencies, visible evidence, and a retrospective. The backlog may evolve as the mathematics develops, while completed work remains traceable.

## Proof-First Methodology

Definitions, assumptions, dependencies, and proof obligations are made explicit before expository promotion. A plausible statement is not treated as established. Failed attempts are retained when they clarify constraints or prevent repeated work.

## Sprint Lifecycle

1. Select a bounded goal from the backlog.
2. Identify definitions, dependencies, and proof obligations.
3. Conduct proof work, experiments, and literature checks.
4. Update the journal, ledgers, and failed-proof record.
5. Audit the sprint output against the Definition of Done.
6. Promote stable material or return unresolved work to the backlog.
7. Record a retrospective and close the sprint.

## Definition of Done

A research item is done only when:

- its scope and dependencies are recorded;
- terminology and notation are consistent;
- proof obligations are discharged or the item is explicitly marked unresolved;
- relevant failed approaches and evidence are preserved;
- the theorem ledger and dependency graph are current;
- promotion status is explicit; and
- repository checks and review are complete.

## Repository Workflow

1. Develop definitions, statements, proofs, and experiments in `interaction-decomposition-lab`.
2. Track status in the laboratory ledgers and sprint record.
3. Review dependencies and proof completeness.
4. Promote only stable material to `canonical-interaction-decomposition`.
5. Record meaningful changes in both repositories where applicable.

## Current Dependency Graph

```text
Glossary and notation
        |
        v
Definitions and assumptions
        |
        v
Candidate statements
        |
        v
Proof work and experiments
        |
        v
Audit and dependency review
        |
        v
Manuscript promotion
```

The graph records the current process architecture only.

## Current Theorem Ledger

The theorem ledger is empty at Sprint-000. Entries will be added only when a statement has been deliberately formulated and assigned a status.

## Current Foundational Roadmap

1. Establish glossary, notation, and statement templates.
2. Establish proof and dependency audit practices.
3. Formulate candidate mathematical statements in later sprints.
4. Develop and audit proofs.
5. Promote stable results into dependency-ordered chapters.
6. Prepare exercises, solutions, appendices, and releases.

## Chapter Philosophy

Chapters should follow mathematical dependency order, motivate definitions, separate intuition from proof, state assumptions visibly, and include only results that have passed the laboratory workflow.

## Why the Laboratory and Manuscript Are Separate

The laboratory preserves uncertainty, experiments, failed approaches, and changing terminology. The manuscript presents stable, reviewed mathematics. Separating them protects expository clarity without discarding the research history needed for rigor and reproducibility.

## LRAK Naming Policy

“The LRAK Theorem” is reserved for the final grand theorem and must not be used elsewhere.

## Sprint-000 Completion

- [x] Repository architecture documented.
- [x] Workflow and lifecycle documented.
- [x] Definition of Done documented.
- [x] Dependency graph documented.
- [x] Empty theorem ledger confirmed.
- [x] Foundational roadmap documented.
- [x] Chapter and repository-separation philosophies documented.
- [x] LRAK naming policy preserved.

