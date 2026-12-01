# -----------------------------------------------------------------------------
# File:        tool/generate_manual_screenshots.ps1
# Module:      Tooling / Documentation
# Description: Regenerates the screenshots of the user manuals (English and
#              German, one image per screen) in docs/screenshots/manual/. The
#              images are rendered from the real app widgets by
#              test/manual_screenshots_test.dart with fake Microsoft endpoints
#              and the demo data. Run it after UI or text changes and commit
#              the changed images together with the manuals.
#
# Usage:       powershell -ExecutionPolicy Bypass -File tool\generate_manual_screenshots.ps1
#
# History:
# | Version | Date       | Author                            | Change
# | 1.0.0   | 2026-11-21 | Wolfgang Bäck                     | Initial version.
# -----------------------------------------------------------------------------
$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot
Set-Location -LiteralPath $root

# Prefer the portable toolchain of this repository, otherwise flutter on PATH.
$local = Join-Path $root '.tooling\flutter\bin\flutter.bat'
$flutter = if (Test-Path -LiteralPath $local) { $local } else { 'flutter' }
$env:FLUTTER_SUPPRESS_ANALYTICS = 'true'

& $flutter test test\manual_screenshots_test.dart --dart-define=MANUAL_SCREENSHOTS=true --update-goldens
if ($LASTEXITCODE -ne 0) { throw 'Screenshot generation failed' }

$count = (Get-ChildItem -LiteralPath 'docs\screenshots\manual' -Recurse -File -Filter '*.png').Count
Write-Output "Screenshots written to docs\screenshots\manual ($count images)."
