# Semilattice Source Audit — Sprint-119

## Finding

The core construction is classical. A finite semilattice algebra is
diagonalized by Möbius inversion; the resulting elements are primitive,
pairwise orthogonal idempotents. Applying an algebra representation sends them
to pairwise annihilating idempotent operators. Self-adjointness upgrades those
images to orthogonal projections.

## Sources

- Gian-Carlo Rota, “On the Foundations of Combinatorial Theory I: Theory of
  Möbius Functions,” 1964. DOI:
  [10.1007/BF00531932](https://doi.org/10.1007/BF00531932).
- Louis Solomon, “Representations of the Rook Monoid,” *Journal of Algebra*
  256 (2002), 309–342. DOI:
  [10.1016/S0021-8693(02)00004-2](https://doi.org/10.1016/S0021-8693(02)00004-2).

## Promotion Decision

C-016 may appear as bounded classical exposition with explicit attribution.
It is not promoted as an original result and cannot satisfy the program's
novelty gate.
