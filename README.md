# Google Tag Manager for PowerShell

Inspect Google Tag Manager accounts, containers, workspaces, and tags with read-only access.

## Install from PowerShell Gallery

Install [GoogleTagManager](https://www.powershellgallery.com/packages/GoogleTagManager) for your account in PowerShell 7.4 or later.

```powershell
Install-PSResource -Name GoogleTagManager -Repository PSGallery -Scope CurrentUser -TrustRepository
```

List the available commands:

```powershell
Get-Command -Module GoogleTagManager
```

On Linux, session commands require an existing user configuration directory (normally `~/.config`).

## Built-in help

```powershell
Import-Module GoogleTagManager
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
