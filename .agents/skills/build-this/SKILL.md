---
name: build-this
description: Build the GoogleTagManager PowerShell module locally and verify the versioned NuGet package in dist/.
---

# Build This

From the repository root, run [scripts/build.ps1](../../../scripts/build.ps1) in PowerShell 7.4 or later with the .NET 8 SDK or later. Verify that `dist/GoogleTagManager.X.Y.Z.nupkg` matches the module manifest version and includes the DLLs, help, and both GTM skills. Report the package path and stop here for a local build.

For a release, [$release-this](../release-this/SKILL.md) selects the version, uses this build, tests the package, and attaches it to the tagged release. After release verification, [$publish-this](../publish-this/SKILL.md) publishes that exact package to PowerShell Gallery when requested.
