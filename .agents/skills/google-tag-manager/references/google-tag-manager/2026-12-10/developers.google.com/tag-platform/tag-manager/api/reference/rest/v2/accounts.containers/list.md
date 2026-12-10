<!--
source: https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers/list
retrieved: 2026-12-10T19:41:52.743401+00:00
final_url: https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers/list
content_type: text/markdown
-->

# Method: containers.list

- [HTTP request](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers/list.md.txt#body.HTTP_TEMPLATE)
- [Path parameters](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers/list.md.txt#body.PATH_PARAMETERS)
- [Query parameters](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers/list.md.txt#body.QUERY_PARAMETERS)
- [Request body](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers/list.md.txt#body.request_body)
- [Response body](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers/list.md.txt#body.response_body)
  - [JSON representation](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers/list.md.txt#body.ListContainersResponse.SCHEMA_REPRESENTATION)
- [Authorization scopes](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers/list.md.txt#body.aspect)
- [Try it!](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers/list.md.txt#try-it)

**Full name**: accounts.containers.list

Lists all Containers that belongs to a GTM Account.

### HTTP request

`GET https://tagmanager.googleapis.com/tagmanager/v2/{parent}/containers`

### Path parameters

| Parameters ||
|---|---|
| `parent` | `string` GTM Account's API relative path. It takes the form `accounts/{account}`. |

### Query parameters

| Parameters ||
|---|---|
| `pageToken` | `string` Continuation token for fetching the next page of results. |

### Request body

The request body must be empty.

### Response body

List Containers Response.

If successful, the response body contains data with the following structure:

| JSON representation |
|---|
| ``` { "container": [ { object (`Container`) } ], "nextPageToken": string } ``` |

| Fields ||
|---|---|
| `container[]` | ``object (`Container`)`` All Containers of a GTM Account. |
| `nextPageToken` | `string` Continuation token for fetching the next page of results. |

### Authorization scopes

Requires one of the following OAuth scopes:

- `https://www.googleapis.com/auth/tagmanager.edit.containers`
- `
  https://www.googleapis.com/auth/tagmanager.readonly`

For more information, see the [OAuth 2.0 Overview](https://developers.google.com/identity/protocols/OAuth2).
