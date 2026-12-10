# Reference summary

- Platform: Google Tag Manager web containers and Google tag (`gtag.js`).
- Reference date: 2026-12-08.
- Sources: Google for Developers, Google Tag Manager Help, web.dev, and Google's `google-api-javascript-client` repository.
- Inventory: 47 documentation pages and 2 documentation indexes.

| Interface or subject | Captured scope | Reference |
| --- | --- | --- |
| Web JavaScript | GTM installation snippet; `gtag()` configuration, event, get, set, consent, routing, callbacks and timeouts | [Google tag API](developers.google.com/tag-platform/gtagjs/reference.md), [parameters](developers.google.com/tag-platform/gtagjs/reference/parameters.md) |
| Data layer | Initialization; processing order; events and variables; persistence; renaming; custom `set`, `get`, `reset` methods | [Complete data layer guide](developers.google.com/tag-platform/tag-manager/datalayer.md) |
| Data layer variables | Version 1 and Version 2 interpretation, nested names, variable types | [Variable reference](support.google.com/tagmanager/answer/7683362--ec07f9bd.md) |
| Script execution | Custom HTML; triggers; firing priority; sequencing; firing frequency; template `injectScript`, queues, data layer access, callbacks and storage | [Template APIs](developers.google.com/tag-platform/tag-manager/templates/api.md), [tag sequencing](support.google.com/tagmanager/answer/6238868--ec07f9bd.md) |
| Template development | Sandboxed JavaScript, standard library, permissions, policies, conversion, style, tests, consent APIs | [Templates](developers.google.com/tag-platform/tag-manager/templates.md) |
| Page performance | Core Web Vitals, tag types, script injection, triggers, variables, container size, duplicates, audits, Lighthouse and DevTools analysis | [Tag best practices](web.dev/articles/tag-best-practices.md), [identify slow third-party JavaScript](web.dev/articles/identify-slow-third-party-javascript.md.md) |
| Management API | REST v2; JavaScript client examples; authorization; tag, trigger and variable schemas; API request performance | [Developer guide](developers.google.com/tag-platform/tag-manager/api/v2/devguide.md), [client reference](raw.githubusercontent.com/google/google-api-javascript-client/master/docs/reference.md) |
| Security and consent | Content Security Policy and consent ordering | [CSP](developers.google.com/tag-platform/security/guides/csp.md), [consent](developers.google.com/tag-platform/security/guides/consent.md) |

## Version and compatibility notes

- Management API: `v2`. Browser runtime documentation does not specify a pinned GTM or `gtag.js` package release; this is a dated documentation snapshot.
- Data Layer Variable Version 1/2 describes variable interpretation. It is separate from management API v2.
- Template `require()` loads GTM sandbox APIs. See the captured sandbox and standard-library references for supported JavaScript features.
- Google's linked browser client (`gapi`) repository was archived on 2026-04-18, as shown in the [captured repository page](github.com/google/google-api-javascript-client.md). Its documentation and the GTM JavaScript examples are preserved as published. No client package version is asserted.
- Management API request-performance guidance is separate from browser page-performance guidance; both are indexed explicitly.
- No container export, runtime script, or performance measurement was supplied or captured.

## Capture notes

- Developer documentation and web.dev supplied native Markdown. Google Support and the client repository landing page supplied HTML.
- Root `/llms.txt` checks and the web.dev article index are recorded in [Source URLs](SOURCE_URLS.md). Only topic-relevant article-index links were selected.
- The developer `/tag-manager/web` URL redirects to Google's web-container setup help. The `/gtagjs/install` URL redirects to the Google tag setup page.
- The requested management API `/api/reference/rest/v2` landing URL returned HTTP 404. The v2 overview and individual tag, trigger and variable resource references were captured.
