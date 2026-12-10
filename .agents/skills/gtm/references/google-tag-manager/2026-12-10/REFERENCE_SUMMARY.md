# Reference summary

- Platform: Google Tag Manager service and management REST API `v2`.
- Capture date: 2026-12-10.
- Official sources: Google for Developers, Google Tag Manager Help, and the Google API Discovery service.
- Discovery revision: `20261207`; 18 resources, 106 methods, 72 schemas.
- This is an additive supplement to the moved 2026-12-08 bundle, not a refresh. The three existing tag/trigger/variable resource pages and existing API guides remain in that bundle only.

## Knowledge coverage

- Accounts, containers, platform contexts, tags, triggers, variables, workspaces, versions, environments, permissions, preview, publishing, consent, and server-side request handling.
- Complete v2 resource and method documentation: HTTP templates, path/query parameters, request and response bodies, OAuth scopes, and shared schemas.
- API quota guide: 10,000 requests/project/day, 0.25 QPS/project (25 requests/100 seconds), midnight PST daily reset, as documented at capture time.
- Curated routing and interpretation live in `../../concepts.md` and `../../api.md`.

## Version and compatibility

GTM is a hosted service; these pages do not establish a fixed browser runtime release. REST v2, Data Layer Variable Version 1/2, mobile SDK versions, and the discovery revision are distinct version concepts. Scope requirements and available container features vary by method and context.

## Capture notes

Developer pages supplied native Markdown. Support pages supplied HTML converted with reference-mirror's renderer. Source URLs, final redirect URLs, retrieval times, and content types remain in each page's metadata. The discovery response is preserved as JSON inside a Markdown code block.

`https://developers.google.com/llms.txt` returned HTTP 404. `https://support.google.com/llms.txt` redirected to an HTML support homepage, not a documentation index. No relevant machine-readable index was available at either root. The discovery host supplied the structured API document directly.

An exploratory Support URL `https://support.google.com/tagmanager/answer/6107324?hl=en` returned HTTP 404 and was not captured. All discovery-listed v2 resource/method documentation was captured successfully. No live GTM state has been inspected.

## Documentation-index checks

- https://developers.google.com/llms.txt: HTTP 404.
- https://support.google.com/llms.txt: redirects to an HTML homepage; not a documentation index.
- https://tagmanager.googleapis.com/llms.txt: HTTP 404.
