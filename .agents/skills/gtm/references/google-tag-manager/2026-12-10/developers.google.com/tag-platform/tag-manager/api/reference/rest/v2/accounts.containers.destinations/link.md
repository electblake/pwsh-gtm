<!--
source: https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.destinations/link
retrieved: 2026-12-10T19:41:46.914194+00:00
final_url: https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.destinations/link
content_type: text/markdown
-->

# Method: destinations.link

- [HTTP request](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.destinations/link.md.txt#body.HTTP_TEMPLATE)
- [Path parameters](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.destinations/link.md.txt#body.PATH_PARAMETERS)
- [Query parameters](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.destinations/link.md.txt#body.QUERY_PARAMETERS)
- [Request body](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.destinations/link.md.txt#body.request_body)
- [Response body](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.destinations/link.md.txt#body.response_body)
- [Authorization scopes](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.destinations/link.md.txt#body.aspect)
- [Try it!](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.destinations/link.md.txt#try-it)

> [!WARNING]
> This method is no longer supported and will soon be removed.

**Full name**: accounts.containers.destinations.link

Adds a Destination to this Container and removes it from the Container to which it is currently linked.

### HTTP request

`POST https://tagmanager.googleapis.com/tagmanager/v2/{parent}/destinations:link`

### Path parameters

| Parameters ||
|---|---|
| `parent` | `string` GTM parent Container's API relative path. It takes the form `accounts/{account}/containers/{container}`. |

### Query parameters

| Parameters ||
|---|---|
| `destinationId` | `string` Destination ID to be linked to the current container. |
| `allowUserPermissionFeatureUpdate` | `boolean` Must be set to true to allow features.user_permissions to change from false to true. If this operation causes an update but this bit is false, the operation will fail. |

### Request body

The request body must be empty.

### Response body

If successful, the response body contains an instance of `Destination`.

### Authorization scopes

Requires the following OAuth scope:

- `https://www.googleapis.com/auth/tagmanager.edit.containers`

For more information, see the [OAuth 2.0 Overview](https://developers.google.com/identity/protocols/OAuth2).
