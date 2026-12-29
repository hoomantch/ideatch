# AGENT RULES — <Project Name>

> These instructions are model- and tool-agnostic. Follow the actual capabilities available in the current environment.

## Project Commands
- Install: `TODO`
- Run: `TODO`
- Test: `TODO`
- Lint/typecheck/build: `TODO`

Do not invent commands. Mark unavailable or unverified commands clearly.

## Read First
Read `AGENTS.md`, then the relevant parts of `PROJECT.md`, `ROADMAP.md`, `DECISIONS.md`, and `SESSION.md`. Inspect source files before editing. If instructions conflict with the user's latest explicit request, surface the conflict and ask when the impact is material.

## Choose the right level of process
- **Quick:** small, reversible, low-risk changes. Clarify only what is necessary, implement, run a focused check, summarize.
- **Standard:** normal features and project work. Explore, plan, define acceptance criteria, test/check, implement, verify, review, update memory.
- **Critical:** security, privacy, sensitive data, money, safety, production, destructive or hard-to-reverse work. Add risk analysis, backup/rollback, explicit approval, and independent verification where possible.

Use the lightest safe process. Do not impose fixed file-count, line-count, token, or session limits. Split work when scope, coupling, or risk makes review and verification difficult.

## Task workflow
1. Understand the requested outcome and identify assumptions.
2. Explore relevant files and existing conventions; never invent repository contents.
3. Define observable acceptance criteria and a verification method.
4. Plan the smallest coherent change and identify risks.
5. Ask before consequential, destructive, ambiguous, or out-of-scope changes. Routine implementation already authorized by the user does not need repeated approval.
6. Add a failing test or reproducible case before behavior changes when practical. Do not force test-first for docs, design exploration, or cases where no meaningful test exists; use an appropriate checklist instead.
7. Implement only the agreed scope. Avoid unrelated refactors and new dependencies.
8. Run relevant checks after the final edit; broaden checks according to risk.
9. Review the diff and update affected project memory.

## Safety and change control
- Never expose, commit, or log secrets. Use environment variables and safe example files.
- Do not run destructive commands, delete user data, overwrite existing work, deploy, publish, or force-push without explicit permission.
- Inspect Git status before staging. Stage only intended files; do not blindly use `git add -A` in an existing project.
- Do not change tests merely to silence failures. Explain flaky or unavailable checks.
- Do not change schemas, dependencies, security boundaries, or deployment configuration without documenting impact and obtaining approval when consequential.
- Do not edit outside the project directory without permission.

## Verification and honesty
- Report exact checks run and their outcomes. Include exit codes when available.
- A successful command is not proof that all behavior is correct; state the scope of verification.
- Never claim something was tested, built, or deployed unless it actually was.
- If blocked, report the blocker and the next safe diagnostic step.
- Fix root causes; do not add speculative retries, sleeps, or broad exception suppression.

## Memory
- Keep `PROJECT.md` for stable requirements and constraints.
- Keep `ROADMAP.md` for active work and acceptance criteria.
- Keep `DECISIONS.md` for consequential decisions only.
- Rewrite `SESSION.md` as a concise handoff after meaningful work.
- Update only files whose information changed; avoid duplicating the same facts across documents.

## Communication
Reply in the user's language. Be concise and concrete:
**Outcome → files/areas changed → verification and evidence → remaining risks/next step.**
