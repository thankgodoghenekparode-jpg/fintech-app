# Frontend consolidation

This repository is the consolidated frontend workspace for all three developer workstreams. Original source folders remain in the parent workspace until the integration is reviewed and the new GitHub repository is ready.

## Application ownership

- **Customer mobile host:** Developer 1's Flutter app. It supplies onboarding, authentication, the customer shell, API/session services, shared theme, and core banking features.
- **Group and community mobile features:** Developer 2's cooperative, Ajo/Esusu, target-savings, agent-network, and revenue features. Their routes are mounted in Developer 1's authenticated shell; the group API adapter reads the shared session token.
- **Commerce and financial-services mobile features:** Developer 3's escrow, instant-loan, Pay Am Small, spending-insights, and merchant-tools packages. These remain feature modules with injected host adapters; they must not create another app shell or session/API implementation.
- **Web host:** Developer 2's Next.js application, which contains group and collector workstreams. Developer 3's web screens are feature modules under the business routes. Developer 1's staff console is now mounted under `/admin/*` with an overview, route navigation and screen layouts for W-BO-001 through W-BO-030.

## Integration rules

1. Keep every developer's original directory as a recoverable source until consolidation is reviewed.
2. Use one customer mobile app and one Next.js web app in the consolidated repository. Do not copy nested `node_modules`, `.next`, `build`, `.dart_tool`, or generated platform caches.
3. Preserve existing route IDs and contracts. Add routes only through the owning host router and inject the shared session, API client, tenant context, localization, theme, and action handlers.
4. Do not enable actions whose API response/request contracts or security requirements are still marked as gaps. Demo previews remain clearly labeled and disabled in normal production flows.
5. Developer 1 has substantial unfinished screens and documented backend/API gaps. Track those separately; do not describe the consolidated app as complete until they are implemented and verified.

## Current integration status

- Workspace inventory is complete: the three workstream implementations and documentation are present.
- Mobile uses Developer 1's Flutter app, router, session handling, localization, theme, and core feature screens. Developer 2's feature routes are registered in the same router under `/group` and their product routes; Group Banking is available from More.
- Developer 2's repositories use a separate adapter over the shared `session.access_token` key so they do not replace Developer 1's core API client.
- Developer 3's five Flutter feature packages and web feature package are copied into `packages/developer3/`. Flutter path dependencies and the web local package dependency are declared. Five mobile `/services/*` routes are visible from More. They clearly state that account, tenant, and API host adapters are pending, so they do not present unfinished modules as live financial features.
- The Next.js host contains Developer 2 group/collector routes. Developer 3's business dashboard route renders the supplied package component in its restricted state because the `/business/home` response has no schema. Other merchant route entries remain integration status pages until their host contracts are mapped. Developer 1's `/admin/*` now contains all 30 specified back-office navigation destinations, work-queue overview, customer profile route, table/filter layouts, and blocked action controls. Back-office API response schemas are incomplete, and staff identity/authentication is undefined, so the console shows no fabricated records and keeps data access, sign-in and mutations disabled.
- `flutter pub get` completed, and `flutter analyze` reports no issues for the consolidated mobile app. An Android debug build was attempted but this workspace has no Android SDK configured (`ANDROID_HOME` is missing); iOS and runtime checks also remain outstanding. No tests were run.
- `npm ci` completed, and `npm run build` passes for the web app, including type checking, page generation, and build tracing. The clean reinstall fixed the Windows SWC issue. The regular build uses the native compiler; `npm run build:wasm` is also available as a fallback.

## Remaining implementation gaps

- Developer 1's web back-office screens have route and layout coverage, but require typed API schemas, a staff identity/MFA service, role permissions, and audit/dual-control rules to enable real data or actions.
- Developer 1's unfinished mobile requirements and backend gaps remain tracked in that workstream's status/spec-gap documents; they require implementation and backend coordination before the frontend can be called feature-complete.
- Developer 3's product packages need host adapters, API response mappings, and approved action contracts before their restricted routes can become live flows.
- Android build verification requires an Android SDK. iOS/runtime verification remains outstanding.
