param(
    [switch]$NoOpen
)

$ErrorActionPreference = 'Stop'

$skillRoot = Split-Path -Parent $PSScriptRoot
$src = Join-Path $skillRoot 'assets\edge-extension'
$dst = Join-Path $env:LOCALAPPDATA 'HtmMacchiatoTheme'

if (-not (Test-Path (Join-Path $src 'manifest.json'))) {
    throw "Extension assets not found: $src"
}

New-Item -ItemType Directory -Force $dst | Out-Null
Copy-Item (Join-Path $src '*') $dst -Recurse -Force

Write-Output "Extension files installed to: $dst"

# Check whether an unpacked extension already points at this folder in Edge/Chrome profiles
$profiles = @(
    (Join-Path $env:LOCALAPPDATA 'Microsoft\Edge\User Data'),
    (Join-Path $env:LOCALAPPDATA 'Google\Chrome\User Data')
)
$loaded = $false
foreach ($profile in $profiles) {
    if (-not (Test-Path $profile)) { continue }
    $prefs = Get-ChildItem $profile -Recurse -Depth 3 -Filter 'Preferences' -ErrorAction SilentlyContinue
    foreach ($p in $prefs) {
        try {
            $txt = Get-Content $p.FullName -Raw -ErrorAction Stop
            if ($txt -match [regex]::Escape($dst)) { $loaded = $true; break }
        } catch { }
    }
    if ($loaded) { break }
}

try { Set-Clipboard -Value $dst } catch { }

if ($loaded) {
    Write-Output "STATUS: ALREADY_LOADED"
    Write-Output "Extension folder was updated. In the browser extensions page click Reload on 'HTM V2 Macchiato Theme', then refresh the page."
} else {
    Write-Output "STATUS: NEED_LOAD_UNPACKED"
    Write-Output "Folder path copied to clipboard: $dst"
    Write-Output "In the browser: open edge://extensions (or chrome://extensions) -> enable Developer mode -> Load unpacked -> select the folder above."
}

if (-not $NoOpen) {
    $edge = @(
        "${env:ProgramFiles(x86)}\Microsoft\Edge\Application\msedge.exe",
        "$env:ProgramFiles\Microsoft\Edge\Application\msedge.exe"
    ) | Where-Object { Test-Path $_ } | Select-Object -First 1
    $chrome = @(
        "$env:ProgramFiles\Google\Chrome\Application\chrome.exe",
        "${env:ProgramFiles(x86)}\Google\Chrome\Application\chrome.exe"
    ) | Where-Object { Test-Path $_ } | Select-Object -First 1
    if ($edge) {
        Start-Process $edge 'edge://extensions/'
        Write-Output "Opened edge://extensions in Microsoft Edge."
    } elseif ($chrome) {
        Start-Process $chrome 'chrome://extensions/'
        Write-Output "Opened chrome://extensions in Google Chrome."
    } else {
        Write-Output "Edge/Chrome not found in default paths; open the extensions page manually."
    }
}
