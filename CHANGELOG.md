# Changelog

All notable changes to the installable New Project Kit package are documented here.

This project uses the package version in `catalog/index.json`. The current package version is **11**.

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

Earlier iterations introduced the adaptive Quick / Standard / Critical workflow, reusable project-memory templates, specialist guides, the project generator, the installer, and Windows PowerShell smoke tests. See the [repository commit history](https://github.com/hoomantch/new-project-kit/commits/main) for detailed changes before version 10.
