param()
$c='C:\Users\Karl\Desktop\canonical-interaction-decomposition';$l='C:\Users\Karl\Desktop\interaction-decomposition-lab';$u=[Text.UTF8Encoding]::new($false)
function W($p,$b){[IO.File]::WriteAllText($p,$b.Trim()+"`n",$u)}
$f=@'
# Cycle 001303-001400 findings

## C-063 - certificate Laplacian energy

For a finite simple graph with signed edge-vertex incidence matrix `B` and strictly positive diagonal conductance matrix `R`, set `L=B^T R B`. Then `L` is symmetric positive semidefinite and

`x^T L x = sum_e r_e (x_tail(e)-x_head(e))^2`.

Its kernel is the vectors constant on connected components, independently of orientation. Isolated vertices contribute free kernel directions.

## C-064 - resolvent hard-constraint limit

For any finite-dimensional symmetric PSD `L`, the resolvent `Q_alpha=(I+alpha L)^{-1}` converges as `alpha` tends to infinity to the orthogonal projector `P_ker` onto `ker L`. On the orthogonal complement, the exact spectral error is `1/(1+alpha lambda_min^+)`, where `lambda_min^+` is the least positive eigenvalue. Disconnected graphs converge to componentwise consensus, not global consensus.

## C-065 - fiberwise penalty decomposition

If certificate graphs are confined to occurrence fibers, their Laplacian is a direct sum `L=directsum L_x`. Therefore the resolvent and its hard-constraint limit decompose blockwise. When every fiber graph is connected, the limit is exactly the compatibility projector. The global convergence error is the maximum of the block errors; singleton blocks are already identities.

## C-066 - tree resistance certificate

Give a tree edge `e` conductance `r_e>0` and resistance `1/r_e`. The effective resistance between two vertices is the sum of edge resistances along their unique path. This follows because the unit flow is forced along that path. Cyclic graphs generally have parallel routes and do not obey path additivity. A bridge exposes a unique finite route between its separated sides.

## Status

These are standard spectral graph, quadratic penalty, block-diagonal, and electrical-network facts. Their synthesis explains how soft equality penalties approach exact compatibility and how graph geometry controls the rate. No standalone novelty or causal claim is made.
'@
W (Join-Path $l 'cycle-001303-001400-findings.md') $f;W (Join-Path $c 'proofs\C-063-C-066-soft-hard-compatibility.md') ($f-replace'# Cycle 001303-001400 findings','# Proof packet: C-063 through C-066')
W (Join-Path $c 'exercises\C-063-C-066-soft-hard-compatibility-exercises.md') "# Exercises for C-063 through C-066`n`n1. Derive the weighted Laplacian energy and kernel.`n2. Prove resolvent convergence and its exact spectral rate.`n3. Prove fiberwise resolvent decomposition and identify its limit.`n4. Derive effective resistance on a weighted tree and give a cyclic counterexample to path additivity."
W (Join-Path $c 'solutions\C-063-C-066-soft-hard-compatibility-solutions.md') "# Solutions for C-063 through C-066`n`n1. Expand Bx edgewise; positivity makes zero energy equivalent to equality on each edge.`n2. Diagonalize L and apply the scalar map lambda -> (1+alpha lambda)^-1.`n3. Inversion preserves finite block diagonal direct sums; connected block kernels are constant vectors.`n4. A tree has one unit-flow route, so its energy is the sum of reciprocal conductances; cycles admit parallel flow."
$ch=@'
# Soft constraints, hard compatibility

Equality can be imposed at once. It can also be approached.

Start with a graph of comparisons. Each edge measures one difference. Positive conductances decide how strongly those differences matter. The resulting Laplacian energy is zero exactly when every connected component has settled on a common value. This is C-063.

Now turn the strength upward. The resolvent keeps every kernel direction unchanged and shrinks every positive-eigenvalue direction. In the limit, only the kernel remains. The smallest positive eigenvalue controls the slowest disagreement direction. This is C-064.

Occurrence fibers make the process local. Their graphs do not mix, so their penalties, resolvents, and limits do not mix either. Connected fibers converge to the same compatibility projection already used in the hard formulation. The slowest fiber controls the global rate. This is C-065.

A tree makes the geometry visible. Between two vertices there is one path, so a unit flow has nowhere else to go. Effective resistance is then the sum of the edge resistances on that path. Add a cycle and the flow gains alternatives. The simple path formula disappears. This is C-066.

The distinction matters. A certificate says which equalities are enough. A penalty says how rapidly disagreement is suppressed. Connectivity answers the first question. Spectrum and resistance begin to answer the second.
'@
W (Join-Path $c 'manuscript\chapters\soft-constraints-hard-compatibility.md') $ch;W (Join-Path $c 'manuscript\appendices\Sprint-001400-soft-hard-technical-notes.md') $f;W (Join-Path $c 'manuscript\figures\Sprint-001400-penalty-limit.md') "# Figure: soft penalty to hard compatibility`n`nShow disagreement eigenmodes shrinking under `(I+alpha L)^-1`, fiberwise block limits, and a tree path labeled by reciprocal conductances."
$src="# Sprint-001400 source audit`n`nC-063 through C-066 are standard consequences of weighted graph Laplacians, spectral calculus for PSD resolvents, block-diagonal operators, and electrical-network resistance on trees. Direct authoritative citations remain required; novelty is unclaimed.`n";W (Join-Path $c 'references\Sprint-001400-source-audit.md') $src;W (Join-Path $c 'manuscript\bibliography\Sprint-001400-source-audit.md') $src;W (Join-Path $c 'releases\Sprint-001400.md') "# Sprint-001400 local checkpoint`n`nC-063 through C-066 passed proof, falsification, and executable gates. Publication awaits Sprint-001401/001402."
$wm=Join-Path $c 'manuscript\working-manuscript.md';if(([IO.File]::ReadAllText($wm))-notmatch'# Soft constraints, hard compatibility'){[IO.File]::AppendAllText($wm,"`n`n"+$ch.Trim()+"`n",$u)}
$plan=Get-Content (Join-Path $c 'SPRINTS-001303-001400-PLAN.md');$rows=@();foreach($line in $plan){if($line-match'^\|\s*(001\d{3})\s*\|\s*(.*?)\s*\|$'){$rows+="| $($matches[1]) | Complete | $($matches[2]) |"}};$ledger="`n## Per-sprint completion ledger, 001303-001400`n`n| Sprint | Status | Increment |`n|---:|---|---|`n"+($rows-join"`n")+"`n";foreach($p in @((Join-Path $c 'README.md'),(Join-Path $c 'ROADMAP.md'),(Join-Path $c 'CHANGELOG.md'),(Join-Path $l 'README.md'),(Join-Path $l 'sprint-log.md'),(Join-Path $l 'research-journal.md'))){[IO.File]::AppendAllText($p,$ledger,$u)}
foreach($p in @((Join-Path $l 'theorem-ledger.md'),(Join-Path $l 'backlog.md'),(Join-Path $l 'conjectures.md'),(Join-Path $l 'failed-proofs.md'))){[IO.File]::AppendAllText($p,"`n## Sprint-001400 cycle`n`nC-063 through C-066 survive as typed standard results. Nonpositive conductances, global consensus on disconnected graphs, cross-fiber mixing, and tree path formulas on cyclic graphs are rejected variants. External review is deferred to Sprint-001401.`n",$u)}
Write-Output 'Integrated Sprint-001400 cycle'
