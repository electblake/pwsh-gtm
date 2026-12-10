<!--
source: https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.workspaces.clients/update
retrieved: 2026-12-10T19:41:49.059895+00:00
final_url: https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.workspaces.clients/update
content_type: text/markdown
-->

# Method: clients.update

- [HTTP request](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.workspaces.clients/update.md.txt#body.HTTP_TEMPLATE)
- [Path parameters](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.workspaces.clients/update.md.txt#body.PATH_PARAMETERS)
- [Query parameters](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.workspaces.clients/update.md.txt#body.QUERY_PARAMETERS)
- [Request body](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.workspaces.clients/update.md.txt#body.request_body)
- [Response body](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.workspaces.clients/update.md.txt#body.response_body)
- [Authorization scopes](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.workspaces.clients/update.md.txt#body.aspect)
- [Try it!](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.workspaces.clients/update.md.txt#try-it)

**Full name**: accounts.containers.workspaces.clients.update

Updates a GTM Client.

### HTTP request

`PUT https://tagmanager.googleapis.com/tagmanager/v2/{path}`

### Path parameters

| Parameters ||
|---|---|
| `path` | `string` GTM Client's API relative path. It takes the form `accounts/{account}/containers/{container}/workspaces/{workspace}/clients/{client}`. |

### Query parameters

| Parameters ||
|---|---|
| `fingerprint` | `string` When provided, this fingerprint must match the fingerprint of the client in storage. |

### Request body

The request body contains an instance of `Client`.

### Response body

If successful, the response body contains an instance of `Client`.

### Authorization scopes

Requires the following OAuth scope:

- `https://www.googleapis.com/auth/tagmanager.edit.containers`

For more information, see the [OAuth 2.0 Overview](https://developers.google.com/identity/protocols/OAuth2).
