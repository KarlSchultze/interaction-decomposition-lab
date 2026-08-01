# Cycle 203–300 Findings

## Evidence closure (203–210)

The Sprint-201 disposition was converted into four evidence classes: proved in
the manuscript, verified computationally, supported by a primary source, and
still open. C-016 and C-017 now satisfy the first two classes. C-020 and C-021
are elementary corollaries with deterministic tests. The literature status of
the combined semilattice perturbation package remains open.

## Semilattice representations (211–220)

The joint-eigenspace proof and the semilattice-algebra proof of C-016 are two
views of the same diagonalization. The first is geometrically transparent. The
second writes the primitive idempotents directly by Möbius inversion.

For the pentagon \(N_5=\{0<a<b<1,\ 0<c<1\}\), the nonzero top-row Möbius
coefficients are

\[
\mu(1,1)=1,\quad \mu(b,1)=-1,\quad \mu(c,1)=-1,\quad \mu(0,1)=1.
\]

Thus \(M_1=4\). Restricting an exact grading to a sub-semilattice need not keep
one component per old label: components with identical restricted up-sets
merge. This is the correct form of the restriction warning.

## Stability (221–230)

The general bound remains controlled by

\[
M_x=\sum_{y\le x}|\mu(y,x)|.
\]

Three domain calculations are now explicit:

- on a nonminimal point of a finite chain, \(M_x=2\);
- on a Boolean interval of rank \(r\), \(M_x=2^r\);
- on the subspace lattice over \(\mathbf F_q\), rank \(r\),

\[
M_x=\prod_{i=0}^{r-1}(1+q^i).
\]

The last identity follows from
\(\mu(U,V)=(-1)^kq^{\binom{k}{2}}\) and the Gaussian binomial theorem.
These examples show why an \(\varepsilon\)-small operator perturbation does not
imply a dimension-free component perturbation.

No sharpness claim is made for the constants \(3\eta+\eta^2\),
\(2\eta\), or \(\eta_x+\eta_z+\eta_x\eta_z\).

## Dependent information (231–240)

An exact three-branch construction was verified on

\[
(Z,U,V,W)\in\{0,1\}^4
\]

with independent fair bits and branch sigma-algebras
\(\sigma(Z,U)\), \(\sigma(Z,V)\), and \(\sigma(Z,W)\). Pairwise conditional
expectation products equal projection onto \(\sigma(Z)\), and the generated
finite meet-semilattice satisfies the exact law.

A separate dependent finite distribution was found for which two conditional
expectation projections do not commute. This is the negative control: shared
probability space and nontrivial intersection do not force a commuting square.

## Computation (241–250)

The Boolean fast transform remains \(O(d2^d)\) time and \(O(2^d)\) storage.
The generic finite-poset transform uses a topological order and the recurrence

\[
D(x)=F(x)-\sum_{y<x}D(y).
\]

It is quadratic in the number of poset elements under a dense order relation.
Sparse storage helps only when the observation contract specifies what missing
coalitions mean. Without such a contract, omitted values are unidentified, not
zero.

## Approximation (251–260)

Boolean order tails are exact Parseval tails. Anisotropic bounds replace a
single \(\rho^{|A|}\) by \(\prod_{i\in A}\rho_i\). Arbitrary semilattices do
not inherit a useful rank-tail theorem merely because a rank function exists.
The project therefore keeps C-021 Boolean-only and treats semilattice tail
bounds as domain-specific propositions.

## Independent application (261–270)

The UCI Wine dataset was selected because it is public, externally maintained,
small, and licensed for reuse. The application packet uses a deterministic
holdout protocol, an explicitly frozen feature set, a coalition table of
predictive scores, exact Möbius reconstruction, shuffled-label controls, and a
second nearest-centroid model.

The decomposition passed the algebraic reconstruction check. The application
does not pass as evidence for a universal scientific interpretation: score
components depend on the model, split, metric, and coalition protocol. It is a
reproducible descriptive application, not a causal result.

## Novelty audit (271–280)

Rota's incidence-algebra framework and the classical Hoeffding decomposition
anchor the Boolean results. Semilattice Fourier/Möbius analysis is also
classical. The explicit reference-relative operator defect package remains the
only plausible residual contribution, but the search record is not sufficient
to claim novelty. The reserved final title remains deferred.

## Monograph and final gate (281–300)

The monograph order is frozen as motivation, Boolean inversion, product-space
geometry, finite semilattices, stability, dependent information, computation,
approximation, applications, and open problems. Process history stays in the
repository rather than in the reading path.

All theorem dependencies, counterexamples, experiments, source labels, and
novelty statements were rechecked at the cycle gate. The mathematical core is
coherent. The novelty and independent-domain validation gates remain open.
