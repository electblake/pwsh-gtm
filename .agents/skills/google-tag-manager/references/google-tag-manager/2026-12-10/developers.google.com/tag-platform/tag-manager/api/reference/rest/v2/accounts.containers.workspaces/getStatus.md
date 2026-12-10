<!--
source: https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.workspaces/getStatus
retrieved: 2026-12-10T19:41:52.198421+00:00
final_url: https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.workspaces/getStatus
content_type: text/markdown
-->

# Method: workspaces.getStatus

- [HTTP request](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.workspaces/getStatus.md.txt#body.HTTP_TEMPLATE)
- [Path parameters](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.workspaces/getStatus.md.txt#body.PATH_PARAMETERS)
- [Request body](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.workspaces/getStatus.md.txt#body.request_body)
- [Response body](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.workspaces/getStatus.md.txt#body.response_body)
  - [JSON representation](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.workspaces/getStatus.md.txt#body.GetWorkspaceStatusResponse.SCHEMA_REPRESENTATION)
- [Authorization scopes](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.workspaces/getStatus.md.txt#body.aspect)
- [Try it!](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.workspaces/getStatus.md.txt#try-it)

**Full name**: accounts.containers.workspaces.getStatus

Finds conflicting and modified entities in the workspace.

### HTTP request

`GET https://tagmanager.googleapis.com/tagmanager/v2/{path}/status`

### Path parameters

| Parameters ||
|---|---|
| `path` | `string` GTM Workspace's API relative path. |

### Request body

The request body must be empty.

### Response body

The changes that have occurred in the workspace since the base container version.

If successful, the response body contains data with the following structure:

| JSON representation |
|---|
| ``` { "workspaceChange": [ { object (`Entity`) } ], "mergeConflict": [ { object (`MergeConflict`) } ] } ``` |

| Fields ||
|---|---|
| `workspaceChange[]` | ``object (`Entity`)`` Entities that have been changed in the workspace. |
| `mergeConflict[]` | ``object (`MergeConflict`)`` The merge conflict after sync. |

### Authorization scopes

Requires one of the following OAuth scopes:

- `https://www.googleapis.com/auth/tagmanager.edit.containers`
- `
  https://www.googleapis.com/auth/tagmanager.readonly`

For more information, see the [OAuth 2.0 Overview](https://developers.google.com/identity/protocols/OAuth2).
