---
name: publish-this
description: Publish the verified PowerShell module package from a completed $release-this release to PowerShell Gallery and verify installation. Use for post-release Gallery publication or status checks.
---

# Publish This

Start from the completed [$release-this](../release-this/SKILL.md) result. It used [$build-this](../build-this/SKILL.md) to create the package before tagging. Publish the verified release asset without rebuilding it. Keep checks read-only unless the user requested Gallery publication.

## Identify the exact package

1. Read the release tag, commit SHA, asset filename, and SHA-256 from the release handoff. Confirm them against the hosted release and remote tag. In a separate session, resolve the release matching the requested version or the current module manifest. Stop if the published release or package cannot be identified unambiguously.
2. Check the exact module name and version on PSGallery, including older versions. If already published, verify the existing listing and report it without uploading again.
3. Download the original release asset. Verify its SHA-256 against the release digest and check the package ID and version in the NuGet metadata and module manifest. Use the original bytes throughout. Stop on any mismatch.

## Publish once

For GoogleTagManager, [scripts/publish.ps1](../../../scripts/publish.ps1) selects `dist/GoogleTagManager.X.Y.Z.nupkg` using the checkout's manifest version. Confirm that version matches the release. Place the verified asset there. Reuse an existing file only when its hash matches.

Run `mise run publish` from the repository root. The [publish task](../../../mise.toml) loads `PSGALLERY_API_KEY` from the ignored `secrets/psgallery.env` for that process. Keep the key out of command arguments, logs, and commits. In CI, use the publish script with the key supplied by the job environment.

If the upload fails or its result is uncertain, stop and report the observed state. Allow for indexing delay by checking Gallery visibility without repeating the upload.

## Verify installation

Confirm the version-specific Gallery listing and publication time. Run the [README](../../../README.md) installation in an isolated user environment outside the checkout. Confirm the installed version and repository, module path, command discovery, and a read-only command that needs no credentials. Check the DLLs, help, and bundled skills against the release package. Report the Gallery link, version, source release, package hash, and verification result.
