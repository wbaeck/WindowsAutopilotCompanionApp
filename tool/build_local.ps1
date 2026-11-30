# -----------------------------------------------------------------------------
# File:        tool/build_local.ps1
# Module:      Tooling / Local build
# Description: Reproducible local build with the portable toolchain in
#              .tooling: links Windows plugins (NTFS junctions, no admin and
#              no Developer Mode needed), runs pub get, analyze and tests,
#              regenerates brand assets, builds the Windows release and the
#              Android debug APK, packages the NSIS installer and a ZIP and
#              writes SHA256SUMS.txt into dist/. The version is read from
#              pubspec.yaml. The script never touches the user session.
#
# Usage:       powershell -ExecutionPolicy Bypass -File tool\build_local.ps1 [-SkipTests]
#
# History:
# | Version | Date       | Author                            | Change
# | 1.0.0   | 2026-10-20 | Carecon Engineering (AI-assisted) | Initial version.
# | 1.1.0   | 2026-10-22 | Carecon Engineering (AI-assisted) | Header, version from pubspec, stale artifact cleanup.
# | 1.2.0   | 2026-10-24 | Carecon Engineering (AI-assisted) | Trust plugins in third_party/ (local secure storage copy).
# -----------------------------------------------------------------------------
param([switch]$SkipTests)

$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot
Set-Location -LiteralPath $root
$flutter = Join-Path $root '.tooling\flutter\bin\flutter.bat'
$dart = Join-Path $root '.tooling\flutter\bin\cache\dart-sdk\bin\dart.exe'
$compiler = Join-Path $root '.tooling\nsis-3.11\makensis.exe'
$env:JAVA_HOME = Join-Path $root '.tooling\jdk-21.0.12.1+1'
$env:ANDROID_HOME = Join-Path $root '.tooling\android'
$env:FLUTTER_SUPPRESS_ANALYTICS = 'true'

foreach ($required in @($flutter, $dart, $compiler, $env:JAVA_HOME, $env:ANDROID_HOME)) {
    if (-not (Test-Path -LiteralPath $required)) {
        throw "Missing local toolchain: $required. See README for standard Flutter builds."
    }
}

# Single source of truth for the version: "version: 1.1.0+2" in pubspec.yaml.
$match = Select-String -LiteralPath 'pubspec.yaml' -Pattern '^version:\s*(\d+\.\d+\.\d+)\+\d+'
if (-not $match) { throw 'No version found in pubspec.yaml' }
$version = $match.Matches[0].Groups[1].Value

& $flutter pub get
if ($LASTEXITCODE -ne 0) { throw 'Dependency resolution failed' }

# Flutter normally needs symlinks (Developer Mode) for Windows plugins;
# junctions into the pub cache work for a standard user.
if (Test-Path -LiteralPath '.flutter-plugins-dependencies') {
    $plugins = (Get-Content -Raw -LiteralPath '.flutter-plugins-dependencies' | ConvertFrom-Json).plugins.windows
    $links = Join-Path $root 'windows\flutter\ephemeral\.plugin_symlinks'
    New-Item -ItemType Directory -Path $links -Force | Out-Null
    $cache = [System.IO.Path]::GetFullPath("$env:LOCALAPPDATA\Pub\Cache\hosted\pub.dev\")
    $local = [System.IO.Path]::GetFullPath((Join-Path $root 'third_party\'))
    foreach ($plugin in $plugins) {
        if ($plugin.name -notmatch '^[a-z][a-z0-9_]*$') { throw 'Invalid plugin name' }
        $target = [System.IO.Path]::GetFullPath($plugin.path)
        # Only the pub cache and the project's own third_party folder are trusted.
        $trusted = $target.StartsWith($cache, [StringComparison]::OrdinalIgnoreCase) -or
            $target.StartsWith($local, [StringComparison]::OrdinalIgnoreCase)
        if (-not $trusted) {
            throw "Unexpected plugin location: $target"
        }
        $link = Join-Path $links $plugin.name
        if (-not (Test-Path -LiteralPath $link)) {
            New-Item -ItemType Junction -Path $link -Target $target | Out-Null
        }
    }
}

if (-not $SkipTests) {
    & $flutter analyze
    if ($LASTEXITCODE -ne 0) { throw 'Static analysis failed' }
    & $flutter test
    if ($LASTEXITCODE -ne 0) { throw 'Tests failed' }
}
& $dart run tool\generate_brand_assets.dart
if ($LASTEXITCODE -ne 0) { throw 'Brand generation failed' }
& $flutter build windows --release --no-pub
if ($LASTEXITCODE -ne 0) { throw 'Windows build failed' }
& $flutter build apk --debug --no-pub
if ($LASTEXITCODE -ne 0) { throw 'Android build failed' }

# App-local Visual C++ runtime so the app runs on clean Windows machines.
$release = Join-Path $root 'build\windows\x64\runner\Release'
$redist = Join-Path $root '.tooling\vs\VC\Redist\MSVC\14.44.35112\x64\Microsoft.VC143.CRT'
if (-not (Test-Path -LiteralPath $redist)) { throw 'App-local C++ runtime missing' }
Copy-Item -Path (Join-Path $redist '*.dll') -Destination $release

$dist = Join-Path $root 'dist'
New-Item -ItemType Directory -Path $dist -Force | Out-Null
# Remove artifacts of older versions so SHA256SUMS.txt matches the folder.
Get-ChildItem -LiteralPath $dist -File -Filter 'AutopilotCompanion-*' |
    Where-Object { $_.Name -notlike "AutopilotCompanion-$version-*" } |
    Remove-Item
Copy-Item -LiteralPath '.tooling\nsis-3.11\COPYING' -Destination 'dist\NSIS-LICENSE.txt'
& $compiler /V2 "/DAPP_VERSION=$version" packaging\windows\installer.nsi
if ($LASTEXITCODE -ne 0) { throw 'Windows installer compilation failed' }
Compress-Archive -Path (Join-Path $release '*') -DestinationPath "dist\AutopilotCompanion-$version-Windows-x64.zip" -Force
Copy-Item -LiteralPath 'build\app\outputs\flutter-apk\app-debug.apk' -Destination "dist\AutopilotCompanion-$version-Android-debug.apk"

$names = @(
    "AutopilotCompanion-$version-Windows-x64-Setup.exe",
    "AutopilotCompanion-$version-Windows-x64.zip",
    "AutopilotCompanion-$version-Android-debug.apk"
)
$sums = foreach ($name in $names) {
    $hash = (Get-FileHash -LiteralPath (Join-Path $dist $name) -Algorithm SHA256).Hash.ToLowerInvariant()
    "$hash  $name"
}
$sums | Set-Content -LiteralPath 'dist\SHA256SUMS.txt' -Encoding ascii
Write-Output "Builds and installation packages for version $version created in dist."
