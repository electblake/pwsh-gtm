<!--
source: https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.destinations
retrieved: 2026-12-10T19:41:47.025954+00:00
final_url: https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.destinations
content_type: text/markdown
-->

# REST Resource: accounts.containers.destinations

- [Resource: Destination](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.destinations.md.txt#Destination)
  - [JSON representation](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.destinations.md.txt#Destination.SCHEMA_REPRESENTATION)
- [Methods](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.destinations.md.txt#METHODS_SUMMARY)

## Resource: Destination

Represents a Google Tag Destination.

| JSON representation |
|---|
| ``` { "path": string, "accountId": string, "containerId": string, "destinationLinkId": string, "destinationId": string, "name": string, "fingerprint": string, "tagManagerUrl": string } ``` |

| Fields ||
|---|---|
| `path` | `string` Destination's API relative path. |
| `accountId` | `string` GTM Account ID. |
| `containerId` | `string` GTM Container ID. |
| `destinationLinkId` | `string` The Destination link ID uniquely identifies the Destination. |
| `destinationId` | `string` Destination ID. |
| `name` | `string` Destination display name. |
| `fingerprint` | `string` The fingerprint of the Google Tag Destination as computed at storage time. This value is recomputed whenever the destination is modified. |
| `tagManagerUrl` | `string` Auto generated link to the tag manager UI. |

| ## Methods ||
|---|---|
| ### `get (deprecated)` | Gets a Destination. |
| ### `link (deprecated)` | Adds a Destination to this Container and removes it from the Container to which it is currently linked. |
| ### `list` | Lists all Destinations linked to a GTM Container. |
