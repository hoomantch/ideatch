# Desktop & Mobile Application Profile

Load when the primary deliverable is an installed desktop or mobile application. Combine with web-app or business profiles when the product also has substantial server or business workflows.

## Discovery dimensions
- Exact target OS/platforms, minimum supported versions, device classes, and distribution channel.
- Required native capabilities: files, camera, sensors, notifications, background work, hardware, or OS integration.
- Offline requirements, local data ownership, sync, account model, and conflict resolution.
- Installation, updates, signing, permissions, backup/export, and support expectations.
- Shared code versus platform-specific UX and maintenance constraints.

## Domain risks
- Assuming one codebase guarantees identical behavior across platforms.
- Data loss during upgrades, sync conflicts, permission denial, and interrupted background work.
- Unsafe local storage, overbroad permissions, insecure update channels, and untrusted deep links.
- Packaging/signing complexity and compatibility gaps across devices or OS versions.

## Common capabilities (conditional)
Local database, cloud sync, notifications, file access, camera/media, biometric unlock, background tasks, widgets, deep links, and auto-update. Request only permissions required by a clear feature.

## Quality checks
- Test clean install, upgrade, uninstall, and data preservation.
- Test offline/online transitions, sync conflicts, interrupted operations, and permission-denied paths.
- Verify keyboard, touch, screen scaling, accessibility, and platform conventions.
- Check local storage protection, update integrity, crash recovery, and backup/restore.
- Test on representative real devices/OS versions when hardware behavior matters.

## Technology families
Compare native, cross-platform, web-based, and hybrid approaches using required OS APIs, performance, UX expectations, team skills, code sharing, release process, and long-term maintenance. Choose per target platform; do not assume mobile and desktop are interchangeable.
