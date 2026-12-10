<!--
source: https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts/list
retrieved: 2026-12-10T19:41:53.519742+00:00
final_url: https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts/list
content_type: text/markdown
-->

# Method: accounts.list

- [HTTP request](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts/list.md.txt#body.HTTP_TEMPLATE)
- [Query parameters](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts/list.md.txt#body.QUERY_PARAMETERS)
- [Request body](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts/list.md.txt#body.request_body)
- [Response body](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts/list.md.txt#body.response_body)
  - [JSON representation](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts/list.md.txt#body.ListAccountsResponse.SCHEMA_REPRESENTATION)
- [Authorization scopes](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts/list.md.txt#body.aspect)
- [Try it!](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts/list.md.txt#try-it)

**Full name**: accounts.list

Lists all GTM Accounts that a user has access to.

### HTTP request

`GET https://tagmanager.googleapis.com/tagmanager/v2/accounts`

### Query parameters

| Parameters ||
|---|---|
| `includeGoogleTags` | `boolean` Also retrieve accounts associated with Google Tag when true. |
| `pageToken` | `string` Continuation token for fetching the next page of results. |

### Request body

The request body must be empty.

### Response body

List Accounts Response.

If successful, the response body contains data with the following structure:

| JSON representation |
|---|
| ``` { "account": [ { object (`Account`) } ], "nextPageToken": string } ``` |

| Fields ||
|---|---|
| `account[]` | ``object (`Account`)`` List of GTM Accounts that a user has access to. |
| `nextPageToken` | `string` Continuation token for fetching the next page of results. |

### Authorization scopes

Requires one of the following OAuth scopes:

- `https://www.googleapis.com/auth/tagmanager.edit.containers`
- `
  https://www.googleapis.com/auth/tagmanager.manage.accounts`
- `
  https://www.googleapis.com/auth/tagmanager.readonly`

For more information, see the [OAuth 2.0 Overview](https://developers.google.com/identity/protocols/OAuth2).
