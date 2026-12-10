<!--
source: https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.workspaces.clients/revert
retrieved: 2026-12-10T19:41:48.850389+00:00
final_url: https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.workspaces.clients/revert
content_type: text/markdown
-->

# Method: clients.revert

- [HTTP request](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.workspaces.clients/revert.md.txt#body.HTTP_TEMPLATE)
- [Path parameters](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.workspaces.clients/revert.md.txt#body.PATH_PARAMETERS)
- [Query parameters](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.workspaces.clients/revert.md.txt#body.QUERY_PARAMETERS)
- [Request body](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.workspaces.clients/revert.md.txt#body.request_body)
- [Response body](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.workspaces.clients/revert.md.txt#body.response_body)
  - [JSON representation](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.workspaces.clients/revert.md.txt#body.RevertClientResponse.SCHEMA_REPRESENTATION)
- [Authorization scopes](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.workspaces.clients/revert.md.txt#body.aspect)
- [Try it!](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.workspaces.clients/revert.md.txt#try-it)

**Full name**: accounts.containers.workspaces.clients.revert

Reverts changes to a GTM Client in a GTM Workspace.

### HTTP request

`POST https://tagmanager.googleapis.com/tagmanager/v2/{path}:revert`

### Path parameters

| Parameters ||
|---|---|
| `path` | `string` GTM Client's API relative path. It takes the form `accounts/{account}/containers/{container}/workspaces/{workspace}/clients/{client}`. |

### Query parameters

| Parameters ||
|---|---|
| `fingerprint` | `string` When provided, this fingerprint must match the fingerprint of the client in storage. |

### Request body

The request body must be empty.

### Response body

The result of reverting a client in a workspace.

If successful, the response body contains data with the following structure:

| JSON representation |
|---|
| ``` { "client": { object (`Client`) } } ``` |

| Fields ||
|---|---|
| `client` | ``object (`Client`)`` Client as it appears in the latest container version since the last workspace synchronization operation. If no client is present, that means the client was deleted in the latest container version. |

### Authorization scopes

Requires the following OAuth scope:

- `https://www.googleapis.com/auth/tagmanager.edit.containers`

For more information, see the [OAuth 2.0 Overview](https://developers.google.com/identity/protocols/OAuth2).
