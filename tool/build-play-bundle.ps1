# Builds the file for Google Play (AAB) from config/production.json and android/key.properties.
$ErrorActionPreference = 'Stop'
. "$PSScriptRoot\env.ps1"
if (-not (Test-Path 'config\production.json')) { throw 'config\production.json is missing: copy config\production.example.json and put the real addresses in.' }
flutter pub get
if ($LASTEXITCODE -ne 0) { throw 'flutter pub get failed' }
flutter test --no-pub --dart-define-from-file=config/production.json
if ($LASTEXITCODE -ne 0) { throw 'tests failed' }
flutter build appbundle --release --dart-define-from-file=config/production.json
if ($LASTEXITCODE -ne 0) { throw 'build failed' }
Write-Host "Upload this file: $(Resolve-Path build\app\outputs\bundle\release\app-release.aab)"
