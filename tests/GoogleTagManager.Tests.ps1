BeforeAll {
    $ErrorActionPreference = 'Stop'
    $PSNativeCommandUseErrorActionPreference = $true
    Import-Module (Join-Path $PSScriptRoot '../GoogleTagManager') -Force
    dotnet build (Join-Path $PSScriptRoot 'fixtures/GoogleTagManager.HttpFixture.csproj') --configuration Release
    Add-Type -Path (Join-Path $PSScriptRoot 'fixtures/bin/Release/net8.0/GoogleTagManager.HttpFixture.dll')
}

Describe 'New-GtmProject' {
    It 'sets up <Selection> and deletes only a project created by the module' -ForEach @(
        @{Selection='NEW'; Owned=$true}
        @{Selection='gtm-example-123'; Owned=$false}
    ) {
        $calls = [Collections.Generic.List[string]]::new()
        Mock gcloud -ModuleName GoogleTagManager {
            $calls.Add($args -join ' ')
            if ($args[1] -in 'list','create','describe') { '{"projectId":"gtm-example-123","projectNumber":"12345"}' }
            if ($args[0] -eq 'config') { 'user@example.com' }
        }
        Mock Start-Process -ModuleName GoogleTagManager {}
        Mock Read-Host -ModuleName GoogleTagManager { "$TestDrive/download.json" }
        Mock Read-Host -ModuleName GoogleTagManager -ParameterFilter { $Prompt -like 'Paste a project ID*' } { $Selection }
        Mock Write-Host -ModuleName GoogleTagManager {}
        Mock Out-Host -ModuleName GoogleTagManager {}
        Mock Join-Path -ModuleName GoogleTagManager -ParameterFilter { $ChildPath -eq 'GoogleTagManager' } {
            "$TestDrive/config"
        }
        Set-Content "$TestDrive/download.json" '{"installed":{"client_id":"example","project_id":"gtm-example-123"}}'
        New-GtmProject -WhatIf
        $calls.Count | Should -Be 0
        New-GtmProject
        $calls | Should -Be @(
            'projects list --filter=lifecycleState:ACTIVE --format=json'
            if ($Owned) { 'projects create --name=PowerShell GTM --format=json' }
            'services enable tagmanager.googleapis.com --project=gtm-example-123 --format=none'
            'config get-value account'
        )
        Should -Invoke Start-Process -ModuleName GoogleTagManager -Times 1 -Exactly -ParameterFilter {
            $FilePath -eq 'https://console.cloud.google.com/auth/clients?project=gtm-example-123'
        }
        Mock Join-Path -ModuleName GoogleTagManager -ParameterFilter { $ChildPath -eq 'GoogleTagManager/config.ini' } { "$TestDrive/config/config.ini" }
        Get-Content "$TestDrive/config/config.ini" | Should -BeExactly "ClientSecretPath=$((Get-Item "$TestDrive/download.json").FullName)"
        "$TestDrive/config/client_secret.json" | Should -Not -Exist
        Mock Read-Host -ModuleName GoogleTagManager -ParameterFilter { $Prompt -like 'Paste a project ID*' } { '' }
        New-GtmProject
        $calls[-1] | Should -Be 'projects list --filter=lifecycleState:ACTIVE --format=json'
        Should -Invoke Start-Process -ModuleName GoogleTagManager -Times 1 -Exactly
        Set-Content "$TestDrive/config/other.txt" 'keep'
        Remove-GtmProject -WhatIf
        "$TestDrive/config/project.json" | Should -Exist
        Remove-GtmProject -Confirm:$false
        ($calls -contains 'projects delete 12345 --quiet --format=none') | Should -Be $Owned
        "$TestDrive/download.json" | Should -Exist
        "$TestDrive/config/config.ini" | Should -Not -Exist
        "$TestDrive/config/client_secret.json" | Should -Not -Exist
        "$TestDrive/config/other.txt" | Should -Exist
    }
}

Describe 'Connect-GoogleTagManager' {
    BeforeEach {
        Mock Join-Path -ModuleName GoogleTagManager -ParameterFilter {
            $ChildPath -in 'GoogleTagManager/oauth', 'GoogleTagManager/config.ini'
        } -MockWith { [IO.Path]::Combine($TestDrive, $ChildPath) }
        New-Item -ItemType Directory -Path "$TestDrive/GoogleTagManager" -Force | Out-Null
        "ClientSecretPath=$TestDrive/GoogleTagManager/client_secret.json" | Set-Content "$TestDrive/GoogleTagManager/config.ini"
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
        } | Should -Throw '*Cannot find path*'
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
        Set-Content (Join-Path $TestDrive 'GoogleTagManager/client_secret.json') '{"installed":{"project_id":"example-project","client_id":"gtm-test-client","client_secret":"gtm-test-secret"}}'
        $token = [Google.Apis.Auth.OAuth2.Responses.TokenResponse]::new()
        $token.AccessToken = 'test-access-token'
        $token.RefreshToken = 'test-refresh-token'
        $token.ExpiresInSeconds = 3600
        $token.IssuedUtc = [DateTime]::UtcNow
        $store = [Google.Apis.Util.Store.FileDataStore]::new($tokenDirectory, $true)
        InModuleScope GoogleTagManager { $script:connectedService = $null }
        (Get-GoogleTagManager | Measure-Object).Count | Should -Be 0
        $null = $store.StoreAsync[Google.Apis.Auth.OAuth2.Responses.TokenResponse]('gtm-test-client', $token).GetAwaiter().GetResult()

        $saved = @(Get-GoogleTagManager)
        $saved.Count | Should -Be 1
        $saved[0].ClientId | Should -Be 'gtm-test-client'
        InModuleScope GoogleTagManager { $script:connectedService | Should -BeNullOrEmpty }
        @(Connect-GoogleTagManager -WarningVariable notice).Count | Should -Be 0
        "$notice" | Should -Match 'Connect-GoogleTagManager -Force'
        $connections = @(InModuleScope GoogleTagManager { New-GtmService })
        $connections.Count | Should -Be 1
        $connections[0] | Should -BeOfType ([Google.Apis.TagManager.v2.TagManagerService])
        $connections[0].HttpClientInitializer.Token.AccessToken | Should -BeExactly 'test-access-token'
        [IO.Path]::GetFullPath($saved[0].ConfigPath) | Should -Be (Join-Path $TestDrive 'GoogleTagManager/config.ini')
        (Get-GoogleTagManager | Measure-Object).Count | Should -Be 1
        $context = Get-GoogleTagManager
        $context.ProjectId | Should -Be 'example-project'
        $context.ClientId | Should -Be 'gtm-test-client'
        $context.TokenExpiresAt | Should -Be $connections[0].HttpClientInitializer.Token.IssuedUtc.AddSeconds(3600)
        Get-GoogleTagManager -Verbose 4>&1 | Where-Object { $_ -is [Management.Automation.VerboseRecord] } |
            Select-Object -ExpandProperty Message | Should -Match 'https://tagmanager\.google\.com/'
        $context.Scopes | Should -Contain 'https://www.googleapis.com/auth/tagmanager.readonly'
        $context.PSObject.Properties.Name | Should -Be @('ProjectId','ClientId','AuthType','Scopes','TokenExpiresAt','ConfigPath')
        @(Connect-GoogleTagManager).Count | Should -Be 0
        Disconnect-GoogleTagManager
        (Get-GoogleTagManager | Measure-Object).Count | Should -Be 0
        Disconnect-GoogleTagManager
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
            $ChildPath -in 'GoogleTagManager/oauth', 'GoogleTagManager/config.ini'
        } -MockWith { [IO.Path]::Combine($configurationDirectory, ([IO.Path]::GetFileName($ChildPath))) }
        "ClientSecretPath=$configurationDirectory/client_secret.json" | Set-Content "$configurationDirectory/config.ini"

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

        InModuleScope GoogleTagManager { $script:connectedService = $null }
        if ($Choice -eq 'y') {
            $store = [Google.Apis.Util.Store.FileDataStore]::new((Join-Path $configurationDirectory 'oauth'), $true)
            $oldToken = [Google.Apis.Auth.OAuth2.Responses.TokenResponse]::new()
            $oldToken.AccessToken = 'old'
            $oldToken.RefreshToken = 'old-refresh'
            $oldToken.IssuedUtc = [DateTime]::UtcNow
            $oldToken.ExpiresInSeconds = 3600
            $null = $store.StoreAsync[Google.Apis.Auth.OAuth2.Responses.TokenResponse]('interactive-test-client', $oldToken).GetAwaiter().GetResult()
            Connect-GoogleTagManager -Force | Out-Null
        }
        Get-GtmAccount |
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
        InModuleScope GoogleTagManager { $script:connectedService = $null }
        Get-GtmAccount |
            Select-Object -ExpandProperty AccountId | Should -BeExactly '33'
        Should -Invoke Read-Host -ModuleName GoogleTagManager -Times 1 -Exactly
        $fixture.Requests.Count | Should -Be 4
        $fixture.AddResponse('{"account":[{"accountId":"123","name":"Example","path":"accounts/123"}]}')
        Get-GtmAccount | Select-Object -ExpandProperty AccountId | Should -BeExactly '123'
        $fixture.AddResponse('{"container":[{"containerId":"51"}],"nextPageToken":"more"}')
        $fixture.AddResponse('{"container":[{"containerId":"52"}]}')
        Get-GtmContainer -AccountId 123456 |
            Select-Object -ExpandProperty ContainerId | Should -Be @('51', '52')
        $fixture.AddResponse('{"container":[{"containerId":"53"}]}')
        Get-GtmContainer -AccountId 789 | Select-Object -ExpandProperty ContainerId | Should -Be '53'
        $fixture.Requests[5..7] | Should -Be @(
            'https://tagmanager.googleapis.com/tagmanager/v2/accounts/123456/containers'
            'https://tagmanager.googleapis.com/tagmanager/v2/accounts/123456/containers?pageToken=more'
            'https://tagmanager.googleapis.com/tagmanager/v2/accounts/789/containers'
        )
        $fixture.AddResponse('{"workspace":[{"workspaceId":"3"}]}')
        Get-GtmWorkspace -AccountId 1 -ContainerId 2 | Select-Object -ExpandProperty WorkspaceId | Should -Be '3'
        $fixture.AddResponse('{"tag":[{"name":"Example"}]}')
        Get-GtmTag -AccountId 1 -ContainerId 2 -WorkspaceId 3 |
            Select-Object -ExpandProperty Name | Should -Be 'Example'
        $callbackClient.Dispose()
    }
}

Describe 'Resource lookup' {
    It 'gets one <Resource> by ID in one request' -ForEach @(
        @{ Resource = 'Account'; Path = 'accounts/42'; Ids = @{ AccountId = 42 } }
        @{ Resource = 'Container'; Path = 'accounts/1/containers/42'; Ids = @{ AccountId = 1; ContainerId = 42 } }
        @{ Resource = 'Workspace'; Path = 'accounts/1/containers/2/workspaces/42'; Ids = @{ AccountId = 1; ContainerId = 2; WorkspaceId = 42 } }
        @{ Resource = 'Tag'; Path = 'accounts/1/containers/2/workspaces/3/tags/42'; Ids = @{ AccountId = 1; ContainerId = 2; WorkspaceId = 3; TagId = 42 } }
        @{ Resource = 'Trigger'; Path = 'accounts/1/containers/2/workspaces/3/triggers/42'; Ids = @{ AccountId = 1; ContainerId = 2; WorkspaceId = 3; TriggerId = 42 } }
        @{ Resource = 'Variable'; Path = 'accounts/1/containers/2/workspaces/3/variables/42'; Ids = @{ AccountId = 1; ContainerId = 2; WorkspaceId = 3; VariableId = 42 } }
        @{ Resource = 'Folder'; Path = 'accounts/1/containers/2/workspaces/3/folders/42'; Ids = @{ AccountId = 1; ContainerId = 2; WorkspaceId = 3; FolderId = 42 } }
        @{ Resource = 'Client'; Path = 'accounts/1/containers/2/workspaces/3/clients/42'; Ids = @{ AccountId = 1; ContainerId = 2; WorkspaceId = 3; ClientId = 42 } }
        @{ Resource = 'Transformation'; Path = 'accounts/1/containers/2/workspaces/3/transformations/42'; Ids = @{ AccountId = 1; ContainerId = 2; WorkspaceId = 3; TransformationId = 42 } }
        @{ Resource = 'Zone'; Path = 'accounts/1/containers/2/workspaces/3/zones/42'; Ids = @{ AccountId = 1; ContainerId = 2; WorkspaceId = 3; ZoneId = 42 } }
        @{ Resource = 'Template'; Path = 'accounts/1/containers/2/workspaces/3/templates/42'; Ids = @{ AccountId = 1; ContainerId = 2; WorkspaceId = 3; TemplateId = 42 } }
        @{ Resource = 'GtagConfig'; Path = 'accounts/1/containers/2/workspaces/3/gtag_config/42'; Ids = @{ AccountId = 1; ContainerId = 2; WorkspaceId = 3; GtagConfigId = 42 } }
    ) {
        $fixture = [GtmHttpFixture]::new()
        $fixture.AddResponse((@{ path = $Path } | ConvertTo-Json))
        $fixture.CreateService() | & "Get-Gtm$Resource" @Ids |
            Select-Object -ExpandProperty Path | Should -BeExactly $Path
        $fixture.Requests | Should -Be @("https://tagmanager.googleapis.com/tagmanager/v2/$Path")
    }

    It 'filters built-in variables by type across pages' {
        $fixture = [GtmHttpFixture]::new()
        $fixture.AddResponse('{"builtInVariable":[{"type":"pageUrl"}],"nextPageToken":"next"}')
        $fixture.AddResponse('{"builtInVariable":[{"type":"pagePath"}]}')
        $fixture.CreateService() | Get-GtmBuiltInVariable -AccountId 1 -ContainerId 2 -WorkspaceId 3 -Type pagePath |
            Select-Object -ExpandProperty Type | Should -BeExactly 'pagePath'
    }
}

Describe 'Workspace resource listing' {
    It 'lists all pages of <Resource> with the requested parent' -ForEach @(
        @{ Resource = 'Workspace'; Field = 'workspace'; Endpoint = 'workspaces' }
        @{ Resource = 'Tag'; Field = 'tag'; Endpoint = 'tags' }
        @{ Resource = 'Trigger'; Field = 'trigger'; Endpoint = 'triggers' }
        @{ Resource = 'Variable'; Field = 'variable'; Endpoint = 'variables' }
        @{ Resource = 'BuiltInVariable'; Field = 'builtInVariable'; Endpoint = 'built_in_variables' }
        @{ Resource = 'Client'; Field = 'client'; Endpoint = 'clients' }
        @{ Resource = 'Folder'; Field = 'folder'; Endpoint = 'folders' }
        @{ Resource = 'GtagConfig'; Field = 'gtagConfig'; Endpoint = 'gtag_config' }
        @{ Resource = 'Template'; Field = 'template'; Endpoint = 'templates' }
        @{ Resource = 'Transformation'; Field = 'transformation'; Endpoint = 'transformations' }
        @{ Resource = 'Zone'; Field = 'zone'; Endpoint = 'zones' }
    ) {
        $fixture = [GtmHttpFixture]::new()
        $fixture.AddResponse('{"nextPageToken":"next"}')
        $parent = 'accounts/1/containers/2'
        $ids = @{ AccountId = '1'; ContainerId = '2' }
        if ($Resource -ne 'Workspace') {
            $ids.WorkspaceId = '3'
            $parent += '/workspaces/3'
        }
        $path = "$parent/$Endpoint/42"
        $fixture.AddResponse((@{ $Field = @(@{ path = $path }) } | ConvertTo-Json -Depth 4))
        $fixture.CreateService() | & "Get-Gtm$Resource" @ids |
            Select-Object -ExpandProperty Path | Should -BeExactly $path
        $url = "https://tagmanager.googleapis.com/tagmanager/v2/$parent/$Endpoint"
        $fixture.Requests | Should -Be @($url, "${url}?pageToken=next")
    }
}

Describe 'Get-GtmAccount' {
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
        $accounts = @($service | Get-GtmAccount)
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
        @($service | Get-GtmAccount).Count | Should -Be 0
        $fixture.Requests.Count | Should -Be 1
    }

    It 'returns the accounts when the final page is empty' {
        $fixture.AddResponse('{"account":[{"accountId":"1"}],"nextPageToken":"last"}')
        $fixture.AddResponse('{}')
        @($service | Get-GtmAccount).AccountId | Should -Be @('1')
        $fixture.Requests.Count | Should -Be 2
    }

    It 'stops on a later page failure instead of repeating the previous page' {
        $ErrorActionPreference = 'Continue'
        $fixture.AddResponse('{"account":[{"accountId":"1"}],"nextPageToken":"second"}')
        $fixture.AddResponse('{"error":{"code":403,"message":"test denied","errors":[{"reason":"forbidden","message":"test denied"}]}}', [Net.HttpStatusCode]::Forbidden)
        $seen = [Collections.Generic.List[string]]::new()
        {
            $service | Get-GtmAccount | ForEach-Object { $seen.Add($_.AccountId) }
        } | Should -Throw '*test denied*'
        $seen | Should -Be @('1')
        $fixture.Requests.Count | Should -Be 2
    }
}
