param(
    [Parameter(Mandatory = $true)][int]$Day,
    [string]$Bridge = 'E:\life_agent\codex-bridge',
    [string]$Thread = '',
    [switch]$Direct,
    [switch]$DryRun
)

$ErrorActionPreference = 'Stop'

$Root = Split-Path -Parent $PSScriptRoot
$days = Get-Content (Join-Path $PSScriptRoot 'days.json') -Raw -Encoding UTF8 | ConvertFrom-Json
$item = $days | Where-Object { $_.day -eq $Day } | Select-Object -First 1
if (-not $item) { throw "day $Day not found in scripts/days.json" }

$doc = Get-ChildItem (Join-Path $Root 'docs') -Recurse -Filter ("day{0:D2}.md" -f $Day) -ErrorAction SilentlyContinue | Select-Object -First 1
if (-not $doc) { throw "doc for day $Day not found; run scripts/new_day.ps1 first" }

$reviewDir = Join-Path $Root 'reviews'
$reqDir = Join-Path $reviewDir 'requests'
New-Item -ItemType Directory -Force -Path $reqDir | Out-Null
New-Item -ItemType Directory -Force -Path $reviewDir | Out-Null

$reviewFile = Join-Path $reviewDir ("day{0:D2}-codex.md" -f $Day)
if (Test-Path $reviewFile) {
    Move-Item -LiteralPath $reviewFile -Destination ($reviewFile + '.prev') -Force
}

$docRel = $doc.FullName.Substring($Root.Length).TrimStart('\')
$reviewRel = $reviewFile.Substring($Root.Length).TrimStart('\')

$tpl = Get-Content (Join-Path $Root 'templates\review-request.md') -Raw -Encoding UTF8
$tpl = $tpl.Replace('{{DAY}}', ('{0:D2}' -f $Day))
$tpl = $tpl.Replace('{{ROOT}}', $Root)
$tpl = $tpl.Replace('{{DOC}}', $docRel)
$tpl = $tpl.Replace('{{REVIEW}}', $reviewRel)

$reqFile = Join-Path $reqDir ("day{0:D2}.md" -f $Day)
[IO.File]::WriteAllText($reqFile, $tpl, [Text.UTF8Encoding]::new($false))

Write-Host "request: $reqFile"
Write-Host "expect review: $reviewFile"

if ($DryRun) { exit 0 }

$dispatch = Join-Path $Bridge 'dispatch.py'
$useBridge = (-not $Direct) -and (Test-Path $dispatch)

if ($useBridge) {
    $py = Join-Path $Root '.venv\Scripts\python.exe'
    if (-not (Test-Path $py)) { $py = 'python' }

    $dispatchArgs = @($dispatch, '--file', $reqFile, '--cwd', $Root)
    if ($Thread) { $dispatchArgs += @('--thread', $Thread) }

    & $py @dispatchArgs
    if ($LASTEXITCODE -ne 0) {
        Write-Host "dispatch failed with exit code $LASTEXITCODE"
        exit $LASTEXITCODE
    }
}
else {
    $codex = Get-Command codex -ErrorAction SilentlyContinue
    if (-not $codex) {
        Write-Host "codex CLI not found and no bridge at $Bridge"
        exit 2
    }

    $relReq = $reqFile.Substring($Root.Length).TrimStart('\')
    $prompt = "Read $relReq and follow it exactly. Only write the review file it names; change nothing else."
    & $codex.Source exec -C $Root -s workspace-write --skip-git-repo-check $prompt
    $code = $LASTEXITCODE
    if ($code -ne 0) {
        Write-Host "codex exec failed (exit $code)."
        Write-Host "request is ready: $reqFile"
        Write-Host "fallback: review it yourself with the same rubric, save to:"
        Write-Host "  $reviewFile"
        Write-Host "then set reviewer: dsh (or manual) in the doc front matter."
        exit $code
    }
}

if (Test-Path $reviewFile) {
    Write-Host "---- review head ----"
    Get-Content $reviewFile -TotalCount 30 -Encoding UTF8
    Write-Host "---- changed files ----"
    git -C $Root status --porcelain
}
else {
    Write-Host "reviewer finished but $reviewFile was not created; check its output"
    exit 4
}
