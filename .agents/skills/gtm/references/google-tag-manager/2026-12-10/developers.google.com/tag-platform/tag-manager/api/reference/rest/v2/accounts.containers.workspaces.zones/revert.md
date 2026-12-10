<!--
source: https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.workspaces.zones/revert
retrieved: 2026-12-10T19:41:51.709352+00:00
final_url: https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.workspaces.zones/revert
content_type: text/markdown
-->

# Method: zones.revert

- [HTTP request](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.workspaces.zones/revert.md.txt#body.HTTP_TEMPLATE)
- [Path parameters](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.workspaces.zones/revert.md.txt#body.PATH_PARAMETERS)
- [Query parameters](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.workspaces.zones/revert.md.txt#body.QUERY_PARAMETERS)
- [Request body](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.workspaces.zones/revert.md.txt#body.request_body)
- [Response body](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.workspaces.zones/revert.md.txt#body.response_body)
  - [JSON representation](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.workspaces.zones/revert.md.txt#body.RevertZoneResponse.SCHEMA_REPRESENTATION)
- [Authorization scopes](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.workspaces.zones/revert.md.txt#body.aspect)
- [Try it!](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.workspaces.zones/revert.md.txt#try-it)

**Full name**: accounts.containers.workspaces.zones.revert

Reverts changes to a GTM Zone in a GTM Workspace.

### HTTP request

`POST https://tagmanager.googleapis.com/tagmanager/v2/{path}:revert`

### Path parameters

| Parameters ||
|---|---|
| `path` | `string` GTM Zone's API relative path. It takes the form `accounts/{account}/containers/{container}/workspaces/{workspace}/zones/{zone}`. |

### Query parameters

| Parameters ||
|---|---|
| `fingerprint` | `string` When provided, this fingerprint must match the fingerprint of the zone in storage. |

### Request body

The request body must be empty.

### Response body

The result of reverting a zone in a workspace.

If successful, the response body contains data with the following structure:

| JSON representation |
|---|
| ``` { "zone": { object (`Zone`) } } ``` |

| Fields ||
|---|---|
| `zone` | ``object (`Zone`)`` Zone as it appears in the latest container version since the last workspace synchronization operation. If no zone is present, that means the zone was deleted in the latest container version. |

### Authorization scopes

Requires the following OAuth scope:

- `https://www.googleapis.com/auth/tagmanager.edit.containers`

For more information, see the [OAuth 2.0 Overview](https://developers.google.com/identity/protocols/OAuth2).
