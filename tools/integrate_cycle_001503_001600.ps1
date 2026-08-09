param()
$c='C:\Users\Karl\Desktop\canonical-interaction-decomposition';$l='C:\Users\Karl\Desktop\interaction-decomposition-lab';$u=[Text.UTF8Encoding]::new($false)
function W($p,$b){$d=Split-Path $p -Parent;if($d){[IO.Directory]::CreateDirectory($d)|Out-Null};[IO.File]::WriteAllText($p,$b.Trim()+"`n",$u)}
function A($p,$b){[IO.File]::AppendAllText($p,"`n`n"+$b.Trim()+"`n",$u)}
$proof=@'
# Proof packet: C-071 through C-074

All spaces below are finite-dimensional real Euclidean spaces. Every Laplacian is symmetric and positive semidefinite. The parameter `alpha` is nonnegative and every declared bridge conductance `epsilon` is positive.

## C-071 — the surviving scale

Let

`L_epsilon = epsilon [[1,-1],[-1,1]]`,  `Q_{alpha,epsilon}=(I+alpha L_epsilon)^{-1}`.

With `P=(1/2)[[1,1],[1,1]]` and `P_perp=I-P`, direct diagonalization gives

`Q_{alpha,epsilon}=P+(1+2 alpha epsilon)^{-1}P_perp`.

Thus every joint limit is governed by `tau=alpha epsilon`. If `tau -> 0`, the limit is `I`; if `tau -> t` in `(0,infinity)`, the limit is `P+(1+2t)^{-1}P_perp`; if `tau -> infinity`, the limit is `P`. These exhaust convergent scale regimes. If `tau` has no limit, the resolvent need not have one. The earlier noncommuting sequential limits are only the two endpoint paths `tau -> infinity` and `tau -> 0`.

## C-072 — exact resolvent update for one bridge

Let `L>=0`, `A=I+alpha L`, and `L'=L+epsilon b b^T`. Then `A` is positive definite and, for `alpha epsilon>=0`,

`(I+alpha L')^{-1}=A^{-1} - [alpha epsilon A^{-1}bb^T A^{-1}]/[1+alpha epsilon b^T A^{-1}b]`.

The denominator is at least one. Multiplication by `A+alpha epsilon bb^T` proves the identity without assuming that `L` and `bb^T` commute. The update is negative semidefinite, has rank at most one, and vanishes exactly when `alpha epsilon=0` or `b=0`. Its spectral norm is

`alpha epsilon ||A^{-1}b||^2 / (1+alpha epsilon b^T A^{-1}b)`.

The formula remains valid when `L` is singular because the shifted matrix `A` is positive definite.

## C-073 — first-order gap opened by a weak bridge

Let `L_0=L_1 direct-sum L_2`, where each `L_j` is the Laplacian of a connected graph on `n_j>=1` vertices. Add one bridge between vertices in different components:

`L_epsilon=L_0+epsilon b b^T`.

At `epsilon=0`, the kernel is spanned by the normalized component constants `u_1=1_{n_1}/sqrt(n_1)` and `u_2=1_{n_2}/sqrt(n_2)`. The compression of `bb^T` to this kernel has matrix

`[[1/n_1, -1/sqrt(n_1 n_2)],[-1/sqrt(n_1 n_2),1/n_2]]`.

Its eigenvalues are zero and `1/n_1+1/n_2`. Standard finite-dimensional symmetric perturbation, or a Schur-complement expansion separated from the positive internal gaps, therefore yields

`lambda_2(L_epsilon)=epsilon(1/n_1+1/n_2)+O(epsilon^2)` as `epsilon -> 0+`.

The coefficient is independent of the chosen endpoints; the second-order term is not. Connectedness of each component is essential: otherwise the zero eigenspace is larger and a single bridge need not leave only one zero mode.

## C-074 — the bridge penalty threshold

For any fixed connected `L`, the hard projector is `P_ker`, and

`||(I+alpha L)^{-1}-P_ker||_2 = 1/(1+alpha lambda_2(L))`.

Consequently the error is at most `delta in (0,1)` exactly when

`alpha lambda_2(L) >= delta^{-1}-1`.

For the weak two-component bridge of C-073,

`alpha epsilon(1/n_1+1/n_2)`

is the leading contrast scale. In particular, along any joint path with `epsilon -> 0`, hard merging requires `alpha epsilon -> infinity`; bounded `alpha epsilon` leaves a nonzero component-contrast response. This asymptotic statement also requires `alpha` to dominate the fixed internal gaps if one wants all nonconstant internal modes suppressed. The exact two-vertex threshold is `2 alpha epsilon >= delta^{-1}-1`.

## Status and boundary

C-071 and C-072 are exact identities. C-073 is a first-order asymptotic with a finite-dimensional spectral-gap hypothesis. C-074 combines an exact fixed-graph norm identity with a weak-bridge consequence. All underlying tools are classical; the contribution here is their coordinated use to distinguish absent, weak, and hard constraints. No independent novelty claim is made.
'@
W (Join-Path $c 'proofs\C-071-C-074-surviving-scale.md') $proof
W (Join-Path $l 'cycle-001503-001600-findings.md') ($proof-replace'# Proof packet: C-071 through C-074','# Cycle 001503-001600 findings')
$chapter=@'
# The scale that survives

A weak comparison is not yet an absent comparison. A large penalty is not yet a hard constraint. When both statements are changing at once, neither parameter tells the story by itself.

Start with two sites and one bridge of weight `epsilon`. The constant direction costs nothing. The contrast direction costs `2 epsilon`. After a penalty `alpha`, the corresponding response is

`Q_{alpha,epsilon}=P+(1+2 alpha epsilon)^{-1}(I-P)`.

There is only one scale left: `alpha epsilon`. If it vanishes, the bridge disappears. If it approaches a finite positive number, the bridge survives as a soft comparison. If it diverges, the bridge becomes hard and only consensus remains. The two familiar iterated limits are therefore endpoints of a larger path classification, not a complete account of the singular limit.

The same mechanism persists around a larger graph. Adding one bridge changes the resolvent by one explicit negative rank-one term. Nothing in that identity asks the old operator and the bridge to commute. It asks only that the shifted operator be invertible, which positivity supplies automatically.

Now split the graph into two internally connected pieces of sizes `n_1` and `n_2`. A bridge of weight `epsilon` opens the formerly zero contrast mode at first order:

`lambda_2 = epsilon(1/n_1+1/n_2)+O(epsilon^2)`.

This coefficient has a plain meaning. The same endpoint displacement is diluted across every vertex in each component. Larger components therefore create a softer global contrast.

The penalty needed for agreement follows from the exact resolvent error. On a connected graph it is

`1/(1+alpha lambda_2)`.

To make this error at most `delta`, one needs `alpha lambda_2 >= delta^{-1}-1`. Across a vanishing bridge, the first necessary scale is therefore `alpha epsilon`. If that product stays bounded, the contrast does not disappear. If it diverges and the fixed internal modes are also suppressed, the weak bridge behaves as a hard merge.

The distinction is structural. Deleting an edge changes the kernel. Weakening an edge changes a positive eigenvalue. Hardening a penalty filters every positive eigenvalue. The order of those operations matters because the kernel is the part the resolvent never attenuates.
'@
W (Join-Path $c 'manuscript\chapters\the-scale-that-survives.md') $chapter
A (Join-Path $c 'manuscript\working-manuscript.md') $chapter
$ex=@'
# Exercises: C-071 through C-074

1. Diagonalize the two-vertex Laplacian and prove the three joint-limit regimes in C-071. Construct a path for which `alpha epsilon` oscillates and the resolvent has no limit.
2. Verify C-072 by multiplying the proposed inverse by `I+alpha(L+epsilon bb^T)`. Identify precisely when the update has rank one.
3. Compress a single intercomponent bridge to the kernel of `L_1 direct-sum L_2` and derive the coefficient `1/n_1+1/n_2`.
4. For a target error `delta`, derive the exact fixed-graph threshold in C-074. Explain why controlling the bridge contrast alone does not suppress slow internal modes.
5. For three connected components joined by two weak bridges, write the compression of the perturbation to the three-dimensional component-constant space. Interpret it as a weighted quotient-graph Laplacian.
'@
$sol=@'
# Solutions: C-071 through C-074

1. The normalized constant and contrast vectors have eigenvalues `0` and `2 epsilon`. Functional calculus gives the formula. Choose, for example, `alpha=t/epsilon` for a finite regime and alternate two positive values of `t` for nonconvergence.
2. Set `A=I+alpha L`, `u=alpha epsilon b`, and apply the rank-one inverse identity. The correction has rank one exactly when `alpha epsilon>0` and `b` is nonzero.
3. The bridge has coordinates `1/sqrt(n_1)` and `-1/sqrt(n_2)` against the normalized constants. Its outer product has trace `1/n_1+1/n_2` and determinant zero.
4. The largest nonkernel resolvent eigenvalue is `(1+alpha lambda_2)^{-1}`. Solving this inequality gives the threshold. Internal modes are governed by their own positive eigenvalues.
5. Project each bridge incidence vector onto the component constants and sum its weighted outer product. The result is the Laplacian of the component-level quotient graph with size-normalized incidences.
'@
W (Join-Path $c 'exercises\C-071-C-074-surviving-scale-exercises.md') $ex;W (Join-Path $c 'solutions\C-071-C-074-surviving-scale-solutions.md') $sol
$app="# Sprint-001600 technical appendix`n`nThe proof packet records the exact two-parameter classification, the rank-one resolvent identity, the degenerate-kernel compression, and the spectral-norm threshold. The three-component exercise shows the natural quotient-graph extension without promoting it to a separate theorem."
W (Join-Path $c 'manuscript\appendices\Sprint-001600-surviving-scale-notes.md') $app
$fig="# Figure: three bridge regimes`n`nA single horizontal scale is labelled `tau=alpha epsilon`. The left endpoint `tau=0` retains identity response; finite positive `tau` retains a soft contrast of `(1+2tau)^{-1}`; the right endpoint `tau=infinity` leaves only the consensus projector. The figure must show the continuum between the endpoints, not merely the two iterated limits."
W (Join-Path $c 'manuscript\figures\Sprint-001600-scale-regimes.md') $fig
$src="# Sprint-001600 source and novelty audit`n`nThe cycle uses classical finite-dimensional spectral perturbation, the Sherman-Morrison rank-one inverse identity, graph-Laplacian algebraic connectivity, and resolvent functional calculus. C-071-C-074 are presented as a coordinated synthesis and not as independent novelties. A final bibliography pass must cite authoritative sources for each tool before publication."
W (Join-Path $c 'references\Sprint-001600-source-audit.md') $src;W (Join-Path $c 'manuscript\bibliography\Sprint-001600-source-audit.md') $src
W (Join-Path $c 'releases\Sprint-001600.md') "# Sprint-001600 local evidence gate`n`nC-071-C-074 passed local algebraic and executable checks. Independent review remains scheduled for Sprint-001601; publication remains gated on Sprint-001602."
W (Join-Path $c 'manuscript\frontmatter\Sprint-001600-research-status.md') "# Sprint-001600 research status`n`nThis remains a research draft. The new material coordinates classical facts and makes no independent novelty claim. The reserved final title remains unavailable."
& (Join-Path $l 'tools\write_rich_checkpoints_001503_001600.ps1')
foreach($p in @('README.md','ROADMAP.md','CHANGELOG.md')){A (Join-Path $c $p) "## Sprints 001503-001600`n`nC-071-C-074 classify the surviving joint scale, give the exact rank-one resolvent update, derive the weak-bridge gap, and state the penalty threshold. Each claim is hypothesis-bounded and classical tools are not promoted as novelty."}
foreach($p in @('README.md','sprint-log.md','research-journal.md','theorem-ledger.md')){A (Join-Path $l $p) "## Sprints 001503-001600`n`nThe cycle closes C-071-C-074 with exact identities, asymptotic checks, counterexamples, exercises, and source obligations."
}
Write-Output 'Integrated 001503-001600'
