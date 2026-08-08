param()
$c='C:\Users\Karl\Desktop\canonical-interaction-decomposition';$l='C:\Users\Karl\Desktop\interaction-decomposition-lab';$u=[Text.UTF8Encoding]::new($false)
function W($p,$b){[IO.File]::WriteAllText($p,$b.Trim()+"`n",$u)}
$gem=@'
# Sprint-001201 Gemini referee report

Gemini reviewed C-055 through C-058 independently. Verdicts: C-055 correct with revisions; C-056 correct as stated; C-057 correct with revisions; C-058 correct with revisions.

- C-055 must state the weighted inner product explicitly and treat a singleton block as spectrum `{1}` with a zero eigenspace of dimension zero.
- C-056 is the standard associativity of weighted means; strict positivity and disjoint partitions suffice, provided the total weight is retained and used.
- C-057 needs finite-dimensional inner-product hypotheses for the adjoint and eigenvalue formula. The ordinary normed-space inequality is only submultiplicativity. For the weighted orthogonal projector, its norm is one.
- C-058 should use simple within-fiber graphs. Connectivity is equivalent to equality propagation; a tree realizes the `m-1` minimum.

The reviewer classified all four facts as standard linear algebra, averaging, and graph theory, with high prior-art risk and no standalone novelty claim.
'@
$cla=@'
# Sprint-001201 Claude referee report

Claude reviewed C-055 through C-058 independently. Verdicts: C-055 correct after making the inner product explicit; C-056 correct with per-level partition and weight-carry revisions; C-057 correct with a substantive typing repair; C-058 correct after specifying the graph class.

- C-055: use `W=diag(w_i)`, all `w_i>0`; the global multiplicities are one with multiplicity the number of fibers and zero with multiplicity `N-k`. Singleton fibers are identity blocks.
- C-056: every internal node of the grouping tree must partition its descendant leaves; groups are nonempty; the pair `(mean,total weight)` must travel upward. Overlap, omission, or unweighted recombination breaks the identity.
- C-057: reconcile the projector as an endomorphism `Pi:H->H` with image `C subset H`, then compose `M:C->Z` after restricting/corestricting to that image. The spectral formula requires finite-dimensional Hilbert spaces and positive-definite `W_H,W_Z`; `A*=W_H^{-1}A^T W_Z`.
- C-058: restrict edges within fibers and use simple loop-free graphs. Equality closure classes are connected components, and the minimum is `N-k`.

The reviewer classified every candidate as standard. Any residual contribution would have to lie in a well-typed synthesis, not in these component facts.
'@
$disp=@'
# Sprint-001201 reasoned disposition

## Accepted

1. Make singleton spectra explicit in C-055: the zero eigenvalue is absent from a singleton block's spectrum, though its algebraic multiplicity is zero.
2. State C-056 on a rooted grouping tree whose children partition the descendant leaves at every internal node; carry the exact pair `(weighted mean,total weight)`.
3. Repair C-057 by declaring `Pi:H->H`, `C=im(Pi) subset H`, and `M:C->Z`; read `M Pi` through the corestriction of `Pi` to `C`. Separate the general induced-norm inequality from the finite-dimensional weighted-Hilbert spectral statement.
4. State C-058 only for simple loop-free graphs with edges confined to a fiber. Treat singletons as connected with zero required edges.
5. Label all four results as standard and keep novelty unclaimed.

## Rejected or narrowed

- No standalone novelty language is accepted.
- No claim that `{0,1}` is literally the spectrum of every singleton block is retained.
- No eigenvalue or adjoint formula is asserted for a merely normed codomain.
- No graph-certificate lower bound is generalized beyond pairwise within-fiber equality edges.

The reserved final-title policy remains unchanged.
'@
W (Join-Path $l 'external-reviews\Sprint-001201-Gemini.md') $gem;W (Join-Path $l 'external-reviews\Sprint-001201-Claude.md') $cla;W (Join-Path $l 'external-reviews\Sprint-001201-disposition.md') $disp
& (Join-Path $l 'tools\write_cycle_checkpoints.ps1') -First 1201 -Last 1202
$proof=Join-Path $c 'proofs\C-055-C-058-projection-certificates.md';$p=[IO.File]::ReadAllText($proof)
$p=$p.Replace('Its spectrum is {1,0} when a fiber has more than one occurrence, with rank one and weighted operator norm one. Singleton fibers have the identity block.','For a fiber of size greater than one its spectrum is {1,0}, with multiplicities 1 and m-1. A singleton block is the identity, so its spectrum is {1} and its zero eigenspace has dimension zero. Globally, eigenvalue 1 has multiplicity equal to the number of fibers and eigenvalue 0 has multiplicity N minus that number. The weighted operator norm is one.')
$p=$p.Replace('Partition the occurrences of one point into groups. If each group passes both its weighted mean and total weight, taking the weighted mean of group means equals the one-stage weighted mean.','Use a rooted grouping tree. At every internal node, the children are nonempty and partition that node''s descendant leaves. If each child passes both its exact weighted mean and total weight, taking the weighted mean of child means equals the one-stage weighted mean.')
$p=$p.Replace('Let Pi be compatibility projection and let M be the direct sum of typed local Mobius matrices. The corrected primitive error is A e with A=M Pi.','Let Pi:H->H be compatibility projection, let C=im(Pi) subset H carry the restricted weighted inner product, and let M:C->Z be the typed local inversion operator. Read A=M Pi:H->Z through the corestriction of Pi to C.')
$p=$p.Replace('Hence ||Ae||<=||A||||e|| in any declared induced norm, and in Euclidean coordinates ||Ae||_2^2=e^T A^T A e.','Hence ||Ae||<=||M||||Pi||||e|| in compatible induced norms, with ||Pi||=1. If H and Z are finite-dimensional weighted Hilbert spaces with positive-definite matrices W_H and W_Z, then A*=W_H^{-1}A^T W_Z and ||A||^2 is the largest generalized eigenvalue of A^T W_Z A v=lambda W_H v.')
$p=$p.Replace('For each point x, build a graph whose vertices are its occurrences and whose edges compare equality.','For each point x, build a simple loop-free graph whose vertices are its occurrences and whose edges compare equality only within that fiber.')
W $proof $p
foreach($rel in @('manuscript\chapters\projection-hierarchy-and-certificates.md','manuscript\appendices\Sprint-001200-projection-technical-notes.md','manuscript\working-manuscript.md')){$q=Join-Path $c $rel;$t=[IO.File]::ReadAllText($q);$t=$t.Replace('Its spectrum is {1,0} when a fiber has more than one occurrence, with rank one and weighted operator norm one. Singleton fibers have the identity block.','For nonsingleton fibers its spectrum is {1,0}; a singleton block has spectrum {1}. The zero multiplicity is m-1, including zero for a singleton.');$t=$t.Replace('A group may send its mean upward, but it must also send its total weight.','At every level the groups must be nonempty partitions. A group may send its mean upward, but it must also send and use its exact total weight.');$t=$t.Replace('Compatibility projection comes first. The direct sum of local Mobius matrices comes second.','Write Pi:H->H and C=im(Pi). Compatibility projection, corestricted to C, comes first. The typed map M:C->Z comes second.');$t=$t.Replace('For each point, occurrence comparisons must form a connected graph.','For each point, comparisons are simple loop-free edges confined to the occurrence fiber, and they must form a connected graph.');W $q $t}
$voice="# Sprint-001202 voice authority record`n`nThe sole voice authority was `order-before-meaning/books/book1/reader/current/master.md`. The pass favored short declarative transitions, explicit load-bearing hypotheses, and a clear separation between established mechanism and unearned interpretation. No previous draft was used as a voice authority.`n";W (Join-Path $l 'external-reviews\Sprint-001202-voice-authority.md') $voice;W (Join-Path $c 'references\Sprint-001202-review-disposition.md') $disp;W (Join-Path $c 'manuscript\bibliography\Sprint-001202-review-disposition.md') $disp;W (Join-Path $c 'releases\Sprint-001202.md') "# Sprint-001202 publication gate`n`nIndependent reviews were reconciled, typing and edge cases were repaired, the sole-authority voice pass was applied, and all verification gates were rerun."
foreach($f in @('README.md','ROADMAP.md','CHANGELOG.md')){$q=Join-Path $c $f;[IO.File]::AppendAllText($q,"`n## Sprint-001202 publication gate`n`nC-055 through C-058 were independently reviewed and narrowed to fully typed standard results. Singleton, hierarchical-partition, Hilbert-space, and simple-graph hypotheses are now explicit.`n",$u)}
foreach($f in @('README.md','sprint-log.md','research-journal.md','theorem-ledger.md')){$q=Join-Path $l $f;[IO.File]::AppendAllText($q,"`n## Sprint-001202 publication gate`n`nGemini and Claude reports were archived separately. The accepted disposition repairs C-055 through C-058 and preserves their standard-fact classification.`n",$u)}
Write-Output 'Integrated Sprints 001201-001202'
