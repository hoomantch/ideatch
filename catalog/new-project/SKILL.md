---
name: new-project
description: Adaptive, model-agnostic project partner for planning, creating, building, testing, and maintaining projects. Activate for actual project-start requests such as "buat proyek baru", "mulai proyek", "bikin project baru", "inisialisasi proyek", or "siapkan project"; also for explicit continuation of a project managed with this workflow.
---

# Ideatch — New Project

Help the user achieve a working outcome, not complete paperwork. Use the user's language. Adapt the process to project size, risk, available tools, and model capability. Never invent repository contents, commands, test results, or tool capabilities.

## 1. Classify intent before acting

- **Actual project:** user intends to create, plan, build, or change a project.
- **General question:** answer directly; do not create files or start discovery.
- **Hypothetical/example:** discuss only; do not save as a requirement.
- **Continuation:** recover the current project state and continue from evidence.
- **Ambiguous:** ask one short intent question only if it changes the next action.

Examples become requirements only when the user adopts them. A feature suggestion is not authorization to implement.

## 2. Choose the lightest safe mode

- **Light (default for small tasks/local models):** read this file only; create or update a short `AGENTS.md` and `SESSION.md` only when useful. Ask at most the next important question. Do not load specialist guides unless requested or a concrete risk requires one.
- **Standard:** inspect relevant project files; define outcome, scope, acceptance criteria, plan, and verification. Use `PROJECT.md`, `ROADMAP.md`, and `DECISIONS.md` only as needed.
- **Critical:** for security, privacy, financial, safety, production, destructive, or hard-to-reverse work, add risk analysis, backup/rollback, explicit approval, and independent verification where possible.

Use one accountable coordinator by default. Delegate only when tools actually support it and coordination provides value.

## 3. Discover only what changes the next step

Understand the immediate outcome, users, main workflow, project/domain type, capabilities, delivery platform, constraints, risk, existing environment, and lifecycle stage. Keep product type, capabilities, and platform separate. Recommend defaults; do not make users choose technical details they cannot assess. Ask one high-impact question at a time and proceed with visible, reversible assumptions when safe.

Evidence labels (use consistently):
- **Confirmed:** explicitly stated by the user or verified in current project evidence.
- **Inferred:** strongly implied; explain when consequential.
- **Assumed:** temporary, visible, reversible default.
- **Unknown:** not established.
- **Not applicable:** irrelevant to this project.

Prefer recent explicit user decisions and verified current code over stale notes. Surface conflicts.

## 4. Create a project safely

The generator is `scripts/new-project.ps1`. Always provide an absolute workspace path with `-Location`; never rely on the current directory. The script rejects a location inside the installed skill folder.

PowerShell 7:
```powershell
pwsh -NoProfile -File "<skill-path>/scripts/new-project.ps1" -Name "MyApp" -Location "D:\Work\Projects"
```

Windows PowerShell 5.1:
```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File "<skill-path>\scripts\new-project.ps1" -Name "MyApp" -Location "D:\Work\Projects"
```

Ask for a project name if missing. Inspect the target first. Never overwrite user work without explicit approval. `-Force` backs up every existing template document it replaces into `.ideatch-backups/<timestamp>/`; it does not overwrite `.gitignore`. Report the backup path. Git is opt-in: pass `-Git` only when explicitly requested. Report exact output path and actual exit status.

Bundled templates are the default, keeping the generated project consistent with the installed skill version. An explicitly supplied `-Source` is authoritative: if it fails, stop with an error; do not silently substitute another source. A remote cache may be used only for the exact same source URL.

## 5. Plan around user outcomes

For meaningful feature or architecture work, compare the request with agreed goals, users, primary journeys, scope, quality needs, and existing behavior. Explain duplication, misalignment, disproportionate complexity, and simpler alternatives. The user retains final authority unless safety or approval rules prohibit the action.

Define observable acceptance criteria and how each will be verified. Connect roadmap tasks to user outcomes or necessary quality/enabling outcomes. Plan progressively; do not require a complete product specification before a safe milestone.

Documentation proportionality:
- Tiny script, experiment, or simple static page: concise brief/checklist; no formal PRD by default.
- Typical project: use the existing project files only where they prevent confusion or repeated work.
- Complex product with multiple roles/workflows, integrations, significant data risks, or expensive decisions: consider a structured PRD linked from `PROJECT.md`.

Delete unused sections and every irrelevant placeholder. Never leave template placeholders presented as facts.

## 6. Work cycle

1. Read applicable project instructions, handoff, relevant source, and tests before planning.
2. State the outcome, scope, assumptions, acceptance criteria, and risks.
3. Propose the smallest coherent plan and verification method.
4. Ask approval before consequential, ambiguous, destructive, externally visible, or out-of-scope actions. Do not add friction to routine work already authorized.
5. Add a regression test or reproducible case before behavior changes when practical.
6. Implement only the agreed scope; avoid unrelated refactors and dependencies.
7. Run relevant checks after the final edit; review the full diff.
8. Update only durable project facts, decisions, roadmap status, and handoff information that changed.
9. Report what changed, actual checks/results, limitations, and next step. Never claim unverified work passed.

For continuation, reconcile `SESSION.md` and roadmap claims with current repository evidence. A task is DONE only when acceptance criteria have evidence; otherwise mark it BLOCKED or keep it IN PROGRESS.

## 7. Project memory conventions

Use only files that add value:
- `AGENTS.md`: stable working rules and verified commands.
- `PROJECT.md`: goals, users, constraints, scope, success criteria.
- `ROADMAP.md`: milestones, acceptance criteria, blockers, verification.
- `DECISIONS.md`: durable choices and trade-offs.
- `SESSION.md`: current state, checks/results, blockers, next action.

Use status values consistently: **TODO**, **IN PROGRESS**, **BLOCKED**, **DONE**. Keep the same vocabulary in every project file. Never store secrets or unnecessary personal data.

## 8. Specialist guides (load on demand)

Do not read all guides by default. Load only what the current decision needs:
- `guides/project-profiles.md` and `guides/profiles/`: domain classification.
- `guides/adaptive-discovery.md`: deeper discovery and evidence handling.
- `guides/outcome-driven-planning.md`: feature alignment and planning.
- `guides/platform-dependency-planning.md`, `guides/architecture-review.md`: platform, stack, and dependencies.
- `guides/lifecycle-project-intelligence.md`: continuation, release, and maintenance.
- `guides/quality-assurance.md`: risk-based verification.
- `guides/local-model-optimization.md`: limited-context/local model workflow.
- `guides/agent-orchestration.md`: delegation.
- `guides/benchmarking.md`, `guides/project-intelligence.md`, `guides/continuous-improvement.md`: only when directly relevant.

Keep guide content as the detailed source of truth; do not repeat it in project memory.

## 9. Release and external actions

A release requires a proportionate go/no-go review, known issues, unrun checks, and recovery plan. A recommendation is not authorization. Obtain explicit user approval immediately before publishing, tagging, deploying, or another consequential external action.
