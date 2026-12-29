---
name: New Project
description: Create a new project with a lightweight development workflow (plan first, failing test first, fresh verification evidence, file-based memory) and download project templates from GitHub. Use when the user wants to create a new project, start a project, bootstrap a project, scaffold a repository, or asks for project templates (AGENTS.md, PROJECT.md, ROADMAP.md, DECISIONS.md, SESSION.md) — for example "new project", "buat proyek baru", "mulai proyek".
---

# Skill: New Project

This skill creates a new project folder from templates downloaded from a GitHub repository (with
cache + local fallback), then (if the user wants) guides the project through kickoff until it is
ready for its first task.

## Language

- This skill and its templates are written in English so any user or AI can read them.
- The language used inside a new project is free: default to the language the user writes in
  (for example Bahasa Indonesia) for replies, filled documents, and UI copy. File names stay in
  English (`PROJECT.md`, `ROADMAP.md`, ...). Confirm the project working language at kickoff and
  record it in `PROJECT.md`; when unsure, follow the user's language.
- Code identifiers, commands, and commit messages follow the project convention (default English).

## 1. Create the project folder

- Make sure you have a **project name**. If the user has not given one, ask first.
- **Location** defaults to the current working directory; ask only if needed.
- Run the script inside this skill folder (paths are relative to `SKILL.md`):

```
powershell -ExecutionPolicy Bypass -File "<skill-folder>/scripts/new-project.ps1" -Name "<Name>" -Location "<Location>"
```

- Add `-NoGit` only if the user does not want a git repo.
- The script will: download templates from GitHub using `source.txt` (or cache/local templates when
  offline), create the project folder, copy the 5 templates + `.gitignore`, replace `<Project Name>`,
  and make the initial commit when git is available.
- Do not copy the templates by hand. Report the resulting folder and the files created.

## 2. Fill in the project (keep it short — offer first, no bureaucracy)

After the folder exists, offer to continue with Phase 1. If the user agrees, go in order and
**ask for approval before writing or changing any file**:

1. **Definition** — ask at most 8 key things (problem, users, measurable success criteria, MVP of at
   most 5 features, out of scope, stack/versions, working language). Then fill in `PROJECT.md`.
   For each feature, write the main behavior as "When … then …" plus important edge cases.
2. **Decisions** — record key stack/architecture choices and clarification answers in
   `DECISIONS.md`. Check library versions against official documentation; mark "TO VERIFY" when unsure.
3. **Foundation** — define the Install/Run/Test/Lint commands and write them in the
   "Project Commands" section of `AGENTS.md`; build the thinnest thing that actually works
   (walking skeleton) + verify it.
4. **Roadmap** — break the MVP into S-sized tasks in `ROADMAP.md`: one session, at most 2–3 files,
   at most ~200 lines changed, each with acceptance criteria and a verification command.
5. **First task** — start the task cycle in section 3 only after the user agrees.

For small projects, one page per document is enough. Do not add documents the user did not ask for.

For non-code projects (writing, research, design, documentation), keep the same files and cycle but
replace automated tests with a reproducible check (build, link check, spellcheck, checklist) and
still show the evidence.

## 3. Core rules while working on a task (local model Qwen3.5-35B-A3B)

- **One task = one chat session.** Take one task from `ROADMAP.md` (TODO → IN PROGRESS).
- Required order: **explore the code first** (read-only, read real files/functions) → **plan**
  (exact files, symbol names, at most 10 steps, risks, verification command) → **wait for approval**
  → **failing test first** (for features/bugs) → code → **fresh verification** → commit → update
  `ROADMAP.md` / `SESSION.md` / `DECISIONS.md`.
- **Fresh evidence:** never claim "done / tested / works" without re-running the verification
  command after the last change and showing the output + exit code. If the agent can run commands,
  run them itself.
- **2-attempt limit:** when the same error fails twice → stop, write 2–3 hypotheses and how to test
  them, ask the human for direction.
- **Keep context small:** read only the files needed for the task; never dump the whole repo or huge
  logs into the chat; when context feels full, write `SESSION.md` and continue in a new chat.
- Do not change files outside the task, do not add dependencies, do not delete/weaken/change tests
  to make code pass, and never write secrets into code or chat.
- **End of session:** rewrite `SESSION.md` (results, verification evidence, what was tried and
  failed, 3 key facts, next steps), then start a new chat for the next task.
- **Start of a new session:** read `AGENTS.md`, `PROJECT.md`, `ROADMAP.md`, `DECISIONS.md`, `SESSION.md`.

## 4. Template source & troubleshooting

- Primary source: `source.txt` in this skill folder (raw GitHub URL of the skill folder, e.g.
  `https://raw.githubusercontent.com/<user>/<repo>/main/catalog/new-project`).
- If `source.txt` is empty/placeholder, or the download fails → the script uses the cache
  (`cache/templates/`) then the local templates (`templates/`).
- Manual override: pass `-Source "<url-or-folder>"` to the script (skill folder or its `templates`
  folder, or a local folder).
- Do not modify the `templates/` folder while creating a project; change them in the GitHub repo and
  bump `version` in `catalog/index.json`.

## 5. When all MVP tasks are done

1. Run the full test suite and the main flow from the README (clean environment if possible).
2. Ask the user if they want an independent review in a fresh chat: read `PROJECT.md`, `ROADMAP.md`,
   the diff, and the test output; hunt for bugs/regressions; read-only.
3. Update `README.md`, `SESSION.md`, `DECISIONS.md`; tag a release only if the user asks.
