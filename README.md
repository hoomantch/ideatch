# Ideatch — Your Adaptive AI Development Partner

[![PowerShell CI](https://github.com/hoomantch/ideatch/actions/workflows/windows-smoke.yml/badge.svg?branch=main)](https://github.com/hoomantch/ideatch/actions/workflows/windows-smoke.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)
[![Skill package](https://img.shields.io/badge/skill%20package-v1.0.0-blue)](catalog/index.json)

**Build Better, Together.** Ideatch is an adaptive AI development partner for turning ideas into well-planned, maintainable software. It coordinates discovery, planning, implementation, and verification through OpenCode and other coding agents.

Ideatch helps an agent turn an idea into a structured, maintainable project—and supports the work through development, verification, release preparation, and maintenance. The 1.0 release brings adaptive discovery, modular project profiles, outcome-driven planning, requirement-first technology and dependency selection, lifecycle intelligence, and evidence-based quality gates. It provides reusable project documents, optional specialist guides, and a safe PowerShell generator. It works with local and hosted models and does not depend on a specific provider, model size, or context window.

## Quick start

### 1. Install the skill

Requirements: **Windows PowerShell 5.1** on Windows, or **PowerShell 7** on Windows and Linux. macOS is not a supported target. Git is only needed if you want to clone the repository or use the optional Git initialization feature in the generator.

```powershell
git clone https://github.com/hoomantch/ideatch.git
cd ideatch
powershell -NoProfile -ExecutionPolicy Bypass -File .\install.ps1
```

On Linux (and with PowerShell 7 on Windows), run:

```powershell
pwsh -NoProfile -File ./install.ps1
```

By default, the skill is installed to:

```text
Windows: `%USERPROFILE%\.config\opencode\skills\new-project`

Linux: `$HOME/.config/opencode/skills/new-project`
```

To install somewhere else:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\install.ps1 -Destination "D:\OpenCode\skills\new-project"
```

Preview an installation or update without changing files by adding `-WhatIf` to the installer command.

Reload OpenCode if the skill does not appear.

### 2. Create a project

In OpenCode, describe what you want to create. For example:

```text
Create a new project named ShopApp in D:\Projects.
Help me define the MVP and choose an appropriate workflow.
```

You can also ask in Indonesian or another language. The skill responds in the user's language unless requested otherwise.

> **Naming note:** Ideatch is the product and repository brand. The installable OpenCode skill keeps its existing command name, `new-project`, so existing workflows and local installations remain compatible.

### 3. Continue the project

The generated project contains `AGENTS.md`, `PROJECT.md`, `ROADMAP.md`, `DECISIONS.md`, and `SESSION.md`. The agent uses these files to understand project rules, goals, decisions, progress, and the next action without repeatedly loading the entire conversation.

## Project documentation

- [Changelog](CHANGELOG.md)
- [Contributing guide](CONTRIBUTING.md)
- [Release checklist](RELEASE_CHECKLIST.md)
- [Security policy](SECURITY.md)
- [Code of Conduct](CODE_OF_CONDUCT.md)
- [Report a bug](https://github.com/hoomantch/ideatch/issues/new?template=bug_report.yml)

## What is included

- **Adaptive Consultant:** distinguishes real project intent from general questions and examples; asks only high-impact questions.
- **Modular project profiles:** supports mixed project types, capabilities, and delivery platforms without forcing a fixed stack.
- **Outcome-driven development:** evaluates meaningful feature requests against product goals and user journeys.
- **Lifecycle support:** maintains project state from discovery and foundation through development, release, and maintenance.
- **Requirement-first technology planning:** inspects the environment and avoids unnecessary dependencies and installations.
- **Evidence-based quality:** connects acceptance criteria to tests, verification evidence, and release go/no-go decisions.
- **Adaptive workflow:** Quick, Standard, and Critical profiles selected according to project complexity and risk.
- **Project definition:** goals, users, measurable outcomes, scope, constraints, assumptions, and risks.
- **Decision log:** durable architecture and technology choices, including trade-offs.
- **Evidence-based roadmap:** milestones, acceptance criteria, verification, blockers, and progress.
- **Agent instructions:** safe change control, tool-aware behavior, and honest completion reporting.
- **Session handoff:** a concise record of current state and the next useful action.
- **Project generator:** downloads templates, uses a local cache when available, and falls back to bundled templates.
- **Optional specialist guides:** architecture, QA, local-model optimization, benchmarking, orchestration, and project intelligence.

## Repository structure

The repository separates the **active skill package**, **repository tooling**, **tests**, and **historical editions**.

```text
ideatch/
├── .github/
│   └── workflows/
│       └── windows-smoke.yml       # Windows PowerShell CI
├── archive/                        # Historical editions; not used by installer
│   ├── legacy-v2/
│   └── legacy-v3-id/
├── docs/                           # Development records and design history
│   └── v14/                        # Internal implementation and scenario records
├── catalog/
│   ├── index.json                  # OpenCode skill catalog and package version
│   └── new-project/                # Canonical, installable skill package
│       ├── SKILL.md                # Main agent instructions
│       ├── source.txt              # Remote template source
│       ├── guides/                 # Optional reference guides
│       ├── scripts/
│       │   └── new-project.ps1     # Project generator
│       └── templates/              # Files copied into new projects
├── tests/
│   └── smoke.ps1                  # Offline generator/installer tests
├── install.ps1                     # Installs or updates the skill
├── LICENSE
├── CONTRIBUTING.md
├── SECURITY.md
├── CODE_OF_CONDUCT.md
└── README.md
```

**Where to make changes**

- Change agent behavior in `catalog/new-project/SKILL.md`.
- Change generated project files in `catalog/new-project/templates/`.
- Change generator behavior in `catalog/new-project/scripts/new-project.ps1`.
- Add or revise optional references in `catalog/new-project/guides/`.
- Update the skill package file list and version in `catalog/index.json` when the installable package changes.
- Keep old editions under `archive/`; do not edit archived copies as a substitute for updating the active package.

## Adaptive workflow

| Profile | Best for | Typical process |
|---|---|---|
| **Quick** | Small, low-risk tasks and prototypes | Clarify → implement → verify → summarize |
| **Standard** | Typical applications, websites, APIs, and games | Explore → plan → define acceptance criteria → implement → verify → update project memory |
| **Critical** | Security-sensitive, data-sensitive, financial, safety-related, or hard-to-reverse work | Standard workflow plus risk review, explicit approval gates, backup/rollback, and independent verification where possible |

The agent should use the lightest process that safely achieves the goal. These profiles are guidance, not rigid ceremony or arbitrary file/token limits.

## Generated project files

| File | Purpose |
|---|---|
| `AGENTS.md` | Project-specific agent rules, commands, safety, and verification |
| `PROJECT.md` | Purpose, users, outcomes, scope, constraints, risks, and technology |
| `ROADMAP.md` | Milestones, task status, acceptance criteria, and blockers |
| `DECISIONS.md` | Important technical and product decisions with rationale |
| `SESSION.md` | Current state, recent work, checks, blockers, and next action |
| `.gitignore` | Common secrets, dependencies, build output, local data, and editor files |

The agent should keep these documents concise and update only what changed. Do not put secrets or unnecessary personal data in project memory.

## Run the generator directly

After installation, run the command for your platform.

Windows PowerShell 5.1:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File "$HOME\\.config\\opencode\\skills\\new-project\\scripts\\new-project.ps1" -Name "ShopApp" -Location "D:\\Projects"
```

PowerShell 7 (Windows or Linux):

```powershell
pwsh -NoProfile -File "$HOME/.config/opencode/skills/new-project/scripts/new-project.ps1" -Name "ShopApp" -Location "$HOME/Projects"
```

The generator does **not** initialize Git by default.

| Option | Description |
|---|---|
| `-Name` | Required project folder name |
| `-Location` | Parent directory; defaults to the current directory |
| `-Git` | Explicitly initialize Git and stage generated files; creates an initial commit only when Git identity is configured |
| `-NoGit` | Deprecated compatibility option; Git is already opt-in |
| `-Force` | Allow template files to be copied into an existing non-empty folder; same-name files may be overwritten |
| `-Source` | Use a remote URL or local skill/templates folder as the template source |

**Safety notes**

- Project names containing path separators, invalid characters, or reserved Windows device names are rejected.
- Existing non-empty folders are protected unless `-Force` is supplied.
- An existing folder's Git history and staging area are not modified by the generator.
- Installer updates track their managed package files in `.new-project-kit-manifest.json`. On later updates, unchanged obsolete managed files are removed; modified obsolete files and unrelated user files are preserved. Legacy installs without a manifest are not cleaned automatically because ownership of old files cannot be proven.
- When `-Git` is used for a newly created folder, the generator initializes Git and stages only the generated project files. A commit is made only if `user.name` and `user.email` are configured.

## Optional specialist guides

Guides are references, not mandatory steps. Load only the guide relevant to the current task.

| Guide | Use it for |
|---|---|
| `project-profiles.md` and `profiles/*` | Modular project classification and domain-specific concerns |
| `adaptive-discovery.md` | Intent-aware discovery and high-value questions |
| `outcome-driven-planning.md` | Feature alignment, acceptance criteria, and proportional planning |
| `platform-dependency-planning.md` | Platform choices, environment inspection, and dependency decisions |
| `lifecycle-project-intelligence.md` | Project handoffs, iteration, release, and maintenance |
| `architecture-review.md` | Technology selection and architecture decisions |
| `quality-assurance.md` | Risk-based testing and completion evidence |
| `local-model-optimization.md` | Local, quantized, or context-limited coding models |
| `benchmarking.md` | Reproducible model and workflow comparisons |
| `agent-orchestration.md` | Delegating bounded tasks and coordinating agents |
| `project-intelligence.md` | Efficient codebase mapping and keeping project facts fresh |
| `continuous-improvement.md` | Improving workflows using evidence and approval safeguards |

See [the guide index](catalog/new-project/guides/README.md).

A historical, hardware-specific reference for Qwen3.5-35B-A3B is preserved in [archive/legacy-v2/REFERENSI-QWEN.md](archive/legacy-v2/REFERENSI-QWEN.md). Treat it as an archived note, not current model advice; verify model versions, quantization, runtime flags, and hardware requirements against current upstream documentation before using it.

## Template source and offline behavior

The generator resolves templates in this order:

1. A source explicitly supplied with `-Source`.
2. The URL configured in `catalog/new-project/source.txt`.
3. A valid local template cache, if a remote download fails.
4. The bundled templates in `catalog/new-project/templates/`.

The current raw template base is:

`https://raw.githubusercontent.com/hoomantch/ideatch/main/catalog/new-project`

The installer copies the bundled skill package to the local OpenCode skills directory. The generator can still use bundled templates when the network is unavailable.

## Tests

Run the offline smoke tests from the repository root:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\tests\smoke.ps1
```

GitHub Actions runs the smoke suite on Windows PowerShell 5.1 and PowerShell 7 on Windows and Linux. macOS is not supported or included in the verification matrix. Separate jobs run PSScriptAnalyzer and check local Markdown links. Coverage includes catalog integrity, template presence, placeholder replacement, UTF-8 output, overwrite protection, reserved names, local and HTTP source handling, cache and bundled fallback, Git opt-in behavior, and installer preview plus successful RepoUrl configuration. The HTTP download test uses a local loopback server and does not depend on an external service.

## Contributing

When changing the active skill:

1. Edit the canonical files under `catalog/new-project/`.
2. Update `catalog/index.json` when the installable package contents or package version changes.
3. Keep paths and file names lowercase and kebab-case where practical; preserve established runtime paths unless all references and tests are updated together.
4. Run `tests/smoke.ps1` on Windows PowerShell 5.1 and PowerShell 7.
5. Review the diff for stale links, duplicate documentation, and unintended changes to generated projects.

## License

MIT. See [LICENSE](LICENSE).
