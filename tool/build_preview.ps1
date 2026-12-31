# Builds "DM Preview": the same release app the testers get, installed next to
# the normal one (applicationIdSuffix ".preview"). It does not change the store
# build.
#
#   powershell -ExecutionPolicy Bypass -File tool/build_preview.ps1
#
# Output: build/dm-preview/DM-Preview.apk
$ErrorActionPreference = 'Stop'
Set-Location (Split-Path $PSScriptRoot -Parent)
$apk = 'build/app/outputs/flutter-apk/app-release.apk'
$env:ORG_GRADLE_PROJECT_dmPreview = 'true'
try {
    flutter build apk --release --target-platform android-arm64
    if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
} finally {
    Remove-Item Env:ORG_GRADLE_PROJECT_dmPreview
}
New-Item -ItemType Directory -Force build/dm-preview | Out-Null
# Moved, not copied: app-release.apk must never be the preview.
Move-Item -Force $apk build/dm-preview/DM-Preview.apk
Get-Item build/dm-preview/DM-Preview.apk | Select-Object FullName, Length, LastWriteTime
