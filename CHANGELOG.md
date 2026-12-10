# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

### Added

- Added the `$release-this` skill to review changes, choose a SemVer version, and publish releases on GitHub or GitLab.
- Added `Connect-GoogleTagManager` to authorize read-only access through browser-based OAuth and return the Google Tag Manager SDK service.
- Added `Get-GoogleTagManagerAccount` to list accessible accounts across all pages from a piped SDK service.
- Documented how to build, import, and configure the module from source.

### Changed

- Renamed the `$gtm` project skill to `$google-tag-manager` and updated its bundled reference description.
