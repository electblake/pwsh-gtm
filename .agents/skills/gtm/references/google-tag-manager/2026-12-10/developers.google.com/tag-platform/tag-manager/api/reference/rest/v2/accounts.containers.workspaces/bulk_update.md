<!--
source: https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.workspaces/bulk_update
retrieved: 2026-12-10T19:41:52.029043+00:00
final_url: https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.workspaces/bulk_update
content_type: text/markdown
-->

# Method: workspaces.bulk_update

- [HTTP request](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.workspaces/bulk_update.md.txt#body.HTTP_TEMPLATE)
- [Path parameters](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.workspaces/bulk_update.md.txt#body.PATH_PARAMETERS)
- [Request body](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.workspaces/bulk_update.md.txt#body.request_body)
- [Response body](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.workspaces/bulk_update.md.txt#body.response_body)
  - [JSON representation](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.workspaces/bulk_update.md.txt#body.BulkUpdateWorkspaceResponse.SCHEMA_REPRESENTATION)
- [Authorization scopes](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.workspaces/bulk_update.md.txt#body.aspect)
- [ProposedChange](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.workspaces/bulk_update.md.txt#ProposedChange)
  - [JSON representation](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.workspaces/bulk_update.md.txt#ProposedChange.SCHEMA_REPRESENTATION)
- [Try it!](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.workspaces/bulk_update.md.txt#try-it)

**Full name**: accounts.containers.workspaces.bulk_update

Applies multiple entity changes to a workspace in one call. When creating new entities, their entity IDs must be unique and in correct format. That is, they must start with "new_" and followed by number, e.g. "new_1", "new_2". Example body snippet to create myNewTag under myNewFolder is:

    "changes": [
      {
        "folder": {
          "folderId": "new_1",
          "name": "myNewFolder",
          ...
        },
        "changeStatus": "added"
      },
      {
        "tag": {
          "tagId": "new_2",
          "name": "myNewTag",
          "parentFolderId": "new_1",
          ...
        },
        "changeStatus": "added"
      }
    ]

### HTTP request

`POST https://tagmanager.googleapis.com/tagmanager/v2/{path}/bulk_update`

### Path parameters

| Parameters ||
|---|---|
| `path` | `string` GTM Workspace's API relative path. It takes the form `accounts/{account}/containers/{container}/workspaces/{workspace}`. |

### Request body

The request body contains an instance of `ProposedChange`.

### Response body

If successful, the response body contains data with the following structure:

| JSON representation |
|---|
| ``` { "changes": [ { object (`Entity`) } ] } ``` |

| Fields ||
|---|---|
| `changes[]` | ``object (`Entity`)`` The entities that were added or updated during the bulk-update. Does not include entities that were deleted or updated by the system. |

### Authorization scopes

Requires the following OAuth scope:

- `https://www.googleapis.com/auth/tagmanager.edit.containers`

For more information, see the [OAuth 2.0 Overview](https://developers.google.com/identity/protocols/OAuth2).

## ProposedChange

| JSON representation |
|---|
| ``` { "changes": [ { object (`Entity`) } ] } ``` |

| Fields ||
|---|---|
| `changes[]` | ``object (`Entity`)`` The list of workspace changes to be applied. |
