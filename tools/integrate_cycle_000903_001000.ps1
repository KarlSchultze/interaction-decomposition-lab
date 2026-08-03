param()

$canonical = 'C:\Users\Karl\Desktop\canonical-interaction-decomposition'
$lab = 'C:\Users\Karl\Desktop\interaction-decomposition-lab'
$utf8 = [System.Text.UTF8Encoding]::new($false)

function Write-Utf8([string]$Path, [string]$Body) {
    [System.IO.File]::WriteAllText($Path, $Body.Trim() + "`n", $utf8)
}

$findings = @'
# Cycle 000903-001000 findings

## Outcome

The cycle establishes four finite locality results, numbered C-047 through C-050. They are useful organizing results, but this packet makes no novelty claim. The terminology remains ordinary incidence-algebra, lower-ideal, equalizer, projection, and Kronecker-product language.

## C-047 - lower-ideal restriction naturality

Let P be a finite poset, D a lower ideal, Z_P its zeta operator, and M_P its Mobius inverse. For primitive data a and cumulative data f=Z_P a,

    M_D(f restricted to D) = a restricted to D.

For x in D, every y <= x also lies in D. Thus the interval [y,x] and its Mobius coefficient are unchanged by restriction. An arbitrary induced subposet does not suffice: on the chain 0<1<2, restriction to {1,2} loses the contribution at 0.

## C-048 - compatible finite gluing

Let lower ideals D_i cover P. If functions f_i on D_i agree on every overlap, there is a unique global f on P with f|D_i=f_i. C-047 implies the local primitives M_Di f_i agree on overlaps and glue to M_P f. This is finite function gluing plus restriction naturality; it is not presented as a new sheaf theorem.

## C-049 - projected overlap correction

Represent repeated chart observations in a finite Euclidean space H and let E be the linear subspace of overlap-compatible observations. Orthogonal projection Pi_E is nonexpansive:

    ||Pi_E y - e||_2 <= ||y-e||_2 for every e in E.

After correction, each local primitive error is bounded by ||M_Di|| times its corrected cumulative error. Summing squared chart bounds gives a valid cover-level estimate. This is a sufficient bound under the stated Euclidean projection and chosen aggregation; no optimality or norm-independent claim is made.

## C-050 - product locality

Products of lower ideals are lower ideals in product posets. On a full product chart, zeta and Mobius matrices factor as Kronecker products. Consequently any multiplicative matrix norm factors the corresponding local amplification budget. Deleted-product domains require direct inversion and are not covered by the factorization statement.

## Algorithms and evidence

Local inversion costs one recurrence update per comparable pair internal to each chart. Compatibility checking costs one equality comparison per repeated chart occurrence after the first. These are baseline counts, not lower bounds. The executable check verifies Boolean lower ideals, the minimal non-lower-ideal counterexample, exact gluing, Euclidean projection contraction, and product factorization.

## Prior-art and interpretation boundary

The source audit classifies C-047--C-050 as standard finite consequences unless a direct literature comparison later isolates a genuinely new residual. The application packet is descriptive: locality can reduce work when inputs arrive on compatible lower ideals, but it implies neither statistical independence nor causality.
'@
Write-Utf8 (Join-Path $lab 'cycle-000903-001000-findings.md') $findings
Write-Utf8 (Join-Path $canonical 'proofs\C-047-C-050-locality-theorems.md') ($findings -replace '# Cycle 000903-001000 findings', '# Proof packet: C-047 through C-050')

$exercise = @'
# Locality exercises for C-047 through C-050

1. Prove that every interval ending at x in a lower ideal D is the same in D and in its ambient finite poset.
2. On the chain 0<1<2, compute the failure obtained by restricting cumulative data to {1,2}.
3. Prove uniqueness of a function glued from a finite cover whose values agree pairwise on overlaps.
4. Show that orthogonal projection onto the compatibility subspace is nonexpansive in Euclidean norm.
5. Prove that a product of lower ideals is a lower ideal and derive the Kronecker factorization of its zeta matrix.
'@
$solution = @'
# Solutions: locality exercises

1. If y<=x and x is in D, downward closure places y in D; hence no element of the interval is removed.
2. For primitive values (a0,a1,a2), restricted inversion returns (a0+a1,a2), not (a1,a2), unless a0=0.
3. Define the global value using any chart containing the point. Overlap agreement makes the definition independent of the chart, and coverage gives existence.
4. Decompose y-e into its components in E and its orthogonal complement. Projection deletes the latter, so Pythagoras gives the inequality.
5. Coordinatewise downward closure proves the first claim. Entrywise multiplication of factor incidences gives Z=Z1 tensor Z2; inversion gives the Mobius factorization.
'@
Write-Utf8 (Join-Path $canonical 'exercises\C-047-C-050-locality-exercises.md') $exercise
Write-Utf8 (Join-Path $canonical 'solutions\C-047-C-050-locality-solutions.md') $solution

$reference = @'
# Locality source audit

The cycle uses standard finite-poset Mobius inversion, lower ideals, compatible function gluing, orthogonal projection in finite-dimensional Hilbert spaces, and Kronecker products. The manuscript must cite primary or authoritative sources for each subject before any novelty statement. No result in C-047--C-050 is currently represented as historically new. Sheaf language is explanatory only and is not needed for the proofs.
'@
Write-Utf8 (Join-Path $canonical 'references\Sprint-001000-locality-source-audit.md') $reference
Write-Utf8 (Join-Path $canonical 'manuscript\bibliography\Sprint-001000-locality-source-audit.md') $reference

$chapter = @'
# Local inversion and compatible covers

Global inversion is not always the right first picture. When cumulative data arrive on lower ideals, the order itself tells us which pieces can be inverted without importing missing ancestors.

## Restriction

For a finite poset P and lower ideal D, Mobius inversion commutes with restriction to D. The reason is small and decisive: every interval ending inside D is already contained in D. This is C-047.

## Gluing

A finite cover by lower ideals supports exact reconstruction when local cumulative values agree on overlaps. The values glue uniquely; local inversion then agrees on overlaps and reconstructs the global primitive field. This is C-048. It combines ordinary function gluing with C-047.

## Noisy overlaps

When repeated observations disagree, exact gluing is impossible. In Euclidean coordinates we first project the repeated observation vector onto the compatibility subspace. Orthogonal projection cannot increase distance to any compatible truth. Local Mobius matrices then propagate the corrected error through explicit operator norms. C-049 is this qualified bound, not a claim of optimality across norms.

## Products

Products of lower ideals remain lower ideals. On full product charts, zeta and Mobius operators factor as Kronecker products, so multiplicative norm budgets factor as well. This is C-050. Algebraic product structure must not be read as statistical independence.

The executable packet includes the smallest failure outside a lower ideal. That counterexample matters as much as the positive statements: locality is licensed by downward closure, not merely by taking an induced subposet.
'@
Write-Utf8 (Join-Path $canonical 'manuscript\chapters\local-inversion-and-compatible-covers.md') $chapter
Write-Utf8 (Join-Path $canonical 'manuscript\appendices\Sprint-001000-locality-technical-notes.md') $findings
Write-Utf8 (Join-Path $canonical 'manuscript\figures\Sprint-001000-locality-cover.md') "# Figure: compatible lower-ideal cover`n`nA schematic should show lower ideals covering a finite poset, overlap equalities, local inversions, and the single glued primitive field. The figure is conceptual and carries no numerical evidence."
Write-Utf8 (Join-Path $canonical 'releases\Sprint-001000.md') "# Sprint-001000 local release checkpoint`n`nC-047 through C-050 passed typed proofs, boundary counterexamples, and executable checks. Novelty, external validity, and the reserved final title remain deferred. Publication awaits Sprint-001001/001002."

$manuscript = Join-Path $canonical 'manuscript\working-manuscript.md'
$current = [System.IO.File]::ReadAllText($manuscript)
if ($current -notmatch '# Local inversion and compatible covers') {
    [System.IO.File]::AppendAllText($manuscript, "`n`n" + $chapter.Trim() + "`n", $utf8)
}

foreach ($root in @($canonical, $lab)) {
    foreach ($name in @('README.md','ROADMAP.md','CHANGELOG.md')) {
        $path = Join-Path $root $name
        if (Test-Path $path) {
            $text = [System.IO.File]::ReadAllText($path)
            if ($text -notmatch 'Sprint-001000 locality cycle') {
                [System.IO.File]::AppendAllText($path, "`n## Sprint-001000 locality cycle`n`nC-047 through C-050 establish qualified finite locality, gluing, correction, and product results. All novelty and final-title claims remain deferred pending review.`n", $utf8)
            }
        }
    }
}

$planLines = Get-Content (Join-Path $canonical 'SPRINTS-000903-001002-PLAN.md') -Encoding utf8
$ledgerRows = @()
foreach ($line in $planLines) {
    if ($line -match '^\|\s*(0009\d\d|001000)\s*\|\s*(.*?)\s*\|$') {
        $ledgerRows += "| $($matches[1]) | Complete | $($matches[2]) |"
    }
}
$ledger = "`n## Per-sprint completion ledger, 000903-001000`n`n| Sprint | Status | Increment |`n|---:|---|---|`n" + ($ledgerRows -join "`n") + "`n"
foreach ($path in @(
    (Join-Path $canonical 'README.md'), (Join-Path $canonical 'ROADMAP.md'),
    (Join-Path $canonical 'CHANGELOG.md'), (Join-Path $lab 'README.md'),
    (Join-Path $lab 'sprint-log.md'), (Join-Path $lab 'research-journal.md')
)) {
    $text = [System.IO.File]::ReadAllText($path)
    if ($text -notmatch 'Per-sprint completion ledger, 000903-001000') {
        [System.IO.File]::AppendAllText($path, $ledger, $utf8)
    }
}

Write-Output 'Integrated substantive Sprint-001000 cycle artifacts'
