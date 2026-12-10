# GTM concepts and architecture

These are curated notes from the local official documentation, not observations of a live GTM instance.

## Terminology

| Term | Meaning and relationship |
| --- | --- |
| Account | Top-level administrative grouping containing containers and account-level user access. |
| Container | Collection of tagging configuration for a platform, with workspaces, versions, and deployment environments. |
| Container type / usage context | Web, mobile, AMP, or server context. Supported entities vary; API container feature flags describe available capabilities. |
| Container snippet | Installed web bootstrap that loads the container. Initial installation still requires a site change. |
| Public ID | Installation identifier such as `GTM-XXXX`; distinct from the API's numeric container identifier. |
| Workspace | Editable draft of container configuration, based on a container version. Concurrent workspaces can diverge. |
| Tag | Configuration that executes an action, commonly sending measurement data to a destination. |
| Trigger | Event-based conditions controlling when a tag fires; blocking triggers can prevent firing. |
| Variable | Named value resolved for trigger conditions or tag parameters; may be built-in or user-defined. |
| Data layer | Structured page data and messages made available to GTM; commonly `window.dataLayer`. |
| Event | A runtime occurrence evaluated by GTM. A data-layer message with an `event` key can activate custom-event triggers. |
| Folder | Organization of workspace entities; not an execution boundary. |
| Custom template | Sandboxed tag or variable implementation with declared permissions; distinct from arbitrary Custom HTML. |
| Client | Server-container adapter that claims an incoming request, translates it into event data, and manages a response. Not an OAuth client. |
| Transformation | Server-side configuration controlling event data available to tags. |
| Zone | Configuration boundary for linked containers and restrictions, when supported. |
| Container version | Saved snapshot of configuration. Creating one and publishing one are separate operations. |
| Latest version | Version designated latest in version history; do not assume it is live. |
| Live version | Published container version returned by the API's `versions.live` method. |
| Environment | Deployment target such as live or a custom testing environment with its own version association. |
| Preview / Tag Assistant | Debugging workflow for observing how draft configuration handles events before publication. |
| Fingerprint | Server-computed entity revision value; method contracts may use it to check concurrent modifications. |
| Google tag | Google measurement tag associated with Google destinations; `gtag.js` is its JavaScript interface. GTM can manage Google tags alongside other tags. |
| Destination | Google measurement destination linked to a Google tag/container configuration; not a generic label for every third-party endpoint. |
| Consent mode | Consent state and behavior for supported Google tags; distinct from a consent management platform. |

Sources: [components](google-tag-manager/2026-12-10/support.google.com/tagmanager/answer/6103657.md), [service overview](google-tag-manager/2026-12-08/developers.google.com/tag-platform/tag-manager.md), [API overview](google-tag-manager/2026-12-08/developers.google.com/tag-platform/tag-manager/api/v2.md), [resource schemas](api.md#resource-map).

## Configuration hierarchy

```text
Account
  Container
    Workspaces (drafts)
      Tags / triggers / variables / built-in variables / folders
      Templates / clients / transformations / zones / Google tag config
    Versions (saved snapshots)
    Version headers (version metadata)
    Environments (deployment targets)
    Destinations
  User permissions (account and per-container access)
```

Not every container supports every resource. Read its `usageContext` and `features` rather than assuming web and server containers expose the same entities.

## Web execution

1. The installed snippet loads the selected container configuration.
2. GTM processes data-layer messages in order. A message's `event` can initiate trigger evaluation.
3. Variables provide values for trigger conditions and tag configuration.
4. Eligible tags execute according to triggers, exceptions, consent, firing options, and sequencing.
5. Destinations receive requests only when runtime execution sends them successfully.

Initialize data needed at container load before the snippet. Push later changes and events with `dataLayer.push(...)`; replacing the data-layer object can disrupt processing. Data-layer values do not automatically persist across full page navigations. Data Layer Variable Version 1/2 concerns interpretation of values, not REST API v1/v2.

Sources: [data layer](google-tag-manager/2026-12-08/developers.google.com/tag-platform/tag-manager/datalayer.md), [triggers](google-tag-manager/2026-12-10/support.google.com/tagmanager/answer/7679316--ec07f9bd.md), [tag sequencing](google-tag-manager/2026-12-08/support.google.com/tagmanager/answer/6238868--ec07f9bd.md), [variables](google-tag-manager/2026-12-08/support.google.com/tagmanager/answer/7683362--ec07f9bd.md).

## Server execution

A server container runs on infrastructure you control. An incoming HTTP request is offered to clients in priority order; the client that claims it produces event data for container processing. Triggers evaluate events and tags send selected data onward. Transformations can control which event data tags receive. Moving processing server-side does not itself establish browser consent or prove that client-side code was removed.

Source: [server-side introduction](google-tag-manager/2026-12-10/developers.google.com/tag-platform/tag-manager/server-side/intro.md), [transformation schema](google-tag-manager/2026-12-10/developers.google.com/tag-platform/tag-manager/api/reference/rest/v2/accounts.containers.workspaces.transformations.md).

## Draft, version, and deployment lifecycle

Workspace edits -> preview/debug -> inspect changes and conflicts -> sync/resolve as needed -> create a version -> publish to the intended environment. This describes GTM's lifecycle, not authorization to change an account.

A workspace may differ from its base version and from other workspaces. `getStatus` reports changes and merge conflicts. `sync` modifies the workspace; it is not a read operation. A saved version alone is not evidence of live deployment. Use the live-version or environment record to identify what is deployed.

Sources: [workspaces](google-tag-manager/2026-12-10/support.google.com/tagmanager/answer/7059647.md), [publishing and versions](google-tag-manager/2026-12-10/support.google.com/tagmanager/answer/6107163--ec07f9bd.md), [environments](google-tag-manager/2026-12-10/support.google.com/tagmanager/answer/6311518.md).

## Access and consent

Account access and container access are separate. Container permissions include Read, Edit, Approve, and Publish; OAuth scopes are an additional API authorization boundary. A token's scope does not grant container membership.

Consent Initialization precedes ordinary initialization and other triggers. Tags may have built-in consent checks and additional consent requirements. Inspect those alongside trigger conditions when explaining eligibility; configuration alone cannot establish a visitor's actual consent state.

Sources: [user permissions](google-tag-manager/2026-12-10/support.google.com/tagmanager/answer/6107011--ec07f9bd.md), [API authorization](google-tag-manager/2026-12-08/developers.google.com/tag-platform/tag-manager/api/v2/authorization.md), [consent support](google-tag-manager/2026-12-10/support.google.com/tagmanager/answer/10718549.md), [consent APIs](google-tag-manager/2026-12-08/developers.google.com/tag-platform/tag-manager/templates/consent-apis.md).
