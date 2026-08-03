param()

$canonical = 'C:\Users\Karl\Desktop\canonical-interaction-decomposition'
$lab = 'C:\Users\Karl\Desktop\interaction-decomposition-lab'
$utf8 = [System.Text.UTF8Encoding]::new($false)

$bands = @(
    @{First=1003; Last=1012; Name='Review closure and novelty frontier'; Tasks=@('freeze the corrected definitions','map inherited Mobius-coefficient sources','map pointwise gluing sources','map projection-consensus sources','map product-poset sources','separate standard lemmas from residual questions','formalize the next claim dependency graph','design minimal positive fixtures','design minimal negative fixtures','freeze the C-051-C-054 intake ledger')},
    @{First=1013; Last=1022; Name='Candidate C-051 - cover equalizer sequence'; Tasks=@('state the restriction and difference maps','type every direct-sum space','prove the restriction image lies in the overlap kernel','prove compatible families glue pointwise','prove exactness at the chart-data term','identify failure without coverage','identify failure with inconsistent overlaps','verify small finite covers','write exercises and solutions','submit C-051 to the promotion gate')},
    @{First=1023; Last=1032; Name='Candidate C-052 - weighted consensus stability'; Tasks=@('define weighted repeated-observation geometry','derive the weighted projection formula','prove contraction in the weighted norm','transport corrected errors through local inversion','derive a cover-level quadratic bound','separate conditioning from overlap inconsistency','construct adversarial weights','test zero and singular-weight boundaries','write exercises and solutions','submit C-052 to the promotion gate')},
    @{First=1033; Last=1042; Name='Candidate C-053 - refinement naturality'; Tasks=@('define refinement of lower-ideal covers','define coarse and refined restriction maps','prove cumulative data commute with refinement','prove compatible gluing commutes with refinement','prove local inversion commutes with refinement','test redundant charts','test disconnected refinements','find failure for non-cover families','write exercises and solutions','submit C-053 to the promotion gate')},
    @{First=1043; Last=1052; Name='Candidate C-054 - sparse overlap complexity'; Tasks=@('define the chart-overlap incidence graph','count restriction output size','count equality constraints','derive baseline verification work','derive local inversion work','separate materialization and arithmetic costs','analyze bounded-overlap covers','construct dense-overlap controls','write complexity exercises and solutions','submit C-054 to the promotion gate')},
    @{First=1053; Last=1062; Name='Algorithms and certificates'; Tasks=@('specify exact covered-inversion input','implement equalizer assembly','implement weighted consensus correction','implement refinement checks','implement sparse overlap counting','emit reconstruction certificates','emit compatibility certificates','benchmark structured Boolean covers','benchmark general finite-poset covers','close the executable evidence packet')},
    @{First=1063; Last=1072; Name='Necessity and falsification'; Tasks=@('enumerate small finite posets','enumerate lower-ideal covers','search equalizer failures','search weighted-bound failures','search refinement failures','search complexity-model failures','minimize every witness','link every hypothesis to a witness','withdraw every overbroad variant','close the falsification ledger')},
    @{First=1073; Last=1082; Name='Application and interpretation'; Tasks=@('select a distributed cumulative-data example','freeze its descriptive contract','construct its local charts','measure exact overlap consistency','run local and centralized inversion','inject controlled overlap corruption','apply weighted correction','compare work and communication counts','state interpretation limits','close the application packet')},
    @{First=1083; Last=1090; Name='Prior art and theorem architecture'; Tasks=@('audit incidence-algebra restriction maps','audit equalizers and finite sheaf gluing','audit consensus projection literature','audit cover refinement naturality','audit sparse overlap algorithms','separate rediscovery from residual contribution','decide theorem status for C-051-C-054','freeze the Sprint-001100 claim ledger')},
    @{First=1091; Last=1100; Name='Sprint-001100 evidence gate'; Tasks=@('assemble surviving claims','complete typed proofs','rerun executable checks','audit hypothesis necessity','audit source coverage','audit novelty language','audit external-validity limits','integrate every canonical surface','build and visually inspect the monograph','close Sprint-001100 locally without title promotion')}
)

$rows = @()
foreach ($band in $bands) {
    for ($n=$band.First; $n -le $band.Last; $n++) {
        $task = $band.Tasks[$n-$band.First]
        $rows += "| $('{0:D6}' -f $n) | $($band.Name): $task. |"
    }
}
if ($rows.Count -ne 98) { throw "Expected 98 rows, got $($rows.Count)" }

$body = @"
# Sprints 001003-001100 Plan

This 98-sprint research cycle develops the exact local-to-global architecture exposed by C-047 through C-050. C-051 through C-054 are candidates, not established results. Each must pass a typed proof, minimal counterexamples, executable checks, and direct prior-art comparison before promotion.

Every executed sprint will update all eleven canonical surfaces, root ledgers, the working manuscript, and the laboratory record. The cycle remains local until the Sprint-001101/001102 review and publication gate.

| Sprint | Objective |
|---:|---|
$($rows -join "`n")

## Promotion discipline

No candidate is promoted merely because a computation succeeds. Proof, necessity tests, source coverage, and explicit interpretation boundaries are all required. Standard equalizer, projection, refinement, or complexity facts will be labeled as such.

## Publication discipline

Sprints 001003-001100 remain local and uncommitted after the Sprint-001002 publication gate. Sprint-001101 obtains separate Gemini and Claude reviews. Sprint-001102 applies a reasoned disposition, uses only the unified current Order Before Meaning manuscript as voice authority, verifies both repositories, and publishes. The reserved final title remains unavailable throughout this cycle.
"@
foreach ($root in @($canonical,$lab)) {
    [System.IO.File]::WriteAllText((Join-Path $root 'SPRINTS-001003-001100-PLAN.md'),$body,$utf8)
}
Write-Output 'Wrote 98-sprint plan for 001003-001100'
