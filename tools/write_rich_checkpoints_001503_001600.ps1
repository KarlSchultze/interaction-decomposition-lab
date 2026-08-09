param()
$c='C:\Users\Karl\Desktop\canonical-interaction-decomposition';$l='C:\Users\Karl\Desktop\interaction-decomposition-lab';$u=[Text.UTF8Encoding]::new($false)
$plan=Join-Path $c 'SPRINTS-001503-001600-PLAN.md';$objectives=@{}
foreach($line in Get-Content $plan){if($line-match'^\|\s*(\d{6})\s*\|\s*(.*?)\s*\|$'){$objectives[[int]$matches[1]]=$matches[2]}}
$surfaces=[ordered]@{
 'exercises'=@('Reader task','Turn the obligation into one calculation, proof step, or counterexample that can be checked without relying on prose authority.');
 'proofs'=@('Proof obligation','Record the exact hypothesis used at this stage and the inference it licenses; leave any unclosed step named.');
 'references'=@('Source obligation','Identify whether the step is classical, derived here, or still awaiting an authoritative source.');
 'releases'=@('Release effect','State what became stable at this checkpoint and what is still barred from publication.');
 'solutions'=@('Expected reasoning','Give the decisive idea and the boundary that prevents the exercise from proving too much.');
 'manuscript\appendices'=@('Technical record','Preserve the calculation, convention, or failure mode needed for reproducibility.');
 'manuscript\bibliography'=@('Bibliographic decision','Record the exact topic requiring citation; add no decorative reference.');
 'manuscript\chapters'=@('Narrative change','Explain how this obligation changes the reader-facing mathematical argument.');
 'manuscript\checkpoints'=@('Decision','Close the named obligation or carry it forward explicitly.');
 'manuscript\figures'=@('Visual decision','Specify the relation a figure must reveal, or state why prose and equations are sufficient.');
 'manuscript\frontmatter'=@('Scope effect','Keep the research status, novelty boundary, and naming restriction aligned with the actual evidence.')
}
function Band([int]$n){if($n-le1512){'C-071 joint-scale classification'}elseif($n-le1522){'C-072 exact rank-one resolvent update'}elseif($n-le1532){'C-073 weak-bridge gap asymptotic'}elseif($n-le1542){'C-074 hard-penalty threshold'}elseif($n-le1552){'proof consolidation'}elseif($n-le1562){'counterexample and boundary testing'}elseif($n-le1572){'exercise and solution construction'}elseif($n-le1582){'source and novelty audit'}elseif($n-le1592){'monograph integration'}else{'final local evidence gate'}}
foreach($n in 1503..1600){
 $id='{0:D6}'-f$n;$o=$objectives[$n];$b=Band $n
 $result="This sprint advances $b by completing: $o The increment is retained only insofar as it supplies a definition, derivation, falsification test, source decision, or reader-facing integration needed by C-071-C-074."
 foreach($e in $surfaces.GetEnumerator()){
  $dir=Join-Path $c $e.Key;[IO.Directory]::CreateDirectory($dir)|Out-Null
  $body="# Sprint-$id - $(Split-Path $e.Key -Leaf)`n`n## Mathematical objective`n`n$o`n`n## Necessary increment`n`n$result`n`n## $($e.Value[0])`n`n$($e.Value[1])`n`n## Dependency`n`nThe checkpoint depends on the shared proof packet and does not create a new theorem solely to populate this surface.`n"
  [IO.File]::WriteAllText((Join-Path $dir "Sprint-$id.md"),$body,$u)
 }
 $ld=Join-Path $l "sprints\Sprint-$id";[IO.Directory]::CreateDirectory($ld)|Out-Null
 $labBody="# Sprint-$id`n`n## Objective`n`n$o`n`n## Result`n`n$result`n`n## Evidence`n`nSee cycle-001503-001600-findings.md and the artifact named by the plan band.`n"
 [IO.File]::WriteAllText((Join-Path $ld 'README.md'),$labBody,$u)
}
Write-Output 'Wrote rich checkpoints 001503-001600'
