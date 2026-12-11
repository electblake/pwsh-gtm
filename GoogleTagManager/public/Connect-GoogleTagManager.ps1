function Connect-GoogleTagManager {
    <#
    .SYNOPSIS
    Starts a Google Tag Manager OAuth session.
    .DESCRIPTION
    Shows the Google authorization URL and waits for browser consent. An existing session causes a warning and no client is returned unless you specify -Force.
    .PARAMETER Force
    Deletes the local session before requesting fresh consent.
    .INPUTS
    None
    .OUTPUTS
    Google.Apis.TagManager.v2.TagManagerService
    .EXAMPLE
    Connect-GoogleTagManager | Out-Null
    #>
    [CmdletBinding()]
    [OutputType([Google.Apis.TagManager.v2.TagManagerService])]
    param([switch] $Force)

    $ErrorActionPreference = 'Stop'
    if (Get-GoogleTagManager) {
        if (-not $Force) {
            Write-Warning 'A session already exists. Use Connect-GoogleTagManager -Force to replace it or Disconnect-GoogleTagManager to sign out.'
            return
        }
        Disconnect-GoogleTagManager
    }
    New-GtmService
}
