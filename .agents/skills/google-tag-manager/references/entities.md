# Google Tag Manager entity glossary

These definitions paraphrase Google’s documentation. Each row links to the bundled schema and the official REST v2 resource. See the [resource map](api.md#resource-map) for methods and [browser URLs](browser-urls.md) for navigation.

An **account** owns **containers**. A container has editable **workspaces**, saved **versions**, and deployment **environments**. To answer “what is running?”, identify the environment and its version before inspecting the configuration.

## Ownership and access

| Entity | Definition | Google documentation |
| --- | --- | --- |
| **Account** | Top-level administrative group that owns containers and controls account access. | [`Account`](google-tag-manager/2026-12-10/developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.md) · [Google](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts) |
| **User permission** | A user’s account access and per-container permissions. Check both levels when explaining what someone can do. | [`UserPermission`](google-tag-manager/2026-12-10/developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.user_permissions.md) · [Google](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.user_permissions) |
| **Container** | Collection of tagging configuration for a particular platform. Check `usageContext` and `features` to see which entities it supports. | [`Container`](google-tag-manager/2026-12-10/developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.md) · [Google](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers) |
| **Destination** | A receiving product or property linked to a Google tag. `destinationId` identifies the destination and `destinationLinkId` identifies the link. | [`Destination`](google-tag-manager/2026-12-10/developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.destinations.md) · [Google](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.destinations) |

## Drafts and deployment

| Entity | Definition | Google documentation |
| --- | --- | --- |
| **Workspace** | An editable draft of a container. Separate workspaces let people develop changes independently before creating a version. | [`Workspace`](google-tag-manager/2026-12-10/developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.workspaces.md) · [Google](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.workspaces) |
| **Container version** | A saved snapshot of container configuration. Saving a version does not publish it. Use `versions.live` to identify the live version. | [`ContainerVersion`](google-tag-manager/2026-12-10/developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.versions.md) · [Google](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.versions) |
| **Version header** | Summary of a saved version with its ID, name, and entity counts. Read the full version to inspect individual configurations. | [`ContainerVersionHeader`](google-tag-manager/2026-12-10/developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.version_headers.md) · [Google](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.version_headers) |
| **Environment** | A deployment target, such as staging or production. Check which version the target serves when investigating deployed behavior. | [`Environment`](google-tag-manager/2026-12-10/developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.environments.md) · [Google](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.environments) |

## Workspace configuration

| Entity | Definition | Google documentation |
| --- | --- | --- |
| **Tag** | An action GTM can run, such as sending an event to Analytics. Its configuration specifies the type, parameters, and firing or blocking triggers. | [`Tag`](google-tag-manager/2026-12-08/developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.workspaces.tags.md) · [Google](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.workspaces.tags) |
| **Trigger** | Listens for an event and evaluates conditions. A tag can reference triggers to fire or to block firing. | [`Trigger`](google-tag-manager/2026-12-08/developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.workspaces.triggers.md) · [Google](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.workspaces.triggers) |
| **User-defined variable** | A named value resolved from a configured source, such as a data layer key. Triggers can test it and tags can use it as a parameter. | [`Variable`](google-tag-manager/2026-12-08/developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.workspaces.variables.md) · [Google](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.workspaces.variables) |
| **Built-in variable** | A predefined variable with fixed behavior, such as Page URL. Enable it by type to make its value available in the workspace. | [`BuiltInVariable`](google-tag-manager/2026-12-10/developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.workspaces.built_in_variables.md) · [Google](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.workspaces.built_in_variables) |
| **Folder** | Groups items for organization. Folder membership does not control when a tag fires. | [`Folder`](google-tag-manager/2026-12-10/developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.workspaces.folders.md) · [Google](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.workspaces.folders) |
| **Custom template** | A reusable definition for creating configured instances, such as tags or variables. `templateData` holds the template and `galleryReference` identifies its gallery source when present. | [`CustomTemplate`](google-tag-manager/2026-12-10/developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.workspaces.templates.md) · [Google](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.workspaces.templates) |
| **Google tag configuration** | Workspace settings for a Google tag, represented by a configuration type and parameters. Use `gtagConfigId` to identify the configuration. | [`GtagConfig`](google-tag-manager/2026-12-10/developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.workspaces.gtag_config.md) · [Google](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.workspaces.gtag_config) |
| **Zone** | Links child containers to a parent. Boundaries determine when the zone is active and type restrictions limit what can run in it. | [`Zone`](google-tag-manager/2026-12-10/developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.workspaces.zones.md) · [Google](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.workspaces.zones) |

## Server-side processing

| Entity | Definition | Google documentation |
| --- | --- | --- |
| **Client** | In a server container, claims an incoming request, creates event data for processing, and manages the response. An OAuth client serves a separate authentication role. | [`Client`](google-tag-manager/2026-12-10/developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.workspaces.clients.md) · [Google](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.workspaces.clients) |
| **Transformation** | A server-side rule that changes which event data reaches selected tags, for example by excluding a field before a tag reads it. | [`Transformation`](google-tag-manager/2026-12-10/developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.workspaces.transformations.md) · [Google](https://developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.workspaces.transformations) |

## How entities work together

A web page pushes a **message** into the **data layer**, the structure that holds event information and values for GTM. An **event** is an occurrence such as a purchase. For example, a message with `event` set to `purchase` and `value` set to `42` can activate a custom event trigger. A data layer variable reads `value`, and a tag can send it as a parameter. Inspect runtime evidence separately to confirm delivery.

- **Web components** — [bundled explanation](google-tag-manager/2026-12-10/support.google.com/tagmanager/answer/6103657.md) · [Google Help](https://support.google.com/tagmanager/answer/6103657)
- **Server request processing** — [bundled introduction](google-tag-manager/2026-12-10/developers.google.com/tag-platform/tag-manager/server-side/intro.md) · [Google Developers](https://developers.google.com/tag-platform/tag-manager/server-side/intro)

In the API, `Entity` has a narrower meaning. It wraps a workspace item and its `changeStatus` in responses such as workspace status. Inspect the populated field (for example, `tag` or `trigger`) to identify the item. See the [bundled discovery schemas](google-tag-manager/2026-12-10/tagmanager.googleapis.com/discovery-v2.md) and [Google’s discovery document](https://tagmanager.googleapis.com/$discovery/rest?version=v2).
