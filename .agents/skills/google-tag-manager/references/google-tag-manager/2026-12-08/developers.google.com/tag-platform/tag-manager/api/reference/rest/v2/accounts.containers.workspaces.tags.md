<!--
source: https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.workspaces.tags
retrieved: 2026-12-08T16:54:15.429867+00:00
final_url: https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.workspaces.tags
content_type: text/markdown
-->

# REST Resource: accounts.containers.workspaces.tags

- [Resource: Tag](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.workspaces.tags.md.txt#Tag)
  - [JSON representation](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.workspaces.tags.md.txt#Tag.SCHEMA_REPRESENTATION)
  - [SetupTag](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.workspaces.tags.md.txt#Tag.SetupTag)
    - [JSON representation](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.workspaces.tags.md.txt#Tag.SetupTag.SCHEMA_REPRESENTATION)
  - [TeardownTag](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.workspaces.tags.md.txt#Tag.TeardownTag)
    - [JSON representation](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.workspaces.tags.md.txt#Tag.TeardownTag.SCHEMA_REPRESENTATION)
  - [TagFiringOption](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.workspaces.tags.md.txt#Tag.TagFiringOption)
  - [ConsentSetting](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.workspaces.tags.md.txt#Tag.ConsentSetting)
    - [JSON representation](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.workspaces.tags.md.txt#Tag.ConsentSetting.SCHEMA_REPRESENTATION)
  - [ManualConsentOption](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.workspaces.tags.md.txt#Tag.ManualConsentOption)
- [Methods](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.workspaces.tags.md.txt#METHODS_SUMMARY)

## Resource: Tag

Represents a Google Tag Manager Tag.

| JSON representation |
|---|
| ``` { "path": string, "accountId": string, "containerId": string, "workspaceId": string, "tagId": string, "name": string, "type": string, "liveOnly": boolean, "priority": { object (`Parameter`) }, "notes": string, "scheduleStartMs": string, "scheduleEndMs": string, "parameter": [ { object (`Parameter`) } ], "fingerprint": string, "firingTriggerId": [ string ], "blockingTriggerId": [ string ], "setupTag": [ { object (`SetupTag`) } ], "teardownTag": [ { object (`TeardownTag`) } ], "parentFolderId": string, "tagFiringOption": enum (`TagFiringOption`), "tagManagerUrl": string, "paused": boolean, "monitoringMetadata": { object (`Parameter`) }, "monitoringMetadataTagNameKey": string, "consentSettings": { object (`ConsentSetting`) } } ``` |

| Fields ||
|---|---|
| `path` | `string` GTM Tag's API relative path. |
| `accountId` | `string` GTM Account ID. |
| `containerId` | `string` GTM Container ID. |
| `workspaceId` | `string` GTM Workspace ID. |
| `tagId` | `string` The Tag ID uniquely identifies the GTM Tag. |
| `name` | `string` Tag display name. |
| `type` | `string` GTM Tag Type. |
| `liveOnly` | `boolean` If set to true, this tag will only fire in the live environment (e.g. not in preview or debug mode). |
| `priority` | ``object (`Parameter`)`` User defined numeric priority of the tag. Tags are fired asynchronously in order of priority. Tags with higher numeric value fire first. A tag's priority can be a positive or negative value. The default value is 0. |
| `notes` | `string` User notes on how to apply this tag in the container. |
| `scheduleStartMs` | `string (int64 format)` The start timestamp in milliseconds to schedule a tag. |
| `scheduleEndMs` | `string (int64 format)` The end timestamp in milliseconds to schedule a tag. |
| `parameter[]` | ``object (`Parameter`)`` The tag's parameters. |
| `fingerprint` | `string` The fingerprint of the GTM Tag as computed at storage time. This value is recomputed whenever the tag is modified. |
| `firingTriggerId[]` | `string` Firing trigger IDs. A tag will fire when any of the listed triggers are true and all of its `blockingTriggerIds` (if any specified) are false. |
| `blockingTriggerId[]` | `string` Blocking trigger IDs. If any of the listed triggers evaluate to true, the tag will not fire. |
| `setupTag[]` | ``object (`SetupTag`)`` The list of setup tags. Currently we only allow one. |
| `teardownTag[]` | ``object (`TeardownTag`)`` The list of teardown tags. Currently we only allow one. |
| `parentFolderId` | `string` Parent folder id. |
| `tagFiringOption` | ``enum (`TagFiringOption`)`` Option to fire this tag. |
| `tagManagerUrl` | `string` Auto generated link to the tag manager UI |
| `paused` | `boolean` Indicates whether the tag is paused, which prevents the tag from firing. |
| `monitoringMetadata` | ``object (`Parameter`)`` A map of key-value pairs of tag metadata to be included in the event data for tag monitoring. Notes: - This parameter must be type <br /> `MAP` . - Each parameter in the map are type <br /> `TEMPLATE` , however cannot contain variable references. <br /> |
| `monitoringMetadataTagNameKey` | `string` If non-empty, then the tag display name will be included in the monitoring metadata map using the key specified. |
| `consentSettings` | ``object (`ConsentSetting`)`` Consent settings of a tag. |

### SetupTag

Represents a reference to atag that fires before another tag in order to set up dependencies.

| JSON representation |
|---|
| ``` { "tagName": string, "stopOnSetupFailure": boolean } ``` |

| Fields ||
|---|---|
| `tagName` | `string` The name of the setup tag. |
| `stopOnSetupFailure` | `boolean` If true, fire the main tag if and only if the setup tag fires successfully. If false, fire the main tag regardless of setup tag firing status. |

### TeardownTag

Represents a tag that fires after another tag in order to tear down dependencies.

| JSON representation |
|---|
| ``` { "tagName": string, "stopTeardownOnFailure": boolean } ``` |

| Fields ||
|---|---|
| `tagName` | `string` The name of the teardown tag. |
| `stopTeardownOnFailure` | `boolean` If true, fire the teardown tag if and only if the main tag fires successfully. If false, fire the teardown tag regardless of main tag firing status. |

### TagFiringOption

| Enums ||
|---|---|
| `tagFiringOptionUnspecified` |   |
| `unlimited` | Tag can be fired multiple times per event. |
| `oncePerEvent` | Tag can only be fired per event but can be fired multiple times per load (e.g., app load or page load). |
| `oncePerLoad` | Tag can only be fired per load (e.g., app load or page load). |

### ConsentSetting

| JSON representation |
|---|
| ``` { "consentStatus": enum (`ManualConsentOption`), "consentType": { object (`Parameter`) } } ``` |

| Fields ||
|---|---|
| `consentStatus` | ``enum (`ManualConsentOption`)`` The tag's consent status. If set to NEEDED, the runtime will check that the consent types specified by the `consentType` field have been granted. |
| `consentType` | ``object (`Parameter`)`` The type of consents to check for during tag firing if in the consent NEEDED state. This parameter must be of type `LIST` where each list item is of type `STRING` . |

### ManualConsentOption

| Enums ||
|---|---|
| `notSet` | Default value where user has not specified any setting on it. |
| `notNeeded` | Tag doesn't require any additional consent settings. |
| `needed` | Tag requires additional consent settings. |

| ## Methods ||
|---|---|
| ### `create` | Creates a GTM Tag. |
| ### `delete` | Deletes a GTM Tag. |
| ### `get` | Gets a GTM Tag. |
| ### `list` | Lists all GTM Tags of a Container. |
| ### `revert` | Reverts changes to a GTM Tag in a GTM Workspace. |
| ### `update` | Updates a GTM Tag. |
