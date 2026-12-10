BeforeAll {
    $ErrorActionPreference = 'Stop'
    $PSNativeCommandUseErrorActionPreference = $true
    Import-Module (Join-Path $PSScriptRoot '../GoogleTagManager') -Force
    dotnet build (Join-Path $PSScriptRoot 'fixtures/GoogleTagManager.HttpFixture.csproj') --configuration Release "-bl:$PSScriptRoot/../test-{}.binlog"
    Add-Type -Path (Join-Path $PSScriptRoot 'fixtures/bin/Release/net8.0/GoogleTagManager.HttpFixture.dll')
}

Describe 'Connect-GoogleTagManager' {
    BeforeEach {
        Mock Join-Path -ModuleName GoogleTagManager -ParameterFilter {
            $ChildPath -in 'GoogleTagManager/oauth', 'GoogleTagManager/client_secret.json'
        } -MockWith { [IO.Path]::Combine($TestDrive, $ChildPath) }
    }

    It 'requires no configuration parameters from the user' {
        Get-Command Connect-GoogleTagManager | Should -Not -HaveParameter ClientSecretsPath
    }

    It 'stops the pipeline at a missing client file without emitting a service' {
        $ErrorActionPreference = 'Continue'
        $errorsBefore = $Error.Count
        {
            Connect-GoogleTagManager |
                ForEach-Object { throw 'Unexpected service emitted after login failure' }
        } | Should -Throw '*Could not find*'
        $Error.Count - $errorsBefore | Should -Be 1
    }

    It 'stops on malformed client JSON without attempting authorization' {
        $ErrorActionPreference = 'Continue'
        New-Item -ItemType Directory -Path (Join-Path $TestDrive 'GoogleTagManager') -Force | Out-Null
        Set-Content (Join-Path $TestDrive 'GoogleTagManager/client_secret.json') '{'
        $errorsBefore = $Error.Count
        {
            Connect-GoogleTagManager |
                ForEach-Object { throw 'Unexpected service emitted after login failure' }
        } | Should -Throw
        $Error.Count - $errorsBefore | Should -Be 1
    }

    It 'uses the default user configuration and cached OAuth credentials without a module-relative path' {
        New-Item -ItemType Directory -Path (Join-Path $TestDrive 'GoogleTagManager') -Force | Out-Null
        $tokenDirectory = Join-Path $TestDrive 'GoogleTagManager/oauth'
        Set-Content (Join-Path $TestDrive 'GoogleTagManager/client_secret.json') '{"installed":{"client_id":"gtm-test-client","client_secret":"gtm-test-secret"}}'
        $token = [Google.Apis.Auth.OAuth2.Responses.TokenResponse]::new()
        $token.AccessToken = 'test-access-token'
        $token.RefreshToken = 'test-refresh-token'
        $token.ExpiresInSeconds = 3600
        $token.IssuedUtc = [DateTime]::UtcNow
        $store = [Google.Apis.Util.Store.FileDataStore]::new($tokenDirectory, $true)
        $null = $store.StoreAsync[Google.Apis.Auth.OAuth2.Responses.TokenResponse]('gtm-test-client', $token).GetAwaiter().GetResult()

        $connections = @(Connect-GoogleTagManager)
        $connections.Count | Should -Be 1
        $connections[0] | Should -BeOfType ([Google.Apis.TagManager.v2.TagManagerService])
        $connections[0].HttpClientInitializer.Token.AccessToken | Should -BeExactly 'test-access-token'
        $connections[0].Dispose()
        Should -Invoke Join-Path -ModuleName GoogleTagManager -Times 1 -Exactly -ParameterFilter {
            $Path -eq [Environment]::GetFolderPath('ApplicationData') -and $ChildPath -eq 'GoogleTagManager/client_secret.json'
        }
        Should -Invoke Join-Path -ModuleName GoogleTagManager -Times 1 -Exactly -ParameterFilter {
            $Path -eq [Environment]::GetFolderPath('ApplicationData') -and $ChildPath -eq 'GoogleTagManager/oauth'
        }
    }

    It 'shows the URL, handles browser choice <Choice>, waits for auth, and pipes all account pages' -TestCases @(
        @{ Choice = 'y'; BrowserLaunches = 1 }
        @{ Choice = 'n'; BrowserLaunches = 0 }
    ) {
        param($Choice, $BrowserLaunches)
        $fixture = [GtmHttpFixture]::new()
        $fixture.AddResponse('{"access_token":"interactive-access-token","refresh_token":"interactive-refresh-token","expires_in":3600,"token_type":"Bearer"}')
        $fixture.AddResponse('{"account":[{"accountId":"11"}],"nextPageToken":"next"}')
        $fixture.AddResponse('{"account":[{"accountId":"22"}]}')
        $configurationDirectory = Join-Path $TestDrive ([guid]::NewGuid().ToString('N'))
        New-Item -ItemType Directory -Path $configurationDirectory | Out-Null
        Set-Content (Join-Path $configurationDirectory 'client_secret.json') '{"installed":{"client_id":"interactive-test-client","client_secret":"interactive-test-secret"}}'
        Mock Join-Path -ModuleName GoogleTagManager -ParameterFilter {
            $ChildPath -in 'GoogleTagManager/oauth', 'GoogleTagManager/client_secret.json'
        } -MockWith { [IO.Path]::Combine($configurationDirectory, ([IO.Path]::GetFileName($ChildPath))) }

        $flowInitializer = [Google.Apis.Auth.OAuth2.Flows.GoogleAuthorizationCodeFlow+Initializer]::new()
        $flowInitializer.HttpClientFactory = $fixture
        $serviceInitializer = [Google.Apis.Services.BaseClientService+Initializer]::new()
        $serviceInitializer.HttpClientFactory = $fixture
        Mock New-Object -ModuleName GoogleTagManager -ParameterFilter {
            $TypeName -eq 'Google.Apis.Auth.OAuth2.Flows.GoogleAuthorizationCodeFlow+Initializer'
        } -MockWith { $flowInitializer }
        Mock New-Object -ModuleName GoogleTagManager -ParameterFilter {
            $TypeName -eq 'Google.Apis.Services.BaseClientService+Initializer'
        } -MockWith { $serviceInitializer }

        $loginUrls = [Collections.Generic.List[string]]::new()
        $callbackTasks = [Collections.Generic.List[Threading.Tasks.Task[Net.Http.HttpResponseMessage]]]::new()
        $callbackClient = [Net.Http.HttpClient]::new()
        Mock Write-Host -ModuleName GoogleTagManager -MockWith {}
        Mock Write-Host -ModuleName GoogleTagManager -ParameterFilter {
            $Object -match '^https://accounts.google.com/'
        } -MockWith { $loginUrls.Add([string] $Object) }
        Mock Start-Process -ModuleName GoogleTagManager -MockWith {}
        Mock Read-Host -ModuleName GoogleTagManager -MockWith {
            $loginUrls.Count | Should -Be 1
            $fixture.Requests.Count | Should -Be 0
            $query = [System.Web.HttpUtility]::ParseQueryString(([uri] $loginUrls[0]).Query)
            $query['code_challenge_method'] | Should -BeExactly 'S256'
            $query['scope'] | Should -BeExactly 'https://www.googleapis.com/auth/tagmanager.readonly'
            $callbackTasks.Add($callbackClient.GetAsync(
                ('{0}?code=test-code&state={1}' -f $query['redirect_uri'], [uri]::EscapeDataString($query['state']))
            ))
            $Choice
        }

        Connect-GoogleTagManager | Get-GoogleTagManagerAccount |
            Select-Object -ExpandProperty AccountId | Should -Be @('11', '22')
        $callbackTasks[0].GetAwaiter().GetResult().StatusCode | Should -Be ([Net.HttpStatusCode]::OK)
        $fixture.Requests.Count | Should -Be 3
        $fixture.Requests[2] | Should -BeExactly 'https://tagmanager.googleapis.com/tagmanager/v2/accounts?pageToken=next'
        Should -Invoke Read-Host -ModuleName GoogleTagManager -Times 1 -Exactly
        Should -Invoke Start-Process -ModuleName GoogleTagManager -Times $BrowserLaunches -Exactly
        Should -Invoke Write-Host -ModuleName GoogleTagManager -Times 1 -Exactly -ParameterFilter {
            $Object -eq 'Waiting for Google authentication. Complete sign-in in your browser.'
        }

        $fixture.AddResponse('{"account":[{"accountId":"33"}]}')
        Connect-GoogleTagManager | Get-GoogleTagManagerAccount |
            Select-Object -ExpandProperty AccountId | Should -BeExactly '33'
        Should -Invoke Read-Host -ModuleName GoogleTagManager -Times 1 -Exactly
        $fixture.Requests.Count | Should -Be 4
        $callbackClient.Dispose()
    }
}

Describe 'Get-GoogleTagManagerAccount' {
    BeforeEach {
        $fixture = [GtmHttpFixture]::new()
        $service = $fixture.CreateService()
    }

    AfterEach {
        $service.Dispose()
    }

    It 'accepts pipeline input and returns all pages as SDK account objects' {
        $fixture.AddResponse('{"account":[{"accountId":"1"},{"accountId":"2"}],"nextPageToken":"second"}')
        $fixture.AddResponse('{"nextPageToken":"third"}')
        $fixture.AddResponse('{"account":[{"accountId":"3"}]}')
        $accounts = @($service | Get-GoogleTagManagerAccount)
        $accounts.Count | Should -Be 3
        $accounts.AccountId | Should -Be @('1', '2', '3')
        $accounts | Should -BeOfType ([Google.Apis.TagManager.v2.Data.Account])
        $fixture.Requests | Should -Be @(
            'https://tagmanager.googleapis.com/tagmanager/v2/accounts'
            'https://tagmanager.googleapis.com/tagmanager/v2/accounts?pageToken=second'
            'https://tagmanager.googleapis.com/tagmanager/v2/accounts?pageToken=third'
        )
    }

    It 'returns no objects for an empty account list' {
        $fixture.AddResponse('{}')
        @($service | Get-GoogleTagManagerAccount).Count | Should -Be 0
        $fixture.Requests.Count | Should -Be 1
    }

    It 'returns the accounts when the final page is empty' {
        $fixture.AddResponse('{"account":[{"accountId":"1"}],"nextPageToken":"last"}')
        $fixture.AddResponse('{}')
        @($service | Get-GoogleTagManagerAccount).AccountId | Should -Be @('1')
        $fixture.Requests.Count | Should -Be 2
    }

    It 'stops on a later page failure instead of repeating the previous page' {
        $ErrorActionPreference = 'Continue'
        $fixture.AddResponse('{"account":[{"accountId":"1"}],"nextPageToken":"second"}')
        $fixture.AddResponse('{"error":{"code":403,"message":"test denied","errors":[{"reason":"forbidden","message":"test denied"}]}}', [Net.HttpStatusCode]::Forbidden)
        $seen = [Collections.Generic.List[string]]::new()
        {
            $service | Get-GoogleTagManagerAccount | ForEach-Object { $seen.Add($_.AccountId) }
        } | Should -Throw '*test denied*'
        $seen | Should -Be @('1')
        $fixture.Requests.Count | Should -Be 2
    }
}
