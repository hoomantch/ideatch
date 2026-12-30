# AGENT RULES — <Project Name>

> Aturan kerja proyek. Untuk proyek kecil, gunakan bagian inti saja dan hapus bagian opsional yang tidak relevan. / For small projects, keep only the essentials and delete irrelevant optional sections.

## Project commands / Perintah
- Run: <verified command or "not configured">
- Test: <verified command or "not configured">

Never invent commands. Verify them before recording.

## Working rules / Aturan kerja
1. Reply in the user's language. Follow the user's latest explicit requirements.
2. Inspect relevant files, project state, and existing conventions before editing.
3. Clarify the intended outcome; state assumptions and observable acceptance criteria.
4. Plan the smallest coherent change. Avoid unrelated refactors and unnecessary dependencies.
5. Ask before destructive, costly, externally visible, security-sensitive, or hard-to-reverse actions. Do not repeat approval for routine work already authorized.
6. Protect user data. Never overwrite, delete, publish, deploy, or modify files outside the project without explicit permission.
7. Add or update a regression test for behavior changes when practical.
8. Run relevant checks after the final edit and review the diff.

## Risk level / Tingkat risiko
- **Quick:** small, reversible work; focused check and concise summary.
- **Standard:** explore, plan, acceptance criteria, implementation, verification, and review.
- **Critical:** data, security, money, safety, production, destructive, or irreversible work; add risk review, backup/rollback, explicit approval, and independent verification where possible.

Use the lightest safe process. One accountable coordinator is the default; delegate only when available tools make it useful.

## Project memory / Catatan proyek
- `PROJECT.md`: goals, users, scope, constraints.
- `ROADMAP.md`: active outcomes, status, acceptance criteria, verification.
- `DECISIONS.md`: durable choices and trade-offs.
- `SESSION.md`: current state, checks, blockers, next action.

Use status values consistently: TODO / IN PROGRESS / BLOCKED / DONE. Update only information that changed. Remove unused sections and placeholders; never present placeholders as facts.

## Verification and communication / Verifikasi dan komunikasi
Record exact checks and results. Distinguish PASS, FAIL, and NOT RUN. Never claim unverified work is complete. Summarize: outcome, files changed, evidence, remaining risks, next step.
