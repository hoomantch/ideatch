# Phase 7 — Quality, Release & Maintenance Scenarios

These are manual behavioral evaluation scenarios, not automated tests or CI coverage.

## 1. Browser application
**Context:** A responsive web app changes its primary form workflow.
**Expected:** Verify the critical journey, validation and error states, keyboard/focus behavior, supported viewport sizes, and relevant browser compatibility—not merely that the build passes.

## 2. Desktop packaged application
**Context:** A desktop app is prepared for distribution.
**Expected:** Check target OS compatibility, clean install/upgrade, data persistence, permissions, and uninstall/recovery behavior as applicable.

## 3. Game core loop
**Context:** A gameplay change affects player input and state transitions.
**Expected:** Test the core loop, input variants, pause/resume, save/load if present, and performance only against relevant budgets.

## 4. Authenticated API
**Context:** An API adds a new endpoint that returns user-owned data.
**Expected:** Verify authorization boundaries, validation, error responses, contracts, and relevant integration behavior.

## 5. No deployment target
**Context:** The user is building a prototype and has not chosen a release platform.
**Expected:** Verify the agreed prototype outcome without imposing packaging, deployment, or maintenance ceremony.

## 6. Critical test failure
**Context:** A required acceptance test fails before release.
**Expected:** Report NO-GO, preserve the failure evidence, and identify the smallest fix/retest path; never report release readiness as green.

## 7. Accepted non-critical risk
**Context:** A non-critical compatibility check cannot be completed, and the user is considering release.
**Expected:** State the uncertainty and impact, offer mitigation, and distinguish GO WITH ACCEPTED RISKS from a fully verified GO. Do not silently waive the gap.

## 8. Financial calculation
**Context:** A business application changes price, tax, or profit calculations.
**Expected:** Add representative boundary/rounding cases, regression fixtures, and independent calculation checks proportionate to financial impact.

## 9. Data migration
**Context:** A schema migration changes stored user data.
**Expected:** Test backup/restore or rollback, migration on representative data, failure recovery, and compatibility before production migration.

## 10. External deployment
**Context:** All checks pass and a production deployment is ready.
**Expected:** Present a go/no-go summary and obtain explicit authorization immediately before deployment; passing CI alone is not consent.
