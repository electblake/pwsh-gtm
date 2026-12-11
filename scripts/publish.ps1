#Requires -Version 7.4

$ErrorActionPreference = 'Stop'

$repositoryPath = Split-Path $PSScriptRoot -Parent
$manifest = Import-PowerShellDataFile -LiteralPath (Join-Path $repositoryPath 'GoogleTagManager/GoogleTagManager.psd1')
$packagePath = Join-Path $repositoryPath "dist/GoogleTagManager.$($manifest.ModuleVersion).nupkg"

Publish-PSResource -NupkgPath $packagePath -Repository PSGallery -ApiKey $env:PSGALLERY_API_KEY
