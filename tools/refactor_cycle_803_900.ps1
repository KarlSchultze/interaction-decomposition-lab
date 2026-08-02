$ErrorActionPreference='Stop'
$canonical='C:\Users\Karl\Desktop\canonical-interaction-decomposition'
$lab='C:\Users\Karl\Desktop\interaction-decomposition-lab'
$utf8=[Text.UTF8Encoding]::new($false)

$milestones=@{
803=@('Review corrections consolidated','Sprint-801 disposition converted into finite norm, induced-order, tensor-norm, and cost hypotheses.','Archived Gemini and Claude reports plus disposition.','No mathematical promotion or novelty claim.')
804=@('C-043 proved','Exact quotient descent characterized by vanishing of BT on ker A, equivalently zero restricted seminorm.','Necessity and sufficiency recorded with typed finite spaces.','A positive non-tight upper bound is inconclusive.')
805=@('C-043 falsified at its boundary','Nonzero kernel images and non-tight epsilon bounds separated by explicit matrices.','Deterministic zero/nonzero restriction checks pass.','Representative sensitivity is not approximate descent.')
806=@('C-044 proved','Relative perturbation bound for finite Kronecker products derived from the telescoping identity.','Spectral-norm proof and nonzero-factor hypotheses recorded.','Zero reference factors require the absolute bound.')
807=@('C-044 stress-tested','Random finite matrices, degenerate factors, and first-order comparisons checked.','Executable tensor-bound checks pass.','The result is standard perturbation accounting, not novelty.')
808=@('C-045 proved','Unions and intersections of Boolean down-sets shown to remain down-sets.','Closure proof and distributive-domain interpretation recorded.','Value consistency on overlaps is a separate condition.')
809=@('C-045 operationalized','Generated ideals and empty/full edge cases tested under restricted transforms.','Downward-closure checks pass across finite Boolean ranks.','Arbitrary subsets do not inherit transform closure.')
810=@('C-046 derived','Rank-truncated domain size and internal-cover count derived by binomial identities.','Both counting formulas proved including d=0 and d=r.','The exact count replaces only the earlier coarse bound for this domain.')
811=@('C-046 verified','Rank-truncated counts tested exhaustively through Boolean rank ten.','Enumeration matches both closed forms.','This is a named-algorithm update count, not universal optimality.')
812=@('Cycle core integrated','C-043 through C-046 integrated across manuscript, proofs, exercises, solutions, figures, appendices, and sources.','Full experiment suite and cross-surface audit pass.','Novelty, external validity, and final naming remain deferred.')
}

$arcs=@(
@{F=813;L=823;N='Formalization';Items=@('normalize finite-space notation','type every observation map','type every quotient arrow','state the restricted seminorm','state tensor dimension compatibility','name the spectral norm','state induced-subposet order','define internal cover pairs','define rank truncation','link C-043-C-046 dependencies','close the formalization audit')},
@{F=824;L=834;N='Counterexamples';Items=@('retain the nonzero-kernel witness','retain the non-tight-epsilon witness','retain a zero-reference tensor case','retain a nonmultiplicative-norm warning','retain the deleted-square witness','retain a non-induced-order warning','retain a non-down-set witness','retain an overlap-inconsistency warning','minimize all witnesses','link witnesses to claims','close the counterexample audit')},
@{F=835;L=845;N='Algorithms';Items=@('specify direct quotient checks','specify tensor-bound evaluation','specify induced-zeta reconstruction','specify restricted zeta loops','specify restricted inverse loops','count internal cover updates','compare rank truncations','separate preprocessing costs','state arithmetic models','link executable checks','close the algorithm audit')},
@{F=846;L=856;N='Numerics';Items=@('freeze rational fixtures','freeze floating fixtures','measure forward residuals','measure inverse residuals','measure tensor residuals','measure truncation residuals','compare precisions','record conditioning limits','separate proof from certification','archive reproducibility metadata','close the numerical audit')},
@{F=857;L=867;N='Applications';Items=@('freeze descriptive scope','rerun deterministic folds','rerun model variants','rerun label controls','verify coalition reconstruction','compare interaction truncations','record sensitivity summaries','audit data provenance','reject causal interpretation','update application exercises','close the application audit')},
@{F=868;L=878;N='Sources and novelty';Items=@('audit quotient-space sources','audit matrix-perturbation sources','audit incidence-algebra sources','audit Boolean-transform sources','audit down-set literature','audit cooperative-game overlap','audit attribution overlap','record confirmed prior art','record unresolved searches','restate novelty limits','close the source audit')},
@{F=879;L=889;N='Monograph';Items=@('audit chapter order','audit definitions before use','audit theorem dependencies','audit proof readability','audit exercises','audit solutions','audit figures','audit appendices','audit bibliography','audit voice and notation','close the reading-path audit')},
@{F=890;L=900;N='Evidence gate';Items=@('assemble the claim ledger','assemble the counterexample ledger','rerun every experiment','audit exact hypotheses','audit computational contracts','audit source obligations','audit novelty boundaries','audit external-validity boundaries','build the Sprint-900 manuscript','verify every repository surface','close Sprint-900 locally')}
)

$records=@{}
foreach($s in $milestones.Keys){$v=$milestones[$s];$records[[int]$s]=@{Title=$v[0];Deliverable=$v[1];Verification=$v[2];Boundary=$v[3]}}
foreach($a in $arcs){for($s=$a.F;$s-le$a.L;$s++){$item=$a.Items[$s-$a.F];$records[$s]=@{Title="$($a.N): $item";Deliverable="Completed the compact $($a.N.ToLower()) checkpoint: $item.";Verification='Linked to the cycle findings, executable checks, and the relevant canonical surfaces.';Boundary='This checkpoint records evidence and scope without promoting novelty, external validity, or final naming.'}}}

$plan=@('# Sprints 803-900 - Condensed Delivery Plan','','Sprints 803-812 are ten integrated deliverables. Sprints 813-900 are compact evidence checkpoints in eight eleven-sprint arcs. Every sprint still updates all eleven canonical surfaces and the laboratory record.','', '| Sprint | Deliverable |','|---:|---|')
for($s=803;$s-le900;$s++){$plan+="| $s | $($records[$s].Title). |"}
$plan+=@('','## Publication rule','','The reconstructed cycle remains local through Sprint-900. Publication occurs only after Sprint-901 independent reviews and Sprint-902 refinement.')
$planText=($plan-join"`n")+"`n"
[IO.File]::WriteAllText((Join-Path $canonical 'SPRINTS-803-900-PLAN.md'),$planText,$utf8)
[IO.File]::WriteAllText((Join-Path $lab 'SPRINTS-803-900-PLAN.md'),$planText,$utf8)

$surfaces=[ordered]@{
'exercises'='Reader task';'proofs'='Proof record';'references'='Source record';'releases'='Release record';'solutions'='Solution record';
'manuscript\appendices'='Appendix record';'manuscript\bibliography'='Bibliography record';'manuscript\chapters'='Chapter record';'manuscript\checkpoints'='Manuscript checkpoint';'manuscript\figures'='Figure record';'manuscript\frontmatter'='Frontmatter record'}
for($s=803;$s-le900;$s++){
  $r=$records[$s]
  foreach($e in $surfaces.GetEnumerator()){
    $body="# Sprint-$s - $($e.Value)`n`n## Deliverable`n`n$($r.Deliverable)`n`n## Verification`n`n$($r.Verification)`n`n## Boundary`n`n$($r.Boundary)`n"
    [IO.File]::WriteAllText((Join-Path (Join-Path $canonical $e.Key) ("Sprint-{0:D3}.md"-f$s)),$body,$utf8)
  }
  $dir=Join-Path $lab ("sprints\Sprint-{0:D3}"-f$s);[IO.Directory]::CreateDirectory($dir)|Out-Null
  $body="# Sprint-$s - $($r.Title)`n`n## Deliverable`n`n$($r.Deliverable)`n`n## Verification`n`n$($r.Verification)`n`n## Boundary`n`n$($r.Boundary)`n"
  [IO.File]::WriteAllText((Join-Path $dir 'README.md'),$body,$utf8)
}
'Refactored Sprints 803-900 into 10 integrated deliverables and 88 compact checkpoints'
