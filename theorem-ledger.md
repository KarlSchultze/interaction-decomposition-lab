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

### C-005: Boolean-lattice reconstruction

- **Status:** Audited
- **Statement:** Every finite set function is reconstructed on every subset by the subset sum of its Boolean-lattice Möbius coefficients.
- **Definitions:** D-016–D-018.
- **Assumptions:** finite `N`; vector-valued set function.
- **Dependencies:** finite binomial cancellation; classical Möbius inversion.
- **Proof obligations:** O-010–O-012.
- **Evidence:** `proofs/C-005.md`; `experiments/check_mobius.py`; `audits/C-005-C-009.md`.
- **History:** Sprints 024–027 — admitted, proved, tested, and audited.
- **Promotion:** Ready for bounded supporting use after Sprint-050; no novelty claim.

### C-006: Transform-relative uniqueness

- **Status:** Audited
- **Statement:** The Möbius coefficients are the unique family satisfying subset-sum reconstruction.
- **Definitions:** D-016–D-018.
- **Assumptions:** those of C-005.
- **Dependencies:** C-005 and finite induction.
- **Proof obligations:** base case, induction step, scope limitation.
- **Evidence:** `proofs/C-006.md`; `audits/C-005-C-009.md`.
- **History:** Sprints 028–030 — admitted, proved, tested, and audited.
- **Promotion:** Ready for bounded supporting use after Sprint-050.

### C-007: Relabeling equivariance

- **Status:** Audited
- **Statement:** Möbius coefficients commute with bijective relabeling of the ground set.
- **Definitions:** D-016, D-017, D-020.
- **Assumptions:** a bijection of finite ground sets.
- **Dependencies:** finite-sum reindexing.
- **Proof obligations:** subset bijection, cardinality preservation, transported values.
- **Evidence:** `proofs/C-007.md`; `experiments/check_mobius.py`; `audits/C-005-C-009.md`.
- **History:** Sprints 041–044 — admitted, proved, tested, and audited.
- **Promotion:** Ready for bounded supporting use after Sprint-050.

### C-008: Finite-difference representation

- **Status:** Audited
- **Statement:** Each Möbius coefficient equals the corresponding iterated finite difference at the empty set.
- **Definitions:** D-016–D-018.
- **Assumptions:** finite `N`; additive codomain.
- **Dependencies:** expansion of commuting finite-difference operators.
- **Proof obligations:** operator definition, expansion, sign convention.
- **Evidence:** `proofs/C-008.md`; `audits/C-005-C-009.md`.
- **History:** Sprint-045 — translated and audited.
- **Promotion:** Ready for bounded supporting use after Sprint-050.

### C-009: Order-truncation tail bound

- **Status:** Audited
- **Statement:** At `N`, the order-`k` remainder is the sum of coefficients above order `k`, with the corresponding finite norm bound.
- **Definitions:** D-016–D-019.
- **Assumptions:** C-005; normed codomain for the inequality.
- **Dependencies:** C-005 and the finite triangle inequality.
- **Proof obligations:** partition by order and apply the norm inequality.
- **Evidence:** `proofs/C-009.md`; `audits/C-005-C-009.md`.
- **History:** Sprints 031–040 — formulated, proved, tested, reviewed, and audited.
- **Promotion:** Ready for bounded supporting use after Sprint-050.

### C-010: Finite Möbius stability

- **Status:** Audited
- **Statement:** Uniform input error `delta` changes coefficient `A` by at most `2^|A| delta`.
- **Evidence:** `proofs/C-010.md`; `experiments/check_stability.py`.
- **Promotion:** Bounded supporting result.

### C-011: Averaging-operator algebra

- **Status:** Audited
- **Statement:** Product-space averages satisfy `E_AE_B=E_(A intersection B)` and are orthogonal projections.
- **Evidence:** `proofs/C-011-C-015.md`; `experiments/check_product_decomposition.py`.
- **Promotion:** Ready for bounded exposition.

### C-012: Canonical product-space decomposition

- **Status:** Audited
- **Statement:** Operator Möbius inversion gives the unique orthogonal component family.
- **Evidence:** `proofs/C-011-C-015.md`; `experiments/check_product_decomposition.py`.
- **Promotion:** Ready for bounded exposition.

### C-013: Projection and energy calculus

- **Status:** Audited
- **Statement:** Components satisfy reconstruction, Parseval, and exact order-tail energy identities.
- **Evidence:** `proofs/C-011-C-015.md`.
- **Promotion:** Ready for bounded exposition.

### C-016: Semilattice projection decomposition

- **Status:** Audited
- **Statement:** A finite meet-semilattice representation by self-adjoint
  projections has unique pairwise orthogonal Möbius components `Q_x` that sum
  to the identity and reconstruct every filtration projection.
- **Definitions:** D-031–D-034.
- **Assumptions:** finite meet-semilattice with top; Hilbert space;
  `E_1=I`, `E_xE_y=E_(x meet y)`, and `E_x*=E_x`.
- **Dependencies:** finite-poset Möbius inversion and semilattice-algebra
  multiplication.
- **Evidence:** `proofs/C-016.md`; `semilattice-projection-system.md`;
  `semilattice-source-audit.md`.
- **History:** Sprints 111–120 — defined, proved, delimited, compared, and
  audited.
- **Promotion:** Bounded classical exposition only; no novelty claim.

### C-014: Relabeling naturality

- **Status:** Audited
- **Statement:** Measure-preserving coordinate relabeling intertwines component projections.
- **Evidence:** `proofs/C-011-C-015.md`.
- **Promotion:** Ready for bounded exposition.

### C-015: Operator/Möbius compatibility

- **Status:** Audited
- **Statement:** `Pi_Af` is the Möbius coefficient of `A -> E_Af`.
- **Evidence:** `proofs/C-011-C-015.md`.
- **Promotion:** Ready for bounded exposition.

### C-017: Reference-model perturbation bound

- **Status:** Audited
- **Statement:** If an operator family is uniformly `epsilon`-close to an exact
  semilattice projection system, its Möbius components are within
  `M_x epsilon` of the exact components, with explicit component-defect bounds.
- **Definitions:** D-033–D-036.
- **Assumptions:** finite meet-semilattice; operator norm; specified exact
  reference system.
- **Evidence:** `proofs/C-017.md`; `approximate-operator-system.md`.
- **History:** Sprints 121–130.
- **Promotion:** Bounded classical perturbation estimate; no novelty claim.

### C-018: Meet-admissible dependent decomposition

- **Status:** Audited
- **Statement:** A finite semilattice of conditional-expectation projections
  satisfying the meet-composition law has the C-016 orthogonal decomposition,
  even when named observables are dependent.
- **Definitions:** D-031, D-033, D-034, D-037.
- **Assumptions:** finite probability space and meet-admissible information
  family.
- **Evidence:** `proofs/C-018.md`; `dependent-commuting-square-system.md`.
- **History:** Sprints 131–140.
- **Promotion:** Bounded classical extension; no causal or novelty claim.

### C-019: Functorial splitting

- **Status:** Audited
- **Statement:** Exact self-adjoint semilattice representations and orthogonal
  semilattice-graded Hilbert spaces are mutually recovered by zeta and Möbius
  transforms; intertwiners preserve components and tensor products split
  componentwise.
- **Definitions:** D-031–D-034, D-038, D-039.
- **Assumptions:** fixed finite meet-semilattice with top.
- **Evidence:** `proofs/C-019.md`; `universal-splitting.md`.
- **History:** Sprints 141–150.
- **Promotion:** Bounded categorical exposition; novelty deferred.

### C-020: Dense Boolean transform complexity

- **Status:** Audited
- **Statement:** All Boolean zeta or Möbius coefficients can be computed in
  `O(n2^n)` arithmetic operations and `O(2^n)` storage; unrestricted exact
  value-oracle recovery requires `2^n` queries in the worst case.
- **Definitions:** D-040–D-043.
- **Evidence:** `proofs/C-020.md`; `experiments/check_fast_mobius.py`.
- **History:** Sprints 151–160.
- **Promotion:** Classical computational baseline; no novelty claim.

### C-021: Dimension-aware orthogonal tail bound

- **Status:** Audited
- **Statement:** Component bounds `||Pi_Af||_2<=C rho^|A|` imply
  `||f-T_kf||_2^2 <= C^2 sum_(j>k)binom(n,j)rho^(2j)`.
- **Definitions:** D-044 and the product-space component system.
- **Evidence:** `proofs/C-021.md`; `quantitative-approximation.md`.
- **History:** Sprints 161–170.
- **Promotion:** Conditional classical bound; no structural-decay or novelty
  claim.

“The LRAK Theorem” is reserved for the final grand theorem and must not be used elsewhere.
# Sprint-001100 additions

- C-051: finite-cover restriction-difference equalizer, proved as a standard pointwise gluing fact.
- C-052: strictly positive weighted-consensus contraction with induced local inversion bounds, proved as finite-dimensional projection.
- C-053: lower-ideal cover-refinement naturality, proved under same-domain coverage and inherited orders.
- C-054: exact `N-|P|` representative-comparison certificate count and declared-input local recurrence work, proved within the stated scheme.

None is promoted as historically novel. The next decision gate is Sprint-001101/001102.
# Sprint-001200 additions

- C-055: compatibility projection decomposes into weighted point-fiber blocks with idempotence, weighted self-adjointness, rank, spectrum, and norm stated explicitly.
- C-056: hierarchical weighted consensus equals direct consensus when every aggregate carries both its mean and total weight.
- C-057: corrected primitive error is the typed operator `A=M Pi`, with induced norm and exact Euclidean quadratic form.
- C-058: connected pairwise equality certificates require and attain `N-|P|` edges across occurrence fibers.

All remain classified as standard finite consequences pending Sprint-001201 review.

## Sprint-001202 publication gate

Gemini and Claude reports were archived separately. The accepted disposition repairs C-055 through C-058 and preserves their standard-fact classification.

## Sprint-001300 cycle

C-059 through C-062 survive as typed standard results. Overbroad variants without compatible targets, exact aggregate totals, positive-definite weights, or declared graph classes are rejected. External review is deferred to Sprint-001301.

## Sprint-001302 publication gate

Separate Gemini and Claude reports were archived. Warranted corrections were accepted; the erroneous characteristic-two objection was documented and rejected.

## Sprint-001400 cycle

C-063 through C-066 survive as typed standard results. Nonpositive conductances, global consensus on disconnected graphs, cross-fiber mixing, and tree path formulas on cyclic graphs are rejected variants. External review is deferred to Sprint-001401.

## Sprint-001402 publication gate

Independent reports were archived and all warranted precision revisions applied.

## Sprint-001500 cycle

C-067-C-070 survive locally. Nonpositive edge updates, unspecified norms, and commuting singular-limit variants are rejected.


## Sprints 001503-001600

The cycle closes C-071-C-074 with exact identities, asymptotic checks, counterexamples, exercises, and source obligations.


## Sprint-001502 publication gate

Both referee reports were archived and all warranted precision revisions were applied.


## Sprint-001602 publication gate

Both reports were archived; the growing-family overreach was excluded and all warranted corrections were applied.
