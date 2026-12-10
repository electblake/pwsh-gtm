<!--
source: https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.workspaces.clients/list
retrieved: 2026-12-10T19:41:49.186195+00:00
final_url: https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.workspaces.clients/list
content_type: text/markdown
-->

# Method: clients.list

- [HTTP request](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.workspaces.clients/list.md.txt#body.HTTP_TEMPLATE)
- [Path parameters](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.workspaces.clients/list.md.txt#body.PATH_PARAMETERS)
- [Query parameters](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.workspaces.clients/list.md.txt#body.QUERY_PARAMETERS)
- [Request body](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.workspaces.clients/list.md.txt#body.request_body)
- [Response body](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.workspaces.clients/list.md.txt#body.response_body)
  - [JSON representation](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.workspaces.clients/list.md.txt#body.ListClientsResponse.SCHEMA_REPRESENTATION)
- [Authorization scopes](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.workspaces.clients/list.md.txt#body.aspect)
- [Try it!](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.workspaces.clients/list.md.txt#try-it)

**Full name**: accounts.containers.workspaces.clients.list

Lists all GTM Clients of a GTM container workspace.

### HTTP request

`GET https://tagmanager.googleapis.com/tagmanager/v2/{parent}/clients`

### Path parameters

| Parameters ||
|---|---|
| `parent` | `string` GTM Workspace's API relative path. It takes the form `accounts/{account}/containers/{container}/workspaces/{workspace}`. |

### Query parameters

| Parameters ||
|---|---|
| `pageToken` | `string` Continuation token for fetching the next page of results. |

### Request body

The request body must be empty.

### Response body

If successful, the response body contains data with the following structure:

| JSON representation |
|---|
| ``` { "client": [ { object (`Client`) } ], "nextPageToken": string } ``` |

| Fields ||
|---|---|
| `client[]` | ``object (`Client`)`` All GTM Clients of a GTM Container. |
| `nextPageToken` | `string` Continuation token for fetching the next page of results. |

### Authorization scopes

Requires one of the following OAuth scopes:

- `https://www.googleapis.com/auth/tagmanager.edit.containers`
- `
  https://www.googleapis.com/auth/tagmanager.readonly`

For more information, see the [OAuth 2.0 Overview](https://developers.google.com/identity/protocols/OAuth2).
