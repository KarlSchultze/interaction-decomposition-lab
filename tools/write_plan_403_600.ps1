$canonical = 'C:\Users\Karl\Desktop\canonical-interaction-decomposition'
$lab = 'C:\Users\Karl\Desktop\interaction-decomposition-lab'
$bands = @(
    @{a=403;b=410;t='Close Sprint-401 review obligations and formalize the retained-zeta linear map'},
    @{a=411;b=420;t='Develop rank, kernel, and identifiable quotient results for restricted observations'},
    @{a=421;b=430;t='Derive exact Boolean and subspace-lattice amplification constants'},
    @{a=431;b=440;t='Separate Hasse-input reachability, zeta construction, and inversion complexity'},
    @{a=441;b=450;t='Test sharpness and failure modes for anisotropic perturbation budgets'},
    @{a=451;b=460;t='Compare conditional-expectation star systems with commuting-square language'},
    @{a=461;b=470;t='Run structured counterexample searches on finite partitions and small posets'},
    @{a=471;b=480;t='Audit incidence-algebra, lattice-game, and feature-attribution sources'},
    @{a=481;b=490;t='Integrate proved results into exercises, solutions, figures, and exposition'},
    @{a=491;b=500;t='Run the Sprint-500 evidence, reproducibility, and naming gate'},
    @{a=501;b=501;t='Obtain and reconcile independent Gemini and Claude review'},
    @{a=502;b=502;t='Apply the sole-authority voice refinement, verify, commit, and push'},
    @{a=503;b=510;t='Close Sprint-501 review obligations and restate the exact research frontier'},
    @{a=511;b=520;t='Develop functorial behavior of observation quotients under poset maps'},
    @{a=521;b=530;t='Study tensor products and factorization of Mobius amplification budgets'},
    @{a=531;b=540;t='Develop sparse algorithms with explicit input-sensitive complexity'},
    @{a=541;b=550;t='Establish certified numerical error accounting for finite operator systems'},
    @{a=551;b=560;t='Test dependent information systems beyond independent branch stars'},
    @{a=561;b=570;t='Extend application stress tests across resampling and model families'},
    @{a=571;b=580;t='Perform adversarial theorem minimization and counterexample review'},
    @{a=581;b=590;t='Consolidate the graduate monograph and complete pedagogical dependencies'},
    @{a=591;b=600;t='Run the Sprint-600 evidence, novelty, reproducibility, and naming gate'}
)
$phases = @('define the precise object','state the narrow candidate claim','prove the finite core','construct the smallest examples','search for counterexamples','implement a deterministic check','audit assumptions and edge cases','update sources and provenance','integrate every canonical surface','run the band closure gate')
$lines = @('# Sprints 403-600 Plan','','Every sprint updates all eleven canonical surfaces and the laboratory. Claims advance only with a proof or reproducible check. Sprints 501/502 and 601/602 retain the standing independent-review, sole-authority voice-refinement, verification, and push protocol.','','| Sprint | Objective |','|---:|---|')
foreach($band in $bands){
  for($s=$band.a;$s -le $band.b;$s++){
    $phase=$phases[($s-$band.a) % $phases.Count]
    $lines += "| $s | $($band.t): $phase |"
  }
}
$utf8=[System.Text.UTF8Encoding]::new($false)
[IO.File]::WriteAllLines((Join-Path $canonical 'SPRINTS-403-600-PLAN.md'),$lines,$utf8)
[IO.File]::WriteAllLines((Join-Path $lab 'SPRINTS-403-600-PLAN.md'),$lines,$utf8)
