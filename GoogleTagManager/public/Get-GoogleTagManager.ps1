function Get-GoogleTagManager {
    <#
    .SYNOPSIS
    Inspects the current or cached Google Tag Manager session.
    .DESCRIPTION
    Reports project and client IDs, requested scopes, authentication type, UTC expiry and configuration path. Returns zero objects without a session. Use -Verbose for the browser URL. Inspection makes no API requests.
    .INPUTS
    None
    .OUTPUTS
    System.Management.Automation.PSCustomObject
    .EXAMPLE
    Get-GoogleTagManager | Measure-Object
    #>
    [CmdletBinding()]
    [OutputType([pscustomobject])]
    param()

    $ErrorActionPreference = 'Stop'
    Write-Verbose 'Open Google Tag Manager in your browser: https://tagmanager.google.com/'
    $config = Join-Path ([Environment]::GetFolderPath('ApplicationData')) 'GoogleTagManager/config.ini'
    if ($script:connectedService) {
        $credential = $script:connectedService.HttpClientInitializer
        $token = $credential.Token
        $projectId = $script:connectedProjectId
        $clientId = $credential.UserId
        $scopes = $script:connectedScopes.Clone()
    } else {
        if (-not (Test-Path -LiteralPath $config)) {
            Write-Verbose 'No Google Tag Manager configuration found.'
            return
        }
        $client = (Get-Content -LiteralPath (Get-GtmClientPath) -Raw | ConvertFrom-Json).installed
        $projectId = $client.project_id
        $clientId = $client.client_id
        $directory = Join-Path ([Environment]::GetFolderPath('ApplicationData')) 'GoogleTagManager/oauth'
        $key = [Google.Apis.Util.Store.FileDataStore]::GenerateStoredKey(
            $clientId, [Google.Apis.Auth.OAuth2.Responses.TokenResponse])
        if (-not (Test-Path -LiteralPath (Join-Path $directory $key))) {
            Write-Verbose 'No saved OAuth session for this client.'
            return
        }
        Write-Verbose 'Reading the saved OAuth session.'
        $store = [Google.Apis.Util.Store.FileDataStore]::new($directory, $true)
        $token = $store.GetAsync[Google.Apis.Auth.OAuth2.Responses.TokenResponse]($clientId).GetAwaiter().GetResult()
        $scopes = [string[]] @([Google.Apis.TagManager.v2.TagManagerService+Scope]::TagmanagerReadonly)
    }
    [pscustomobject]@{
        ProjectId      = $projectId
        ClientId       = $clientId
        AuthType       = 'OAuth2'
        Scopes         = $scopes
        TokenExpiresAt = $token.IssuedUtc.AddSeconds($token.ExpiresInSeconds)
        ConfigPath     = $config
    }
}
