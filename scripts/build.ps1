#Requires -Version 7.4

$ErrorActionPreference = 'Stop'
$PSNativeCommandUseErrorActionPreference = $true

$repositoryPath = Split-Path $PSScriptRoot -Parent
$modulePath = Join-Path $repositoryPath 'GoogleTagManager'
$libraryPath = Join-Path $modulePath 'lib'
$projectPath = Join-Path $repositoryPath 'sdk/Gtm.Dependencies.csproj'
$manifestPath = Join-Path $modulePath 'GoogleTagManager.psd1'

dotnet build $projectPath --configuration Release --output $libraryPath

# Keep the interactive OAuth receiver assembly; omit its build metadata.
Remove-Item -LiteralPath @(
    (Join-Path $libraryPath 'GoogleTagManager.Auth.pdb')
    (Join-Path $libraryPath 'GoogleTagManager.Auth.deps.json')
)

$assemblies = Get-ChildItem -LiteralPath $libraryPath -Filter '*.dll' -File |
    Sort-Object Name |
    ForEach-Object { "        'lib/$($_.Name)'" }

# Replace only RequiredAssemblies, preserving the rest of the manifest and its formatting.
$manifestText = Get-Content -LiteralPath $manifestPath -Raw
$manifestAst = [scriptblock]::Create($manifestText).Ast
$hashtable = $manifestAst.Find({
    param($node)
    $node -is [System.Management.Automation.Language.HashtableAst]
}, $false)
$assemblyEntry = $hashtable.KeyValuePairs | Where-Object { $_.Item1.Value -eq 'RequiredAssemblies' }
$extent = $assemblyEntry.Item2.Extent
$newline = [Environment]::NewLine
$assemblyText = "@($newline" + ($assemblies -join $newline) + "$newline    )"
$manifestText = $manifestText.Substring(0, $extent.StartOffset) + $assemblyText +
    $manifestText.Substring($extent.EndOffset)
Set-Content -LiteralPath $manifestPath -Value $manifestText -Encoding utf8 -NoNewline

$skillsPath = Join-Path $modulePath 'skills'
New-Item -ItemType Directory -Path $skillsPath -Force | Out-Null
'google-tag-manager', 'gtm-module' | ForEach-Object {
    $bundledSkill = Join-Path $skillsPath $_
    if (Test-Path -LiteralPath $bundledSkill) {
        Remove-Item -LiteralPath $bundledSkill -Recurse -Force
    }
    Copy-Item -LiteralPath (Join-Path $repositoryPath ".agents/skills/$_") -Destination $skillsPath -Recurse -Force
}

$distPath = Join-Path $repositoryPath 'dist'
New-Item -ItemType Directory -Path $distPath -Force | Out-Null
Compress-PSResource -Path $modulePath -DestinationPath $distPath
