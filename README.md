# Google Tag Manager for PowerShell

Inspect Google Tag Manager accounts, containers, workspaces, and tags with read-only access.

## Install from GitHub

Run this in PowerShell 7.4 or later to install the latest [GitHub release](https://github.com/electblake/pwsh-gtm/releases/latest) for your account.

```powershell
& ([scriptblock]::Create((Invoke-RestMethod https://raw.githubusercontent.com/electblake/pwsh-gtm/main/install.ps1)))
```

The [installer](install.ps1) downloads the compiled package and uses `Install-PSResource` to place it in your user module directory. It then unregisters the temporary repository and deletes the download. Run the same command to install a newer release.

On Linux, session commands require an existing user configuration directory (normally `~/.config`).

## Claude Code marketplace

The `pwsh-gtm` marketplace in [.claude-plugin/marketplace.json](.claude-plugin/marketplace.json) exposes the `google-tag-manager` plugin. Its [manifest](.claude-plugin/plugin.json) maps `google-tag-manager` and `gtm-module` directly from `.agents/skills`, excluding `release-this`.

In Claude Code's plugin manager, add this repository as a marketplace and install `google-tag-manager` from `pwsh-gtm`. Live service requests require the PowerShell module to be installed and configured.

See Claude Code's [marketplace guide](https://code.claude.com/docs/en/plugins/create-marketplace).

## Built-in help from a source checkout

```powershell
Import-Module ./GoogleTagManager
Get-Help about_GoogleTagManager
```

```text
TOPIC
    about_GoogleTagManager

SHORT DESCRIPTION
    Browse Google Tag Manager accounts, containers, and workspaces in PowerShell.

LONG DESCRIPTION
    For first-time setup, sign in to the Google Cloud CLI and run New-GtmProject.
    Choose an existing project or create one, then follow the prompts.

    Run Get-GtmAccount to sign in through your browser and list your accounts.
    Subsequent commands reuse your sign-in.

    Use Get-GtmContainer and Get-GtmWorkspace to find the IDs for Get-GtmTag.
    Omit -TagId to list every tag in the workspace, or supply it to get one tag.

SEE ALSO
    Get-Command -Module GoogleTagManager
    Get-Help New-GtmProject -Full
    Get-Help Get-GtmTag -Examples
```
