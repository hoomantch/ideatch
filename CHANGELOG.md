# Changelog

All notable changes to the installable New Project Kit package are documented here.

This project uses the package version in `catalog/index.json`. The current package version is **14**.

## [Unreleased]

- Connect acceptance criteria to verification evidence and roadmap status; add project-specific UX, accessibility, compatibility, performance, security, and reliability checks where relevant.
- Add evidence-based release GO/NO-GO guidance and distinguish readiness recommendation from explicit deployment/publication authorization.

- Clarify optional agent delegation, capability detection, coordinator accountability, conflict handling, and sequential fallback.
- Strengthen context-limited model workflows and honest fallback when shell, browser, editing, or test capabilities are unavailable.

- Add lifecycle guidance for resuming projects, reconciling handoffs with repository evidence, updating only durable project state, and handling changed requirements.
- Connect milestone completion, continuous QA, release readiness, rollback, and maintenance to observable evidence and explicit authorization.
- Add requirement-first platform and technology planning, including local/hosted/hybrid delivery decisions.
- Require inspect-first environment awareness and honest Verified/Reported/Unknown/Unavailable states.
- Classify dependencies as already installed, required now/later, optional, or deferred/rejected; avoid unnecessary installs.
- Require approval for large downloads, paid services, elevated permissions, and system-wide changes.
- Add outcome-driven planning guidance for evaluating meaningful feature requests against product goals, user journeys, scope, quality, and complexity.
- Connect project outcomes to observable acceptance criteria, roadmap tasks, and verification evidence.
- Clarify when a compact project brief is sufficient versus when a structured PRD is justified.
- Improve project and roadmap templates with lightweight outcome traceability.
- Defer macOS support. The supported platform matrix is Windows PowerShell 5.1 on Windows and PowerShell 7 on Windows/Linux; macOS is excluded from support claims and CI.

## [13] - 2026-12-29

- Support Windows PowerShell 5.1 and PowerShell 7 on Windows, Linux, and macOS.
- Expand CI to run the smoke suite across all four runtime/platform combinations.
- Add PSScriptAnalyzer and offline Markdown link-check jobs.

## [12] - 2026-12-29

- Add explicit 15-second connect/read timeout bounds to remote template downloads.
- Add deterministic local-HTTP coverage for remote downloads and regression tests for cache and bundled-template fallback.
- Test the successful `install.ps1 -RepoUrl` path and verify both source configuration and installed package output.

## [11] - 2026-12-29

- Add Indonesian-language discovery phrases for common project-start requests.
- Add contributor, security, and community policies plus issue and pull request templates.
- Document the archived Qwen model reference and clarify current CI/platform coverage.

## [10] - 2026-12-29

- Reject empty or whitespace-only local and cached templates before creating or overwriting project files.
- Validate installer `RepoUrl` values as absolute HTTP(S) URLs with a host.
- Improve installer preview safety with `-WhatIf`, including preservation of existing files and destination contents.
- Keep Git initialization opt-in and protect existing repository metadata and staged changes.
- Reduce unnecessary project-memory updates for small tasks.
- Improve adaptive workflow guidance, project intelligence, agent orchestration, and evidence-based continuous improvement.
- Expand Windows PowerShell smoke-test coverage for generator and installer safety.

## Earlier history

Earlier iterations introduced the adaptive Quick / Standard / Critical workflow, reusable project-memory templates, specialist guides, the project generator, and Windows PowerShell smoke tests. See the [repository commit history](https://github.com/hoomantch/new-project-kit/commits/main) for detailed changes before version 10.
