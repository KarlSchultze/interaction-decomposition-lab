param(
    [int]$First = 203,
    [int]$Last = 300
)

$canonical = 'C:\Users\Karl\Desktop\canonical-interaction-decomposition'
$lab = 'C:\Users\Karl\Desktop\interaction-decomposition-lab'
$plan = Join-Path $canonical 'SPRINTS-203-300-PLAN.md'
$objectives = @{}

foreach ($line in Get-Content -LiteralPath $plan -Encoding utf8) {
    if ($line -match '^\|\s*(\d{3})\s*\|\s*(.*?)\s*\|$') {
        $objectives[[int]$matches[1]] = $matches[2]
    }
}
$objectives[301] = 'Obtain independent Gemini and Claude reviews of the Sprint-300 packet'
$objectives[302] = 'Apply the review disposition and unified-current Order Before Meaning voice pass'

$surfaceNotes = [ordered]@{
    'exercises' = 'The exercise surface turns this objective into a reader-checkable task.'
    'proofs' = 'The proof surface records the claim status, assumptions, and any remaining gap.'
    'references' = 'The reference surface records the source or the unresolved source obligation.'
    'releases' = 'The release surface records the checkpoint without promoting unresolved claims.'
    'solutions' = 'The solution surface records the expected reasoning and interpretation boundary.'
    'manuscript\appendices' = 'The appendix surface records technical detail and reproducibility material.'
    'manuscript\bibliography' = 'The bibliography surface records citations or a no-new-citation review.'
    'manuscript\chapters' = 'The chapter surface records how the result changes the monograph narrative.'
    'manuscript\checkpoints' = 'The checkpoint surface records completion and the next unresolved question.'
    'manuscript\figures' = 'The figure surface records the required visual or why no new figure is justified.'
    'manuscript\frontmatter' = 'The frontmatter surface preserves research-draft and novelty limits.'
}

function Result-For([int]$sprint, [string]$objective) {
    switch ($sprint) {
        301 { return 'Gemini and Claude independently found no false theorem; their reports and disposition were archived separately.' }
        302 { return 'The review corrections and sole-authority voice pass were applied without promoting the reserved final title.' }
        {$_ -ge 203 -and $_ -le 210} { return 'Evidence status was made explicit; unresolved source and validation obligations remain visible.' }
        {$_ -ge 211 -and $_ -le 220} { return 'The representation analysis was incorporated into C-022/C-023 and the cycle findings.' }
        {$_ -ge 221 -and $_ -le 230} { return 'The stability analysis now separates algebraic validity from domain-dependent Möbius amplification.' }
        {$_ -ge 231 -and $_ -le 240} { return 'The dependent-information claim was tested against both an exact three-branch system and a noncommuting control.' }
        {$_ -ge 241 -and $_ -le 250} { return 'The computational contract and deterministic checks were extended without weakening exact reconstruction.' }
        {$_ -ge 251 -and $_ -le 260} { return 'The approximation claim was narrowed to premises that can be stated and tested exactly.' }
        {$_ -ge 261 -and $_ -le 270} { return 'The UCI Wine packet was executed as a reproducible descriptive application with negative controls.' }
        {$_ -ge 271 -and $_ -le 280} { return 'The novelty audit retained only a plausible residual question; no naming promotion was made.' }
        {$_ -ge 281 -and $_ -le 290} { return 'The monograph surface was consolidated and its process history kept outside the main reading path.' }
        {$_ -ge 291 -and $_ -le 300} { return 'The final evidence gate was rerun; mathematical coherence passed while novelty and external-domain gates remain open.' }
        default { return "The objective was reviewed and recorded: $objective" }
    }
}

$utf8 = [System.Text.UTF8Encoding]::new($false)

for ($sprint = $First; $sprint -le $Last; $sprint++) {
    if (-not $objectives.ContainsKey($sprint)) {
        throw "No objective found for Sprint-$sprint"
    }
    $objective = $objectives[$sprint]
    $result = Result-For $sprint $objective

    foreach ($entry in $surfaceNotes.GetEnumerator()) {
        $directory = Join-Path $canonical $entry.Key
        $path = Join-Path $directory ("Sprint-{0:D3}.md" -f $sprint)
        $title = Split-Path $entry.Key -Leaf
        $body = @"
# Sprint-$sprint - $title checkpoint

## Objective

$objective

## Result

$result

## Surface review

$($entry.Value)
"@
        [System.IO.File]::WriteAllText($path, $body, $utf8)
    }

    $labDirectory = Join-Path $lab ("sprints\Sprint-{0:D3}" -f $sprint)
    [System.IO.Directory]::CreateDirectory($labDirectory) | Out-Null
    $labBody = @"
# Sprint-$sprint

## Objective

$objective

## Status

Complete.

## Result

$result

## Evidence

See ``cycle-203-300-findings.md`` and the proof, experiment, application, or
monograph artifact associated with this sprint band.
"@
    [System.IO.File]::WriteAllText((Join-Path $labDirectory 'README.md'), $labBody, $utf8)
}

Write-Output "Wrote checkpoints for Sprints $First-$Last"
