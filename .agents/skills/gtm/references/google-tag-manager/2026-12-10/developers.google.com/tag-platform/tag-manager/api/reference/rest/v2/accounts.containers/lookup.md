<!--
source: https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers/lookup
retrieved: 2026-12-10T19:41:52.764401+00:00
final_url: https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers/lookup
content_type: text/markdown
-->

# Method: containers.lookup

- [HTTP request](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers/lookup.md.txt#body.HTTP_TEMPLATE)
- [Query parameters](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers/lookup.md.txt#body.QUERY_PARAMETERS)
- [Request body](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers/lookup.md.txt#body.request_body)
- [Response body](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers/lookup.md.txt#body.response_body)
- [Authorization scopes](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers/lookup.md.txt#body.aspect)
- [Try it!](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers/lookup.md.txt#try-it)

**Full name**: accounts.containers.lookup

Looks up a Container by destination ID or tag ID.

### HTTP request

`GET https://tagmanager.googleapis.com/tagmanager/v2/accounts/containers:lookup`

### Query parameters

| Parameters ||
|---|---|
| `destinationId` | `string` Destination ID linked to a GTM Container, e.g. AW-123456789. Only one of destinationId or tagId should be set. |
| `tagId` | `string` Tag ID for a GTM Container, e.g. GTM-123456789. Only one of destinationId or tagId should be set. |

### Request body

The request body must be empty.

### Response body

If successful, the response body contains an instance of `Container`.

### Authorization scopes

Requires one of the following OAuth scopes:

- `https://www.googleapis.com/auth/tagmanager.edit.containers`
- `
  https://www.googleapis.com/auth/tagmanager.readonly`

For more information, see the [OAuth 2.0 Overview](https://developers.google.com/identity/protocols/OAuth2).
