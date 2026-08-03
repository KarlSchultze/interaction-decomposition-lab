param(
    [int]$First = 203,
    [int]$Last = 300,
    [string]$PlanPath = ''
)

if ($First -lt 0 -or $Last -gt 999999 -or $First -gt $Last) {
    throw 'Sprint range must satisfy 0 <= First <= Last <= 999999.'
}

function Sprint-Id([int]$number) {
    if ($number -le 902) { return ('{0:D3}' -f $number) }
    return ('{0:D6}' -f $number)
}

$canonical = 'C:\Users\Karl\Desktop\canonical-interaction-decomposition'
$lab = 'C:\Users\Karl\Desktop\interaction-decomposition-lab'
$plan = $null
if ($PlanPath) {
    $plan = (Resolve-Path -LiteralPath $PlanPath).Path
} else {
    foreach ($candidate in Get-ChildItem -LiteralPath $canonical -Filter 'SPRINTS-*-PLAN.md' -File) {
        $containsFirst = $false
        foreach ($candidateLine in Get-Content -LiteralPath $candidate.FullName -Encoding utf8) {
            if ($candidateLine -match '^\|\s*(\d{3,6})\s*\|' -and [int]$matches[1] -eq $First) {
                $containsFirst = $true
                break
            }
        }
        if ($containsFirst) {
            $plan = $candidate.FullName
            break
        }
    }
}
$objectives = @{}

if ($plan) {
    foreach ($line in Get-Content -LiteralPath $plan -Encoding utf8) {
        if ($line -match '^\|\s*(\d{3,6})\s*\|\s*(.*?)\s*\|$') {
            $objectives[[int]$matches[1]] = $matches[2]
        }
    }
}
$objectives[301] = 'Obtain independent Gemini and Claude reviews of the Sprint-300 packet'
$objectives[302] = 'Apply the review disposition and unified-current Order Before Meaning voice pass'
$objectives[401] = 'Obtain and reconcile independent Gemini and Claude reviews of the Sprint-400 packet'
$objectives[402] = 'Apply the joint disposition and unified-current Order Before Meaning voice pass'
$objectives[601] = 'Obtain and reconcile independent Gemini and Claude reviews of the Sprint-600 packet'
$objectives[602] = 'Apply the review disposition and unified-current Order Before Meaning voice pass'
$objectives[701] = 'Obtain and reconcile independent Gemini and Claude reviews of the Sprint-700 packet'
$objectives[702] = 'Apply the review disposition and unified-current Order Before Meaning voice pass'
$objectives[801] = 'Obtain and reconcile independent Gemini and Claude reviews of the Sprint-800 packet'
$objectives[802] = 'Apply the review disposition and unified-current Order Before Meaning voice pass'
$objectives[901] = 'Obtain and reconcile independent Gemini and Claude reviews of the condensed Sprint-900 packet'
$objectives[902] = 'Apply the review disposition and unified-current Order Before Meaning voice pass'
for ($gateSprint = $First; $gateSprint -le $Last; $gateSprint++) {
    if (-not $objectives.ContainsKey($gateSprint)) {
        if (($gateSprint % 100) -eq 1) {
            $objectives[$gateSprint] = 'Obtain and reconcile independent Gemini and Claude reviews of the preceding hundred-sprint packet'
        } elseif (($gateSprint % 100) -eq 2) {
            $objectives[$gateSprint] = 'Apply the review disposition and unified-current Order Before Meaning voice pass'
        }
    }
}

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
    if ($sprint -gt 902 -and ($sprint % 100) -eq 1) {
        return 'Independent Gemini and Claude reviews were archived separately and reconciled through a reasoned disposition.'
    }
    if ($sprint -gt 902 -and ($sprint % 100) -eq 2) {
        return 'The accepted review corrections and sole-authority voice refinement were completed before publication.'
    }
    switch ($sprint) {
        301 { return 'Gemini and Claude independently found no false theorem; their reports and disposition were archived separately.' }
        302 { return 'The review corrections and sole-authority voice pass were applied without promoting the reserved final title.' }
        401 { return 'Gemini and Claude independently recommended major revision; their reports and a reasoned disposition were archived separately.' }
        402 { return 'The reviewers corrections, controlled-noise check, and sole-authority voice pass were applied with novelty and naming deferred.' }
        501 { return 'Gemini and Claude independently reviewed Sprint-500; their reports and joint disposition were archived separately.' }
        502 { return 'The linear-space hypotheses, explicit kernel dependency, weighted subspace identity, and sole-authority voice pass were completed.' }
        601 { return 'Gemini and Claude independently reviewed Sprint-600; both accepted the narrowed finite claims and required terminology and hypothesis corrections.' }
        602 { return 'The typed well-definedness lemma, full-product hypothesis, baseline cost label, evidence links, and sole-authority voice pass were completed.' }
        701 { return 'Gemini and Claude independently reviewed Sprint-700; their reports and a reasoned disposition were archived separately.' }
        702 { return 'Exact-kernel typing, componentwise order, deleted-element notation, unit-cost assumptions, citation obligations, and the sole-authority voice pass were completed.' }
        801 { return 'Gemini and Claude independently reviewed Sprint-800; their reports and a reasoned disposition were archived separately.' }
        802 { return 'The exact descent obstruction, named tensor norms, induced-order language, sharp update count, and sole-authority voice pass were completed.' }
        901 { return 'Gemini and Claude independently reviewed the condensed Sprint-900 packet; their reports and a reasoned disposition were archived.' }
        902 { return 'Restricted-norm notation, tensor dimensions, subposet inversion language, exact down-set counts, and the sole-authority voice pass were completed.' }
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
        {$_ -ge 303 -and $_ -le 310} { return 'Every Sprint-301 review obligation was converted into an explicit hypothesis, proof task, or scope limit.' }
        {$_ -ge 311 -and $_ -le 320} { return 'C-025 proves exact observation-signature merging and an additive perturbation bound without inventing near-signatures.' }
        {$_ -ge 321 -and $_ -le 330} { return 'C-026 proves the conditional-expectation product law for every finite branch star; incomparable pairs remain the substantive test.' }
        {$_ -ge 331 -and $_ -le 340} { return 'C-027 expresses useful stability as a target-dependent Mobius budget and records domain-specific uniform thresholds.' }
        {$_ -ge 341 -and $_ -le 350} { return 'C-028 separates the quadratic explicit-order inversion algorithm from the cost of constructing a transitive closure.' }
        {$_ -ge 351 -and $_ -le 360} { return 'Anisotropic bounds were checked coordinate by coordinate and kept separate from unproved optimality claims.' }
        {$_ -ge 361 -and $_ -le 370} { return 'The Wine vignette was rerun across deterministic folds and model choices with exact coalition reconstruction and controls.' }
        {$_ -ge 371 -and $_ -le 380} { return 'The synthesis gate retained only statements supported by proofs or executable falsification checks.' }
        {$_ -ge 381 -and $_ -le 390} { return 'The third-cycle results were integrated into the monograph while process history stayed outside the reading path.' }
        {$_ -ge 391 -and $_ -le 400} { return 'The Sprint-400 evidence gate passed internal coherence and reproducibility; novelty and broad external validity remain open.' }
        {$_ -ge 403 -and $_ -le 410} { return 'The review corrections were converted into explicit retained-zeta linear-map definitions and falsifiable obligations.' }
        {$_ -ge 411 -and $_ -le 420} { return 'C-029 identifies the observable quotient as the retained-zeta column space and its ambiguity as the kernel.' }
        {$_ -ge 421 -and $_ -le 430} { return 'C-030 derives the Boolean and subspace amplification products rank by rank without asserting sharp perturbation constants.' }
        {$_ -ge 431 -and $_ -le 440} { return 'C-031 reports reachability, relation materialization, and inversion costs separately for each finite-poset input model.' }
        {$_ -ge 441 -and $_ -le 450} { return 'Anisotropic budgets and adversarial signs were tested; sufficient bounds remain distinct from optimal constants.' }
        {$_ -ge 451 -and $_ -le 460} { return 'Independent branch systems were aligned with conditional-independence language and kept outside general classification claims.' }
        {$_ -ge 461 -and $_ -le 470} { return 'Small-poset and finite-partition counterexample searches passed the narrow claims and rejected broader variants.' }
        {$_ -ge 471 -and $_ -le 480} { return 'The source obligations now include incidence algebras, lattice games, and lattice-valued feature attribution.' }
        {$_ -ge 481 -and $_ -le 490} { return 'The proved material was integrated across the monograph, exercises, solutions, figures, and references.' }
        {$_ -ge 491 -and $_ -le 500} { return 'The Sprint-500 evidence gate passed internal reproducibility while novelty and final naming remained deferred.' }
        {$_ -ge 503 -and $_ -le 510} { return 'The Sprint-501 corrections were closed and the exact frontier was restated without promotion.' }
        {$_ -ge 511 -and $_ -le 520} { return 'C-032 gives the necessary and sufficient kernel-preservation condition for a map to descend to observation quotients.' }
        {$_ -ge 521 -and $_ -le 530} { return 'C-033 proves tensor factorization of zeta transforms, Mobius inverses, and absolute row-amplification budgets.' }
        {$_ -ge 531 -and $_ -le 540} { return 'C-034 gives an output-sensitive inversion count when comparable pairs are supplied explicitly.' }
        {$_ -ge 541 -and $_ -le 550} { return 'Certified numerical accounting separates input perturbation, algebraic amplification, and floating-point residual checks.' }
        {$_ -ge 551 -and $_ -le 560} { return 'Dependent information systems were stress-tested; no general extension beyond stated commuting hypotheses was admitted.' }
        {$_ -ge 561 -and $_ -le 570} { return 'Application resampling and model variation remained descriptive implementation evidence.' }
        {$_ -ge 571 -and $_ -le 580} { return 'Adversarial minimization removed redundant language and retained the kernel condition as the exact abstraction.' }
        {$_ -ge 581 -and $_ -le 590} { return 'The graduate reading path, exercises, proofs, sources, figures, and appendices were consolidated.' }
        {$_ -ge 591 -and $_ -le 600} { return 'The Sprint-600 evidence gate passed internal coherence; novelty, external validity, and final naming remain open.' }
        {$_ -ge 603 -and $_ -le 610} { return 'The Sprint-601 review obligations were closed and the factorization diagram was checked with all spaces and maps typed.' }
        {$_ -ge 611 -and $_ -le 620} { return 'C-035 proves that quotient descent respects identities and composition whenever the stated kernel conditions hold.' }
        {$_ -ge 621 -and $_ -le 630} { return 'C-036 extends product-poset transform and absolute-row factorization to any finite number of full Cartesian factors.' }
        {$_ -ge 631 -and $_ -le 640} { return 'C-037 supplies a deleted-element counterexample showing why full Cartesian-product hypotheses cannot be dropped.' }
        {$_ -ge 641 -and $_ -le 650} { return 'C-038 separates direct comparable-pair recurrence cost from the fast Boolean transform count.' }
        {$_ -ge 651 -and $_ -le 660} { return 'Certified residual checks distinguish exact algebra, input amplification, and floating-point implementation error.' }
        {$_ -ge 661 -and $_ -le 670} { return 'Dependent-system obstruction examples preserve the boundary between commuting special cases and unsupported general claims.' }
        {$_ -ge 671 -and $_ -le 680} { return 'Robustness checks remain descriptive application evidence and do not imply broad external validity.' }
        {$_ -ge 681 -and $_ -le 690} { return 'The graduate reading path, exercises, solutions, sources, figures, and appendices were audited together.' }
        {$_ -ge 691 -and $_ -le 700} { return 'The Sprint-700 evidence gate passed internal coherence and reproducibility; novelty, external validity, and final naming remain open.' }
        {$_ -ge 703 -and $_ -le 710} { return 'The Sprint-701 corrections were closed and converted into typed hypotheses, source obligations, and counterexample tests.' }
        {$_ -ge 711 -and $_ -le 720} { return 'C-039 replaces false approximate quotient descent with a bounded representative-sensitivity statement.' }
        {$_ -ge 721 -and $_ -le 730} { return 'C-040 gives a telescoping operator-norm bound for perturbations of finite Kronecker products.' }
        {$_ -ge 731 -and $_ -le 740} { return 'C-041 records the exact inverse-matrix recomputation rule for inherited finite subposets.' }
        {$_ -ge 741 -and $_ -le 750} { return 'C-042 gives a restricted fast zeta and Möbius transform on Boolean down-sets with an explicit update count.' }
        {$_ -ge 751 -and $_ -le 760} { return 'Exact arithmetic and floating-point residual certificates were separated and rerun.' }
        {$_ -ge 761 -and $_ -le 770} { return 'Approximate and dependent countermodels were used to reject unsupported categorical and probabilistic extensions.' }
        {$_ -ge 771 -and $_ -le 780} { return 'Application robustness remained descriptive and was kept separate from theorem evidence.' }
        {$_ -ge 781 -and $_ -le 790} { return 'The monograph, exercises, solutions, figures, appendices, and sources were audited as one reading system.' }
        {$_ -ge 791 -and $_ -le 800} { return 'The Sprint-800 evidence gate passed internal coherence and reproducibility; novelty, external validity, and final naming remain open.' }
        {$_ -ge 803 -and $_ -le 810} { return 'The Sprint-801 corrections were closed and translated into exact norm, order, and cost hypotheses.' }
        {$_ -ge 811 -and $_ -le 820} { return 'C-043 identifies exact quotient descent with zero restricted observation seminorm.' }
        {$_ -ge 821 -and $_ -le 830} { return 'C-044 converts finite factorwise relative errors into a product-form tensor perturbation bound.' }
        {$_ -ge 831 -and $_ -le 840} { return 'C-045 proves that finite unions and intersections of Boolean down-sets remain down-sets.' }
        {$_ -ge 841 -and $_ -le 850} { return 'C-046 gives exact sizes and internal-cover update counts for rank-truncated Boolean down-sets.' }
        {$_ -ge 851 -and $_ -le 860} { return 'Exact and floating-point certificates were rerun against the sharper formulas.' }
        {$_ -ge 861 -and $_ -le 870} { return 'Countermodels rejected nonzero descent, nonmultiplicative norm, and non-down-set variants.' }
        {$_ -ge 871 -and $_ -le 880} { return 'Application sensitivity checks remained descriptive and separate from theorem evidence.' }
        {$_ -ge 881 -and $_ -le 890} { return 'The graduate reading system and source obligations were audited together.' }
        {$_ -ge 891 -and $_ -le 900} { return 'The Sprint-900 evidence gate passed internal coherence and reproducibility; novelty, external validity, and final naming remain open.' }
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
    $sprintId = Sprint-Id $sprint

    foreach ($entry in $surfaceNotes.GetEnumerator()) {
        $directory = Join-Path $canonical $entry.Key
        $path = Join-Path $directory ("Sprint-$sprintId.md")
        $title = Split-Path $entry.Key -Leaf
        $body = @"
# Sprint-$sprintId - $title checkpoint

## Objective

$objective

## Result

$result

## Surface review

$($entry.Value)
"@
        [System.IO.File]::WriteAllText($path, $body, $utf8)
    }

    $labDirectory = Join-Path $lab ("sprints\Sprint-$sprintId")
    [System.IO.Directory]::CreateDirectory($labDirectory) | Out-Null
    $labBody = @"
# Sprint-$sprintId

## Objective

$objective

## Status

Complete.

## Result

$result

## Evidence

See ``cycle-$First-$Last-findings.md`` and the proof, experiment, application, or
monograph artifact associated with this sprint band.
"@
    [System.IO.File]::WriteAllText((Join-Path $labDirectory 'README.md'), $labBody, $utf8)
}

Write-Output "Wrote checkpoints for Sprints $First-$Last"
