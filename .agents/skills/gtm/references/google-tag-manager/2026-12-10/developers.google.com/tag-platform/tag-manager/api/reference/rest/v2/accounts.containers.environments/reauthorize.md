<!--
source: https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.environments/reauthorize
retrieved: 2026-12-10T19:41:47.400744+00:00
final_url: https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.environments/reauthorize
content_type: text/markdown
-->

# Method: environments.reauthorize

- [HTTP request](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.environments/reauthorize.md.txt#body.HTTP_TEMPLATE)
- [Path parameters](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.environments/reauthorize.md.txt#body.PATH_PARAMETERS)
- [Request body](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.environments/reauthorize.md.txt#body.request_body)
- [Response body](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.environments/reauthorize.md.txt#body.response_body)
- [Authorization scopes](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.environments/reauthorize.md.txt#body.aspect)
- [Try it!](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.environments/reauthorize.md.txt#try-it)

**Full name**: accounts.containers.environments.reauthorize

Re-generates the authorization code for a GTM Environment.

### HTTP request

`POST https://tagmanager.googleapis.com/tagmanager/v2/{path}:reauthorize`

### Path parameters

| Parameters ||
|---|---|
| `path` | `string` GTM Environment's API relative path. It takes the form `accounts/{account}/containers/{container}/environments/{environment}`. |

### Request body

The request body contains an instance of `Environment`.

### Response body

If successful, the response body contains an instance of `Environment`.

### Authorization scopes

Requires the following OAuth scope:

- `https://www.googleapis.com/auth/tagmanager.publish`

For more information, see the [OAuth 2.0 Overview](https://developers.google.com/identity/protocols/OAuth2).
