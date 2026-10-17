# Fast pre-game gate: run before deploy.ps1.
#   powershell -ExecutionPolicy Bypass -File tools/check.ps1
# Checks: generated recipe table is up to date, .ws lint (wrappedMethod once, vars first),
# recipe rule errors (validate.py), no game data tracked or staged in git, no old mod folder in the game's mods
# folder (skipped when the game is not found; -GameDir as in deploy.ps1). Prints CHECK OK / CHECK FAILED (n), exit 0 / 1.
param(
    [string]$GameDir = "D:\gry\steam\steamapps\common\the witcher 3"
)

$Root = Split-Path -Parent $PSScriptRoot
$failed = 0

Write-Host "== Generated recipe table =="
& python (Join-Path $Root "tools\recipes\generate.py") --check
if ($LASTEXITCODE -ne 0) { $failed++ }

Write-Host ""
Write-Host "== WitcherScript lint =="
& python (Join-Path $Root "tools\lint_ws.py") (Join-Path $Root "src")
if ($LASTEXITCODE -ne 0) { $failed++ }

Write-Host ""
Write-Host "== Recipe rules (errors only) =="
& python (Join-Path $Root "tools\recipes\validate.py") --errors-only
if ($LASTEXITCODE -ne 0) { $failed++ }

Write-Host ""
Write-Host "== Game data not in git =="
$guarded = @("tools/gamedata/x/","tools/recipes/data.json")
$tracked = @(& git -C $Root ls-files -- $guarded)
$staged = @(& git -C $Root diff --cached --name-only -- $guarded)
$bad = @($tracked + $staged | Where-Object { $_ } | Sort-Object -Unique)
if ($bad.Count -gt 0) {
    foreach ($b in $bad) { Write-Host "tracked or staged: $b" }
    $failed++
} else {
    Write-Host "ok"
}

Write-Host ""
Write-Host "== Game mods folder =="
if (-not (Test-Path (Join-Path $GameDir "bin\x64_dx12\witcher3.exe")) -and -not (Test-Path (Join-Path $GameDir "bin\x64\witcher3.exe"))) {
    Write-Host "skipped (game not found)"
} else {
    $legacy = Join-Path $GameDir "mods\modConsumableAlchemy"
    if (Test-Path $legacy) {
        Write-Host "old mod folder present (two copies = doubled @wrapMethod): $legacy"
        $failed++
    } else {
        Write-Host "ok"
    }
}

Write-Host ""
if ($failed -eq 0) {
    Write-Host "CHECK OK"
    exit 0
}
Write-Host "CHECK FAILED ($failed)"
exit 1
