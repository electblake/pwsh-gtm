# PowerShell Google Tag Manager module

A minimal PowerShell module using the official [Google Tag Manager .NET SDK](https://developers.google.com/tag-platform/tag-manager/api/v2/libraries).
It exports two functions:

- `Connect-GoogleTagManager` signs in through the browser and returns the SDK's `Google.Apis.TagManager.v2.TagManagerService`.
- `Get-GoogleTagManagerAccount` accepts the SDK service through the pipeline and returns account objects from every page accessible to the signed-in user.

## Build and import from source

Requires PowerShell 7.4 or later and the .NET 8 SDK or later.
Run from the repository root:

```powershell
./scripts/build.ps1
Import-Module ./GoogleTagManager
```

The build uses the selected .NET SDK to download [Google.Apis.TagManager.v2 1.78.0.4255](https://www.nuget.org/packages/Google.Apis.TagManager.v2/1.78.0.4255) and its transitive dependencies from NuGet into `GoogleTagManager/lib`.
It preserves runtime-specific dependency assets and updates the manifest's `RequiredAssemblies` list from the resulting DLLs. Close PowerShell sessions that have imported the module before rebuilding with changed dependencies on Windows.
The dependency graph is recorded in `sdk/packages.lock.json`. Generated assemblies are ignored by Git; rebuild after cloning.
For distribution, include the entire `GoogleTagManager` directory after building.

## Use

Enable the Tag Manager API in your Google Cloud project, configure the OAuth consent screen, and create an OAuth client with application type **Desktop app**.
This client registration and its downloaded JSON are required before the first login; opening the browser cannot create the OAuth client registration.
Save the downloaded client JSON as `client_secret.json` in Downloads, then copy it to your user configuration directory:

```powershell
Get-Item -LiteralPath ~/Downloads/client_secret.json |
    Copy-Item -Destination (
        Join-Path ([Environment]::GetFolderPath('ApplicationData')) 'GoogleTagManager' |
            ForEach-Object { [IO.Directory]::CreateDirectory($_).FullName } |
            Join-Path -ChildPath 'client_secret.json'
    )
```

If the OAuth app is in testing, add your Google account as a test user.
See Google's [desktop OAuth setup](https://developers.google.com/identity/protocols/oauth2/native-app) and [Tag Manager authorization guide](https://developers.google.com/tag-platform/tag-manager/api/v2/authorization).

When no session exists, login displays the Google authorization URL and asks whether to open it automatically. Choose `y` to launch your system browser or `n` to open the displayed URL yourself. The command waits for sign-in and consent through a local loopback callback, using OAuth 2.0 with PKCE. A cached session skips the prompt.
The requested scope is `https://www.googleapis.com/auth/tagmanager.readonly`; the signed-in user must have access to the intended GTM account.

```powershell
Import-Module ./GoogleTagManager
Connect-GoogleTagManager | Get-GoogleTagManagerAccount
```

Account listing follows pagination automatically. For direct SDK list calls, use each response's `NextPageToken` with the next request's `PageToken` when present.
Client configuration and OAuth tokens use `[Environment]::GetFolderPath('ApplicationData')`, independently of the module's installation location and the current working directory:

| Platform | User directory |
| --- | --- |
| Windows | Roaming AppData, usually `$env:APPDATA/GoogleTagManager` |
| Linux | `$XDG_CONFIG_HOME/GoogleTagManager`, normally `~/.config/GoogleTagManager` |
| macOS | `~/Library/Application Support/GoogleTagManager` |

These paths follow the platform's [.NET application data location](https://learn.microsoft.com/en-us/dotnet/api/system.environment.specialfolder) ([macOS behavior](https://learn.microsoft.com/en-us/dotnet/core/compatibility/core-libraries/8.0/getfolderpath-unix)).
`Connect-GoogleTagManager` takes no configuration parameters; it reads the application registration from this user directory.
The SDK caches OAuth tokens as unencrypted JSON in the `oauth` subdirectory, keyed by OAuth client ID.
Later calls reuse that authorization and refresh expired access tokens. Delete that client's cached token to sign in again or switch Google accounts.
SDK automatic exponential backoff is disabled. Failures surface directly to the caller.

## Tests

With Pester 5.7 or later installed, run from the repository root:

```powershell
Import-Module Pester -MinimumVersion 5.7
Invoke-Pester -Path ./tests -Output Detailed -CI
```

The tests exercise login failure termination, default user configuration, cached OAuth credentials, both browser choices, a real loopback OAuth callback, pipeline input, and pagination through the real SDK with local HTTP responses. They do not perform live Google sign-in or API calls.
