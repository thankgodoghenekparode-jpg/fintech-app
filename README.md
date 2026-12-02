# Sixth Bank Frontend

Consolidated frontend workspace for Developers 1, 2, and 3. The original workstream folders in the parent workspace remain unchanged as source backups.

## Applications

- `mobile/` is the customer Flutter app. It uses Developer 1's core-banking app, onboarding, session security, and shell. Developer 2's group and community features are registered in the same router. Developer 3's Flutter product packages live under `packages/developer3/`, with `/services/*` entry routes; adapter-backed feature screens remain pending.
- `web/` is the Next.js app. It contains Developer 2's group and collector routes, a restricted Developer 3 business dashboard, merchant integration status pages, and Developer 1's `/admin/*` staff console layouts for all 30 specified back-office destinations.
- `packages/developer3/` contains the merchant-tools, escrow, instant-loan, Pay Am Small, spending-insights, and web feature packages.
- `docs/FRONTEND_INTEGRATION.md` tracks the consolidation architecture and remaining work.

## Run locally

Mobile, from `mobile/`:

```powershell
flutter pub get
flutter run --dart-define=API_BASE_URL=<backend-base-url>
```

Web, from `web/`:

```powershell
npm install
npm run dev
```

The web root (`/`) is a directory for navigating all currently available web workspaces and their screens. The mobile app is a separate Flutter app and must be run on a device or emulator. The mobile app requires a backend implementing the documented APIs. The Developer 3 business dashboard mounts the supplied package UI in a restricted state because the backend response schema is undocumented. Other merchant route entries show integration status; they do not display sample financial data or submit actions. Back-office routes likewise keep authentication, data and state-changing controls disabled until staff auth, response schemas and authorization rules are specified.

## Completion status

The shared mobile route merge is integrated and passes `flutter analyze`; an Android build is blocked because no Android SDK is configured, and no tests were run. The Next.js app passes `npm run build`. Developer 1's back-office screen layouts are present, but real staff workflows, API-backed records and unfinished mobile features remain follow-up work. Developer 3's packages require approved host adapters and API response mappings before production screens or actions can be enabled. See each workstream's `IMPLEMENTATION_STATUS.md`, `SPEC_GAPS.md`, and `INTEGRATION_NOTES.md` before treating any feature as ready.
