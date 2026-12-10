<!--
source: https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.versions/publish
retrieved: 2026-12-10T19:41:48.194172+00:00
final_url: https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.versions/publish
content_type: text/markdown
-->

# Method: versions.publish

- [HTTP request](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.versions/publish.md.txt#body.HTTP_TEMPLATE)
- [Path parameters](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.versions/publish.md.txt#body.PATH_PARAMETERS)
- [Query parameters](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.versions/publish.md.txt#body.QUERY_PARAMETERS)
- [Request body](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.versions/publish.md.txt#body.request_body)
- [Response body](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.versions/publish.md.txt#body.response_body)
  - [JSON representation](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.versions/publish.md.txt#body.PublishContainerVersionResponse.SCHEMA_REPRESENTATION)
- [Authorization scopes](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.versions/publish.md.txt#body.aspect)
- [Try it!](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.versions/publish.md.txt#try-it)

**Full name**: accounts.containers.versions.publish

Publishes a Container Version.

### HTTP request

`POST https://tagmanager.googleapis.com/tagmanager/v2/{path}:publish`

### Path parameters

| Parameters ||
|---|---|
| `path` | `string` GTM ContainerVersion's API relative path. It takes the form `accounts/{account}/containers/{container}/versions/{version}`. |

### Query parameters

| Parameters ||
|---|---|
| `fingerprint` | `string` When provided, this fingerprint must match the fingerprint of the container version in storage. |

### Request body

The request body must be empty.

### Response body

Publish container version response.

If successful, the response body contains data with the following structure:

| JSON representation |
|---|
| ``` { "containerVersion": { object (`ContainerVersion`) }, "compilerError": boolean } ``` |

| Fields ||
|---|---|
| `containerVersion` | ``object (`ContainerVersion`)`` The container version created. |
| `compilerError` | `boolean` Compiler errors or not. |

### Authorization scopes

Requires the following OAuth scope:

- `https://www.googleapis.com/auth/tagmanager.publish`

For more information, see the [OAuth 2.0 Overview](https://developers.google.com/identity/protocols/OAuth2).
