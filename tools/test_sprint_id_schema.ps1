$cases = [ordered]@{
    0='000'; 1='001'; 902='902'; 903='000903'; 999='000999'; 1000='001000'; 1001='001001'; 999999='999999'
}
foreach($entry in $cases.GetEnumerator()) {
    $actual = if ([int]$entry.Key -le 902) { '{0:D3}' -f [int]$entry.Key } else { '{0:D6}' -f [int]$entry.Key }
    if ($actual -ne $entry.Value) { throw "Sprint ID mismatch for $($entry.Key): $actual" }
}
'PASS: legacy compatibility and six-digit sprint identifiers through 999999'
