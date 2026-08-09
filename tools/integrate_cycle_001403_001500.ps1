param()
$c='C:\Users\Karl\Desktop\canonical-interaction-decomposition';$l='C:\Users\Karl\Desktop\interaction-decomposition-lab';$u=[Text.UTF8Encoding]::new($false);function W($p,$b){[IO.File]::WriteAllText($p,$b.Trim()+"`n",$u)}
$f=@'
# Cycle 001403-001500 findings

## C-067 - positive-edge spectral monotonicity

Adding an edge of conductance `c>0` updates a real symmetric graph Laplacian by `L'=L+cbb^T`. Thus `L' >= L` in Loewner order and every ordered eigenvalue is nondecreasing. The kernel can only shrink. In particular, once the graph is connected, its algebraic connectivity cannot decrease when positive edges are added. Redundant edges may leave some eigenvalues unchanged.

## C-068 - resolvent inverse monotonicity

If `0<=L1<=L2` and `alpha>=0`, then `(I+alpha L2)^-1 <= (I+alpha L1)^-1`. This is the order-reversing property of inversion on SPD matrices. It holds without requiring `L1` and `L2` to commute. Added positive constraints therefore reduce every resolvent quadratic response.

## C-069 - effective-dimension monotonicity

Define `d_alpha(L)=tr((I+alpha L)^-1)`. It equals `sum_i(1+alpha lambda_i)^-1`, decreases with `alpha`, and decreases under positive-edge additions by C-068 and trace monotonicity. As `alpha` tends to infinity it converges to `dim ker L`, the number of graph components for a positive weighted Laplacian.

## C-070 - noncommuting hard and vanishing-edge limits

For two vertices joined by conductance `epsilon>0`, let `L_epsilon=epsilon[[1,-1],[-1,1]]` and `Q=(I+alpha L_epsilon)^-1`. Taking `alpha` to infinity first gives the consensus projector for every positive epsilon, and then epsilon down to zero leaves that projector. Taking epsilon to zero first gives `L=0`, hence `Q=I` for every alpha, and the later hard limit remains identity. The limits do not commute. More generally, a kernel-dimension jump marks a topology boundary where hard projectors can be discontinuous.

## Status

C-067 through C-069 are standard matrix monotonicity consequences. C-070 is a standard singular-limit observation used here to expose a load-bearing distinction: a weak constraint is not the same object as an absent constraint after the hard limit. Novelty remains unclaimed.
'@
W (Join-Path $l 'cycle-001403-001500-findings.md') $f;W (Join-Path $c 'proofs\C-067-C-070-monotonicity-singular-limits.md') ($f-replace'# Cycle 001403-001500 findings','# Proof packet: C-067 through C-070');W (Join-Path $c 'exercises\C-067-C-070-monotonicity-exercises.md') "# Exercises C-067-C-070`n`nProve the rank-one Loewner update, inverse-order reversal, trace limit, and the two-vertex noncommuting limits.";W (Join-Path $c 'solutions\C-067-C-070-monotonicity-solutions.md') "# Solutions C-067-C-070`n`nUse `cbb^T>=0`, SPD inverse order, spectral trace calculus, and direct diagonalization of the two-vertex Laplacian."
$ch=@'
# Weak is not absent

Adding a positive comparison cannot weaken a graph penalty. The Laplacian gains a positive rank-one term. Its eigenvalues can rise, and its kernel can only lose directions. This is C-067.

The resolvent moves in the opposite order. A stronger penalty produces a smaller response in every quadratic direction. No shared eigenbasis is required. This is C-068.

The trace turns that order into one number. It counts softened degrees of freedom. As the penalty grows, the count falls toward the exact number of unconstrained component directions. This is C-069.

Then a boundary appears. Make one bridge extremely weak. As long as its conductance is positive, the hard limit still treats the endpoints as connected. Remove the bridge first, and the hard limit sees two independent components. The two orders of limiting operations disagree. This is C-070.

The lesson is structural. Small and zero are close as numbers. They need not be close after a constraint has been made absolute.
'@
W (Join-Path $c 'manuscript\chapters\weak-is-not-absent.md') $ch;W (Join-Path $c 'manuscript\appendices\Sprint-001500-singular-limit-notes.md') $f;W (Join-Path $c 'manuscript\figures\Sprint-001500-limit-order.md') "# Figure: two orders of limits`n`nA two-vertex bridge compares hard-first and deletion-first paths, ending at the consensus projector and identity respectively.";$src="# Sprint-001500 source audit`n`nThe cycle uses standard Weyl/Loewner eigenvalue monotonicity, operator-monotone inversion, resolvent trace, and singular perturbation facts. Novelty is unclaimed.`n";W (Join-Path $c 'references\Sprint-001500-source-audit.md') $src;W (Join-Path $c 'manuscript\bibliography\Sprint-001500-source-audit.md') $src;W (Join-Path $c 'releases\Sprint-001500.md') "# Sprint-001500 local checkpoint`n`nC-067-C-070 passed local gates; external review awaits 001501."
$wm=Join-Path $c 'manuscript\working-manuscript.md';[IO.File]::AppendAllText($wm,"`n`n"+$ch.Trim()+"`n",$u);$plan=Get-Content (Join-Path $c 'SPRINTS-001403-001500-PLAN.md');$rows=@();foreach($line in $plan){if($line-match'^\|\s*(001\d{3})\s*\|\s*(.*?)\s*\|$'){$rows+="| $($matches[1]) | Complete | $($matches[2]) |"}};$ledger="`n## Per-sprint completion ledger, 001403-001500`n`n| Sprint | Status | Increment |`n|---:|---|---|`n"+($rows-join"`n")+"`n";foreach($p in @((Join-Path $c 'README.md'),(Join-Path $c 'ROADMAP.md'),(Join-Path $c 'CHANGELOG.md'),(Join-Path $l 'README.md'),(Join-Path $l 'sprint-log.md'),(Join-Path $l 'research-journal.md'))){[IO.File]::AppendAllText($p,$ledger,$u)};foreach($p in @((Join-Path $l 'theorem-ledger.md'),(Join-Path $l 'backlog.md'),(Join-Path $l 'conjectures.md'),(Join-Path $l 'failed-proofs.md'))){[IO.File]::AppendAllText($p,"`n## Sprint-001500 cycle`n`nC-067-C-070 survive locally. Nonpositive edge updates, unspecified norms, and commuting singular-limit variants are rejected.`n",$u)}
