# AGENT RULES — <Project Name>

> Read automatically by OpenCode / Qwen Code / Codex / Cline. Optimized for the local model Qwen3.5-35B-A3B 4-bit.
> If your agent uses another filename (`QWEN.md`, `.clinerules`, `CLAUDE.md`), copy this file's content into that name.

## Project Commands (fill during foundation — replace TODO)
- Install : `TODO`
- Run     : `TODO`
- Test    : `TODO`
- Lint    : `TODO`

## Read First (every new session — never rely on chat memory)
Order: `PROJECT.md` → `ROADMAP.md` → `DECISIONS.md` → `SESSION.md`.
If the documents conflict with the human's request, **ask** — do not guess.

## Required Workflow per Task (one task = one session)
1. **Understand**: restate the task + assumptions. Take one task from `ROADMAP.md` (TODO → IN PROGRESS).
2. **Explore the code first** (read-only): read the relevant files/functions (only what the task needs); never invent file content.
3. **Clarify**: if ambiguous and it affects design, ask at most 5 numbered questions + suggested answers.
4. **Plan first**: exact files, function/symbol names, numbered steps (at most 10), risks, verification command. **Wait for human approval** — unless told "go ahead / langsung kerjakan".
5. **Failing test first**: for features/bugs, write a test or reproduction script that FAILS, run it, then code. (Exception: text/config/spike — with human permission.) For non-code projects, use a reproducible check (build, link check, spellcheck, checklist) instead.
6. **Code**: smallest change that makes the test pass. One reply = one file/change. For small files, write the complete code.
7. **Verify**: re-run the verification command **after the last change**; check the full output, exit code, and failure count.
8. **Report & memory**: summary, files changed, verification evidence, remaining issues; propose updates to `ROADMAP.md`, `SESSION.md`, `DECISIONS.md`.

## Limits
- Change **ONLY** files related to the task. Do not refactor, rename, or format other files.
- Do not add/replace dependencies, data schemas, environment configuration, or secret files without permission.
- Never write API keys/secrets in code or chat; use `.env` + `.env.example`.
- Do not run destructive commands (`rm -rf`, `git reset --hard`, `git push --force`, drop table, delete files) without explicit permission.
- Never delete, weaken, or change tests to make code pass.
- Never invent API names, library versions, or tool behavior. Mark "TO VERIFY" and check official documentation.
- Do not `git add -A` when there are unrecognized files; list the files first.
- Never edit files outside this project folder without permission.

## Honesty & Verification
- **NEVER claim "done / tested / works" without fresh verification + output evidence.** If not verified, say "not verified yet".
- After **2 failed fixes** for the same error: **STOP**. Write 2–3 hypotheses + how to test them, ask the human for direction.
- Fix the **root cause**, not the symptom (no defensive `try/except`, `sleep`, or `if` without evidence).
- If context is getting full/messy: propose closing the session, write `SESSION.md`, start a new chat.

## Before Release (when all ROADMAP tasks are DONE)
- Run the full test suite and the main flow from the README; show output + exit codes.
- Update `README.md`, `SESSION.md`, `DECISIONS.md`; tag a release only with the user's permission.

## Communication
- Reply in the user's language (default: the language of the request; the project working language is recorded in `PROJECT.md`). Be concise, no fluff.
- Answer format (translate labels to the user's language): **Summary** → **Changes per file / Plan** → **Verification (command + result)** → **Next steps**.
- Stay focused on the task. Politely decline requests outside the `ROADMAP.md` scope, or propose them as a new task.
