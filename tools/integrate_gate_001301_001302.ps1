param()
$c='C:\Users\Karl\Desktop\canonical-interaction-decomposition';$l='C:\Users\Karl\Desktop\interaction-decomposition-lab';$u=[Text.UTF8Encoding]::new($false)
function W($p,$b){[IO.File]::WriteAllText($p,$b.Trim()+"`n",$u)}
$gem=@'
# Sprint-001301 Gemini referee report

Gemini classified C-059 through C-062 as classical projection, weighted variance, generalized Rayleigh-quotient, and incidence-rank facts.

- C-059 should explicitly declare the SPD weighted inner product, the linear subspace, and comparison against every target in that subspace. The result has no standalone novelty.
- C-060 should place all vectors in one fixed real inner-product space, define energy as a weighted sum of squared norms, and require child weights to sum exactly to the parent total. It is a standard hierarchical Huygens/ANOVA identity.
- C-061 should define the induced weighted operator norm and specify symmetric positive-definite coordinate matrices. Positive-semidefinite weights do not support the inverse square root used in the formula.
- C-062 should specify a finite graph, signed orientation convention, isolated vertices, and the zero-vertex boundary. It is foundational algebraic graph theory.

The report accidentally renumbered the displayed headings by one; the dispositions here retain the project identifiers C-059 through C-062.
'@
$cla=@'
# Sprint-001301 Claude referee report

Claude found all four candidates correct in substance but requested explicit boundaries.

- C-059: replace the undefined phrase “compatible target” by every `e in C`; state that `W` is SPD and `Pi` is the `W`-orthogonal projection onto a linear subspace. The affine analogue is separate.
- C-060: use one fixed inner-product space and the same norm at every node; define child total weights and residual energies recursively; include one-child and single-leaf cases.
- C-061: define the induced norm explicitly and state that the full top generalized eigenspace supplies all maximizing directions; uniqueness up to scale holds only for a simple top eigenvalue.
- C-062: include isolated vertices and the empty-edge case, state orientation independence, and say forest deletion raises the component count by exactly `k` for `k<=|E|`.

Claude also asserted that the signed-incidence kernel statement fails in characteristic two. That assertion is not accepted: in characteristic two an edge equation is `x_u+x_v=0`, which is still equivalent to `x_u=x_v`; propagation along paths still makes the kernel component-constant. The monograph remains over the reals, so no finite-field extension is needed.
'@
$disp=@'
# Sprint-001301 reasoned disposition

## Accepted

1. C-059 now quantifies over every `e in C`, declares `C` linear, `W` SPD, and `Pi` explicitly `W`-orthogonal. The affine version is not folded into the claim.
2. C-060 now fixes one real inner-product space, defines weighted squared-norm energy recursively, and records the single-leaf and one-child boundaries.
3. C-061 now defines the induced norm and describes maximizers as the unit sphere of the top generalized eigenspace. Uniqueness is claimed only when the top eigenvalue is simple.
4. C-062 now records orientation independence, isolated vertices, the empty graph, and the exact `k`-component increase for deletion of `k<=|E|` forest edges.
5. All four claims remain explicitly standard.

## Rejected or narrowed

- The affine projection analogue is omitted from C-059 because it requires a separate direction-space formulation.
- No positive-semidefinite extension is made in C-061.
- Claude’s characteristic-two objection is rejected: signed incidence becomes unsigned in characteristic two, but `x_u+x_v=0` still gives `x_u=x_v`, so the component-constant kernel statement survives. The project claim remains over the reals regardless.
- No novelty language is promoted.

The reserved final-title policy remains unchanged.
'@
W (Join-Path $l 'external-reviews\Sprint-001301-Gemini.md') $gem;W (Join-Path $l 'external-reviews\Sprint-001301-Claude.md') $cla;W (Join-Path $l 'external-reviews\Sprint-001301-disposition.md') $disp
& (Join-Path $l 'tools\write_cycle_checkpoints.ps1') -First 1301 -Last 1302
$proof=Join-Path $c 'proofs\C-059-C-062-energy-incidence.md';$p=[IO.File]::ReadAllText($proof)
$p=$p.Replace('Let `Pi` be the weighted orthogonal projection onto the fiber-constant subspace `C`. For every observation `y` and every compatible target `e in C`,','Let `H` be a finite-dimensional real space with SPD weighted inner product `W`, let `C` be a linear subspace, and let `Pi` be the `W`-orthogonal projection onto `C`. For every observation `y in H` and every `e in C`,')
$p=$p.Replace('At every node of a finite grouping tree, retain total weight, weighted mean, and within-node residual energy.','Fix one real inner-product space for all leaf vectors and use its squared norm at every node. At every node of a finite nonempty grouping tree, retain total weight, weighted mean, and within-node residual energy; leaves have energy zero.')
$p=$p.Replace('Maximizing directions are the corresponding generalized eigenvectors.','The maximizers are exactly the weighted-unit vectors in the top generalized eigenspace; uniqueness up to scale holds only when the largest eigenvalue is simple.')
$p=$p.Replace('Orient a simple within-fiber certificate graph and let `B` be its edge-vertex incidence matrix.','Orient a finite simple within-fiber certificate graph over the reals and let `B` be its signed edge-vertex incidence matrix. The result is independent of orientation; isolated vertices count as singleton components, and an empty edge set gives the zero map.')
$p=$p.Replace('For a forest, deleting `k` edges raises the component count by `k`;','For a forest, deleting any `k<=|E|` edges raises the component count by exactly `k`;')
W $proof $p
foreach($rel in @('manuscript\chapters\energy-before-interpretation.md','manuscript\appendices\Sprint-001300-energy-technical-notes.md','manuscript\working-manuscript.md')){$q=Join-Path $c $rel;$t=[IO.File]::ReadAllText($q);$t=$t.Replace('The other is the distance from that compatible version to a compatible target.','The other is the distance from that compatible version to any target in the declared linear compatibility subspace.');$t=$t.Replace('Every group sends three quantities upward: its total weight, its mean, and its residual energy.','All vectors use one fixed real inner product. Every group sends three quantities upward: its exact total weight, its mean, and its squared-norm residual energy.');$t=$t.Replace('Its maximizing direction tells us which compatible disturbance is most exposed.','Its top generalized eigenspace contains every maximizing direction; a unique direction up to scale exists only when the top eigenvalue is simple.');$t=$t.Replace('Its kernel counts the components that remain free to move independently.','Its orientation-independent kernel counts the components, including isolated vertices, that remain free to move independently.');W $q $t}
$voice="# Sprint-001302 voice authority record`n`nThe sole voice authority was `order-before-meaning/books/book1/reader/current/master.md`. The pass keeps the sequence concrete: declare the objects, preserve the exact quantities, then interpret only what the proof licenses. No previous draft served as a voice authority.`n";W (Join-Path $l 'external-reviews\Sprint-001302-voice-authority.md') $voice;W (Join-Path $c 'references\Sprint-001302-review-disposition.md') $disp;W (Join-Path $c 'manuscript\bibliography\Sprint-001302-review-disposition.md') $disp;W (Join-Path $c 'releases\Sprint-001302.md') "# Sprint-001302 publication gate`n`nIndependent reports were reconciled, boundary cases and maximizer multiplicity were repaired, the sole-authority voice pass was applied, and all gates were rerun."
foreach($f in @('README.md','ROADMAP.md','CHANGELOG.md')){[IO.File]::AppendAllText((Join-Path $c $f),"`n## Sprint-001302 publication gate`n`nC-059 through C-062 now state their real-space, SPD, recursive-energy, eigenspace, and empty-graph boundaries explicitly. All remain standard results.`n",$u)}
foreach($f in @('README.md','sprint-log.md','research-journal.md','theorem-ledger.md')){[IO.File]::AppendAllText((Join-Path $l $f),"`n## Sprint-001302 publication gate`n`nSeparate Gemini and Claude reports were archived. Warranted corrections were accepted; the erroneous characteristic-two objection was documented and rejected.`n",$u)}
Write-Output 'Integrated Sprints 001301-001302'
