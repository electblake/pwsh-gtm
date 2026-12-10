<!--
source: https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.user_permissions/list
retrieved: 2026-12-10T19:41:53.336504+00:00
final_url: https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.user_permissions/list
content_type: text/markdown
-->

# Method: user_permissions.list

- [HTTP request](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.user_permissions/list.md.txt#body.HTTP_TEMPLATE)
- [Path parameters](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.user_permissions/list.md.txt#body.PATH_PARAMETERS)
- [Query parameters](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.user_permissions/list.md.txt#body.QUERY_PARAMETERS)
- [Request body](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.user_permissions/list.md.txt#body.request_body)
- [Response body](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.user_permissions/list.md.txt#body.response_body)
  - [JSON representation](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.user_permissions/list.md.txt#body.ListUserPermissionsResponse.SCHEMA_REPRESENTATION)
- [Authorization scopes](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.user_permissions/list.md.txt#body.aspect)
- [Try it!](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.user_permissions/list.md.txt#try-it)

**Full name**: accounts.user_permissions.list

List all users that have access to the account along with Account and Container user access granted to each of them.

### HTTP request

`GET https://tagmanager.googleapis.com/tagmanager/v2/{parent}/user_permissions`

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

List user permissions response.

If successful, the response body contains data with the following structure:

| JSON representation |
|---|
| ``` { "userPermission": [ { object (`UserPermission`) } ], "nextPageToken": string } ``` |

| Fields ||
|---|---|
| `userPermission[]` | ``object (`UserPermission`)`` All GTM UserPermissions of a GTM Account. |
| `nextPageToken` | `string` Continuation token for fetching the next page of results. |

### Authorization scopes

Requires the following OAuth scope:

- `https://www.googleapis.com/auth/tagmanager.manage.users`

For more information, see the [OAuth 2.0 Overview](https://developers.google.com/identity/protocols/OAuth2).
