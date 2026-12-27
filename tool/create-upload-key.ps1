# Creates the upload key for Google Play, once. keytool asks for a password: choose a new one and keep it in a
# password manager. Keep a copy of the .jks file somewhere safe outside this PC.
$ErrorActionPreference = 'Stop'
. "$PSScriptRoot\env.ps1"
$dir = Join-Path $env:USERPROFILE 'tanuvintech-keys'
$jks = Join-Path $dir 'tanuvintech-upload.jks'
if (Test-Path $jks) { throw "$jks already exists; it is not replaced." }
New-Item -ItemType Directory -Force $dir | Out-Null
& "$env:JAVA_HOME\bin\keytool.exe" -genkeypair -v -keystore $jks -storetype PKCS12 -alias upload -keyalg RSA -keysize 4096 -validity 10000 -dname 'CN=Tanuvintech'
if ($LASTEXITCODE -ne 0) { throw 'keytool failed' }
$props = Join-Path (Get-Location) 'android\key.properties'
@("storeFile=$($jks -replace '\\','/')", 'keyAlias=upload', 'storePassword=PUT-THE-PASSWORD-HERE', 'keyPassword=PUT-THE-PASSWORD-HERE') |
  ForEach-Object { $_ } | Set-Content -Encoding ascii $props
Write-Host "Key: $jks"
Write-Host "Now open $props and put the password in both lines. Git ignores this file."
