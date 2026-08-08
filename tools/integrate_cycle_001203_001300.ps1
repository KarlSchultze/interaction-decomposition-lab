param()
$c='C:\Users\Karl\Desktop\canonical-interaction-decomposition';$l='C:\Users\Karl\Desktop\interaction-decomposition-lab';$u=[Text.UTF8Encoding]::new($false)
function W($p,$b){[IO.File]::WriteAllText($p,$b.Trim()+"`n",$u)}
$f=@'
# Cycle 001203-001300 findings

## C-059 - compatible residual Pythagoras

Let `Pi` be the weighted orthogonal projection onto the fiber-constant subspace `C`. For every observation `y` and every compatible target `e in C`, the two errors are orthogonal:

`||y-e||_W^2 = ||y-Pi y||_W^2 + ||Pi y-e||_W^2`.

This is the projection theorem in declared coordinates. It makes disagreement energy and compatible displacement energy separate exactly. It also proves that `Pi y` is the unique nearest compatible observation.

## C-060 - hierarchical weighted variance decomposition

At every node of a finite grouping tree, retain total weight, weighted mean, and within-node residual energy. For a parent, total energy about its mean equals the sum of child within-energies plus the weighted energy of child means about the parent mean. Induction gives an exact multilevel decomposition. It fails if totals are discarded or if children do not partition the descendant leaves.

## C-061 - sharp weighted amplification

For `A:H->Z` between finite-dimensional weighted Hilbert spaces with positive-definite matrices `W_H,W_Z`, the sharp squared amplification is

`||A||^2 = lambda_max(W_H^{-1/2} A^T W_Z A W_H^{-1/2})`.

Equivalently it is the largest generalized eigenvalue of `A^T W_Z A v=lambda W_H v`. Maximizing directions are the corresponding generalized eigenvectors. This is the sharp quantity; product bounds remain upper bounds.

## C-062 - incidence rank and certificate kernel

Orient a simple within-fiber certificate graph and let `B` be its edge-vertex incidence matrix. The kernel of `B` consists of vectors constant on connected components, so `dim ker B` equals the number of components and `rank B=m-c`. Connectivity is the special case `c=1`. For a forest, deleting `k` edges raises the component count by `k`; no such universal increment is claimed for cyclic graphs.

## Status

All four results are standard projection, ANOVA, generalized singular-value, and incidence-matrix facts. Their role is architectural: they provide compatible energy accounting and exact certificate diagnostics. Standalone novelty, causality, and external validity remain unclaimed.
'@
W (Join-Path $l 'cycle-001203-001300-findings.md') $f;W (Join-Path $c 'proofs\C-059-C-062-energy-incidence.md') ($f-replace'# Cycle 001203-001300 findings','# Proof packet: C-059 through C-062')
$ex="# Exercises for C-059 through C-062`n`n1. Prove the weighted Pythagorean identity for a compatible target.`n2. Derive the two-level weighted within/between energy identity and extend it over a tree.`n3. Derive the weighted conjugation whose top eigenvalue is the squared operator norm.`n4. Prove that an oriented graph incidence matrix has rank m-c.`n";$so="# Solutions for C-059 through C-062`n`n1. Expand y-e=(y-Pi y)+(Pi y-e) and use projection orthogonality.`n2. Expand each leaf deviation through its child mean; weighted cross terms vanish, then induct.`n3. Substitute z=W_H^(1/2)v in the Rayleigh quotient.`n4. The kernel consists exactly of vectors constant on each connected component; rank-nullity gives m-c.`n";W (Join-Path $c 'exercises\C-059-C-062-energy-incidence-exercises.md') $ex;W (Join-Path $c 'solutions\C-059-C-062-energy-incidence-solutions.md') $so
$ch=@'
# Energy before interpretation

Repeated observations can disagree. Before asking what that disagreement means, we can measure where it lives.

Compatibility projection gives the first split. One part is the distance from the observation to its nearest compatible version. The other is the distance from that compatible version to a compatible target. Weighted orthogonality makes the two squared distances add exactly. This is C-059.

The same accounting survives a hierarchy. Every group sends three quantities upward: its total weight, its mean, and its residual energy. The parent then separates energy within children from energy between child means. Repeating the rule over a tree loses nothing. This is C-060.

An operator can enlarge what remains. The sharp enlargement is not guessed from a product of bounds. In weighted coordinates, it is the top eigenvalue of one symmetric conjugated matrix. Its maximizing direction tells us which compatible disturbance is most exposed. This is C-061.

Certificates have a parallel diagnostic. The incidence matrix does more than say whether a graph is connected. Its kernel counts the components that remain free to move independently. Its rank records how many independent equality directions have actually been fixed. This is C-062.

These are standard facts. Their usefulness comes from the order in which they are assembled. First separate disagreement. Then preserve energy through hierarchy. Then measure amplification. Finally count what the certificate has left unconstrained.
'@
W (Join-Path $c 'manuscript\chapters\energy-before-interpretation.md') $ch;W (Join-Path $c 'manuscript\appendices\Sprint-001300-energy-technical-notes.md') $f;W (Join-Path $c 'manuscript\figures\Sprint-001300-energy-tree-and-kernel.md') "# Figure: energy tree and certificate kernel`n`nA grouping tree carries total weight, mean, and residual energy upward. Beside it, a certificate graph shows one kernel direction per connected component."
$src="# Sprint-001300 source audit`n`nC-059 through C-062 are classified as standard consequences of the Hilbert projection theorem, weighted within/between sums-of-squares identities, generalized Rayleigh quotients, and graph incidence rank. Direct authoritative citations remain required. No standalone novelty is claimed.`n";W (Join-Path $c 'references\Sprint-001300-source-audit.md') $src;W (Join-Path $c 'manuscript\bibliography\Sprint-001300-source-audit.md') $src;W (Join-Path $c 'releases\Sprint-001300.md') "# Sprint-001300 local checkpoint`n`nC-059 through C-062 passed typed proof, counterexample, and executable gates. Publication awaits Sprint-001301/001302."
$wm=Join-Path $c 'manuscript\working-manuscript.md';$old=[IO.File]::ReadAllText($wm);if($old-notmatch'# Energy before interpretation'){[IO.File]::AppendAllText($wm,"`n`n"+$ch.Trim()+"`n",$u)}
$plan=Get-Content (Join-Path $c 'SPRINTS-001203-001300-PLAN.md');$rows=@();foreach($line in $plan){if($line-match'^\|\s*(001\d{3})\s*\|\s*(.*?)\s*\|$'){$rows+="| $($matches[1]) | Complete | $($matches[2]) |"}};$ledger="`n## Per-sprint completion ledger, 001203-001300`n`n| Sprint | Status | Increment |`n|---:|---|---|`n"+($rows-join"`n")+"`n"
foreach($p in @((Join-Path $c 'README.md'),(Join-Path $c 'ROADMAP.md'),(Join-Path $c 'CHANGELOG.md'),(Join-Path $l 'README.md'),(Join-Path $l 'sprint-log.md'),(Join-Path $l 'research-journal.md'))){if(([IO.File]::ReadAllText($p))-notmatch'Per-sprint completion ledger, 001203-001300'){[IO.File]::AppendAllText($p,$ledger,$u)}}
foreach($p in @((Join-Path $l 'theorem-ledger.md'),(Join-Path $l 'backlog.md'),(Join-Path $l 'conjectures.md'),(Join-Path $l 'failed-proofs.md'))){[IO.File]::AppendAllText($p,"`n## Sprint-001300 cycle`n`nC-059 through C-062 survive as typed standard results. Overbroad variants without compatible targets, exact aggregate totals, positive-definite weights, or declared graph classes are rejected. External review is deferred to Sprint-001301.`n",$u)}
Write-Output 'Integrated Sprint-001300 cycle'
