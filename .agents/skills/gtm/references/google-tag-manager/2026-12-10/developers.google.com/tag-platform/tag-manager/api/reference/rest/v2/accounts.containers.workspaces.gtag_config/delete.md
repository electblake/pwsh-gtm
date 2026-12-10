<!--
source: https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.workspaces.gtag_config/delete
retrieved: 2026-12-10T19:41:49.535040+00:00
final_url: https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.workspaces.gtag_config/delete
content_type: text/markdown
-->

# Method: gtag_config.delete

- [HTTP request](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.workspaces.gtag_config/delete.md.txt#body.HTTP_TEMPLATE)
- [Path parameters](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.workspaces.gtag_config/delete.md.txt#body.PATH_PARAMETERS)
- [Request body](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.workspaces.gtag_config/delete.md.txt#body.request_body)
- [Response body](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.workspaces.gtag_config/delete.md.txt#body.response_body)
- [Authorization scopes](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.workspaces.gtag_config/delete.md.txt#body.aspect)
- [Try it!](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.workspaces.gtag_config/delete.md.txt#try-it)

**Full name**: accounts.containers.workspaces.gtag_config.delete

Deletes a Google tag config.

### HTTP request

`DELETE https://tagmanager.googleapis.com/tagmanager/v2/{path}`

### Path parameters

| Parameters ||
|---|---|
| `path` | `string` Google tag config's API relative path. It takes the form `accounts/{account}/containers/{container}/workspaces/{workspace}/gtag_config/{gtag_config}`. |

### Request body

The request body must be empty.

### Response body

If successful, the response body is an empty JSON object.

### Authorization scopes

Requires the following OAuth scope:

- `https://www.googleapis.com/auth/tagmanager.edit.containers`

For more information, see the [OAuth 2.0 Overview](https://developers.google.com/identity/protocols/OAuth2).
