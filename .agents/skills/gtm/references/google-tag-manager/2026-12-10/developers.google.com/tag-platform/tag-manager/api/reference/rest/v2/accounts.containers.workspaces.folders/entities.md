<!--
source: https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.workspaces.folders/entities
retrieved: 2026-12-10T19:41:49.297021+00:00
final_url: https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.workspaces.folders/entities
content_type: text/markdown
-->

# Method: folders.entities

- [HTTP request](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.workspaces.folders/entities.md.txt#body.HTTP_TEMPLATE)
- [Path parameters](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.workspaces.folders/entities.md.txt#body.PATH_PARAMETERS)
- [Query parameters](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.workspaces.folders/entities.md.txt#body.QUERY_PARAMETERS)
- [Request body](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.workspaces.folders/entities.md.txt#body.request_body)
- [Response body](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.workspaces.folders/entities.md.txt#body.response_body)
  - [JSON representation](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.workspaces.folders/entities.md.txt#body.FolderEntities.SCHEMA_REPRESENTATION)
- [Authorization scopes](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.workspaces.folders/entities.md.txt#body.aspect)
- [Try it!](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.workspaces.folders/entities.md.txt#try-it)

**Full name**: accounts.containers.workspaces.folders.entities

List all entities in a GTM Folder.

### HTTP request

`POST https://tagmanager.googleapis.com/tagmanager/v2/{path}:entities`

### Path parameters

| Parameters ||
|---|---|
| `path` | `string` GTM Folder's API relative path. It takes the form `accounts/{account}/containers/{container}/workspaces/{workspace}/folders/{folder}`. |

### Query parameters

| Parameters ||
|---|---|
| `pageToken` | `string` Continuation token for fetching the next page of results. |

### Request body

The request body must be empty.

### Response body

Represents a Google Tag Manager Folder's contents.

If successful, the response body contains data with the following structure:

| JSON representation |
|---|
| ``` { "tag": [ { object (`Tag`) } ], "variable": [ { object (`Variable`) } ], "trigger": [ { object (`Trigger`) } ], "nextPageToken": string } ``` |

| Fields ||
|---|---|
| `tag[]` | ``object (`Tag`)`` The list of tags inside the folder. |
| `variable[]` | ``object (`Variable`)`` The list of variables inside the folder. |
| `trigger[]` | ``object (`Trigger`)`` The list of triggers inside the folder. |
| `nextPageToken` | `string` Continuation token for fetching the next page of results. |

### Authorization scopes

Requires one of the following OAuth scopes:

- `https://www.googleapis.com/auth/tagmanager.edit.containers`
- `
  https://www.googleapis.com/auth/tagmanager.readonly`

For more information, see the [OAuth 2.0 Overview](https://developers.google.com/identity/protocols/OAuth2).
