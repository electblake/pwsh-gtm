# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

## [0.2.4] - 2026-12-11

### Fixed

- Fixed the GTM module skill to use the Google SDK or REST API for supported operations without a matching cmdlet.

## [0.2.3] - 2026-12-10

### Changed

- Listed `Install-Module` first in the README and simplified both PowerShell Gallery installation commands to require only the module name.

## [0.2.2] - 2026-12-10

### Added

- Added `$publish-this` to publish the verified release package to PowerShell Gallery and check installation.
- Added `$build-this` to build and verify the local PowerShell module package.

### Changed

- Linked `$build-this`, `$release-this`, and `$publish-this` to document how the same verified package moves from build to release to PowerShell Gallery.

## [0.2.1] - 2026-12-10

### Added

- Added `install.ps1` to install the latest GitHub release through a temporary PowerShell repository.
- Added `scripts/publish.ps1` and a mise task to publish the built package to PowerShell Gallery.

### Changed

- Updated the README with PowerShell Gallery installation and command discovery.
- Moved build, test, publishing, and plugin marketplace instructions to `CONTRIBUTORS.md`.

## [0.2.0] - 2026-12-10

### Added

- Added a Codex plugin marketplace mapping `$google-tag-manager` and `$gtm-module` from `.agents/skills`, excluding `$release-this`.
- Added a Claude Code plugin marketplace mapping the same two GTM skills from `.agents/skills`, excluding `$release-this`.
- Added `Get-Help about_GoogleTagManager` for setup, sign-in, and command discovery.
- Added PowerShell module packaging to the build under `dist/`.

### Changed

- Shortened the README to focus on built-in help and moved contributor conventions to `AGENTS.md`.
- Simplified installation from GitHub to two PowerShell commands using the prebuilt package.
- Updated `$release-this` to attach installable packages and verify downloads against the build.

## [0.1.0] - 2026-12-10

### Added

- Added the `$release-this` skill to review changes, choose a SemVer version, and publish releases on GitHub or GitLab.
- Added `Connect-GoogleTagManager` to authorize read-only access through browser-based OAuth and return the Google Tag Manager SDK service.
- Added `Get-GtmAccount` to list accessible accounts across all pages from a piped SDK service.
- Added container, workspace, and workspace element listing by parent IDs with automatic pagination.
- Added direct resource lookup by ID and built-in variable filtering by `-Type`.
- Added `New-GtmProject` and `Remove-GtmProject` to configure or remove a Google Cloud project and local OAuth settings.
- Added `Get-GoogleTagManager` and `Disconnect-GoogleTagManager` to inspect and clear saved sessions.
- Added PowerShell help for all public commands.
- Documented how to build, import, and configure the module from source.
- Added the `$gtm-module` skill to install and load `GoogleTagManager` and query GTM using live `Get-Help` examples.
- Added GTM browser URL patterns and a glossary of all 18 API resource types to `$google-tag-manager`, with links to Google’s documentation.
- Bundled `$google-tag-manager` and `$gtm-module` with each build and added `Install-GtmSkills` to install them in the current project, in the user's home directory, or at a custom `-Path`.

### Changed

- Renamed the `$gtm` project skill to `$google-tag-manager` and updated its bundled reference description.
- Renamed `Get-GoogleTagManagerAccount` to `Get-GtmAccount` and enabled automatic session reuse across resource commands.
- Required `Connect-GoogleTagManager -Force` to replace an existing session.

### Fixed

- Stopped routine builds and tests from creating binary logs in the repository root.
