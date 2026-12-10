<!--
source: https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.user_permissions/create
retrieved: 2026-12-10T19:41:53.179978+00:00
final_url: https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.user_permissions/create
content_type: text/markdown
-->

# Method: user_permissions.create

- [HTTP request](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.user_permissions/create.md.txt#body.HTTP_TEMPLATE)
- [Path parameters](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.user_permissions/create.md.txt#body.PATH_PARAMETERS)
- [Request body](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.user_permissions/create.md.txt#body.request_body)
- [Response body](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.user_permissions/create.md.txt#body.response_body)
- [Authorization scopes](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.user_permissions/create.md.txt#body.aspect)
- [Try it!](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.user_permissions/create.md.txt#try-it)

**Full name**: accounts.user_permissions.create

Creates a user's Account \& Container access.

### HTTP request

`POST https://tagmanager.googleapis.com/tagmanager/v2/{parent}/user_permissions`

### Path parameters

| Parameters ||
|---|---|
| `parent` | `string` GTM Account's API relative path. It takes the form `accounts/{account}`. |

### Request body

The request body contains an instance of `UserPermission`.

### Response body

If successful, the response body contains a newly created instance of `UserPermission`.

### Authorization scopes

Requires the following OAuth scope:

- `https://www.googleapis.com/auth/tagmanager.manage.users`

For more information, see the [OAuth 2.0 Overview](https://developers.google.com/identity/protocols/OAuth2).
