param(
    [Parameter(ValueFromRemainingArguments = $true)][string[]]$Skills,
    [string]$Dest = (Join-Path $HOME ".claude\skills"),
    [switch]$Force
)
$ErrorActionPreference = "Stop"
$all = Get-ChildItem -Path $PSScriptRoot -Recurse -Filter SKILL.md | ForEach-Object { $_.Directory }
if ($Skills) {
    $missing = $Skills | Where-Object { $all.Name -notcontains $_ }
    if ($missing) { throw "Skill desconhecida: $($missing -join ', ')" }
    $all = $all | Where-Object { $Skills -contains $_.Name }
}
New-Item -ItemType Directory -Force -Path $Dest | Out-Null
foreach ($s in $all) {
    $target = Join-Path $Dest $s.Name
    if (Test-Path $target) {
        if (-not $Force) { Write-Host "ja existe, mantida: $($s.Name)"; continue }
        Remove-Item -Recurse -Force $target
    }
    Copy-Item -Recurse $s.FullName $target
    Write-Host "instalada: $($s.Name)"
}
