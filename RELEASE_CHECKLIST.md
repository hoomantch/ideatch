# Release checklist

Use this checklist when preparing an Ideatch repository release. The installable skill package version is maintained in `catalog/index.json`; repository documentation-only changes do not require a package version bump.

## Before tagging

- [ ] Confirm the intended package version in `catalog/index.json`.
- [ ] Confirm the matching version section and date in `CHANGELOG.md`.
- [ ] Confirm all installable paths are registered exactly once in `catalog/index.json` and all registered files exist.
- [ ] Review the manual development behavior scenarios (Phases 1–7) and record any known gaps; do not describe them as automated tests.
- [ ] Confirm the README package-version badge matches the catalog and displays `1.0.0` for the first public release.
- [ ] Review the complete diff from the previous release; exclude archived files unless the release intentionally changes them.
- [ ] Run `tests/smoke.ps1` on Windows PowerShell 5.1 and PowerShell 7.
- [ ] Confirm the latest GitHub Actions run for the exact `main` commit is complete and green:
  - Windows PowerShell 5.1
  - PowerShell 7 on Windows
  - PowerShell 7 on Linux
  - PSScriptAnalyzer
  - Local Markdown link check
- [ ] Review known limitations and ensure platform support claims match verified results.
- [ ] Confirm README feature descriptions and specialist-guide index match the shipped skill.

A queued, skipped, or unavailable platform job is **not** a passing test. Do not describe that platform as CI-verified for the release until the job completes successfully. If a runner outage prevents validation, record the limitation in the release notes and defer the release when cross-platform verification is a release requirement.

## Publish

1. Confirm `main` contains the reviewed changes and all required checks have completed.
2. Create an annotated tag named `v<package-version>` pointing to the exact release commit.
3. Create a GitHub Release from that tag.
4. Use the matching `CHANGELOG.md` section as the release notes; summarize compatibility changes and known limitations.
5. Verify the release page, tag target, package version, and installation instructions.

Do not create a tag or publish a release from an unverified commit. Do not claim a release exists until GitHub confirms it.

## After publishing

- [ ] Verify the release and tag are visible.
- [ ] Confirm the README and catalog still report the released package version.
- [ ] Confirm the installer downloads the intended package from `main`.
- [ ] Close or update release-tracking issues and announce material compatibility changes.

## Versioning

- Use semantic versioning for public package releases. The first public release is `1.0.0`.
- Keep internal development iteration numbers separate from public release versions.
- Bump `catalog/index.json` when installable skill content changes.
- Update `CHANGELOG.md` for every package release.
- Documentation-only repository maintenance does not, by itself, change the installable skill package version.
- Keep historical release notes; do not rewrite earlier version entries to describe later changes.
