# Contributing to GoogleTagManager

## Build and test

Use PowerShell 7.4 or later, the .NET 8 SDK or later, and Pester 5.7 or later. Run the following from the repository root. On Windows, close sessions that have loaded the project's DLLs before rebuilding.

```powershell
./scripts/build.ps1
Import-Module Pester -MinimumVersion 5.7
Invoke-Pester -Path ./tests -Output Detailed -CI
```

The build compiles the OAuth helper, copies dependencies into `GoogleTagManager/lib`, refreshes the manifest's assembly list, and bundles both GTM skills. It packages the complete module in `dist/GoogleTagManager.X.Y.Z.nupkg`. Keep `sdk/packages.lock.json` in source control.

## Check module help

Load the built directory in a fresh session to check the checkout's help.

```powershell
Import-Module ./GoogleTagManager
Get-Help about_GoogleTagManager
```

Keep the README excerpt in sync with [the overview](GoogleTagManager/en-US/about_GoogleTagManager.help.txt). Keep command examples in the public functions' help.

## Publish a release

Use [release-this](.agents/skills/release-this/SKILL.md) to prepare the release and attach the tested package to GitHub. Then use [publish-this](.agents/skills/publish-this/SKILL.md) to publish that same file to PowerShell Gallery and verify installation. [The publish script](scripts/publish.ps1) selects the package in `dist/` by the version in the module manifest.

The `publish` task in [mise.toml](mise.toml) loads `PSGALLERY_API_KEY` from the Git-ignored `secrets/psgallery.env` for that task only. Run `mise run publish` from the repository root. In CI, supply `PSGALLERY_API_KEY` through the process environment and run the publish script directly. Each Gallery upload requires a new version.

## Plugin marketplaces

The [Codex marketplace](.agents/plugins/marketplace.json) and [Claude Code marketplace](.claude-plugin/marketplace.json) expose the `google-tag-manager` plugin from this repository. Keep the [Codex manifest](.codex-plugin/plugin.json) and [Claude Code manifest](.claude-plugin/plugin.json) aligned with the two bundled skills in `.agents/skills`, `google-tag-manager` and `gtm-module`. The `release-this` skill is for maintainers.

To test in Claude Code, add this repository as a marketplace and select `google-tag-manager` from `pwsh-gtm`. Live service requests require a configured PowerShell module. See [Claude Code's marketplace guide](https://code.claude.com/docs/en/plugins/create-marketplace).
