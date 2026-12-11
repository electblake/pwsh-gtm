---
name: gtm-module
description: Install, load, and use the GoogleTagManager PowerShell module to interact with the GTM service. Use for authentication, live resource queries, and module command help.
---

# GTM Module

Use the module's exported commands when they support the requested operation. Consult [$google-tag-manager](../google-tag-manager/SKILL.md) for general knowledge, resource relationships, and API semantics. Keep service execution here.

## Install from source and load

From the repository root in PowerShell 7.4+ with the .NET 8+ SDK, build once after cloning and again when dependencies change. Close sessions using the module before rebuilding on Windows.

```powershell
./scripts/build.ps1
```

Load the built module in the session that will run the request and discover its commands.

```powershell
Import-Module ./GoogleTagManager
Get-Command -Module GoogleTagManager | Select-Object -ExpandProperty Name
```

## Use live help

Choose the exported command for the task. Substitute its name in these lookups. Prefer the actual examples for usage questions and full help for parameters, pipeline binding, and return types.

```powershell
Get-Help Get-GtmTag -Examples | Out-String
Get-Help Get-GtmTag -Full | Out-String
```

Keep examples in the module's command help. Adapt them to the user's target using real IDs. If the module has no command for the requested operation, use the Google SDK or the [GTM REST API](https://developers.google.com/tag-platform/tag-manager/api/reference/rest) directly. Check the endpoint's OAuth scope and the target workspace before sending a write request. The module signs in with read-only access.

## Query the service

Check local session state without printing credentials.

```powershell
Get-GoogleTagManager | Measure-Object | Select-Object Count
```

A saved token counts as a session. Only a service request confirms access. For first-time setup, follow [the project's setup instructions](../../../README.md#use) and consult live help for `New-GtmProject`. For interactive sign-in, consult `Connect-GoogleTagManager`. Only change project or credential state when requested.

Resolve missing IDs from the parent resources using `Get-GtmAccount`, `Get-GtmContainer`, then `Get-GtmWorkspace` as needed. Select the requested target before querying its children. Use the numeric container ID. Pipe results into filters and projections, and pass parent IDs as named arguments where help requires them. Identify workspace results as drafts that may include unpublished changes.
