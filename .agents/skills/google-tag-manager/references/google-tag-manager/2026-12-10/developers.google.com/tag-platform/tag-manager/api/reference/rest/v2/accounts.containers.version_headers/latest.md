<!--
source: https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.version_headers/latest
retrieved: 2026-12-10T19:41:47.689327+00:00
final_url: https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.version_headers/latest
content_type: text/markdown
-->

# Method: version_headers.latest

- [HTTP request](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.version_headers/latest.md.txt#body.HTTP_TEMPLATE)
- [Path parameters](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.version_headers/latest.md.txt#body.PATH_PARAMETERS)
- [Request body](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.version_headers/latest.md.txt#body.request_body)
- [Response body](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.version_headers/latest.md.txt#body.response_body)
- [Authorization scopes](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.version_headers/latest.md.txt#body.aspect)
- [Try it!](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.version_headers/latest.md.txt#try-it)

**Full name**: accounts.containers.version_headers.latest

Gets the latest container version header

### HTTP request

`GET https://tagmanager.googleapis.com/tagmanager/v2/{parent}/version_headers:latest`

### Path parameters

| Parameters ||
|---|---|
| `parent` | `string` GTM Container's API relative path. It takes the form `accounts/{account}/containers/{container}`. |

### Request body

The request body must be empty.

### Response body

If successful, the response body contains an instance of `ContainerVersionHeader`.

### Authorization scopes

Requires one of the following OAuth scopes:

- `https://www.googleapis.com/auth/tagmanager.edit.containers`
- `
  https://www.googleapis.com/auth/tagmanager.readonly`

For more information, see the [OAuth 2.0 Overview](https://developers.google.com/identity/protocols/OAuth2).
