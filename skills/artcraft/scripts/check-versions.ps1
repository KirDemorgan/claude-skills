param(
    [string[]]$ExtraSearchRoots = @()
)

$repos = [ordered]@{
    'photocraft'     = 'storytold/photocraft'
    'vectorcraft'    = 'storytold/vectorcraft'
    'effectcraft'    = 'storytold/effectcraft'
    'filmcraft'      = 'storytold/filmcraft'
    'anicraft'       = 'storytold/AniCraft'
    'lightcraft'     = 'storytold/lightcraft'
    'pdfcraft'       = 'storytold/pdfcraft'
    'designcraft'    = 'storytold/designcraft'
    'figcraft'       = 'storytold/figcraft'
    'texturecraft'   = 'storytold/texturecraft'
    'materialcraft'  = 'storytold/materialcraft'
    'soundcraft'     = 'storytold/soundcraft'
    'wordcraft'      = 'storytold/wordcraft'
    'deckcraft'      = 'storytold/deckcraft'
    'gridcraft'      = 'storytold/gridcraft'
    'cadcraft'       = 'storytold/cadcraft'
    'craft-anything' = 'storytold/craft-anything'
    'solidcraft'     = 'tangency-labs/solidcraft'
    'craft-launcher' = 'storytold/craft-launcher'
}

$onWindows = $env:OS -eq 'Windows_NT'

$roots = @()
if ($env:ARTCRAFT_HOME) { $roots += $env:ARTCRAFT_HOME -split [IO.Path]::PathSeparator }
if ($onWindows) {
    $roots += 'F:\art'
    if ($env:LOCALAPPDATA) {
        $roots += (Join-Path $env:LOCALAPPDATA 'Programs\ArtCraft')
        $roots += (Join-Path $env:LOCALAPPDATA 'Programs\SolidCraft')
    }
    $roots += 'C:\Program Files\ArtCraft', 'C:\Program Files\SolidCraft'
} else {
    $roots += '/Applications', (Join-Path $HOME 'Applications'), (Join-Path $HOME 'Tools'), '/usr/local/bin', '/opt/homebrew/bin', '/usr/bin'
}
$roots += $ExtraSearchRoots

$installed = @{}
foreach ($root in ($roots | Select-Object -Unique)) {
    if (-not (Test-Path $root)) { continue }
    Get-ChildItem $root -Recurse -Depth 4 -File -ErrorAction SilentlyContinue |
        Where-Object { $_.Name -match '^[a-z-]+craft(-anything)?-cli(\.exe)?$' } |
        ForEach-Object {
            $app = $_.Name -replace '-cli(\.exe)?$', ''
            if ($installed.ContainsKey($app)) { return }
            $versionLine = (& $_.FullName --version 2>$null | Select-Object -First 1)
            $version = if ("$versionLine" -match '(\d+\.\d+\.\d+)') { $Matches[1] } else { '' }
            $installed[$app] = [pscustomobject]@{ Path = $_.FullName; Version = $version }
        }
}

$headers = @{ 'User-Agent' = 'artcraft-version-check'; 'Accept' = 'application/vnd.github+json' }
if ($env:GITHUB_TOKEN) { $headers['Authorization'] = "Bearer $env:GITHUB_TOKEN" }

$rows = foreach ($app in $repos.Keys) {
    try {
        $latest = (Invoke-RestMethod "https://api.github.com/repos/$($repos[$app])/releases/latest" -Headers $headers -ErrorAction Stop).tag_name
    } catch {
        $latest = 'no release'
    }
    $local = $installed[$app]
    $status = if (-not $local) { 'not installed' }
              elseif ($local.Version -and $latest.TrimStart('v') -eq $local.Version) { 'up to date' }
              else { 'UPDATE AVAILABLE' }
    [pscustomobject]@{
        App       = $app
        Latest    = $latest
        Installed = if ($local) { $local.Version } else { '' }
        Status    = $status
        Path      = if ($local) { $local.Path } else { '' }
    }
}

$rows | Format-Table -AutoSize
