# New Project Kit v14 — Final Regression Audit

- **Audit scope:** installable package integrity, v13 safety regression protection, documentation consistency, platform support claims, and CI coverage.
- **Package version:** 14
- **Status:** Complete. The Phase 8 pull request passed all five CI checks, and the merged main commit `53d9662a0c7a2e6d32f55443ee03471ed5fd2843` also passed all five checks.

## 1. Installable package integrity

- `catalog/index.json` parses as JSON.
- The package declares version 14.
- All 29 registered package paths are unique.
- All 29 registered package paths exist in the repository tree.
- The main skill references the relevant adaptive discovery, outcome planning, platform/dependency, lifecycle, quality, orchestration, and model-adaptation guides.
- The smoke suite checks the catalog paths, key guide modules, and v14 scenario documentation.

## 2. Behavioral evaluation coverage

Manual model-based scenarios are available for Phases 1–7:
- Phase 1: intent-aware adaptive discovery.
- Phase 2: project classification and modular profiles.
- Phase 3: outcome-driven planning and artifacts.
- Phase 4: platform, technology, and dependency decisions.
- Phase 5: lifecycle and project intelligence.
- Phase 6: agent orchestration and model adaptation.
- Phase 7: quality, release, and maintenance.

These scenarios are review aids. They are not automated behavioral tests and do not establish that a model has passed them.

## 3. Installer and generator compatibility

- Preserve the existing installer and generator implementation from the v13 baseline.
- Preserve the existing offline smoke coverage for file protection, Git opt-in, local/HTTP template sources, cache and bundled fallback, UTF-8 output, invalid names, and installer preview behavior.
- Extend smoke checks to detect duplicate/missing catalog paths, expected v14 guide modules, scenario-document presence, and package version mismatch.
- CI remains responsible for executing the smoke suite under supported PowerShell environments. The final main-branch verification passed Windows PowerShell 5.1, PowerShell 7 on Windows, PowerShell 7 on Linux, PSScriptAnalyzer, and Markdown link checks.

## 4. Supported platforms

- Windows PowerShell 5.1 on Windows.
- PowerShell 7 on Windows.
- PowerShell 7 on Linux.
- macOS is not a supported target and is excluded from the CI matrix.

A platform is described as CI-verified only when its required job succeeds for the exact release commit.

## 5. Release boundary

This audit prepares v14 for release; it does not publish it. The verified main commit above is green. No tag or GitHub Release has been created. Obtain explicit release-owner authorization before creating a tag, GitHub Release, deployment, or public announcement.
