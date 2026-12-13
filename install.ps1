param(
    [ValidateSet('claude', 'codex', 'both')]
    [string]$Target = 'both',
    [string]$Project = (Get-Location).Path
)

$source = Join-Path $PSScriptRoot 'frontend-design'
if (-not (Test-Path $source)) { throw "Не найдена папка скилла: $source" }

$dirs = @()
if ($Target -in 'claude', 'both') { $dirs += Join-Path $Project '.claude\skills' }
if ($Target -in 'codex', 'both')  { $dirs += Join-Path $Project '.agents\skills' }

foreach ($d in $dirs) {
    $dest = Join-Path $d 'frontend-design'
    New-Item -ItemType Directory -Force $d | Out-Null
    if (Test-Path $dest) { Remove-Item -Recurse -Force $dest }
    Copy-Item -Recurse $source $dest
    Write-Host "Установлено: $dest"
}
