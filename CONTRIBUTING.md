# Contributing

Thank you for helping improve New Project Kit.

## Where changes belong

- Active agent behavior: `catalog/new-project/SKILL.md`
- Generated project documents: `catalog/new-project/templates/`
- Generator: `catalog/new-project/scripts/new-project.ps1`
- Installer: `install.ps1`
- Optional guidance: `catalog/new-project/guides/`
- Catalog package manifest and version: `catalog/index.json`
- Tests: `tests/`

Do not edit archived copies as a substitute for updating the active package.

## Development expectations

1. Keep changes focused and explain the user problem they solve.
2. Preserve Windows PowerShell 5.1 compatibility and PowerShell 7 support on Windows and Linux. macOS is outside the supported platform scope.
3. Add regression tests for behavior changes, especially around file writes, overwrite behavior, source resolution, and Git state.
4. Do not make network-dependent tests part of the default offline smoke suite. Use a deterministic local test server or a separately identified integration job.
5. Update `catalog/index.json` whenever installable package files change; bump its version for changes to installable skill content.
6. Update `CHANGELOG.md` for package releases.
7. Run the relevant tests on Windows PowerShell 5.1 and PowerShell 7 on Windows/Linux where applicable; report the exact command and result. Never claim checks passed if they were not run.

## Pull requests

Include:
- The problem and expected behavior.
- A concise summary of the implementation.
- Tests added or run, including platform and PowerShell version.
- Any compatibility or migration notes.
- Known limitations or checks that could not be run.

Keep pull requests reviewable. Avoid unrelated formatting changes and do not silently remove safety checks.
