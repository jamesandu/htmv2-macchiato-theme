param(
    [switch]$NoOpen,
    [switch]$PagesOnly
)

$ErrorActionPreference = 'Stop'

$skillRoot = Split-Path -Parent $PSScriptRoot
$srcPage  = Join-Path $skillRoot 'assets\edge-extension'
$srcTheme = Join-Path $skillRoot 'assets\browser-theme'

$dstPage  = Join-Path $env:LOCALAPPDATA 'HtmMacchiatoTheme'
$dstTheme = Join-Path $env:LOCALAPPDATA 'HtmMacchiatoBrowserTheme'

if (-not (Test-Path (Join-Path $srcPage 'manifest.json'))) {
    throw "Page theme extension assets not found: $srcPage"
}

New-Item -ItemType Directory -Force $dstPage | Out-Null
Copy-Item (Join-Path $srcPage '*') $dstPage -Recurse -Force
Write-Output "Page theme extension installed to: $dstPage"
Write-Output "PAGE_EXTENSION_PATH=$dstPage"

$themeInstalled = $false
if (-not $PagesOnly) {
    if (Test-Path (Join-Path $srcTheme 'manifest.json')) {
        New-Item -ItemType Directory -Force $dstTheme | Out-Null
        Copy-Item (Join-Path $srcTheme '*') $dstTheme -Recurse -Force
        $themeInstalled = $true
        Write-Output "Browser theme installed to: $dstTheme"
        Write-Output "BROWSER_THEME_PATH=$dstTheme"
    } else {
        Write-Output "Browser theme assets not found: $srcTheme"
    }
}

function Test-PathLoadedInBrowsers([string]$folder) {
    $profiles = @(
        (Join-Path $env:LOCALAPPDATA 'Microsoft\Edge\User Data'),
        (Join-Path $env:LOCALAPPDATA 'Google\Chrome\User Data')
    )
    foreach ($profile in $profiles) {
        if (-not (Test-Path $profile)) { continue }
        $prefs = Get-ChildItem $profile -Recurse -Depth 3 -Filter 'Preferences' -ErrorAction SilentlyContinue
        foreach ($p in $prefs) {
            try {
                $txt = Get-Content $p.FullName -Raw -ErrorAction Stop
                if ($txt -match [regex]::Escape($folder)) { return $true }
            } catch { }
        }
    }
    return $false
}

$pageLoaded = Test-PathLoadedInBrowsers $dstPage
if ($pageLoaded) { Write-Output "STATUS: PAGE_ALREADY_LOADED" } else { Write-Output "STATUS: PAGE_NEED_LOAD_UNPACKED" }

if ($themeInstalled) {
    $themeLoaded = Test-PathLoadedInBrowsers $dstTheme
    if ($themeLoaded) { Write-Output "STATUS: BROWSER_THEME_ALREADY_LOADED" } else { Write-Output "STATUS: BROWSER_THEME_NEED_LOAD_UNPACKED" }
}

try { Set-Clipboard -Value $dstPage } catch { }

Write-Output "Folder path copied to clipboard: $dstPage"
Write-Output "In the browser: open edge://extensions (or chrome://extensions) -> enable Developer mode -> Load unpacked:"
Write-Output "  1) page theme extension: $dstPage"
if ($themeInstalled) {
    Write-Output "  2) optional browser theme (tabs/toolbar/address bar): $dstTheme"
}
if ($pageLoaded) {
    Write-Output "Already loaded before: click Reload on the extension in the extensions page, then refresh htmv2.huohua.cn."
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
    $brave = @(
        "$env:ProgramFiles\BraveSoftware\Brave-Browser\Application\brave.exe",
        "${env:ProgramFiles(x86)}\BraveSoftware\Brave-Browser\Application\brave.exe"
    ) | Where-Object { Test-Path $_ } | Select-Object -First 1
    if ($edge) {
        Start-Process $edge 'edge://extensions/'
        Write-Output "Opened edge://extensions in Microsoft Edge."
    } elseif ($chrome) {
        Start-Process $chrome 'chrome://extensions/'
        Write-Output "Opened chrome://extensions in Google Chrome."
    } elseif ($brave) {
        Start-Process $brave 'brave://extensions/'
        Write-Output "Opened brave://extensions in Brave."
    } else {
        Write-Output "Edge/Chrome/Brave not found in default paths; open the extensions page manually."
    }
}
