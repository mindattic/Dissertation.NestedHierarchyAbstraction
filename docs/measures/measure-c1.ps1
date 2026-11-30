#Requires -Version 5.1
# C1 coverage (DNHA-T24, chapter 6 section 6.4.1). Writes c1-coverage.csv beside this script.
param([string]$Root = 'D:\Projects\MindAttic')
$ErrorActionPreference = 'Stop'
$excluded = @('Unity.SpaceGod','SpaceGod.Unity.CSharp','SpaceGod.Unreal.CSharp','SpaceGod.Unreal.Cpp','Unreal.SpaceGod','Unity.Eve',
  'Cursory','MindAttic.Cryptography','Mods.RogueTrader.TakeTurns','MindAttic.Components.SIDEBAR','MindAttic.Orchestrator.SIDEBAR',
  'ePub','TrekUI.Java.Archive','SendToYouTube')
$all = tickets ticket list --root $Root --json | ConvertFrom-Json
$ids = @{}; foreach ($t in $all) { $ids[$t.id] = $t }
# Coordination trees (they describe the passes, not a product) are excluded from check (c) for MindAttic.Agency.
$coord = New-Object System.Collections.Generic.HashSet[string]
foreach ($rootId in 'MAT-T319','MAT-T360','MAT-T462') {
  $q = New-Object System.Collections.Queue; $q.Enqueue($rootId)
  while ($q.Count) { $c = $q.Dequeue(); if ($coord.Add($c)) { foreach ($t in $all) { if ($t.parent -eq $c) { $q.Enqueue($t.id) } } } }
}
$repos = $all | Select-Object -ExpandProperty repo -Unique | Sort-Object
$idRx = '\b[A-Z][A-Z0-9]*(?:\.[A-Z0-9]+)?-T\d+\b'
$rows = foreach ($repo in $repos) {
  if ($excluded -contains $repo) { continue }
  $spec = Join-Path $Root "$repo\docs\SPEC.md"
  $open = @($all | Where-Object { $_.repo -eq $repo -and $_.status -eq 'open' -and -not ($repo -eq 'MindAttic.Agency' -and $coord.Contains($_.id)) })
  if (-not (Test-Path $spec)) {
    [pscustomobject]@{ repo = $repo; spec = 'missing'; idsInSpec = 0; unknownIds = ''; openTickets = $open.Count; openMissing = $open.Count; covered = $false }
    continue
  }
  $text = [IO.File]::ReadAllText($spec)
  $set = New-Object System.Collections.Generic.HashSet[string]
  # Ranges written as CODE-Ta..Tb, CODE-Ta-Tb, CODE-Ta to Tb, CODE-Ta–Tb (en dash) are expanded.
  foreach ($m in [regex]::Matches($text, '\b([A-Z][A-Z0-9]*(?:\.[A-Z0-9]+)?)-T(\d+)\s*(?:\.\.|-|–|to)\s*(?:\1-)?T(\d+)\b')) {
    $a = [int]$m.Groups[2].Value; $b = [int]$m.Groups[3].Value
    if ($b -ge $a -and ($b - $a) -le 400) { for ($n = $a; $n -le $b; $n++) { [void]$set.Add("$($m.Groups[1].Value)-T$n") } }
  }
  foreach ($m in [regex]::Matches($text, $idRx)) { if ($m.Value -notmatch '^T\d+-') { [void]$set.Add($m.Value) } }
  $found = @($set)
  $unknown = @($found | Where-Object { -not $ids.ContainsKey($_) -and $_ -notmatch '^MS-' } | Where-Object {
    # former IDs still resolve through `tickets ticket show`
    $r = tickets ticket show $_ --root $Root --json 2>$null; -not $r })
  # A spec range can name tickets that a former ID now maps to: keep only those that genuinely don't resolve.
  $missing = @($open | Where-Object { $found -notcontains $_.id })
  $missingNonTask = @($missing | Where-Object { $_.level -ne 'task' })
  [pscustomobject]@{ repo = $repo; spec = 'present'; idsInSpec = $found.Count; unknownIds = ($unknown -join ' ');
    openTickets = $open.Count; openMissing = $missing.Count; openMissingNonTask = $missingNonTask.Count
    missingIds = (($missing | Select-Object -First 12 | ForEach-Object { $_.id }) -join ' ')
    covered = ($unknown.Count -eq 0 -and $missing.Count -eq 0)
    coveredAboveTask = ($unknown.Count -eq 0 -and $missingNonTask.Count -eq 0) }
}
$rows = @($rows)
$out = Join-Path $PSScriptRoot 'c1-coverage.csv'
$rows | Export-Csv -NoTypeInformation -Encoding UTF8 -Path $out
$cov = @($rows | Where-Object covered).Count
$cov2 = @($rows | Where-Object coveredAboveTask).Count
"C1: $cov of $($rows.Count) active repos covered ($([Math]::Round(100.0*$cov/$rows.Count,1))%); variant ignoring task-level tickets: $cov2 ($([Math]::Round(100.0*$cov2/$rows.Count,1))%); excluded: $($excluded -join ', ')"
