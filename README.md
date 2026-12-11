# Google Tag Manager for PowerShell

Inspect Google Tag Manager accounts, containers, workspaces, and tags with read-only access.

## Install from GitHub

[Download GoogleTagManager.0.1.0.nupkg](https://github.com/electblake/pwsh-gtm/releases/download/v0.1.0/GoogleTagManager.0.1.0.nupkg) into a dedicated folder. Open PowerShell 7.4 or later in that folder and run these two commands:

```powershell
Register-PSResourceRepository -Name GtmRelease -Uri (Get-Location).Path
Install-PSResource -Name GoogleTagManager -Version 0.1.0 -Repository GtmRelease -Scope CurrentUser -TrustRepository
```

PowerShell registers this folder as `GtmRelease` and installs the compiled module for your account. For updates, download the new package into the same folder and run only the install command with the new version.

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
