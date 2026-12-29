# Project Profiles

Use a profile to surface project-specific concerns, not to force a technology choice. A project may combine profiles. Select only the checks relevant to its actual scope.

## Shared classification

Record:
- **Type:** primary profile and any secondary profiles.
- **Complexity:** small / medium / large, based on interacting components and integration count.
- **Risk:** low / medium / high, based on impact and reversibility.
- **Delivery target:** prototype / MVP / production / internal tool.
- **Constraints:** platform, budget, offline needs, performance, data sensitivity, accessibility, maintainers.

Complexity and risk are separate. A small app handling sensitive data can still require the Critical workflow.

## Web application

Consider:
- User journeys, responsive behavior, keyboard access, semantic HTML, and loading/empty/error states.
- Authentication and authorization boundaries; never trust client-side checks alone.
- Input validation, output encoding, CSRF/CORS policy where applicable, rate limiting, and secure headers.
- API contracts, browser support, observability, deployment rollback, and data migration.
- Core user-journey tests plus unit/integration checks.

## Backend / API / service

Consider:
- API contract and versioning, validation, authentication/authorization, and error semantics.
- Idempotency, retries with bounded backoff, timeouts, concurrency, and transaction boundaries.
- Database migrations, indexes, backups, restore drills, and data retention.
- Logs/metrics/traces without secrets or sensitive payloads.
- Contract, integration, failure-path, and load tests proportionate to expected traffic.

## Desktop application

Consider:
- Target OS and packaging/update strategy; file-system permissions and path handling.
- Offline behavior, local data format, backup/export/import, and crash recovery.
- Native accessibility, keyboard shortcuts, window scaling, and platform conventions.
- Code signing and update integrity when distributing binaries.
- Test clean install, upgrade, uninstall, and data preservation.

## Mobile application

Consider:
- Target platforms, supported OS versions, screen sizes, lifecycle, and permissions.
- Network loss, background/foreground transitions, battery, storage, and offline sync.
- Secure local storage, deep links, notifications, and privacy disclosures.
- Touch target size, accessibility, localization, and device-specific testing.
- Test install/upgrade and permission-denied paths on representative devices.

## Game

Consider:
- Core loop, player feedback, game state transitions, save/load, pause/resume, and input mapping.
- Frame-time budget, asset memory, loading, resolution scaling, and target hardware.
- Deterministic logic where useful; separate simulation rules from rendering and UI.
- Content pipeline, asset licensing/provenance, audio levels, accessibility, and localization.
- Test critical state transitions, progression, save compatibility, and performance on target devices.

## CLI / developer tool

Consider:
- Predictable arguments, help output, exit codes, stdin/stdout/stderr, and shell compatibility.
- Safe defaults, dry-run mode for destructive actions, clear confirmation, and idempotency.
- Config precedence, environment variables, secrets handling, and useful diagnostics.
- Test paths with spaces, Unicode, missing permissions, malformed input, and interrupted operations.

## Automation / data pipeline

Consider:
- Input contracts, schema drift, validation, deduplication, and idempotency.
- Retry boundaries, partial failures, checkpoints, replay, and dead-letter handling.
- Data lineage, retention, privacy, auditability, and reproducibility.
- Test with synthetic fixtures; avoid touching production data without approval.

## Library / SDK

Consider:
- Public API stability, semantic versioning, compatibility matrix, and deprecation policy.
- Minimal dependencies, clear examples, typed interfaces, and generated documentation.
- Unit tests, consumer-style integration tests, and package contents.
- Test installation from the built artifact, not only the source workspace.

## Research / prototype / design

Consider:
- A falsifiable question, assumptions, evaluation criteria, and stopping conditions.
- Source quality, reproducibility, licensing, and separation of evidence from opinion.
- A small experiment before production architecture.
- Explicitly label prototypes and known limitations; do not imply production readiness.

## Profile output

Add a short section to the project brief:
- Selected profile(s) and why.
- Relevant risks and project-specific checks.
- Checks deliberately omitted and why, when omission might surprise a maintainer.

Do not copy this entire guide into project files. Record only the selected, actionable checklist.
