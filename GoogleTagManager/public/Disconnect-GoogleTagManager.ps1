function Disconnect-GoogleTagManager {
    <#
    .SYNOPSIS
    Signs out of Google Tag Manager locally.
    .DESCRIPTION
    Clears the current service and deletes the configured client’s cached OAuth token. The INI, client JSON and Cloud project remain available for future sign-in.
    .INPUTS
    None
    .OUTPUTS
    None
    .EXAMPLE
    Disconnect-GoogleTagManager
    #>
    [CmdletBinding()]
    param()

    $ErrorActionPreference = 'Stop'
    $session = Get-GoogleTagManager
    if ($session) {
        $directory = Join-Path ([Environment]::GetFolderPath('ApplicationData')) 'GoogleTagManager/oauth'
        $store = [Google.Apis.Util.Store.FileDataStore]::new($directory, $true)
        $null = $store.DeleteAsync[Google.Apis.Auth.OAuth2.Responses.TokenResponse]($session.ClientId).GetAwaiter().GetResult()
        ${script:connectedService}?.Dispose()
        $script:connectedService = $null
        $script:connectedProjectId = $null
        $script:connectedScopes = $null
    }
}
