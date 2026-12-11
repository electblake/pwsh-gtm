function New-GtmService {
    <#
    .SYNOPSIS
    Initializes the module’s Tag Manager SDK client.
    .DESCRIPTION
    Reuses cached OAuth authorization or waits for interactive consent, then stores the service in module scope.
    .INPUTS
    None
    .OUTPUTS
    Google.Apis.TagManager.v2.TagManagerService
    .EXAMPLE
    New-GtmService | Out-Null
    #>
    $ErrorActionPreference = 'Stop'

    $clientPath = Get-GtmClientPath
    $secrets = [Google.Apis.Auth.OAuth2.GoogleClientSecrets]::FromFile($clientPath).Secrets
    $projectId = (Get-Content -LiteralPath $clientPath -Raw | ConvertFrom-Json).installed.project_id
    $flow = New-Object -TypeName Google.Apis.Auth.OAuth2.Flows.GoogleAuthorizationCodeFlow+Initializer
    $flow.ClientSecrets = $secrets
    $flow.Scopes = [string[]] @([Google.Apis.TagManager.v2.TagManagerService+Scope]::TagmanagerReadonly)
    $flow.DefaultExponentialBackOffPolicy = [Google.Apis.Http.ExponentialBackOffPolicy]::None
    $tokenDirectory = Join-Path ([Environment]::GetFolderPath('ApplicationData')) 'GoogleTagManager/oauth'
    $dataStore = [Google.Apis.Util.Store.FileDataStore]::new($tokenDirectory, $true)
    $receiver = [GoogleTagManager.InteractiveCodeReceiver]::new()
    $authorization = $receiver.AuthorizeAsync(
        $flow,
        $secrets.ClientId,
        $dataStore
    )
    $ready = [Threading.Tasks.Task]::WaitAny([Threading.Tasks.Task[]] @($authorization, $receiver.LoginUrl.Task))
    if ($ready -eq 1) {
        $loginUrl = $receiver.LoginUrl.Task.GetAwaiter().GetResult()
        Write-Host 'Sign in to Google Tag Manager:'
        Write-Host $loginUrl
        if ((Read-Host 'Open this URL automatically? [y/N]') -in 'y', 'yes') {
            Start-Process $loginUrl
        }
        Write-Host 'Waiting for Google authentication. Complete sign-in in your browser.'
        $receiver.ContinueLogin.SetResult($true)
    }
    $credential = $authorization.GetAwaiter().GetResult()

    $initializer = New-Object -TypeName Google.Apis.Services.BaseClientService+Initializer
    $initializer.ApplicationName = 'pwsh-gtm-api-module'
    $initializer.HttpClientInitializer = $credential
    $initializer.DefaultExponentialBackOffPolicy = [Google.Apis.Http.ExponentialBackOffPolicy]::None

    $script:connectedService = [Google.Apis.TagManager.v2.TagManagerService]::new($initializer)
    $script:connectedProjectId = $projectId
    $script:connectedScopes = [string[]] $flow.Scopes
    $script:connectedService
}
