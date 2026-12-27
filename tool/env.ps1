# Build tools of this PC (Flutter 3.29.3, Android SDK, JDK 17). Change the paths here on another PC.
$root = 'D:\tanuvintech-tb'
$env:JAVA_HOME = "$root\tools\jdk-17.0.21.1+2"
$env:ANDROID_HOME = "$root\mobile\android-sdk"
$env:ANDROID_SDK_ROOT = $env:ANDROID_HOME
$env:ANDROID_AVD_HOME = "$root\mobile\avd"
$env:PUB_CACHE = "$root\mobile\pub-cache"
$env:GRADLE_USER_HOME = "$root\mobile\gradle"
$env:Path = "$root\mobile\flutter\bin;$env:ANDROID_HOME\platform-tools;$env:ANDROID_HOME\emulator;$env:JAVA_HOME\bin;$env:Path"
Set-Location (Split-Path $PSScriptRoot)
