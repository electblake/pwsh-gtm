function Connect-GoogleTagManager {
    <#
    .SYNOPSIS
    Signs in to Google Tag Manager through the system browser and returns an SDK client.
    .DESCRIPTION
    Reads the application's OAuth registration from the user's application data folder.
    Reuses stored authorization. Otherwise shows the login URL, offers to open
    the system browser, and waits for Google consent through a loopback callback.
    .OUTPUTS
    Google.Apis.TagManager.v2.TagManagerService
    #>
    [CmdletBinding()]
    [OutputType([Google.Apis.TagManager.v2.TagManagerService])]
    param()

    $ErrorActionPreference = 'Stop'

    $secrets = [Google.Apis.Auth.OAuth2.GoogleClientSecrets]::FromFile(
        (Join-Path ([Environment]::GetFolderPath('ApplicationData')) 'GoogleTagManager/client_secret.json')
    ).Secrets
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

    [Google.Apis.TagManager.v2.TagManagerService]::new($initializer)
}

function Get-GoogleTagManagerAccount {
    <#
    .SYNOPSIS
    Lists all Google Tag Manager accounts accessible to the signed-in user.
    .PARAMETER Service
    The SDK client piped from Connect-GoogleTagManager.
    .EXAMPLE
    Connect-GoogleTagManager | Get-GoogleTagManagerAccount
    .OUTPUTS
    Google.Apis.TagManager.v2.Data.Account
    #>
    [CmdletBinding()]
    [OutputType([Google.Apis.TagManager.v2.Data.Account])]
    param(
        [Parameter(Mandatory, ValueFromPipeline)]
        [Google.Apis.TagManager.v2.TagManagerService] $Service
    )

    process {
        $ErrorActionPreference = 'Stop'
        $request = $Service.Accounts.List()
        do {
            $response = $request.Execute()
            foreach ($account in $response.Account) {
                $account
            }
            $request.PageToken = $response.NextPageToken
        } while ($request.PageToken)
    }
}

Export-ModuleMember -Function Connect-GoogleTagManager, Get-GoogleTagManagerAccount
