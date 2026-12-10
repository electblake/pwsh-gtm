<!--
source: https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.workspaces/quick_preview
retrieved: 2026-12-10T19:41:52.359740+00:00
final_url: https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.workspaces/quick_preview
content_type: text/markdown
-->

# Method: workspaces.quick_preview

- [HTTP request](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.workspaces/quick_preview.md.txt#body.HTTP_TEMPLATE)
- [Path parameters](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.workspaces/quick_preview.md.txt#body.PATH_PARAMETERS)
- [Request body](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.workspaces/quick_preview.md.txt#body.request_body)
- [Response body](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.workspaces/quick_preview.md.txt#body.response_body)
  - [JSON representation](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.workspaces/quick_preview.md.txt#body.QuickPreviewResponse.SCHEMA_REPRESENTATION)
- [Authorization scopes](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.workspaces/quick_preview.md.txt#body.aspect)
- [Try it!](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.workspaces/quick_preview.md.txt#try-it)

**Full name**: accounts.containers.workspaces.quick_preview

Quick previews a workspace by creating a fake container version from all entities in the provided workspace.

### HTTP request

`POST https://tagmanager.googleapis.com/tagmanager/v2/{path}:quick_preview`

### Path parameters

| Parameters ||
|---|---|
| `path` | `string` GTM Workspace's API relative path. It takes the form `accounts/{account}/containers/{container}/workspaces/{workspace}`. |

### Request body

The request body must be empty.

### Response body

Response to quick previewing a workspace.

If successful, the response body contains data with the following structure:

| JSON representation |
|---|
| ``` { "containerVersion": { object (`ContainerVersion`) }, "syncStatus": { object (`SyncStatus`) }, "compilerError": boolean } ``` |

| Fields ||
|---|---|
| `containerVersion` | ``object (`ContainerVersion`)`` The quick previewed container version. |
| `syncStatus` | ``object (`SyncStatus`)`` Whether quick previewing failed when syncing the workspace to the latest container version. |
| `compilerError` | `boolean` Were there compiler errors or not. |

### Authorization scopes

Requires the following OAuth scope:

- `https://www.googleapis.com/auth/tagmanager.edit.containerversions`

For more information, see the [OAuth 2.0 Overview](https://developers.google.com/identity/protocols/OAuth2).
