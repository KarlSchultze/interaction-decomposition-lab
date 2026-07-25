# Canonical Repository Checkpoint Protocol

Every sprint from Sprint-001 onward ends with a visible, repository-wide checkpoint in the sibling repository:

```text
C:\Users\Karl\Desktop\canonical-interaction-decomposition
```

## Working Manuscript Target

The Sprint-001–010 checkpoints were backfilled when this protocol was adopted. The current manuscript target is:

```text
manuscript/working-manuscript.md
```

Each later sprint updates that file so the current manuscript can be inspected after every sprint.

Historical states are retained at:

```text
manuscript/checkpoints/Sprint-nnn.md
```

## Checkpoint Requirements

1. Review the sprint's definitions, statements, proofs, evidence, audits, and promotion decisions.
2. Review and update `README.md`, `ROADMAP.md`, and `CHANGELOG.md`.
3. Review and update every manuscript subfolder: frontmatter, chapters, figures, bibliography, and appendices.
4. Review and update exercises, proofs, references, releases, and solutions.
5. Promote mathematical content into stable artifacts only when its recorded promotion gate permits it.
6. Update the working manuscript with approved exposition or clearly status-labeled draft material.
7. When no content is available for a required surface, add a concise sprint record stating:
   - which sprint was reviewed;
   - that the surface was unchanged;
   - why no content was added or promotion was deferred; and
   - which laboratory records support the decision.
8. Record the canonical files changed and the source laboratory evidence.
9. Verify the canonical working tree and inspect the complete rendered Markdown manuscript.
10. Present the current working manuscript to the user before closing the sprint.

## Content Status Rules

- **Stable canonical chapters and releases:** only promotion-approved material.
- **Working manuscript:** may contain clearly labeled draft, candidate, audited-but-deferred, or promotion-approved material.
- **Checkpoint metadata:** may record that review occurred, content remained unchanged, or promotion was deferred.
- **Exploratory mathematics:** remains in the laboratory and is linked only through traceability notes.
- **Withdrawn or superseded work:** is not promoted as mathematical exposition.

## Sprint Closure Gate

A sprint cannot be marked complete until:

- every canonical repository surface has a sprint update or explicit no-change record;
- README, roadmap, and changelog are current;
- the canonical checkpoint is written;
- the current working manuscript has been inspected;
- the user can open the current manuscript artifact;
- the canonical diff is consistent with the sprint's promotion decision; and
- the laboratory journal records the checkpoint result.
