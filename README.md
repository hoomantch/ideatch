# Skill `new-project` — Lightweight Project Development Workflow

Repository: https://github.com/hoomantch/new-project-kit

An OpenCode skill that creates new projects from templates stored on GitHub, then guides the
project through kickoff to its first task. Optimized for the local model
**Qwen3.5-35B-A3B 4-bit** (also works with other coding agents): plan first, failing test first,
fresh verification evidence, file-based memory. Works for any project type or size.

The kit is written in **English** so any AI or user can read it. The language used inside a new
project is **free**: by default the AI replies and fills project documents in the language the
user writes in (e.g. Bahasa Indonesia); the chosen working language is recorded in `PROJECT.md`.

## Repository Contents

| Path | Purpose |
|------|---------|
| `catalog/new-project/SKILL.md` | Definition of the `new-project` skill (read by OpenCode) |
| `catalog/new-project/scripts/new-project.ps1` | Project folder creator: download GitHub templates → copy → rename → git |
| `catalog/new-project/templates/` | 5 project templates (`AGENTS.md`, `PROJECT.md`, `ROADMAP.md`, `DECISIONS.md`, `SESSION.md`) + `gitignore.template` |
| `catalog/new-project/source.txt` | GitHub raw URL of the template source (set to this repo) |
| `catalog/index.json` | OpenCode HTTP catalog (optional, lets OpenCode download the skill from GitHub) |
| `install.ps1` | Installs/updates the skill in `~/.config/opencode/skills/new-project` |
| `tests/smoke.ps1` | Offline smoke tests for the kit (scripts, catalog, templates, generator) |
| `.gitattributes` | Keeps LF line endings in the repo (raw downloads stay LF) |
| `LICENSE` | MIT License |
| `arsip/edisi-2/` | Original full Indonesian edition (workflow, Qwen reference, research, old templates) — reference only |
| `arsip/edisi-3-id/` | Previous Indonesian edition of this skill (`buat-proyek`) — archive |

## Files Created in a New Project (5 files + `.gitignore`)

| File | Content |
|------|---------|
| `AGENTS.md` | Agent rules: project commands, required workflow per task, limits, honesty/verification, release check, communication |
| `PROJECT.md` | 1-page brief: problem, users, working language, success criteria, MVP (max 5 features + "When … then …" behavior), out of scope, stack, definition of done |
| `ROADMAP.md` | Task board (acceptance criteria + verification command + status + commit) and S-sized task rules |
| `DECISIONS.md` | Technical decision log & clarification answers (K-001, ...) |
| `SESSION.md` | Handoff between sessions: results, verification evidence, tried-and-failed, 3 key facts, next steps |
| `.gitignore` | `.env`, dependencies, build output, local data, OS/editors |

## Install / Update the Skill

Clone the repo and install (Windows PowerShell 5.1+; Git is needed for the clone):

```powershell
git clone https://github.com/hoomantch/new-project-kit.git
cd new-project-kit
powershell -ExecutionPolicy Bypass -File .\install.ps1
```

If you already have the folder on disk, just run the last command from it. The skill is installed
to `~/.config/opencode/skills/new-project` and picked up by OpenCode.

Use it in OpenCode:
- type a normal request, e.g. **"create a new project named ShopApp in D:\Projects"**
  (or **"buat proyek baru bernama TokoOnline di D:\Projects"**), or
- invoke the skill explicitly: **`@new-project`**.

Or run the script directly without OpenCode:
```powershell
powershell -ExecutionPolicy Bypass -File "$HOME\.config\opencode\skills\new-project\scripts\new-project.ps1" -Name "ShopApp" -Location "D:\Projects"
```
Script options: `-NoGit`, `-Force` (overwrite templates in an existing folder; an existing
`.gitignore` is not overwritten), `-Source "<url-or-folder>"`.

Git is optional for creating projects (the script warns and skips the initial commit when git is
missing). To use git, install Git for Windows from https://git-scm.com/download/win and set your
identity once:
```powershell
git config --global user.name "Your Name"
git config --global user.email "you@example.com"
```

**Upgrading from the Indonesian edition (`buat-proyek`)**: the skill folder is now `new-project`,
and the templates `KEPUTUSAN.md` / `SESI.md` became `DECISIONS.md` / `SESSION.md`. Remove the old
folder so OpenCode does not show both:
```powershell
Remove-Item "$HOME\.config\opencode\skills\buat-proyek" -Recurse -Force
```

## Template Source & Updates

Templates are downloaded from this repo's raw GitHub URL (configured in
`catalog/new-project/source.txt`):

`https://raw.githubusercontent.com/hoomantch/new-project-kit/main/catalog/new-project`

How the download works when the skill is invoked:
1. The script reads `source.txt` → `GET <url>/templates/<file>` for the 6 template files.
2. If it succeeds → templates are saved to `cache/templates/` and used to create the project.
3. If it fails/offline → it uses the last cache; if there is no cache → it uses the local
   `templates/` folder inside the skill.
4. `-Source` can override the URL/folder at any time (skill folder, its `templates` folder, or a
   local folder).

To change templates or the skill:
1. Edit files under `catalog/new-project/`.
2. Bump `version` in `catalog/index.json` (needed for the OpenCode HTTP catalog to refresh).
3. Run the offline smoke tests: `powershell -ExecutionPolicy Bypass -File .\tests\smoke.ps1`.
4. Commit and push to `main`.
5. Re-run `.\install.ps1` on machines using the local copy, or let OpenCode pull the HTTP catalog.

**Optional — let OpenCode download the skill directly from GitHub:** add this to
`~/.config/opencode/opencode.json`:
```json
{
  "$schema": "https://opencode.ai/config.json",
  "skills": ["https://raw.githubusercontent.com/hoomantch/new-project-kit/main/catalog/"]
}
```

**Forking for your own repo:** after pushing your fork, point the skill at it (this also updates
`catalog/new-project/source.txt` and the installed copy):
```powershell
.\install.ps1 -RepoUrl "https://raw.githubusercontent.com/<USER>/<REPO>/main/catalog/new-project"
```
Keep the repo public so raw template URLs work without a token.

## Tests

Offline smoke tests (no network needed):
```powershell
powershell -ExecutionPolicy Bypass -File .\tests\smoke.ps1
```
They check ASCII-only scripts, `catalog/index.json` + listed files, template placeholders, and
generator behavior (creation, placeholder replacement, `-Force`, `.gitignore` preservation,
invalid names, `-Source` folder handling).

## Workflow in Brief

`DEFINITION (PROJECT.md) → DECISIONS → FOUNDATION (walking skeleton + commands in AGENTS.md) → ROADMAP (S-sized tasks) → TASK CYCLE → REVIEW/RELEASE`

One task cycle: **select → read the code → plan → get approval → failing test first → code → fresh verification → commit → update ROADMAP/SESSION/DECISIONS**.

**Six core rules:**
1. One small task = one chat session; memory lives in files, not in chat.
2. Explore the code first → plan with exact files/functions → wait for human approval.
3. Failing test/reproduction first; never change tests to make code pass.
4. "Done" only after the verification command is re-run and its output + exit code are checked.
5. Same error fails twice → stop, write hypotheses, ask for direction.
6. End the session with `SESSION.md`; start a new session by reading it.

## Qwen Settings in Brief

| Need | Mode | Settings |
|---|---|---|
| Precision coding (default) | Thinking | temp 0.6 · top_p 0.95 · top_k 20 · min_p 0.0 · presence_penalty 0.0 |
| Mechanical edits (rename/format) | Non-thinking | temp 0.7 · top_p 0.8 |
| Server context | — | 32K–128K depending on VRAM/RAM; max output 32K |
| Per task | — | target 5–20K tokens of context; reset chat when switching tasks |

Full details (Indonesian): `arsip/edisi-2/REFERENSI-QWEN.md`.

## License

MIT — see [LICENSE](LICENSE). You may use, copy, modify, merge, publish, distribute,
sublicense, and/or sell copies, provided the copyright and permission notice are included.

## Troubleshooting

- Skill does not show up in OpenCode: check `~/.config/opencode/skills/new-project/SKILL.md`
  exists; check the skill id `new-project`; run `/reload` in OpenCode.
- Download fails: the script automatically uses the cache/local templates; check the URL in
  `source.txt` or run with `-Source`.
- Git not installed: the script still creates the project and prints a warning; the initial commit
  is skipped.
- Template changes do not appear in new projects: bump `version` in `catalog/index.json` and push;
  run `.\install.ps1` again; remember offline runs use the cache.
