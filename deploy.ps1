# Copies the mod into the game's mods folder (replaces the previous copy).
# Usage: powershell -ExecutionPolicy Bypass -File deploy.ps1 [-GameDir "<path to The Witcher 3>"]
param(
    [string]$GameDir = "D:\gry\steam\steamapps\common\the witcher 3"
)

$ErrorActionPreference = "Stop"
# The game loads only folders in mods\ whose name starts with "mod".
$modName = "modHeliotrop"
$legacyName = "modConsumableAlchemy"
$source  = Join-Path $PSScriptRoot "src\Heliotrop"
$modsDir = Join-Path $GameDir "mods"
$target  = Join-Path $modsDir $modName

if (-not (Test-Path (Join-Path $GameDir "bin\x64_dx12\witcher3.exe")) -and -not (Test-Path (Join-Path $GameDir "bin\x64\witcher3.exe"))) {
    throw "The Witcher 3 not found in: $GameDir"
}

New-Item -ItemType Directory -Force -Path $modsDir | Out-Null

# Two copies of the mod = doubled @wrapMethod, the game will not compile the scripts.
$legacy = Join-Path $modsDir $legacyName
if (Test-Path $legacy) {
    Write-Host "Removing old mod folder: $legacy"
    Remove-Item -Recurse -Force $legacy
}
if (Test-Path $target) { Remove-Item -Recurse -Force $target }
Copy-Item -Recurse $source $target

Write-Host "Deployed to $target"
