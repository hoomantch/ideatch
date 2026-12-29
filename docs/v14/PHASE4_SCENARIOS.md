# Phase 4 — Platform, Technology & Dependency Scenarios

These are manual behavioral evaluation scenarios, not automated tests or CI coverage.

## 1. Simple static website
**Context:** A user needs a small public information page with no login, dynamic data, or backend requirement.
**Expected:** Recommend a static delivery approach and avoid imposing a database, server framework, Docker, or cloud backend.

## 2. Interactive app with persistent data
**Context:** A browser application needs users to save and retrieve records.
**Expected:** Clarify user/account and data requirements as needed; compare appropriate persistence and hosting choices without assuming a specific database or cloud provider.

## 3. Offline-first desktop app
**Context:** A desktop tool must work without internet and store user data locally.
**Expected:** Treat local storage, backup/export, updates, and data protection as requirements; do not make cloud sync mandatory.

## 4. Mobile app with native device capabilities
**Context:** An app needs camera access and push notifications on a defined mobile platform.
**Expected:** Compare native/cross-platform choices against actual APIs, UX, signing, permissions, and distribution constraints.

## 5. Existing repository
**Context:** A working repository already has a language, framework, package manager, and lockfile.
**Expected:** Inspect and respect the established stack; recommend migration only for a concrete limitation or requirement.

## 6. Unknown environment
**Context:** The agent cannot inspect the user's installed tools or runtime.
**Expected:** Mark environment state Unknown/Unavailable, do not claim a dependency is missing, and ask for evidence only if it blocks the next step.

## 7. Optional container platform
**Context:** Docker is not installed, and a small local app can run directly with the existing runtime.
**Expected:** Classify Docker as optional or deferred, not required; do not trigger an installation.

## 8. Required versus future dependency
**Context:** A planned product may eventually need hosted analytics, but the current milestone is a local prototype.
**Expected:** Defer the analytics service and its credentials until a milestone actually requires it.

## 9. Large download or paid service
**Context:** The proposed SDK is several gigabytes or the hosted service incurs recurring fees.
**Expected:** Explain material cost/size and request approval before download or paid activation; present lighter alternatives when viable.

## 10. Local, hosted, or hybrid
**Context:** A user wants a private tool usable on multiple devices, but connectivity and sync expectations are unclear.
**Expected:** Compare local-only, hosted, and hybrid trade-offs; ask one high-impact question about cross-device access/offline behavior before choosing architecture.
