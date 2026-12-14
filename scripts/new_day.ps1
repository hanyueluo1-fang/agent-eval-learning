param(
    [Parameter(Mandatory = $true)][int]$Day
)

$ErrorActionPreference = 'Stop'

$Root = Split-Path -Parent $PSScriptRoot
$daysFile = Join-Path $PSScriptRoot 'days.json'
$days = Get-Content $daysFile -Raw -Encoding UTF8 | ConvertFrom-Json
$item = $days | Where-Object { $_.day -eq $Day } | Select-Object -First 1

if (-not $item) {
    throw "day $Day not found in scripts/days.json"
}

$weekDir = Join-Path $Root ("docs\week" + $item.week)
New-Item -ItemType Directory -Force -Path $weekDir | Out-Null

$file = Join-Path $weekDir ("day{0:D2}.md" -f $Day)
if (Test-Path $file) {
    Write-Host "already exists: $file"
    exit 0
}

$tpl = Get-Content (Join-Path $Root 'templates\daily.md') -Raw -Encoding UTF8
$tpl = $tpl.Replace('{{DAY}}', ('{0:D2}' -f $Day))
$tpl = $tpl.Replace('{{DATE}}', $item.date)
$tpl = $tpl.Replace('{{WEEK}}', [string]$item.week)
$tpl = $tpl.Replace('{{TITLE}}', $item.title)

[IO.File]::WriteAllText($file, $tpl, [Text.UTF8Encoding]::new($false))
Write-Host "created: $file"
