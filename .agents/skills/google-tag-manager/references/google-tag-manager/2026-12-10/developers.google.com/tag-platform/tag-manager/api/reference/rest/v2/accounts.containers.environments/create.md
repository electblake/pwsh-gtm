<!--
source: https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.environments/create
retrieved: 2026-12-10T19:41:47.550881+00:00
final_url: https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.environments/create
content_type: text/markdown
-->

# Method: environments.create

- [HTTP request](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.environments/create.md.txt#body.HTTP_TEMPLATE)
- [Path parameters](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.environments/create.md.txt#body.PATH_PARAMETERS)
- [Request body](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.environments/create.md.txt#body.request_body)
- [Response body](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.environments/create.md.txt#body.response_body)
- [Authorization scopes](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.environments/create.md.txt#body.aspect)
- [Try it!](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.environments/create.md.txt#try-it)

**Full name**: accounts.containers.environments.create

Creates a GTM Environment.

### HTTP request

`POST https://tagmanager.googleapis.com/tagmanager/v2/{parent}/environments`

### Path parameters

| Parameters ||
|---|---|
| `parent` | `string` GTM Container's API relative path. It takes the form `accounts/{account}/containers/{container}`. |

### Request body

The request body contains an instance of `Environment`.

### Response body

If successful, the response body contains a newly created instance of `Environment`.

### Authorization scopes

Requires the following OAuth scope:

- `https://www.googleapis.com/auth/tagmanager.edit.containers`

For more information, see the [OAuth 2.0 Overview](https://developers.google.com/identity/protocols/OAuth2).
