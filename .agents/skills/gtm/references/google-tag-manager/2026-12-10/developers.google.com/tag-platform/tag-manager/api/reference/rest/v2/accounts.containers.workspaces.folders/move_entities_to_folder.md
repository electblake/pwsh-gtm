<!--
source: https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.workspaces.folders/move_entities_to_folder
retrieved: 2026-12-10T19:41:49.345242+00:00
final_url: https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.workspaces.folders/move_entities_to_folder
content_type: text/markdown
-->

# Method: folders.move_entities_to_folder

- [HTTP request](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.workspaces.folders/move_entities_to_folder.md.txt#body.HTTP_TEMPLATE)
- [Path parameters](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.workspaces.folders/move_entities_to_folder.md.txt#body.PATH_PARAMETERS)
- [Query parameters](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.workspaces.folders/move_entities_to_folder.md.txt#body.QUERY_PARAMETERS)
- [Request body](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.workspaces.folders/move_entities_to_folder.md.txt#body.request_body)
- [Response body](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.workspaces.folders/move_entities_to_folder.md.txt#body.response_body)
- [Authorization scopes](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.workspaces.folders/move_entities_to_folder.md.txt#body.aspect)
- [Try it!](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.workspaces.folders/move_entities_to_folder.md.txt#try-it)

**Full name**: accounts.containers.workspaces.folders.move_entities_to_folder

Moves entities to a GTM Folder. If {folderId} in the request path equals 0, this will instead move entities out of the folder they currently belong to.

### HTTP request

`POST https://tagmanager.googleapis.com/tagmanager/v2/{path}:move_entities_to_folder`

### Path parameters

| Parameters ||
|---|---|
| `path` | `string` GTM Folder's API relative path. It takes the form `accounts/{account}/containers/{container}/workspaces/{workspace}/folders/{folder}`. |

### Query parameters

| Parameters ||
|---|---|
| `tagId[]` | `string` The tags to be moved to the folder. |
| `variableId[]` | `string` The variables to be moved to the folder. |
| `triggerId[]` | `string` The triggers to be moved to the folder. |

### Request body

The request body contains an instance of `Folder`.

### Response body

If successful, the response body is an empty JSON object.

### Authorization scopes

Requires the following OAuth scope:

- `https://www.googleapis.com/auth/tagmanager.edit.containers`

For more information, see the [OAuth 2.0 Overview](https://developers.google.com/identity/protocols/OAuth2).
