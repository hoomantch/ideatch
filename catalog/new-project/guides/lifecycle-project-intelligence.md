# Lifecycle & Project Intelligence

Use this guide when a project moves between milestones, resumes after a pause, changes requirements, approaches release, or enters maintenance. The roadmap is the execution view; project documents remain a concise source of truth.

## 1. Treat lifecycle stages as revisitable

Use only stages that fit the project:
- **Discovery:** understand users, outcomes, workflows, constraints, and high-impact uncertainty.
- **Foundation:** establish the smallest working architecture, development workflow, and end-to-end path.
- **MVP:** deliver the smallest coherent scope that validates the agreed outcome.
- **Hardening:** address reliability, security, accessibility, performance, compatibility, and operational gaps that matter for the target.
- **Release:** package and prepare the agreed delivery, verify release criteria, and obtain explicit authorization for external publication/deployment.
- **Maintenance:** handle defects, dependencies, compatibility, backups, support, and measured improvements.

Stages are not a mandatory waterfall. A project may return to discovery after new evidence, skip irrelevant stages, or remain a prototype without production release/maintenance ceremony. Record the current stage in ROADMAP.md when useful.

## 2. Use project files as complementary sources of truth

Do not duplicate the same information across files:

| File | Owns | Update when |
|---|---|---|
| PROJECT.md | Stable purpose, users, outcomes, success measures, agreed scope, constraints | Goals, users, success criteria, or durable scope changes |
| ROADMAP.md | Current stage, milestones, task status, acceptance criteria, verification, blockers | Work starts/finishes, priority/status changes, or evidence changes sequencing |
| DECISIONS.md | Consequential decisions, alternatives, trade-offs, revisit triggers | Architecture, data, security, cost, compatibility, or other durable choices change |
| SESSION.md | Current state, changes, checks, blockers, next action | Meaningful work ends, context is handed off, or work pauses |
| AGENTS.md | Stable project-wide rules and verified commands | A durable workflow rule or command is verified to change |
| PRD/specification | Detailed requirements and domain rules when project complexity warrants | Detailed requirements change |

If a file does not exist and is not needed, do not create it just to fill a checklist. Keep small projects lightweight.

## 3. Resume from evidence, not memory guesses

When continuing an existing project:
1. Read AGENTS.md and SESSION.md when present.
2. Check the current git status and relevant recent changes when tools allow.
3. Read the relevant parts of PROJECT.md, ROADMAP.md, DECISIONS.md, and any linked specification.
4. Inspect the actual source, tests, manifests, and runtime state relevant to the next task.
5. Compare recorded status with current evidence; flag stale or contradictory entries.
6. State the next smallest useful action and unresolved blocker, not a generic repository summary.

If SESSION.md is missing or stale, reconstruct a concise handoff from current repository evidence. Never assume a task is complete from a prior status label alone.

## 4. Update only durable project state

At the end of meaningful work:
- Update ROADMAP.md with actual status, acceptance evidence, and blockers.
- Update SESSION.md with changed areas, checks actually run, limitations, and one concrete next action.
- Update PROJECT.md only if stable goals, scope, users, or constraints changed.
- Update DECISIONS.md only for consequential choices and trade-offs.
- Update AGENTS.md only for stable, verified instructions or commands.

Do not rewrite every file after every task. For a small Quick task that changes no durable state, a concise completion summary is enough.

## 5. Handle iteration and changed requirements

When new evidence or user priorities change a requirement:
1. Identify what changed and whether it is confirmed, inferred, or an assumption.
2. Trace the impact to user journeys, scope, acceptance criteria, architecture, data, risks, and dependencies.
3. Identify affected roadmap items and decisions; mark obsolete tasks rather than silently deleting their history.
4. Ask one high-impact question if the change has materially different paths or consequential trade-offs.
5. Update only affected source-of-truth documents after the decision.
6. Re-plan the next smallest verifiable step.

Do not treat the original plan as immutable. Equally, do not silently expand scope because an idea appeared during implementation.

## 6. Keep quality continuous

Define verification with acceptance criteria before implementation where practical. Run focused checks during development and relevant regression checks after changes. Increase QA for security, sensitive data, payments, migrations, concurrency, and release-critical behavior.

A failed or unavailable check remains visible as a failure, limitation, or blocker. Do not mark a roadmap task DONE merely because code was committed. Record evidence that criteria were met or explicitly record an accepted verification gap.

## 7. Release readiness and authorization

Prepare a release only when the project has a real delivery target. Check the applicable items:
- agreed release scope and acceptance criteria;
- build/package and clean-install or upgrade behavior;
- critical user journeys and relevant regression tests;
- security, privacy, permissions, and sensitive data handling;
- accessibility, performance, compatibility, and reliability where relevant;
- configuration, documentation, support, backup/restore, and known issues;
- versioning, licensing, dependency and supply-chain considerations;
- rollback or recovery plan proportionate to impact.

A checklist is not proof: attach actual results and mark unrun checks. Obtain explicit user authorization before publishing, deploying, tagging a release, changing production data, or performing other externally visible or hard-to-reverse actions.

## 8. Maintenance and project closure

For a maintained product, capture ownership and cadence only where useful: supported versions, dependency/security updates, backup verification, monitoring, issue triage, compatibility, and recovery procedures.

For a prototype or one-off script, a short handoff and known-limitations note may be sufficient. Do not invent a maintenance program where no ongoing operation exists.
