<!--
source: https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.destinations/list
retrieved: 2026-12-10T19:41:46.887357+00:00
final_url: https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.destinations/list
content_type: text/markdown
-->

# Method: destinations.list

- [HTTP request](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.destinations/list.md.txt#body.HTTP_TEMPLATE)
- [Path parameters](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.destinations/list.md.txt#body.PATH_PARAMETERS)
- [Request body](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.destinations/list.md.txt#body.request_body)
- [Response body](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.destinations/list.md.txt#body.response_body)
  - [JSON representation](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.destinations/list.md.txt#body.ListDestinationsResponse.SCHEMA_REPRESENTATION)
- [Authorization scopes](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.destinations/list.md.txt#body.aspect)
- [Try it!](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.destinations/list.md.txt#try-it)

**Full name**: accounts.containers.destinations.list

Lists all Destinations linked to a GTM Container.

### HTTP request

`GET https://tagmanager.googleapis.com/tagmanager/v2/{parent}/destinations`

### Path parameters

| Parameters ||
|---|---|
| `parent` | `string` GTM parent Container's API relative path. It takes the form `accounts/{account}/containers/{container}`. |

### Request body

The request body must be empty.

### Response body

If successful, the response body contains data with the following structure:

| JSON representation |
|---|
| ``` { "destination": [ { object (`Destination`) } ], "nextPageToken": string } ``` |

| Fields ||
|---|---|
| `destination[]` | ``object (`Destination`)`` All Destinations linked to a GTM Container. |
| `nextPageToken` | `string` Continuation token for fetching the next page of results. |

### Authorization scopes

Requires one of the following OAuth scopes:

- `https://www.googleapis.com/auth/tagmanager.edit.containers`
- `
  https://www.googleapis.com/auth/tagmanager.readonly`

For more information, see the [OAuth 2.0 Overview](https://developers.google.com/identity/protocols/OAuth2).
