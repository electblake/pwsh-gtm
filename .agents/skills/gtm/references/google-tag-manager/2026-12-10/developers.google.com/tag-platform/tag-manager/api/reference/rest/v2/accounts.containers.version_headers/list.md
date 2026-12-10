<!--
source: https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.version_headers/list
retrieved: 2026-12-10T19:41:47.806840+00:00
final_url: https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.version_headers/list
content_type: text/markdown
-->

# Method: version_headers.list

- [HTTP request](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.version_headers/list.md.txt#body.HTTP_TEMPLATE)
- [Path parameters](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.version_headers/list.md.txt#body.PATH_PARAMETERS)
- [Query parameters](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.version_headers/list.md.txt#body.QUERY_PARAMETERS)
- [Request body](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.version_headers/list.md.txt#body.request_body)
- [Response body](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.version_headers/list.md.txt#body.response_body)
  - [JSON representation](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.version_headers/list.md.txt#body.ListContainerVersionsResponse.SCHEMA_REPRESENTATION)
- [Authorization scopes](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.version_headers/list.md.txt#body.aspect)
- [Try it!](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.version_headers/list.md.txt#try-it)

**Full name**: accounts.containers.version_headers.list

Lists all Container Versions of a GTM Container.

### HTTP request

`GET https://tagmanager.googleapis.com/tagmanager/v2/{parent}/version_headers`

### Path parameters

| Parameters ||
|---|---|
| `parent` | `string` GTM Container's API relative path. It takes the form `accounts/{account}/containers/{container}`. |

### Query parameters

| Parameters ||
|---|---|
| `includeDeleted` | `boolean` Also retrieve deleted (archived) versions when true. |
| `pageToken` | `string` Continuation token for fetching the next page of results. |

### Request body

The request body must be empty.

### Response body

List container versions response.

If successful, the response body contains data with the following structure:

| JSON representation |
|---|
| ``` { "containerVersionHeader": [ { object (`ContainerVersionHeader`) } ], "nextPageToken": string } ``` |

| Fields ||
|---|---|
| `containerVersionHeader[]` | ``object (`ContainerVersionHeader`)`` All container version headers of a GTM Container. |
| `nextPageToken` | `string` Continuation token for fetching the next page of results. |

### Authorization scopes

Requires one of the following OAuth scopes:

- `https://www.googleapis.com/auth/tagmanager.edit.containers`
- `
  https://www.googleapis.com/auth/tagmanager.edit.containerversions`
- `
  https://www.googleapis.com/auth/tagmanager.readonly`

For more information, see the [OAuth 2.0 Overview](https://developers.google.com/identity/protocols/OAuth2).
