$ErrorActionPreference = 'Stop'

$source = Join-Path $PSScriptRoot 'skills'
$target = Join-Path $HOME '.claude\skills'
New-Item -ItemType Directory -Force $target | Out-Null

foreach ($skill in Get-ChildItem $source -Directory) {
    $link = Join-Path $target $skill.Name
    $existing = Get-Item $link -ErrorAction SilentlyContinue
    if ($existing -and -not $existing.LinkType) {
        Write-Warning "$($skill.Name): $link is a regular folder, skipped"
        continue
    }
    if ($existing) { $existing.Delete() }
    New-Item -ItemType Junction -Path $link -Target $skill.FullName | Out-Null
    Write-Host "linked $($skill.Name)"
}
