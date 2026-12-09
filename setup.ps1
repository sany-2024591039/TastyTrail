$ErrorActionPreference = 'Stop'
Set-Location $PSScriptRoot
if (-not (Get-Command flutter -ErrorAction SilentlyContinue)) { throw 'Flutter is not in PATH. Open a terminal where flutter doctor works.' }
if (-not (Test-Path 'android/app/src/main/AndroidManifest.xml')) {
    $temp = Join-Path ([System.IO.Path]::GetTempPath()) ('tasty_trail_' + [guid]::NewGuid().ToString('N'))
    try {
        flutter create --no-pub --platforms=android --project-name tasty_trail $temp
        if ($LASTEXITCODE -ne 0) { throw 'flutter create failed' }
        Copy-Item (Join-Path $temp 'android') . -Recurse -Force
        foreach ($name in @('.metadata', '.gitignore', 'analysis_options.yaml')) {
            Copy-Item (Join-Path $temp $name) . -Force
        }
    } finally {
        if (Test-Path $temp) { Remove-Item $temp -Recurse -Force }
    }
}
$manifest = Join-Path $PSScriptRoot 'android/app/src/main/AndroidManifest.xml'
$content = Get-Content $manifest -Raw
$content = $content -replace 'android:label="[^"]*"', 'android:label="TastyTrail"'
if ($content -notmatch 'android.permission.INTERNET') {
    $permission = '<uses-permission android:name="android.permission.INTERNET" />' + "`n    <application"
    $content = $content -replace '<application', $permission
}
[System.IO.File]::WriteAllText($manifest, $content, (New-Object System.Text.UTF8Encoding($false)))
flutter pub get
if ($LASTEXITCODE -ne 0) { throw 'flutter pub get failed' }
Write-Host 'Setup complete. Start your emulator and run: flutter run'
