$canonical='C:\Users\Karl\Desktop\canonical-interaction-decomposition'
$lab='C:\Users\Karl\Desktop\interaction-decomposition-lab'
$utf8=[Text.UTF8Encoding]::new($false)

$arcs=@(
@{F=903;L=912;N='Novelty frontier';T=@('state the down-set locality problem','separate standard incidence-algebra facts from candidate contributions','define restriction maps on cumulative data','define restriction maps on primitive data','state a down-set cover','define overlap compatibility','search for smallest failure outside down-sets','map sheaf and cosheaf prior art','select falsifiable theorem candidates','freeze the cycle claim ledger')},
@{F=913;L=922;N='Candidate C-047 - down-set restriction naturality';T=@('state Mobius restriction naturality on lower ideals','prove lower intervals are preserved','derive equality of local and global Mobius coefficients','prove inversion commutes with restriction','test chains and Boolean ideals','test non-lattice posets','test arbitrary induced-subposet controls','identify necessary versus sufficient hypotheses','write proof and counterexample exercises','submit C-047 to the internal promotion gate')},
@{F=923;L=932;N='Candidate C-048 - compatible gluing';T=@('state compatible local cumulative-data gluing','define the overlap equalizer','prove uniqueness of glued cumulative data','invert each local chart','prove primitive components agree on overlaps','glue primitive components globally','prove reconstruction on the covered domain','test redundant and nested covers','write the gluing exercise and solution','submit C-048 to the internal promotion gate')},
@{F=933;L=942;N='Candidate C-049 - noisy overlap stability';T=@('define overlap inconsistency residuals','show exact gluing fails under nonzero cocycle defect','choose a finite correction objective','derive a sufficient correction bound','propagate corrected cumulative errors through local Mobius budgets','combine local bounds over the cover','construct adversarial sign patterns','test sharpness on small covers','state limitations without claiming optimality','submit C-049 or record its failure')},
@{F=943;L=952;N='Candidate C-050 - products and covers';T=@('define product down-set covers','prove products of down-sets are down-sets','combine restriction naturality with Kronecker factorization','derive factorized local row budgets','analyze covers built from factor covers','test three-factor examples','test deleted-product controls','separate algebraic products from statistical independence','write product-locality exercises','submit C-050 to the internal promotion gate')},
@{F=953;L=962;N='Distributed algorithms';T=@('specify local inversion inputs','specify overlap synchronization','derive exact local work counts','derive communication-volume counts','compare centralized and covered inversion','design deterministic partition fixtures','implement local inversion','implement overlap verification','benchmark structured finite cases','close the algorithmic evidence packet')},
@{F=963;L=972;N='Necessity and counterexamples';T=@('enumerate small finite posets','enumerate down-set covers','search non-down-set restriction failures','search incompatible-overlap failures','search noisy-bound failures','search product-hypothesis failures','minimize every witness','link each hypothesis to a witness','withdraw every overbroad variant','close the falsification ledger')},
@{F=973;L=982;N='Applications and interpretation';T=@('identify a genuinely local cumulative-data example','freeze a descriptive application contract','construct local charts','verify overlap compatibility','run local and global inversions','compare reconstruction residuals','run corrupted-overlap controls','record computational tradeoffs','reject causal or universal interpretation','close the application packet')},
@{F=983;L=990;N='Prior art and theorem architecture';T=@('audit incidence-algebra restriction results','audit Mobius inversion on ideals','audit sheaf gluing and Cech-style consistency','audit distributed zeta-transform literature','audit cooperative-game local reconstruction','audit feature-attribution locality','separate rediscovery from residual contribution','decide which candidates deserve theorem status')},
@{F=991;L=1000;N='Sprint-001000 evidence gate';T=@('assemble the candidate theorem ledger','complete every surviving proof','rerun all executable checks','audit hypothesis necessity','audit source coverage','audit novelty language','audit external-validity limits','integrate manuscript and pedagogy','build and visually inspect Sprint-001000 monograph','close Sprint-001000 locally without reserved-title promotion')},
@{F=1001;L=1002;N='Mandatory publication gate';T=@('obtain and reconcile separate Gemini and Claude reviews of Sprint-001000','apply the disposition and sole-authority voice refinement, verify, commit, and push both repositories')}
)

$lines=@(
'# Sprints 000903-001002 Plan',
'',
'This hundred-sprint cycle pushes beyond isolated standard identities toward a local-to-global theorem architecture for finite-poset Mobius inversion. C-047 through C-050 are candidates, not established results. Each must survive proof, minimal counterexamples, executable checks, and direct prior-art comparison before promotion.',
'',
'Every sprint updates all eleven canonical surfaces, the root ledgers, the current manuscript, and the laboratory record. New identifiers use six digits.',
'',
'| Sprint | Objective |',
'|---:|---|'
)
foreach($arc in $arcs){
  for($s=$arc.F;$s-le$arc.L;$s++){
    $id='{0:D6}'-f$s
    $lines+="| $id | $($arc.N): $($arc.T[$s-$arc.F]). |"
  }
}
$lines+=@(
'',
'## Promotion discipline',
'',
'A candidate receives theorem status only after a complete typed proof, adversarial counterexample search, executable verification where finite computation applies, and a source audit that identifies the result as more than a standard reformulation. Failed candidates remain in the ledger with their minimal obstruction.',
'',
'## Publication discipline',
'',
'Sprints 000903-001000 remain local. Sprint-001001 archives separate Gemini and Claude reviews. Sprint-001002 applies their disposition and the sole-authority Order Before Meaning voice pass, then verifies, commits, and pushes both repositories. The reserved final title is not promoted during this cycle.'
)
$text=($lines-join"`n")+"`n"
$name='SPRINTS-000903-001002-PLAN.md'
[IO.File]::WriteAllText((Join-Path $canonical $name),$text,$utf8)
[IO.File]::WriteAllText((Join-Path $lab $name),$text,$utf8)
'Wrote 100-row six-digit Sprint-000903-001002 plans'
