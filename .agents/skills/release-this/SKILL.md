---
name: release-this
description: Review commits and changelogs, select a SemVer version, build and test distribution packages, and publish and verify release assets on GitHub with gh or GitLab with glab.
---

# Release This

Match the requested scope. For a version recommendation, stop after review. For local preparation, stop after validating the changes. Push and publish only when the user has authorized publication.

## Identify the release target

Read the repository's release instructions, manifests, build configuration, and CI workflows. Identify the component, release branch, Git push remote, and tag convention. In a monorepo, distinguish independently released packages from components that share one version.

Resolve the provider from the selected push URL and project configuration, including self-hosted instances. Use the matching CLI throughout. Pass the explicit destination with `--repo` on every release operation.

- **GitHub** — Use `gh` with `[HOST/]OWNER/REPO`. Use the GitHub connector to compare published refs and inspect related pull requests.
- **GitLab** — Use `glab` with the full project URL, preserving nested groups. Review associated merge requests for the selected project.

Resolve ambiguous destinations or unsupported providers before making changes.

## Review commits and choose a version

1. Use the selected CLI's `release list` subcommand and Git tags to locate the latest published stable version for the component and release line. Verify that the baseline tag belongs to the candidate's history. Review commits and the net diff from that tag through the candidate SHA, including unpushed commits. For a first release, review the full relevant history and use the project's planned initial version.
2. Reconcile the changelog with actual changes to public APIs, CLI behavior, data formats, and supported environments. Account for reverted changes and record migration steps for breaking changes. Use `$keepachangelog` for projects following Keep a Changelog.
3. Apply the highest relevant [SemVer](https://semver.org/) bump. Incompatible stable API changes require a major bump, compatible features or deprecations a minor bump, and compatible fixes a patch bump. Reset lower components to zero. Follow the project's policy for initial development under `0.y.z`. Explain the proposed version with the changes that determine it.

## Prepare and verify

- Update the project's authoritative version source and synchronized metadata. Follow its existing version tooling and regenerate tracked outputs as required. For tag-derived builds, verify how the planned tag maps to the built version. Keep unrelated package and dependency versions out of the change.
- Follow the project's changelog format. For Keep a Changelog, move reviewed entries below Unreleased into `## [X.Y.Z] - YYYY-MM-DD`, preserving categories and comparison links. Save the reviewed release notes for this version alone in a UTF-8 file outside the worktree.
- Run the project's documented build and tests. Check the resulting version against the planned tag and release notes. Inspect the staged diff for unrelated changes. Check whether CI publishes on push or tag creation so only one publisher creates the release.

## Build the release assets

For installable projects, identify the package users install from the README, build scripts, and prior releases. Build from a clean copy of the exact release candidate. Include compiled dependencies, runtime files, help, and bundled resources. For GoogleTagManager, use [$build-this](../build-this/SKILL.md) after setting the release version.

Inspect the package contents and version. Install the built asset in an isolated user environment and verify discovery and loading outside the checkout. Record the exact filenames and SHA-256 hashes. Stop before pushing if a required package is missing or unusable. For CI-owned packaging, verify the pipeline produces and attaches those files before reporting success.

## Push and tag with Git

Use the same Git sequence for both providers. Confirm that the proposed tag and hosted release are unused. Commit just the prepared release changes, when present. Record the exact release commit SHA.

1. Use `git push` with the selected remote and explicit destination branch. Verify the remote branch SHA with `git ls-remote`.
2. Create an annotated tag with `git tag -a` on the recorded SHA using the project's tag format and release title. Push only that tag's full ref to the same remote.
3. Verify with `git ls-remote` that the remote tag's peeled commit matches the recorded SHA. If CI owns publication, verify its release using the provider's view operation below.

## Publish and confirm

For direct publication, pass the exact pushed tag as the positional argument to the selected CLI's `release create` subcommand and supply the reviewed notes file with `--notes-file`. Verify the same tag explicitly with `release view`.

| Provider | Create | Verify |
| --- | --- | --- |
| [GitHub](https://cli.github.com/manual/gh_release_create) | Use `gh` with `--verify-tag` and `--title` set to the release title. | Request `tagName,url,isDraft,isPrerelease,publishedAt,body` with `--json`. Check the tag, notes and publication time. For a stable release, both flags must be false. |
| [GitLab](https://docs.gitlab.com/cli/release/create/) | Use `glab` with `--no-update` and `--name` set to the release title. | Use `--output json`. Check `tag_name`, `commit.id`, `description`, and `released_at` against the published release. Use `_links.self` for its URL. |

Pass each verified package path after the tag in the provider's release creation command. For an existing release missing an asset, verify its tag against the source commit, build from that revision, and attach the missing file using the provider's `release upload` subcommand. Preserve existing assets and tags.

## Verify the published download

Inspect GitHub's `assets` or GitLab's `assets.links` for the expected package filenames. Automatic source archives do not satisfy an installable project's package requirement. Download each published asset from its user-facing link, compare its SHA-256 hash with the build, and repeat the README installation in a fresh environment. Verify the installed version and a representative command outside the source tree.

Inspect each operation before proceeding. On failure, stop and report the failed operation and confirmed remote state. After verification, return the version, tag, commit SHA, release URL, direct package links, and SHA-256 hashes. If the user also requested PowerShell Gallery publication, pass these details to [$publish-this](../publish-this/SKILL.md).
