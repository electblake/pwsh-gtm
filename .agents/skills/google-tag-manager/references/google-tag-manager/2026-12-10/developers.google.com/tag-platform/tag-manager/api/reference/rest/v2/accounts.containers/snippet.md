<!--
source: https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers/snippet
retrieved: 2026-12-10T19:41:53.154670+00:00
final_url: https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers/snippet
content_type: text/markdown
-->

# Method: containers.snippet

- [HTTP request](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers/snippet.md.txt#body.HTTP_TEMPLATE)
- [Path parameters](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers/snippet.md.txt#body.PATH_PARAMETERS)
- [Request body](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers/snippet.md.txt#body.request_body)
- [Response body](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers/snippet.md.txt#body.response_body)
  - [JSON representation](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers/snippet.md.txt#body.GetContainerSnippetResponse.SCHEMA_REPRESENTATION)
- [Authorization scopes](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers/snippet.md.txt#body.aspect)
- [Try it!](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers/snippet.md.txt#try-it)

**Full name**: accounts.containers.snippet

Gets the tagging snippet for a Container.

### HTTP request

`GET https://tagmanager.googleapis.com/tagmanager/v2/{path}:snippet`

### Path parameters

| Parameters ||
|---|---|
| `path` | `string` Container snippet's API relative path. It takes the form `accounts/{account}/containers/{container}`. |

### Request body

The request body must be empty.

### Response body

If successful, the response body contains data with the following structure:

| JSON representation |
|---|
| ``` { // Union field `type` can be only one of the following: "snippet": string, "containerConfig": string // End of list of possible types for union field `type`. } ``` |

| Fields ||
|---|---|
| Union field `type`. `type` can be only one of the following: ||
| `snippet` | `string` Tagging snippet for a Container. |
| `containerConfig` | `string` Server container config param for manually provisioning a tagging server. |

### Authorization scopes

Requires one of the following OAuth scopes:

- `https://www.googleapis.com/auth/tagmanager.edit.containers`
- `
  https://www.googleapis.com/auth/tagmanager.readonly`

For more information, see the [OAuth 2.0 Overview](https://developers.google.com/identity/protocols/OAuth2).
