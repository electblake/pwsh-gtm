<!--
source: https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers/combine
retrieved: 2026-12-10T19:41:52.568877+00:00
final_url: https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers/combine
content_type: text/markdown
-->

# Method: containers.combine

- [HTTP request](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers/combine.md.txt#body.HTTP_TEMPLATE)
- [Path parameters](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers/combine.md.txt#body.PATH_PARAMETERS)
- [Query parameters](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers/combine.md.txt#body.QUERY_PARAMETERS)
- [Request body](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers/combine.md.txt#body.request_body)
- [Response body](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers/combine.md.txt#body.response_body)
- [Authorization scopes](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers/combine.md.txt#body.aspect)
- [SettingSource](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers/combine.md.txt#SettingSource)
- [Try it!](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers/combine.md.txt#try-it)

> [!WARNING]
> This method is no longer supported and will soon be removed.

**Full name**: accounts.containers.combine

Combines Containers.

### HTTP request

`POST https://tagmanager.googleapis.com/tagmanager/v2/{path}:combine`

### Path parameters

| Parameters ||
|---|---|
| `path` | `string` GTM Container's API relative path. It takes the form `accounts/{account}/containers/{container}`. |

### Query parameters

| Parameters ||
|---|---|
| `containerId` | `string` ID of container that will be merged into the current container. |
| `allowUserPermissionFeatureUpdate` | `boolean` Must be set to true to allow features.user_permissions to change from false to true. If this operation causes an update but this bit is false, the operation will fail. |
| `settingSource` | ``enum (`SettingSource`)`` Specify the source of config setting after combine |

### Request body

The request body must be empty.

### Response body

If successful, the response body contains an instance of `Container`.

### Authorization scopes

Requires the following OAuth scope:

- `https://www.googleapis.com/auth/tagmanager.edit.containers`

For more information, see the [OAuth 2.0 Overview](https://developers.google.com/identity/protocols/OAuth2).

## SettingSource

| Enums ||
|---|---|
| `settingSourceUnspecified` |   |
| `current` | Keep the current container config setting after combine |
| `other` | Use config setting from the other tag after combine |
