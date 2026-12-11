#Requires -Version 7.4

$ErrorActionPreference = 'Stop'
$release = Invoke-RestMethod -Uri 'https://api.github.com/repos/electblake/pwsh-gtm/releases/latest'
$version = $release.tag_name.TrimStart('v')
$packageName = "GoogleTagManager.$version.nupkg"
$package = $release.assets | Where-Object name -EQ $packageName

$feed = [IO.Directory]::CreateTempSubdirectory('GtmRelease-')
Invoke-WebRequest -Uri $package.browser_download_url -OutFile (Join-Path $feed.FullName $packageName)
Register-PSResourceRepository -Name $feed.Name -Uri $feed.FullName
Install-PSResource -Name GoogleTagManager -Version $version -Repository $feed.Name -Scope CurrentUser -TrustRepository
Unregister-PSResourceRepository -Name $feed.Name
Remove-Item -LiteralPath $feed.FullName -Recurse -Force
