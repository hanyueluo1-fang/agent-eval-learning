param(
    [Parameter(Mandatory = $true)][int]$Day
)

$ErrorActionPreference = 'Stop'

$Root = Split-Path -Parent (Split-Path -Parent $PSScriptRoot)
$days = Get-Content (Join-Path $PSScriptRoot 'days.json') -Raw -Encoding UTF8 | ConvertFrom-Json
$item = $days | Where-Object { $_.day -eq $Day } | Select-Object -First 1
if (-not $item) { throw "day $Day not found in scripts/days.json" }

$dayDir = Join-Path $Root ("days\day{0:D2}" -f $Day)
New-Item -ItemType Directory -Force -Path $dayDir | Out-Null
New-Item -ItemType Directory -Force -Path (Join-Path $dayDir 'code') | Out-Null
New-Item -ItemType Directory -Force -Path (Join-Path $dayDir 'artifacts') | Out-Null

$planFile = Join-Path $dayDir 'plan.md'
$outputFile = Join-Path $dayDir 'output.md'

if ((Test-Path $planFile) -and (Test-Path $outputFile)) {
    Write-Host "already exists: $dayDir"
    exit 0
}

$tplDir = Join-Path $Root 'shared\templates'

function Fill-Template {
    param([string]$Path)
    $t = Get-Content $Path -Raw -Encoding UTF8
    $t = $t.Replace('{{DAY}}', ('{0:D2}' -f $Day))
    $t = $t.Replace('{{DATE}}', $item.date)
    $t = $t.Replace('{{WEEK}}', [string]$item.week)
    $t = $t.Replace('{{TITLE}}', $item.title)
    return $t
}

if (-not (Test-Path $planFile)) {
    $plan = Fill-Template (Join-Path $tplDir 'plan.md')
    [IO.File]::WriteAllText($planFile, $plan, [Text.UTF8Encoding]::new($false))
    Write-Host "created: $planFile"
}

if (-not (Test-Path $outputFile)) {
    $output = Fill-Template (Join-Path $tplDir 'output.md')
    [IO.File]::WriteAllText($outputFile, $output, [Text.UTF8Encoding]::new($false))
    Write-Host "created: $outputFile"
}
