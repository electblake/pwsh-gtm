# Fail-fast implementation policy

- Implement only the explicitly requested primary execution path.
- Never add error handling, `try`/`except`, recovery logic, fallback values, fallback providers, compatibility shims, silent substitution, or degraded modes.
- Never catch, suppress, translate, wrap, retry, or replace failures.
- Never add validation branches whose purpose is to produce a custom error path.
- Let missing files, invalid inputs, unavailable dependencies, unsupported environments, and runtime failures surface naturally from the operation that fails.
- If the primary path cannot be implemented as specified, stop and report the blocker instead of implementing an alternative path.

## PowerShell

- Use `GoogleTagManager` for connection and session command nouns and `Gtm` for resource commands.
- Import the module by directory. Keep each public function in a matching file under `GoogleTagManager/public` and helpers under `GoogleTagManager/private`.
- Keep command usage and examples in PowerShell help. Refresh the README excerpt from `Get-Help about_GoogleTagManager` when the overview changes.
- Keep resource lookups read-only. Follow all pages for lists and use a direct lookup when an ID is supplied. Keep user credentials outside the module.

- Never add parameters unless explicitly instructed to do so. Adding parameters is not a valid implementation pattern or justification for expanding scope.
- Never add additional outputs unless explicitly instructed to do so.
- Always use pipelines in examples and as the preferred execution style. Pipe results directly between commands instead of assigning intermediate results to variables.

## Build and distribution

- Build from the repository root with PowerShell 7.4 or later and the .NET 8 SDK or later using `scripts/build.ps1`. Close sessions holding module DLLs before rebuilding on Windows.
- Keep the NuGet dependency lock file in source control. Distribute the complete built module directory, including runtime assets and help. Keep generated assemblies out of Git.
- Maintain the bundled skills in `.agents/skills`. Keep the marketplace and plugin manifests aligned with the distributed skills.
- Run the suite under `tests` with Pester 5.7 or later. Keep automated tests independent of live Google credentials.

## Command and example verification

- Run every command and executable example added or changed as part of the task in the intended environment before considering the work complete.
- Verify that commands and examples produce the intended results; a successful exit code alone is not sufficient.
- Resolve all issues found during execution, then rerun the affected commands and examples until they work as intended. Do not stop with known execution failures or unverified fixes.
- Never claim that commands or examples work without running them. If execution is blocked, report the exact blocker and identify what remains unverified; do not claim completion or substitute an alternative execution path.
