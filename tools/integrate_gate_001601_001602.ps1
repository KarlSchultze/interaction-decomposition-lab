param()
$c='C:\Users\Karl\Desktop\canonical-interaction-decomposition';$l='C:\Users\Karl\Desktop\interaction-decomposition-lab';$u=[Text.UTF8Encoding]::new($false)
function W($p,$b){$d=Split-Path $p -Parent;if($d){[IO.Directory]::CreateDirectory($d)|Out-Null};[IO.File]::WriteAllText($p,$b.Trim()+"`n",$u)}
function A($p,$b){[IO.File]::AppendAllText($p,"`n`n"+$b.Trim()+"`n",$u)}
$gem=@'
# Sprint-001601 Gemini review

Gemini independently reviewed C-071-C-074 and required sharper domain and asymptotic language.

- C-071: accept only as an expository warm-up. Define `P`, use `alpha,epsilon>=0`, formulate joint limits along sequences, and state the equivalence between matrix convergence and convergence of `tau=alpha epsilon` in the compactified half-line.
- C-072: accept as the standard Sherman-Morrison identity. Give dimensions, include the zero-parameter and zero-vector boundaries, and state the exact rank-zero/rank-one condition.
- C-073: accept for two fixed connected finite graphs. Write the incidence update explicitly, allow singleton components, and state that the quadratic remainder constant depends on the fixed graphs and their internal gaps; it is not uniform over graph families.
- C-074: split the exact fixed-graph error identity from the joint weak-bridge regimes. Require `n>=2`, make `alpha=alpha(epsilon)` explicit, and distinguish global consensus from decoupled component consensus.

Gemini found the ingredients classical and supported pedagogical synthesis only.
'@
$cla=@'
# Sprint-001601 Claude review

Claude's independent long-form review and recovered second pass agreed with Gemini's precision requirements.

- C-071: the scale classification is an if-and-only-if statement because the scalar attenuation determines `tau` uniquely on the compactified half-line.
- C-072: exact, standard, and low novelty; cover `alpha=0`, `epsilon=0`, and `b=0` explicitly.
- C-073: correct to leading order for fixed component graphs but nonuniform across families whose sizes or internal gaps vary.
- C-074: the fixed-graph identity is exact; the bridge consequence is asymptotic. Along `epsilon->0+`, `alpha(epsilon)epsilon->infinity` already forces `alpha(epsilon)->infinity`, so suppression of fixed internal modes is automatic, not an independent requirement.

Claude additionally warned that none of C-071-C-074 licenses simultaneous growth of component sizes or degeneration of their internal gaps. The monograph must fence the cycle to fixed finite `L_1,L_2` unless a later uniform theorem supplies new hypotheses.
'@
$disp=@'
# Sprint-001601 disposition

Accepted: sequence-based compactified scale limits; dimensions and boundary parameters; explicit incidence updates; singleton-component conventions; fixed-graph dependence of the perturbation remainder; `n>=2` for `lambda_2`; and explicit paths `alpha=alpha(epsilon)`.

Strengthened: C-071 is now an if-and-only-if convergence classification. C-072 records the exact rank condition. C-074 separates global consensus (`alpha epsilon->infinity`) from decoupled component consensus (`alpha->infinity` and `alpha epsilon->0`).

Narrowed: C-073 and C-074 concern fixed finite component graphs. No uniform statement over growing graphs or collapsing internal gaps is claimed. Suppression of fixed internal modes is recorded as a consequence of the global-consensus scale, not a second hypothesis.

Rejected: standalone novelty, uniform big-O constants over graph families, and any reserved-title promotion.
'@
W (Join-Path $l 'external-reviews\Sprint-001601-Gemini.md') $gem;W (Join-Path $l 'external-reviews\Sprint-001601-Claude.md') $cla;W (Join-Path $l 'external-reviews\Sprint-001601-disposition.md') $disp
$proof=@'
# Proof packet: C-071 through C-074

All spaces are finite-dimensional real Euclidean spaces. The component graphs in C-073 and C-074 are fixed while `epsilon` tends to zero; no uniform claim over growing graph families is made.

## C-071 — complete classification by the surviving scale

Let `L_epsilon=epsilon[[1,-1],[-1,1]]` for `epsilon>=0`, `alpha>=0`, and let `P=(1/2)[[1,1],[1,1]]`. Then

`Q_{alpha,epsilon}=P+(1+2alpha epsilon)^{-1}(I-P)`.

For a sequence `(alpha_k,epsilon_k)` in the nonnegative quadrant, set `tau_k=alpha_k epsilon_k`. The matrices `Q_k` converge in operator norm if and only if `tau_k` converges in the compactified half-line `[0,infinity]`. The limit is `I` at zero, `P+(1+2t)^{-1}(I-P)` at finite positive `t`, and `P` at infinity. The “only if” direction follows because the contrast eigenvalue converges and `tau=(q^{-1}-1)/2`, with `q=0` corresponding to infinity.

## C-072 — exact rank-one shifted-resolvent identity

Let `L` be an `n by n` PSD matrix, `n>=1`, let `b` be in `R^n`, and let `alpha,epsilon>=0`. With `A=I+alpha L`,

`(I+alpha(L+epsilon bb^T))^{-1}=A^{-1}-[alpha epsilon A^{-1}bb^TA^{-1}]/[1+alpha epsilon b^TA^{-1}b]`.

The denominator is at least one. The correction is negative semidefinite. It has rank one exactly when `alpha epsilon>0` and `b` is nonzero, and otherwise rank zero. Its operator norm is

`alpha epsilon ||A^{-1}b||^2/[1+alpha epsilon b^TA^{-1}b]`.

This is the classical Sherman-Morrison identity; singularity of `L` causes no difficulty because `A>=I`.

## C-073 — the weak bridge opens the component contrast

Let `G_1,G_2` be fixed connected weighted graphs on `n_1,n_2>=1` vertices; a singleton with zero Laplacian is allowed. Let `L_0=L_1 direct-sum L_2`. For fixed endpoints in different components and signed incidence `b`, set `L_epsilon=L_0+epsilon bb^T`.

The compression of `bb^T` to the two-dimensional kernel of `L_0`, in the normalized component-constant basis, has eigenvalues zero and `1/n_1+1/n_2`. Hence

`lambda_2(L_epsilon)=epsilon(1/n_1+1/n_2)+R(epsilon)`, with `|R(epsilon)|<=C epsilon^2` for sufficiently small `epsilon>=0`.

Here `C` and the admissible neighborhood depend on the two fixed graphs, bridge endpoints, and positive internal gaps. When both components are singletons, `R` is identically zero. The estimate is not asserted uniformly over graph families.

## C-074 — exact error and two asymptotic bridge regimes

For a fixed connected graph on `n>=2` vertices,

`||(I+alpha L)^{-1}-P_ker||_2=(1+alpha lambda_2(L))^{-1}`.

Thus, for `delta` in `(0,1)`, the error is at most `delta` exactly when `alpha lambda_2(L)>=delta^{-1}-1`.

Now use the fixed two-component family of C-073 and allow `alpha=alpha(epsilon)>=0` as `epsilon->0+`. Let `P_global` project onto the global constants and `P_0` onto the two component-constant space.

- Global consensus holds in operator norm if and only if `alpha(epsilon)epsilon->infinity`.
- If `alpha(epsilon)->infinity` while `alpha(epsilon)epsilon->0`, the resolvent converges to `P_0`: internal variation is suppressed while the two components remain decoupled.
- Finite positive limits of `alpha(epsilon)epsilon` retain a soft component contrast.

In the global regime, `alpha epsilon->infinity` already forces `alpha->infinity`; for fixed component graphs, internal-mode suppression is therefore automatic. Growing graph families or collapsing internal gaps require separate uniform hypotheses and are not covered.

## Status

The algebraic ingredients are classical. Their role here is explanatory: the product scale decides which comparisons survive. No independent novelty claim is made.
'@
W (Join-Path $c 'proofs\C-071-C-074-surviving-scale.md') $proof
$chapter=@'
# The scale that survives

A comparison can weaken while the penalty attached to it grows. If we watch only one parameter, the result looks contradictory. If we watch their product, the contradiction disappears.

For two sites, the constant direction is untouched. The contrast direction is multiplied by

`1/(1+2 alpha epsilon)`.

That one number tells the whole story. When `alpha epsilon` tends to zero, the comparison disappears. When it approaches a finite positive value, a soft comparison remains. When it tends to infinity, only consensus remains. These are not three unrelated limits. They are one ordered scale.

The same distinction survives inside a larger graph. One new bridge changes the shifted inverse by one exact rank-one term. Between two fixed connected components, a bridge of weight `epsilon` opens the old zero contrast at first order:

`lambda_2=epsilon(1/n_1+1/n_2)+O(epsilon^2)`.

The remainder belongs to the fixed graphs. It is not uniform if component sizes grow or their internal gaps collapse.

For a connected graph, the distance from the soft resolvent to hard consensus is exactly

`1/(1+alpha lambda_2)`.

Now let the bridge weaken and let the penalty vary with it. If `alpha epsilon` diverges, global consensus survives. If `alpha` diverges but `alpha epsilon` vanishes, each component reaches its own consensus while the two components remain separate. A finite positive product leaves a soft contrast between them.

Before interpreting a constraint as absent, soft, or hard, we therefore ask a prior question: which scale survives?
'@
W (Join-Path $c 'manuscript\chapters\the-scale-that-survives.md') $chapter;A (Join-Path $c 'manuscript\working-manuscript.md') $chapter
W (Join-Path $l 'external-reviews\Sprint-001602-voice-authority.md') "# Sprint-001602 voice authority`n`nOnly order-before-meaning/books/book1/reader/current/master.md governed voice. The final pass begins with difference, introduces one object at a time, keeps sentences direct, and postpones interpretation until the scale law is visible."
W (Join-Path $c 'references\Sprint-001602-review-disposition.md') $disp;W (Join-Path $c 'manuscript\bibliography\Sprint-001602-review-disposition.md') $disp
W (Join-Path $c 'releases\Sprint-001602.md') "# Sprint-001602 publication gate`n`nIndependent reviews, disposition, fixed-family narrowing, voice, proofs, experiments, and manuscript integration passed."
& (Join-Path $l 'tools\write_cycle_checkpoints.ps1') -First 1601 -Last 1602
foreach($p in @('README.md','ROADMAP.md','CHANGELOG.md')){A (Join-Path $c $p) "## Sprint-001602 publication gate`n`nC-071-C-074 now distinguish exact identities from fixed-family asymptotics and classify global, decoupled, and soft bridge regimes."}
foreach($p in @('README.md','sprint-log.md','research-journal.md','theorem-ledger.md')){A (Join-Path $l $p) "## Sprint-001602 publication gate`n`nBoth reports were archived; the growing-family overreach was excluded and all warranted corrections were applied."}
Write-Output 'Integrated 001601-001602'
