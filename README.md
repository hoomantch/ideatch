# New Project Kit

A lightweight, model-agnostic project bootstrap and development workflow for OpenCode and other coding agents. It helps an agent understand a project, choose an appropriate level of process, plan useful slices, verify its work, and preserve only the context needed for the next session.

The kit is designed to work with local and hosted models. It does not assume a particular model, provider, context window, or sampling configuration.

## What it provides

- **Adaptive workflow:** Quick, Standard, and Critical profiles based on project complexity and risk.
- **Project definition:** goals, users, measurable outcomes, scope, constraints, assumptions, and risks.
- **Decision log:** durable architecture and technology choices with trade-offs.
- **Evidence-based roadmap:** milestones, acceptance criteria, risk, verification, and blockers.
- **Agent instructions:** safe change control, tool-aware behavior, and honest reporting.
- **Session handoff:** concise current state and next action without duplicating the whole chat.
- **Project generator:** downloads templates with cache and bundled offline fallback.

## Repository layout

| Path | Purpose |
|------|---------|
| `catalog/new-project/SKILL.md` | Main skill instructions |
| `catalog/new-project/scripts/new-project.ps1` | Windows PowerShell project generator |
| `catalog/new-project/templates/` | Project instruction, brief, roadmap, decision, handoff, and gitignore templates |
| `catalog/new-project/source.txt` | Canonical raw template source |
| `catalog/index.json` | OpenCode HTTP catalog |
| `install.ps1` | Local skill installer/updater |
| `tests/smoke.ps1` | Offline catalog, installer, and generator smoke tests |
| `arsip/` | Historical editions for reference |

## Requirements

- Windows PowerShell 5.1 or later for the current generator and installer.
- Git for Windows is optional; without Git, project creation still works.
- Network access is optional when valid local templates or cache are available.

## Install

Clone the repository and run:

```powershell
git clone https://github.com/hoomantch/new-project-kit.git
cd new-project-kit
powershell -NoProfile -ExecutionPolicy Bypass -File .\install.ps1
```

The skill is installed to `~/.config/opencode/skills/new-project`. Reload OpenCode if the skill does not appear.

## Use

Ask naturally:

- `Create a new project named ShopApp in D:\Projects`
- `Buat proyek baru bernama TokoOnline di D:\Projects`

Or invoke `@new-project`.

You can also run the generator directly. It creates the project files without initializing Git by default:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File "$HOME\.config\opencode\skills\new-project\scripts\new-project.ps1" -Name "ShopApp" -Location "D:\Projects"
```

Options:
- `-Git`: explicitly initialize Git and create an initial commit when Git identity is configured. Git is otherwise left untouched.
- `-NoGit`: deprecated compatibility switch; no longer needed because Git is opt-in.
- `-Force`: allow template replacement in an existing non-empty project folder. Review existing files first; do not use casually.
- `-Source "<url-or-folder>"`: choose a remote or local template source.

## Workflow

1. **Understand:** identify project type, complexity, risks, constraints, and uncertainty.
2. **Choose:** use Quick for small reversible work, Standard for typical development, Critical for sensitive or hard-to-reverse work.
3. **Define:** agree on outcomes, scope, constraints, and success criteria.
4. **Decide:** record consequential architecture and technology choices.
5. **Build:** work in coherent, reviewable slices with acceptance criteria.
6. **Verify:** run relevant checks after the final change and record evidence.
7. **Handoff:** update only the project memory that changed.

The workflow is intentionally adaptive. It does not enforce arbitrary file-count, line-count, token, or one-chat-per-task limits.

## Optional specialist guides

The skill includes focused guides under `catalog/new-project/guides/`. Load only what the current task needs:

- `project-profiles.md` — project-type checklists.
- `architecture-review.md` — technology selection and architecture decisions.
- `quality-assurance.md` — risk-based testing and evidence-based completion.
- `local-model-optimization.md` — context-efficient workflows for local coding models.
- `benchmarking.md` — reproducible model and workflow comparisons.
- `agent-orchestration.md` — coordinating specialist agents without losing accountability.
- `project-intelligence.md` — maintaining a compact, evidence-based codebase map.
- `continuous-improvement.md` — improving workflows with evidence and approval safeguards.

These guides are optional references, not extra mandatory process.

## Templates created

- `AGENTS.md`: project commands, workflow, safety, verification, and communication.
- `PROJECT.md`: project purpose, users, outcomes, scope, constraints, risks, and technology.
- `ROADMAP.md`: milestones, task board, readiness, verification log, and blockers.
- `DECISIONS.md`: durable choices and trade-offs.
- `SESSION.md`: concise current-state handoff.
- `.gitignore`: common secrets, dependencies, build output, local data, and editor files.

## Update template source

Edit the canonical files under `catalog/new-project/`, bump the version in `catalog/index.json`, run the smoke tests, then commit and push. The generator attempts remote templates first, then a valid cache, then bundled templates.

Raw template base:
`https://raw.githubusercontent.com/hoomantch/new-project-kit/main/catalog/new-project`

## Tests

Run the offline smoke tests:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\tests\smoke.ps1
```

These tests exercise catalog integrity, template presence, placeholder replacement, UTF-8 output, overwrite protection, reserved names, local source handling, and installer coverage.

## License

MIT. See [LICENSE](LICENSE).
