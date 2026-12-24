# Usage: tools\build-windows.ps1 <version>   (e.g. 3.1.0; the release must be tagged v<version>)
# Builds and signs the app, then writes thesis_checker.msix and thesis_checker.appinstaller
# to thesis_checker_app\build\dist. Upload both to the v<version> GitHub release.
param([Parameter(Mandatory)][string]$Version)

if ($Version -notmatch '^\d+\.\d+\.\d+$') {
    Write-Host "Usage: $PSCommandPath <major.minor.patch>"
    exit 1
}

$RepoUrl = 'https://github.com/NTU-KhPI-CMPS/thesis_checker'
$BaseUrl = "$RepoUrl/releases/latest/download"
$VersionedUrl = "$RepoUrl/releases/download/v$Version"
$App = 'thesis_checker'
$MsixVersion = "$Version.0"

$ReleaseDir = 'build\windows\x64\runner\Release'
$DistDir = 'build\dist'
$MsixOutput = "$DistDir\$App.msix"
$AppInstallerOutput = "$DistDir\$App.appinstaller"

$ErrorActionPreference = 'Stop'
Push-Location "$PSScriptRoot\..\thesis_checker_app"
try {
    Write-Host "Step 1: Running Flutter build..."
    dart run msix:build --version $MsixVersion; if ($LASTEXITCODE) { exit 1 }

    Write-Host "Step 2: Enabling auto-update in the manifest..."
    $manifest = "$ReleaseDir\AppxManifest.xml"
    $id = ([xml](Get-Content $manifest -Raw)).Package.Identity
    $m = Get-Content $manifest -Raw
    $m = $m -replace '<Package\s', '<Package xmlns:uap13="http://schemas.microsoft.com/appx/manifest/uap/windows10/13" '
    $m = if ($m -match 'IgnorableNamespaces="') { $m -replace 'IgnorableNamespaces="', 'IgnorableNamespaces="uap13 ' }
         else { $m -replace '<Package\s', '<Package IgnorableNamespaces="uap13" ' }
    $m = $m -replace '</Properties>', '<uap13:AutoUpdate><uap13:AppInstaller File="Update.appinstaller" /></uap13:AutoUpdate></Properties>'
    Set-Content $manifest $m -Encoding UTF8

    Write-Host "Step 3: Generating App Installer file..."
    $publisher = [Security.SecurityElement]::Escape($id.Publisher)
    $appInstaller = @"
<?xml version="1.0" encoding="utf-8"?>
<AppInstaller xmlns="http://schemas.microsoft.com/appx/appinstaller/2018" Version="$MsixVersion" Uri="$BaseUrl/$App.appinstaller">
  <MainPackage Name="$($id.Name)" Publisher="$publisher" Version="$MsixVersion" ProcessorArchitecture="$($id.ProcessorArchitecture)" Uri="$VersionedUrl/$App.msix" />
  <UpdateSettings>
    <OnLaunch HoursBetweenUpdateChecks="24" ShowPrompt="false" />
    <AutomaticBackgroundTask />
  </UpdateSettings>
</AppInstaller>
"@
    Remove-Item $DistDir -Recurse -Force -ErrorAction SilentlyContinue
    New-Item $DistDir -ItemType Directory -Force | Out-Null
    Set-Content "$ReleaseDir\Update.appinstaller" $appInstaller -Encoding UTF8
    Set-Content $AppInstallerOutput $appInstaller -Encoding UTF8

    Write-Host "Step 4: Packing MSIX..."
    dart run msix:pack --version $MsixVersion --output-path (Resolve-Path $DistDir).Path --output-name $App; if ($LASTEXITCODE) { exit 1 }

    Write-Host "Step 5: Signing MSIX..."
    signtool sign /v /debug /fd SHA256 /tr http://timestamp.acs.microsoft.com /td SHA256 `
        /dlib "C:\Program Files\signtool\Azure.CodeSigning.Dlib.dll" /dmdf ..\tools\signing.json $MsixOutput
    if ($LASTEXITCODE) { exit 1 }

    Write-Host "Success! Upload these to the v$Version GitHub release:"
    Write-Host "   thesis_checker_app\$MsixOutput"
    Write-Host "   thesis_checker_app\$AppInstallerOutput"
}
finally {
    Pop-Location
}
