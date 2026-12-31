# Changelog

All notable changes to the installable Ideatch package are documented here.

This project uses the package version in `catalog/index.json`. The current public package version is **1.1.0**. Earlier numbered entries below document development iterations that led to the first public release; they were not separate public releases.

## [Unreleased]

Future changes after 1.1.0 will be recorded here.

## [1.1.0] - 2026-12-31

- Back up existing project documents before generator `-Force` overwrites them.
- Back up locally modified or untracked installed files before package updates.
- Bind template cache entries to their exact source URL and fail clearly for an unavailable explicit `-Source`.
- Require an absolute workspace path and reject locations inside the installed skill directory.
- Prefer bundled templates for version-consistent project generation; validate Windows-invalid names on every OS.
- Correct Agent Skills metadata, streamline the core skill, standardize evidence/status vocabulary, and add a lightweight bilingual project brief.
- Make `.gitignore` conservative and document controlled agent behavior scenarios; agent runtime scenarios remain manual.

## [1.0.0] - 2026-12-31

- First public release of Ideatch.
- Consolidate the adaptive, outcome-driven project development workflow and modular project profiles.
- Include lifecycle support, requirement-first technology and dependency planning, project memory templates, specialist guides, and a safe PowerShell installer/generator.
- Support Windows PowerShell 5.1 on Windows and PowerShell 7 on Windows/Linux; macOS is not a supported target.

## Development history (pre-1.0)

The following entries record internal development iterations, not published product releases.

## [14] - 2026-12-29

- Introduce the Adaptive Consultant workflow with intent classification, progressive discovery, evidence labels, and protection against treating examples as real project requests.
- Add modular project profiles and separate product type, capabilities, and delivery platform.
- Add outcome-driven feature evaluation, acceptance criteria, and proportional project artifacts.
- Add requirement-first platform, architecture, and dependency planning with inspect-first environment states and approval for high-impact installations.
- Add lifecycle and project intelligence guidance for handoffs, iteration, release, and maintenance.
- Improve optional agent orchestration and local-model adaptation with verified capability checks and sequential fallbacks.
- Strengthen quality assurance with criterion-to-evidence mapping, project-specific checks, and release GO/NO-GO guidance.
- Remove macOS from supported targets. Supported targets are Windows PowerShell 5.1 on Windows and PowerShell 7 on Windows/Linux.
- Preserve the existing PowerShell installer/generator safety behavior and regression suite.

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

Earlier iterations introduced the adaptive Quick / Standard / Critical workflow, reusable project-memory templates, specialist guides, the project generator, and Windows PowerShell smoke tests. See the [repository commit history](https://github.com/hoomantch/ideatch/commits/main) for detailed changes before version 10.
