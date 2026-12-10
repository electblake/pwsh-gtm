# GTM REST API v2 knowledge

## Contract and identifiers

The management API exposes configuration. It does not return analytics reports, a visitor event stream, or evidence that a browser fired a tag.

- API service: `tagmanager.googleapis.com`; REST paths begin `/tagmanager/v2/`.
- API `path` examples: `accounts/{accountId}/containers/{containerId}` and `accounts/{accountId}/containers/{containerId}/workspaces/{workspaceId}`.
- IDs are represented as strings in schemas. Container `publicId` (`GTM-...`) differs from `containerId`.
- Read each method's HTTP template: collection calls commonly accept `parent`; individual resources commonly accept `path`. `containers.lookup` also supports lookup identifiers specified in its contract.
- Collection methods can paginate with `pageToken` and `nextPageToken`; consult the individual method for its result property and pagination support.
- `Parameter` is the shared typed key/value representation used in tag, trigger, and variable configuration; nested lists and maps are described in the discovery schema. Preserve types and nested structure when interpreting an export.
- Resource `fingerprint` values track revisions. Use the method contract to determine whether a fingerprint parameter is accepted and what it protects.

Sources: [API overview](google-tag-manager/2026-12-08/developers.google.com/tag-platform/tag-manager/api/v2.md), [container lookup](google-tag-manager/2026-12-10/developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers/lookup.md), [tag list](google-tag-manager/2026-12-10/developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.workspaces.tags/list.md), [discovery schemas](google-tag-manager/2026-12-10/tagmanager.googleapis.com/discovery-v2.md).

## Read operations relevant to future instance inspection

| Question | Relevant contracts |
| --- | --- |
| Which accounts/containers are accessible? | `accounts.list`, `containers.list`, `containers.lookup` |
| What is deployed live? | `versions.live`; environment `get`/`list` for a specified deployment target |
| What drafts exist? | `workspaces.list`, `workspaces.get` |
| What differs in a workspace? | `workspaces.getStatus` reports `workspaceChange` and `mergeConflict` |
| What tags, triggers, and variables are configured? | Workspace collections' `list`/`get`; version `get`/`live` for a saved/deployed snapshot |
| What versions exist? | `version_headers.list`, `version_headers.latest`, `versions.get` |
| Who has access? | `user_permissions.list`/`get`, with their specified scopes and account access |

These are contract mappings, not an implemented API workflow. Methods such as `sync`, `quick_preview`, `create_version`, `set_latest`, `publish`, and `reauthorize` have effects; a method used during debugging is not necessarily read-only.

## Authorization and quotas

All API requests require OAuth 2.0 authorization. Account/container permissions and token scopes both matter. The `tagmanager.readonly` scope covers many inspection methods; user-permission methods have separate requirements. Read the precise method's authorization section rather than assuming a scope covers the entire service.

The captured authorization guide lists scopes for reading containers, editing/deleting containers, editing versions, publishing, managing users, and managing accounts. Authentication flow, credential storage, client library, and transport remain undecided for this project.

The captured quota guide states 10,000 requests per project per day and 0.25 QPS per project, enforced as 25 requests per 100 seconds. Daily quotas refresh at midnight PST. These are dated service limits and should be rechecked when implementing live access.

Sources: [authorization](google-tag-manager/2026-12-08/developers.google.com/tag-platform/tag-manager/api/v2/authorization.md), [quotas](google-tag-manager/2026-12-10/developers.google.com/tag-platform/tag-manager/api/v2/limits-quotas.md), [user permissions list](google-tag-manager/2026-12-10/developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.user_permissions/list.md).

## Resource map

All 18 resource pages and 106 method pages are captured across the two directories. Open the resource schema first, then the method needed. A method page is stored beside its resource under `<resource>/<method>.md` in the December 10 supplement. Method names retain Google's exact spelling, including `getStatus` and `create_version`.

| Resource | Schema | Methods |
| --- | --- | --- |
| `accounts` | [schema](google-tag-manager/2026-12-10/developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.md) | `get`, `list`, `update` |
| `accounts.user_permissions` | [schema](google-tag-manager/2026-12-10/developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.user_permissions.md) | `create`, `delete`, `get`, `list`, `update` |
| `accounts.containers` | [schema](google-tag-manager/2026-12-10/developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.md) | `combine`, `create`, `delete`, `get`, `list`, `lookup`, `move_tag_id`, `snippet`, `update` |
| `accounts.containers.destinations` | [schema](google-tag-manager/2026-12-10/developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.destinations.md) | `get`, `link`, `list` |
| `accounts.containers.workspaces` | [schema](google-tag-manager/2026-12-10/developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.workspaces.md) | `bulk_update`, `create`, `create_version`, `delete`, `get`, `getStatus`, `list`, `quick_preview`, `resolve_conflict`, `sync`, `update` |
| `accounts.containers.workspaces.triggers` | [schema](google-tag-manager/2026-12-08/developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.workspaces.triggers.md) | `create`, `delete`, `get`, `list`, `revert`, `update` |
| `accounts.containers.workspaces.folders` | [schema](google-tag-manager/2026-12-10/developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.workspaces.folders.md) | `create`, `delete`, `entities`, `get`, `list`, `move_entities_to_folder`, `revert`, `update` |
| `accounts.containers.workspaces.variables` | [schema](google-tag-manager/2026-12-08/developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.workspaces.variables.md) | `create`, `delete`, `get`, `list`, `revert`, `update` |
| `accounts.containers.workspaces.gtag_config` | [schema](google-tag-manager/2026-12-10/developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.workspaces.gtag_config.md) | `create`, `delete`, `get`, `list`, `update` |
| `accounts.containers.workspaces.templates` | [schema](google-tag-manager/2026-12-10/developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.workspaces.templates.md) | `create`, `delete`, `get`, `import_from_gallery`, `list`, `revert`, `update` |
| `accounts.containers.workspaces.clients` | [schema](google-tag-manager/2026-12-10/developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.workspaces.clients.md) | `create`, `delete`, `get`, `list`, `revert`, `update` |
| `accounts.containers.workspaces.built_in_variables` | [schema](google-tag-manager/2026-12-10/developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.workspaces.built_in_variables.md) | `create`, `delete`, `list`, `revert` |
| `accounts.containers.workspaces.tags` | [schema](google-tag-manager/2026-12-08/developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.workspaces.tags.md) | `create`, `delete`, `get`, `list`, `revert`, `update` |
| `accounts.containers.workspaces.zones` | [schema](google-tag-manager/2026-12-10/developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.workspaces.zones.md) | `create`, `delete`, `get`, `list`, `revert`, `update` |
| `accounts.containers.workspaces.transformations` | [schema](google-tag-manager/2026-12-10/developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.workspaces.transformations.md) | `create`, `delete`, `get`, `list`, `revert`, `update` |
| `accounts.containers.environments` | [schema](google-tag-manager/2026-12-10/developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.environments.md) | `create`, `delete`, `get`, `list`, `reauthorize`, `update` |
| `accounts.containers.versions` | [schema](google-tag-manager/2026-12-10/developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.versions.md) | `delete`, `get`, `live`, `publish`, `set_latest`, `undelete`, `update` |
| `accounts.containers.version_headers` | [schema](google-tag-manager/2026-12-10/developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.version_headers.md) | `latest`, `list` |

## Complete schema definitions and provenance

The [official discovery document](google-tag-manager/2026-12-10/tagmanager.googleapis.com/discovery-v2.md) records REST API `v2`, revision `20261207`, with 72 schemas. Search it for `Parameter`, `ContainerVersion`, `Entity`, `MergeConflict`, `Tag`, `Trigger`, `Variable`, `Client`, `Transformation`, or a response type. It also preserves each method's parameters, request/response references, and OAuth scopes.

The December 8 source bundle retains its original retrieval dates. December 10 adds missing pages only; it is a supplement, not a refreshed copy of the first snapshot. Browser runtime docs are not a pinned GTM release. Data Layer Variable versions and mobile SDK versions are separate from REST v2.
