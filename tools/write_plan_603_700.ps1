$canonical = 'C:\Users\Karl\Desktop\canonical-interaction-decomposition'
$lab = 'C:\Users\Karl\Desktop\interaction-decomposition-lab'
$arcs = @(
    @{First=603; Last=610; Name='Review closure and typed diagrams'; Tasks=@('close the accepted review correction ledger','type the quotient spaces and induced arrows','draw the descent square','verify well-definedness independently of representatives','separate existence from injectivity and surjectivity','audit the full-product hypothesis','link every executable check','close the review arc')},
    @{First=611; Last=620; Name='Quotient functoriality'; Tasks=@('state identity descent','prove identity descent','state composition descent','prove kernel preservation under composition','prove induced maps compose','record the typed commuting diagram','test random finite matrices','write exercises and solutions','audit scope and terminology','close C-035')},
    @{First=621; Last=630; Name='Many-factor products'; Tasks=@('state the n-factor zeta formula','prove the two-factor base case','write the induction step','derive the Mobius inverse formula','define each absolute row budget','prove the budget product','test three-factor examples','test degenerate one-point factors','write exercises and figures','close C-036')},
    @{First=631; Last=640; Name='Limits of product factorization'; Tasks=@('classify full versus induced products','search deleted-element examples','select a minimal obstruction','compute its zeta matrix','compute its Mobius inverse','compare with the putative tensor matrix','state the counterexample','test the obstruction','write exercises and solutions','close C-037')},
    @{First=641; Last=650; Name='Transform algorithms'; Tasks=@('count strict Boolean subset pairs','derive the direct recurrence count','state the fast zeta transform','count fast-transform additions','state fast Mobius inversion','verify both algorithms agree','compare growth rates without optimality claims','test ranks zero through eight','write the algorithm exercise','close C-038')},
    @{First=651; Last=660; Name='Certified numerical residuals'; Tasks=@('define exact reference outputs','define input perturbation residuals','define arithmetic residuals','choose deterministic rational fixtures','run floating-point comparisons','record precision sensitivity','separate theory from implementation','add reproducibility notes','audit numerical language','close the numerical packet')},
    @{First=661; Last=670; Name='Dependent-system obstructions'; Tasks=@('restate commuting hypotheses','construct a noncommuting pair','compute both compositions','identify the failed identity','test a commuting control','test a dependent counterexample','record the precise boundary','reject the broad extension','write the obstruction exercise','close the dependency packet')},
    @{First=671; Last=680; Name='Application robustness'; Tasks=@('freeze the descriptive protocol','rerun deterministic folds','compare model choices','record coalition reconstruction','run label-shuffle controls','summarize variability','separate illustration from validation','audit data provenance','update the application exercise','close the application packet')},
    @{First=681; Last=690; Name='Monograph and source audit'; Tasks=@('audit the chapter order','audit definitions before use','audit proof cross-references','audit exercises and solutions','audit figures and captions','audit appendices','audit bibliography obligations','audit notation consistency','audit research-draft labels','close the reading path')},
    @{First=691; Last=700; Name='Evidence and falsification gate'; Tasks=@('assemble the claim ledger','rerun every executable check','audit theorem dependencies','audit counterexamples','audit source obligations','audit novelty disclaimers','audit external-validity limits','build the current monograph','verify every canonical surface','close Sprint-700 without final-name promotion')}
)
$lines = @('# Sprints 603-700 Plan','', 'This cycle begins after the published Sprint-601/602 review and voice gate. Every sprint updates all eleven canonical surfaces plus the repository ledgers and laboratory record. Claims advance only with proof or reproducible evidence; novelty, external validity, and final naming remain deferred.','', '| Sprint | Objective |', '|---:|---|')
foreach ($arc in $arcs) {
    for ($s=$arc.First; $s -le $arc.Last; $s++) {
        $i=$s-$arc.First
        $lines += "| $s | $($arc.Name): $($arc.Tasks[$i]). |"
    }
}
$lines += @('', '## Closure rule', '', 'Sprint-700 produces a current manuscript and evidence packet but remains local. Sprint-701 must obtain separate Gemini and Claude reviews; Sprint-702 must apply their disposition and the sole-authority Order Before Meaning voice pass before both repositories are committed and pushed.')
$text = ($lines -join "`n") + "`n"
$utf8 = [System.Text.UTF8Encoding]::new($false)
[IO.File]::WriteAllText((Join-Path $canonical 'SPRINTS-603-700-PLAN.md'),$text,$utf8)
[IO.File]::WriteAllText((Join-Path $lab 'SPRINTS-603-700-PLAN.md'),$text,$utf8)
Write-Output 'Wrote 98-row Sprint-603-700 plans'
