<!--
source: https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.user_permissions
retrieved: 2026-12-10T19:41:52.960098+00:00
final_url: https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.user_permissions
content_type: text/markdown
-->

# REST Resource: accounts.user_permissions

- [Resource: UserPermission](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.user_permissions.md.txt#UserPermission)
  - [JSON representation](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.user_permissions.md.txt#UserPermission.SCHEMA_REPRESENTATION)
- [AccountAccess](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.user_permissions.md.txt#AccountAccess)
  - [JSON representation](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.user_permissions.md.txt#AccountAccess.SCHEMA_REPRESENTATION)
- [AccountPermission](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.user_permissions.md.txt#AccountPermission)
- [ContainerAccess](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.user_permissions.md.txt#ContainerAccess)
  - [JSON representation](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.user_permissions.md.txt#ContainerAccess.SCHEMA_REPRESENTATION)
- [ContainerPermission](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.user_permissions.md.txt#ContainerPermission)
- [Methods](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.user_permissions.md.txt#METHODS_SUMMARY)

## Resource: UserPermission

Represents a user's permissions to an account and its container.

| JSON representation |
|---|
| ``` { "path": string, "accountId": string, "emailAddress": string, "accountAccess": { object (`AccountAccess`) }, "containerAccess": [ { object (`ContainerAccess`) } ] } ``` |

| Fields ||
|---|---|
| `path` | `string` GTM UserPermission's API relative path. |
| `accountId` | `string` The Account ID uniquely identifies the GTM Account. |
| `emailAddress` | `string` User's email address. |
| `accountAccess` | ``object (`AccountAccess`)`` GTM Account access permissions. |
| `containerAccess[]` | ``object (`ContainerAccess`)`` GTM Container access permissions. |

## AccountAccess

Defines the Google Tag Manager Account access permissions.

| JSON representation |
|---|
| ``` { "permission": enum (`AccountPermission`) } ``` |

| Fields ||
|---|---|
| `permission` | ``enum (`AccountPermission`)`` Whether the user has no access, user access, or admin access to an account. |

## AccountPermission

| Enums ||
|---|---|
| `accountPermissionUnspecified` |   |
| `noAccess` |   |
| `user` |   |
| `admin` |   |

## ContainerAccess

Defines the Google Tag Manager Container access permissions.

| JSON representation |
|---|
| ``` { "containerId": string, "permission": enum (`ContainerPermission`) } ``` |

| Fields ||
|---|---|
| `containerId` | `string` GTM Container ID. |
| `permission` | ``enum (`ContainerPermission`)`` List of Container permissions. |

## ContainerPermission

| Enums ||
|---|---|
| `containerPermissionUnspecified` |   |
| `noAccess` |   |
| `read` |   |
| `edit` |   |
| `approve` |   |
| `publish` |   |

| ## Methods ||
|---|---|
| ### `create` | Creates a user's Account \& Container access. |
| ### `delete` | Removes a user from the account, revoking access to it and all of its containers. |
| ### `get` | Gets a user's Account \& Container access. |
| ### `list` | List all users that have access to the account along with Account and Container user access granted to each of them. |
| ### `update` | Updates a user's Account \& Container access. |
