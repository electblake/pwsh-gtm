function Install-GtmSkills {
    <#
    .SYNOPSIS
    Installs the bundled google-tag-manager and gtm-module skills.
    .DESCRIPTION
    Uses .agents/skills in the current directory when .agents exists there.
    Otherwise installs into .agents/skills in the user's home directory.
    .PARAMETER Path
    The destination skills directory. Each skill is copied directly into this folder.
    #>
    [CmdletBinding()]
    param([string] $Path)

    $ErrorActionPreference = 'Stop'
    if (-not $PSBoundParameters.ContainsKey('Path')) {
        $Path = if (Test-Path -LiteralPath './.agents' -PathType Container) {
            './.agents/skills'
        } else {
            Join-Path $HOME '.agents/skills'
        }
    }
    New-Item -ItemType Directory -Path $Path -Force | Out-Null
    'google-tag-manager', 'gtm-module' | ForEach-Object {
        Copy-Item -LiteralPath (Join-Path $PSScriptRoot "../skills/$_") -Destination $Path -Recurse -Force
    }
}
