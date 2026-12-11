# PowerShell Google Tag Manager module

A minimal PowerShell module using the official [Google Tag Manager .NET SDK](https://developers.google.com/tag-platform/tag-manager/api/v2/libraries).
Authentication commands use `GoogleTagManager` in the noun. All other commands use `Gtm`.

- `Connect-GoogleTagManager` starts browser sign-in and returns the SDK client. If a session already exists, it warns and returns no client. Use `Connect-GoogleTagManager -Force` to clear the local session before signing in again.
- `Disconnect-GoogleTagManager` clears the current connection and its cached token. It keeps the project, client JSON and INI file.
- `Get-GoogleTagManager | Measure-Object` counts one session when the module has a connection or the configured client has a saved OAuth token, including after a module reload. Otherwise it counts zero. Inspection reports the project, client ID, authentication type, requested scopes, UTC token expiry and INI path without refreshing the token or checking access with Google.
- `Get-GoogleTagManager -Verbose` also prints the Google Tag Manager account list URL on the verbose stream.
- `Get-GtmAccount` uses the most recent connection in the module session or a piped SDK client. It returns account objects with properties such as `AccountId`, `Name`, and `Path`.
- `Get-GtmContainer` requires `-AccountId`. `Get-GtmWorkspace` also requires `-ContainerId`.
- Workspace commands require `-AccountId`, `-ContainerId`, and `-WorkspaceId`. Use the numeric container ID, not the public `GTM-...` code.

- Each `Get-Gtm*` command lists all pages by default. Supply the resource’s own ID to fetch one item directly, for example `Get-GtmTag -AccountId 1 -ContainerId 2 -WorkspaceId 3 -TagId 42`. Built-in variables have no ID. Use `Get-GtmBuiltInVariable` with `-Type pagePath` to filter by type.

| Workspace elements | Commands |
| --- | --- |
| Tags, triggers, and variables | `Get-GtmTag`, `Get-GtmTrigger`, `Get-GtmVariable`, `Get-GtmBuiltInVariable` |
| Folders, templates, and zones | `Get-GtmFolder`, `Get-GtmTemplate`, `Get-GtmZone` |
| Clients, transformations, and Google tag configurations | `Get-GtmClient`, `Get-GtmTransformation`, `Get-GtmGtagConfig` |

## Google Tag Manager lexicon

```text
Account
└── Container
    └── Workspace
        ├── Tags
        ├── Triggers
        └── Variables
```

| Term | Description |
| --- | --- |
| Account | The top-level Tag Manager resource. It contains one or more containers and is where user permissions are managed. |
| Container | Holds a tagging configuration and its workspaces. |
| Workspace | A draft area for editing a container's configuration before creating a version. |
| Tags | Code that runs when triggered, often to send measurement data to a service such as Google Analytics. |
| Triggers | Rules that listen for events and specify when tags fire. |
| Variables | Named values used by tags and trigger conditions, such as the current page URL. |

Sources: [Google Tag Manager API overview](https://developers.google.com/tag-platform/tag-manager/api/v2#conceptual_overview) and [Components of Google Tag Manager](https://support.google.com/tagmanager/answer/6103657?hl=en).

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

Each build refreshes `google-tag-manager` and `gtm-module` in `GoogleTagManager/skills` from the project's `.agents/skills` directory.
After importing the module, run `Install-GtmSkills` to copy both skills into `./.agents/skills` when the current directory contains an `.agents` folder. Otherwise, the command installs them in `$HOME/.agents/skills`.
Pass `-Path` to specify the exact destination skills directory instead.

## Use

Run `New-GtmProject` once with the Google Cloud CLI signed in. Preview setup with `New-GtmProject -WhatIf`.

1. Paste an existing project ID from the list, press Enter to resume the recorded project, or type `NEW` to create one. Only `NEW` starts project creation.
2. Setup enables the Tag Manager API and opens Google Auth Platform. For a new app, choose **Get started**. Enter **PowerShell GTM** as the app name. Select the support email and enter the contact email printed by the command. Choose **Internal** for your organization only or **External** for other Google accounts. Review the policy and finish setup.
3. Under **Data Access**, add `https://www.googleapis.com/auth/tagmanager.readonly` and save. For an external app in testing, add the sign-in email under **Audience → Test users**.
4. Under **Clients → Create client**, select **Desktop app** and enter **PowerShell GTM Desktop**. Choose **Create**, then **Download JSON**. Paste the downloaded file path at the PowerShell prompt. Setup saves the absolute path as `ClientSecretPath` in your per-user `GoogleTagManager/config.ini`. Keep the original JSON in place. If you move it, update that entry.

Run `Remove-GtmProject -WhatIf` to preview removal. For a module-created project, confirming `Remove-GtmProject` schedules the **entire Google Cloud project** for deletion, including resources added later. For a pre-existing project, removal only cleans up the local setup record, INI and matching cached token. The original JSON is preserved. The cloud project and its API settings remain in place.

See Google's [desktop OAuth setup](https://developers.google.com/identity/protocols/oauth2/native-app) and [Tag Manager authorization guide](https://developers.google.com/tag-platform/tag-manager/api/v2/authorization).

When no session exists, login displays the Google authorization URL and asks whether to open it automatically. Choose `y` to launch your system browser or `n` to open the displayed URL yourself. The command waits for sign-in and consent through a local loopback callback, using OAuth 2.0 with PKCE. A cached session skips the prompt.
The requested scope is `https://www.googleapis.com/auth/tagmanager.readonly`; the signed-in user must have access to the intended GTM account.

```powershell
Import-Module ./GoogleTagManager
Get-GtmAccount
Get-GtmAccount | Select-Object -ExpandProperty AccountId
Get-GtmContainer -AccountId 123456
Get-GtmWorkspace -AccountId 1 -ContainerId 2
Get-GtmTag -AccountId 1 -ContainerId 2 -WorkspaceId 3
```

Account listing follows pagination automatically. For direct SDK list calls, use each response's `NextPageToken` with the next request's `PageToken` when present.
Client configuration and OAuth tokens use `[Environment]::GetFolderPath('ApplicationData')`, independently of the module's installation location and the current working directory:

| Platform | User directory |
| --- | --- |
| Windows | Roaming AppData, usually `$env:APPDATA/GoogleTagManager` |
| Linux | `$XDG_CONFIG_HOME/GoogleTagManager`, normally `~/.config/GoogleTagManager` |
| macOS | `~/Library/Application Support/GoogleTagManager` |

These paths follow the platform's [.NET application data location](https://learn.microsoft.com/en-us/dotnet/api/system.environment.specialfolder) ([macOS behavior](https://learn.microsoft.com/en-us/dotnet/core/compatibility/core-libraries/8.0/getfolderpath-unix)).
`Connect-GoogleTagManager` takes no configuration parameters; it reads the JSON at the path in `config.ini`. Every resource command connects automatically on first use and reuses cached authorization across PowerShell sessions.
The SDK caches OAuth tokens as unencrypted JSON in the `oauth` subdirectory, keyed by OAuth client ID.
Resource commands reuse saved authorization and refresh expired access tokens. To switch Google accounts, run `Connect-GoogleTagManager -Force`.
SDK automatic exponential backoff is disabled. Failures surface directly to the caller.

## Tests

With Pester 5.7 or later installed, run from the repository root:

```powershell
Import-Module Pester -MinimumVersion 5.7
Invoke-Pester -Path ./tests -Output Detailed -CI
```

The tests exercise login failure termination, default user configuration, cached OAuth credentials, both browser choices, a real loopback OAuth callback, pipeline input, and pagination through the real SDK with local HTTP responses. They do not perform live Google sign-in or API calls.
