param(
    [string]$Version = "1.0.0"
)

$ErrorActionPreference = "Stop"
$repoRoot = Split-Path -Parent $PSScriptRoot
$distRoot = Join-Path $repoRoot "dist"
$stageRoot = Join-Path $distRoot "InfoPanelLayoutFix"
$archive = Join-Path $distRoot "InfoPanelLayoutFix-$Version.zip"

if (Test-Path -LiteralPath $distRoot) {
    Remove-Item -LiteralPath $distRoot -Recurse -Force
}

New-Item -ItemType Directory -Path $stageRoot | Out-Null
Copy-Item -LiteralPath (Join-Path $repoRoot "InfoPanelLayoutFix.txt") -Destination $stageRoot
Copy-Item -LiteralPath (Join-Path $repoRoot "InfoPanelLayoutFix.lua") -Destination $stageRoot
Compress-Archive -LiteralPath $stageRoot -DestinationPath $archive
Write-Output $archive
