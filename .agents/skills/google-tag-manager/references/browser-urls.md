# Google Tag Manager browser URLs

Observed in the signed-in [GTM Accounts UI](https://tagmanager.google.com/#/home) on December 10, 2026, using web and server containers. These patterns come from visible links and address-bar routes. They can change independently of the REST API. All example resource IDs are fictional.

## Build a link in the in-app browser

1. Reuse the signed-in GTM tab. Keep everything before `#` exactly as shown, including `?authuser=1` if present. This selects a Google sign-in within that browser session. The GTM account ID comes later.
2. Replace the fragment beginning at `#`. From `#/home`, open the requested container under its account. Its link supplies the numeric account and container IDs. GTM then resolves a workspace. Check its name and select the requested workspace before copying its ID.
3. Prefer a visible destination link. For a direct lookup, combine a route below with known IDs from that container, workspace, or a matching module result. Verify the resulting URL, container, workspace or version, and entity name on screen. If the destination differs, navigate from the visible parent list. Never probe neighboring IDs.

## Decode a workspace URL

`https://tagmanager.google.com/?authuser=1#/container/accounts/100/containers/200/workspaces/30/tags/41`

| Part | Meaning |
| --- | --- |
| `https://tagmanager.google.com/?authuser=1` | Browser origin and session selector in this example |
| `#/container` | Workspace area of the GTM web app |
| `/accounts/100` | GTM account ID `{A}` |
| `/containers/200` | Numeric container ID `{C}`. The public `GTM-…` code cannot go here. |
| `/workspaces/30` | Workspace ID `{W}` for this draft |
| `/tags/41` | Collection and tag ID within the selected workspace |

The container link on Accounts ends at `#/container/accounts/{A}/containers/{C}`. Append `/workspaces/{W}` for Overview. Append one suffix below to that Overview route. On web containers, **Show more** can reveal additional sidebar links.

| Page | List or page suffix | Observed detail suffix |
| --- | --- | --- |
| Web settings | `/config` | — |
| Tags | `/tags` | `/tags/{tagId}` |
| Triggers | `/triggers` | `/triggers/{triggerId}` |
| User-defined variables | `/variables` | `/variables/{variableId}` |
| Folders | `/folders` | — |
| Templates | `/templates` | — |
| Server clients | `/clients` | `/clients/{clientId}` |
| Server transformations | `/transformations` | — |

A dash means only the page link was observed. Open the item through the UI to discover its actual route. For example, to move from tag 41 to its linked trigger 52, replace `/tags/41` with `/triggers/52` and keep the workspace prefix.

## Versions and Admin

Replace the **entire fragment** when switching areas. The query after `#` belongs to the GTM route. In the observed links, `containerDraftId` matched the active workspace ID. A saved version has its own ID `{V}`.

| Destination | Fragment |
| --- | --- |
| Versions list | `#/versions/accounts/{A}/containers/{C}/versions?containerDraftId={W}` |
| Saved version | `#/versions/accounts/{A}/containers/{C}/versions/{V}` |
| Admin | `#/admin/?accountId={A}&containerId={C}&containerDraftId={W}` |
| Account settings | `#/admin/accounts/{A}?containerId={C}&containerDraftId={W}` |
| Account activity | `#/admin/accounts/{A}/activities?containerId={C}&containerDraftId={W}` |
| Container settings | `#/admin/accounts/{A}/containers/{C}?containerDraftId={W}` |
| Container activity | `#/admin/accounts/{A}/containers/{C}/activities?containerDraftId={W}` |
| Install Google Tag Manager | `#/admin/accounts/{A}/containers/{C}/install?containerDraftId={W}` |
| Tag coverage | `#/admin/accounts/{A}/containers/{C}/coverageSummary?containerDraftId={W}` |
| External account links | `#/admin/accounts/{A}/containers/{C}/links?containerDraftId={W}` |

For example, `https://tagmanager.google.com/?authuser=1#/versions/accounts/100/containers/200/versions/7` opens saved version 7. Check the Versions list for the live marker before describing it as published.

With the same sign-in and workspace, Admin is `https://tagmanager.google.com/?authuser=1#/admin/?accountId=100&containerId=200&containerDraftId=30`.
