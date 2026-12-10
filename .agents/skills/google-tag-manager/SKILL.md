---
name: google-tag-manager
description: Explain Google Tag Manager terminology, architecture, container behavior, and REST API v2 using bundled official references. Use for GTM configuration analysis and API planning; live API access is not implemented.
---

# Google Tag Manager

Use the local references to explain GTM and plan how to inspect its configuration. This skill currently supplies documentation, not an authenticated API client.

## Read by task

- Start with [concepts and architecture](references/concepts.md) for terminology, object relationships, web/server execution, data layer behavior, publishing, permissions, and consent.
- Read [API knowledge and resource map](references/api.md) for REST paths, identifiers, schemas, OAuth scopes, pagination, fingerprints, quotas, and the distinction between live and workspace configuration.
- For exact fields and method contracts, follow the API resource map into the mirrors. The [v2 discovery document](references/google-tag-manager/2026-12-10/tagmanager.googleapis.com/discovery-v2.md) contains all method and schema definitions.
- For browser tagging, template APIs, CSP, and performance, use the [original reference index](references/google-tag-manager/2026-12-08/REFERENCE_INDEX.md).
- For the additional service and API pages, use the [supplement index](references/google-tag-manager/2026-12-10/REFERENCE_INDEX.md).

Read only the pages relevant to the question. Cite the bundled source path and its official source URL when grounding a substantive claim. Each mirror retains source and retrieval metadata.

## Interpretation

- Separate management configuration from observed runtime behavior. A configured tag or firing trigger does not prove a tag fired or that a destination received an event.
- Distinguish a workspace draft, latest version, published live version, and a custom environment's version. Identify which one the question concerns.
- A public `GTM-...` container ID is not the numeric API `containerId`; use resource `path` fields and the relevant method contract.
- Keep Google Tag Manager, the Google tag (`gtag.js`), Google Analytics, and Google Publisher Tag distinct.
- Do not infer account IDs, container contents, permissions, deployment state, or consent settings from these generic references. No instance data has been captured.

## Scope and provenance

The bundled references contain a December 8, 2026 snapshot and a December 10 supplement that adds missing sources without recapturing existing pages. REST API version: `v2`; captured discovery revision: `20261207`. GTM itself has no pinned runtime release in this documentation set.

Authentication, credential storage, API transport, and live instance operations remain undecided. Do not select or configure an API interaction mechanism merely because this skill is invoked.
