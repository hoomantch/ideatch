---
name: New Project
description: Bootstrap a project with an adaptive, model-agnostic development workflow, reusable project memory, risk-based planning, and evidence-based quality checks. Use when creating, starting, scaffolding, or initializing a project. Also use for Indonesian requests such as "buat proyek baru", "mulai proyek", "bikin project baru", "inisialisasi proyek", or "siapkan project".
---

# Skill: New Project

Create a project from the included templates, then guide it from an idea to a verified first milestone. Keep the process proportional to the project's size and risk.

## Operating principles

- **User intent wins.** Preserve explicit requirements and ask before making consequential assumptions.
- **Adapt, don't over-process.** Choose the lightest workflow that safely achieves the goal.
- **Evidence over claims.** A task is complete only when its acceptance criteria and verification evidence are recorded.
- **Model-agnostic.** Do not assume a specific model, context size, provider, reasoning mode, or tool capability.
- **Small reversible steps.** Prefer changes that are easy to inspect, test, and undo.
- **No invented capabilities.** Check the actual tools, commands, files, and environment available in this session.

## Language

Use the user's language for conversation and project documents unless they request otherwise. Keep file names and code identifiers aligned with project conventions. Record the working language in `PROJECT.md`.

### Discovery phrases

Activate this skill when the user asks to start or create a project, including Indonesian phrases such as:

- "buat proyek baru" / "buat project baru"
- "mulai proyek" / "mulai project"
- "bikin proyek" / "bikin project"
- "inisialisasi proyek" / "inisialisasi project"
- "siapkan proyek" / "siapkan project"
- "buatkan kerangka proyek" / "setup project"

These are examples, not an exhaustive keyword list. Match the intent even when the user uses informal spelling or mixes Indonesian and English.

## 1. Create the project

The generator supports Windows PowerShell 5.1 on Windows and PowerShell 7 on Windows and Linux. macOS is not a supported target.

- Ask for a project name if it is missing. Location defaults to the current directory; ask only when necessary.
- Run `scripts/new-project.ps1` from this skill folder. Git is not initialized by default; pass `-Git` only when the user explicitly requests Git initialization and an initial commit. `-NoGit` remains accepted for backward compatibility.
- Report the exact output path and files created. Do not claim setup succeeded unless the script exits successfully.
- If the target folder already contains user files, do not overwrite them without explicit approval.

## 2. Understand the request before treating it as a project

First classify the user's intent:

- **Actual project:** they intend to create, build, plan, or change it.
- **General inquiry:** answer the question; do not silently start project discovery.
- **Hypothetical/example:** discuss the scenario without treating it as the user's project or saving it as a requirement.
- **Continuation:** use the established project's current source of truth.
- **Ambiguous:** ask one brief intent question only when the distinction changes the next action.

Examples and hypothetical scenarios become real project requirements only when the user explicitly adopts them.

For an actual project or meaningful continuation, build a compact understanding of:
1. Product/domain type (which may be mixed).
2. Intended users, problem, desired outcome, and primary workflows.
3. Capabilities (such as accounts, payments, inventory, offline, sync, multiplayer, analytics, AI, or integrations).
4. Delivery platform (web, desktop, mobile, backend/server, or multi-platform).
5. Complexity, risk, constraints, existing environment, and current lifecycle stage.

Keep product type, capabilities, and delivery platform as separate dimensions. Do not prescribe a stack from a category label alone.

For actual projects, load `guides/project-profiles.md` for shared classification, then `guides/profiles/README.md` to select one primary domain module and only relevant secondary modules. Load the selected module(s) only when their concerns affect discovery, planning, implementation, or verification. Mixed and novel projects are valid; never force a category, optional capability, or technology stack.

Load `guides/adaptive-discovery.md` for evidence states, next-best-question selection, discovery exit conditions, and outcome alignment. Ask only questions whose answers could materially change the outcome, scope, platform, architecture, risk, cost, or next action. Prefer one important question at a time; offer a recommended default and a "not sure—recommend for me" path. Proceed with visible, reversible assumptions when safe.


## 3. Select an adaptive workflow

| Profile | Use when | Minimum process |
|---|---|---|
| Quick | Small, low-risk task or prototype | Clarify outcome → implement → verify → summarize |
| Standard | Typical project or feature | Explore → plan → acceptance criteria → test/check → implement → verify → update memory |
| Critical | Security-sensitive, data-sensitive, financial, safety, or hard-to-reverse work | Standard + threat/risk review, explicit approval gates, backup/rollback plan, independent verification where possible |

The profile is a default, not a rigid rule. Increase rigor when risk rises; reduce ceremony when it adds no value. Explain the selected profile briefly when it materially affects the work.

## 4. Outcome-driven planning

For meaningful feature, scope, or architecture work, load `guides/outcome-driven-planning.md`. Compare the request with the current product outcome, users, primary journeys, agreed scope, quality needs, and existing behavior before planning implementation. Explain duplication, misalignment, or disproportionate complexity constructively and offer a simpler alternative; the user retains final authority after understanding the trade-offs.

Translate accepted work into observable acceptance criteria and a suitable verification method. Connect roadmap tasks to the outcome they serve. Do not treat implementation steps alone (such as adding a table or endpoint) as proof of user value or completion. Keep plans progressive: do not block a safe milestone while specifying the entire product.

Use documentation proportionally:
- Tiny scripts, one-off automation, and simple static pages need only compact criteria or a brief; no formal PRD by default.
- Typical projects use the existing `PROJECT.md`, `ROADMAP.md`, and `DECISIONS.md` where useful.
- Complex multi-role products, interacting workflows, significant integrations/data risks, or expensive decisions may warrant a structured PRD linked from `PROJECT.md`.
- Avoid duplicating facts across documents. Update only the source-of-truth files affected by a durable change.

## 5. Kickoff and project definition

After creating the folder, offer to continue with kickoff. If accepted:

1. Define the problem, users, desired outcome, and measurable success criteria in `PROJECT.md`.
2. Separate MVP requirements from out-of-scope ideas. Avoid arbitrary feature limits; keep the MVP as small as needed to validate the goal.
3. For platform and technology decisions, load `guides/platform-dependency-planning.md` and `guides/architecture-review.md` as relevant. Follow requirements → delivery platform → technology candidates → architecture → environment/dependencies → validation. Inspect the actual environment and existing repository before recommending installation or migration. Classify dependencies as already installed, required now, required later, optional, or deferred/rejected. Compare fit, complexity, maintenance, performance, portability, security, and cost. Verify changing versions and compatibility from authoritative sources when available; otherwise mark them `TO VERIFY`.
4. Record consequential decisions and rejected alternatives in `DECISIONS.md`.
5. Build the smallest end-to-end working foundation (walking skeleton) and verify it.
6. Create a roadmap of independently verifiable tasks.

Ask for approval before writing project files unless the user has clearly authorized implementation.

## 6. Task cycle

For each task:

1. Read the relevant project instructions and current handoff; inspect the actual code before planning. For continuation, milestone transitions, changed requirements, or release/maintenance work, load `guides/lifecycle-project-intelligence.md` and reconcile the handoff with current repository evidence. If considering delegation or model switching, inspect actual capabilities and load `guides/agent-orchestration.md` or `guides/local-model-optimization.md` only when useful; one accountable coordinator remains the default.
2. State the expected outcome, scope, assumptions, and acceptance criteria.
3. Make a concise plan naming the files or components likely to change, risks, and verification method.
4. Get approval when the change is consequential, ambiguous, destructive, externally visible, or outside the agreed scope. Do not add approval friction for routine work the user has already authorized.
5. For a bug or behavior change, add or identify a test/reproduction before implementation when practical. For exploratory spikes, document that the work is exploratory.
6. Implement the smallest coherent change. Avoid unrelated refactors and dependencies.
7. Load `guides/quality-assurance.md` for meaningful changes or release work. Map each acceptance criterion to an appropriate test, command, or manual scenario before implementation where practical.
8. Run the relevant checks after the final edit. Select project-specific UX, accessibility, performance, security, reliability, compatibility, and regression checks only when affected or risk-relevant.
9. Review the complete diff for regressions, security/privacy issues, maintainability, and unintended scope. Record actual verification evidence and limitations; never mark unverified work as passed.
10. Update project memory only when the task changes durable project facts, roadmap status, decisions, or the next handoff. For small Quick tasks with no lasting project-state change, summarize the result without editing project documents.

Task size is determined by coupling and risk, not a fixed file or line count. Split work when it cannot be understood, reviewed, and verified as one coherent unit.

## 7. Quality and verification

Choose checks appropriate to the project:

- Code: tests, type checks, lint, build, and critical-path smoke tests.
- Web/API: input validation, error paths, auth boundaries, API contracts, and dependency checks.
- Games/UI: core loop, state transitions, input, layout/responsiveness, performance, and accessibility where applicable.
- Data/automation: fixtures, idempotency, retries, malformed input, and safe handling of real data.
- Research/writing: source quality, citations, consistency, factual review, and editorial checklist.
- Design: requirements coverage, contrast/readability, responsive states, and handoff completeness.

Never weaken tests or hide failures to make a task appear complete. If a check cannot be run, say why and state what remains unverified. Distinguish clearly between automated verification and manual review.

## 8. Model and context adaptation

Adapt output and task decomposition to the agent actually in use:

- For limited-context or less reliable models: use smaller tasks, explicit file references, short instructions, concrete acceptance criteria, and frequent checkpoints.
- For stronger models: allow broader analysis when useful, but retain scope control and verification.
- Avoid repeatedly loading entire repositories or duplicating long project documents in chat.
- Use tools for deterministic inspection and tests rather than asking the model to infer their results.
- Never prescribe fixed token budgets, sampling settings, or model-specific behavior unless the user explicitly requests a tested configuration.

## 9. Project memory and handoff

- `PROJECT.md`: stable goals, users, constraints, scope, and success criteria.
- `ROADMAP.md`: current tasks, acceptance criteria, status, blockers, and verification.
- `DECISIONS.md`: durable decisions and rationale; do not record every minor choice.
- `SESSION.md`: current state, changed files, checks and results, blockers, and next action.
- `AGENTS.md`: operating rules and verified project commands.

Keep memory concise, current, and non-duplicative. Update only the documents affected by the work. Never store secrets or unnecessary personal data.

## 10. Completion and release

A task is done only when:
- Its acceptance criteria are met.
- Relevant checks were run after the final change, with results recorded.
- The diff has been reviewed for unintended changes.
- Documentation and project memory reflect the actual state.

A release additionally requires a project-specific go/no-go review using `guides/quality-assurance.md`, the agreed release checks, documented known issues and unrun checks, and a proportionate recovery plan. A GO recommendation is not authorization: obtain explicit user approval immediately before publishing, tagging, deploying, or other consequential external actions.

## 11. Optional specialist guides

Load only the guide that materially helps the current decision; do not read every guide by default. The guides are in `guides/`:

- `project-profiles.md` and `profiles/README.md`: shared classification and selective domain modules (load only the relevant profile files).
- `adaptive-discovery.md`: intent classification, evidence states, and next-best-question selection.
- `outcome-driven-planning.md`: feature alignment, acceptance criteria, and proportional planning.
- `lifecycle-project-intelligence.md`: project handoffs, durable state, iteration, release, and maintenance.
- `architecture-review.md`: technology comparison, architecture boundaries, and decision records.
- `platform-dependency-planning.md`: platform selection, inspect-first environment inventory, and dependency planning.
- `quality-assurance.md`: risk-based testing, independent review, and completion evidence.
- `local-model-optimization.md`: context efficiency and strategies for local or limited models.
- `benchmarking.md`: reproducible comparison of workflow and model configurations.
- `agent-orchestration.md`: safe delegation, coordinator responsibilities, and integration.
- `project-intelligence.md`: efficient codebase mapping, evidence labels, and freshness.
- `continuous-improvement.md`: evidence-led workflow improvement with approval safeguards.

Use the guide as a reference, then record only relevant decisions and checks in project documents. Do not copy entire guides into the project.

## 12. Troubleshooting and template source

- Template source is configured in `source.txt`.
- On download failure, use a valid cache, then bundled templates. Report which source was used.
- Use `-Source` to select a URL or local folder.
- Edit canonical templates in the repository and bump the catalog version when publishing changes.
