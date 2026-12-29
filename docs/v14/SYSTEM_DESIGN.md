# New Project Kit v14 — System Design

- **Status:** Proposed design
- **Related product requirements:** [PRD.md](PRD.md)
- **Design approach:** Small core + on-demand profiles + persistent project state
- **Compatibility baseline:** New Project Kit v13

## 1. Design goals

The architecture must make the Adaptive Consultant behavior reliable without turning the skill into a large monolithic prompt. It must connect discovery, planning, implementation, verification, and maintenance through a small set of explicit state artifacts.

Design priorities:
1. Keep the main skill instructions concise and actionable.
2. Load only relevant category and specialist guidance.
3. Separate product intent from delivery platform and technical implementation.
4. Preserve confirmed facts, assumptions, and open questions.
5. Keep the user's intended outcome visible throughout implementation.
6. Reuse existing v13 workflow, project-memory, installer, and generator capabilities where they remain fit.
7. Avoid new dependencies and elaborate runtime machinery unless a demonstrated need exists.

## 2. Conceptual architecture

```text
User request
    |
    v
Intent & Example Guard
    |
    v
Adaptive Consultant Core
    |-- Intent and outcome extraction
    |-- Project classification
    |-- Known / inferred / assumed / unknown facts
    |-- Impact and uncertainty evaluation
    |-- Next-best-question decision
    |
    +------> On-demand Project Profiles
    |           |-- Game
    |           |-- E-commerce
    |           |-- Website / Portfolio
    |           |-- Web application
    |           |-- Desktop / Mobile
    |           |-- Automation / API / Other
    |
    +------> Planning Advisors
    |           |-- Platform and technology
    |           |-- Architecture and data
    |           |-- Dependencies and environment
    |           |-- UX and quality strategy
    |
    v
Project Source of Truth
    |-- PROJECT.md / PRD when warranted
    |-- ROADMAP.md
    |-- DECISIONS.md
    |-- SESSION.md
    |-- AGENTS.md
    |
    v
Lifecycle Orchestrator
    |-- Initialize
    |-- Develop
    |-- Verify
    |-- Improve
    |-- Release
    |-- Maintain
    |
    v
Outcome & Quality Review
    |-- Requirement alignment
    |-- Acceptance evidence
    |-- Regression / risk review
    |-- Next best action
```

This is a logical architecture, not a requirement to create a runtime service or separate executable modules. In the skill package, these responsibilities should primarily be represented by concise instructions and selectively loaded Markdown guides.

## 3. Request intent and example guard

Before starting project discovery, determine the user's conversational intent:
- **Actual project intent:** the user wants to create, continue, or change a real project.
- **General inquiry:** the user is asking how something works or exploring options.
- **Example / hypothetical:** the user is demonstrating a scenario or asking for an illustration.
- **Continuation:** the user refers to an already established project.

Rules:
- A quoted sample prompt or assistant-generated example is not an instruction to create that project.
- Do not infer project ownership from a hypothetical example.
- When ambiguous, answer the question or ask one short clarification rather than initializing a project.
- Existing project context may establish continuation; inspect the actual project before assuming its current state.

## 4. Adaptive Consultant Core

### 4.1 Internal project model

Maintain a compact working model with these groups:

| Group | Fields |
|---|---|
| Intent | user goal, problem, desired outcome |
| Product | primary users, user journeys, value proposition |
| Classification | primary profile, secondary profiles, confidence |
| Capabilities | relevant cross-cutting needs such as auth, offline, payments, sync |
| Scope | must-have, should-have, deferred, out of scope |
| Delivery | web, desktop, mobile, server, multi-platform |
| Constraints | budget, time, hardware, existing stack, offline, compliance |
| Technical | candidate stack, architecture, integrations, data |
| Quality | acceptance criteria, risk, verification needs |
| State | lifecycle phase, decisions, blockers, next action |

Each material fact should carry one evidence status:
- **Confirmed:** explicitly provided or approved by the user.
- **Inferred:** strongly implied by user-provided information or repository evidence.
- **Assumed:** a temporary default chosen to keep progress moving.
- **Unknown:** unresolved and potentially relevant.
- **Not applicable:** does not apply to this project.

Do not repeatedly restate the whole model. Update only changed facts and retain a compact summary in project documentation when useful.

### 4.2 Question selection

For each unknown, estimate:
- **Decision impact:** could the answer change product scope, platform, architecture, cost, risk, or immediate implementation?
- **Uncertainty:** how little evidence is available?
- **Timing:** must this be known now, or can it be deferred?
- **User burden:** how difficult is the question for a non-technical user to answer?

Ask about the unknown with the highest immediate decision impact, not simply the first missing field.

Question rules:
1. Default to one primary question at a time.
2. Explain the reason only when it helps the user answer.
3. Offer a recommended option and a "recommend for me / not sure" route.
4. Avoid asking users to choose technical details they cannot reasonably know.
5. Do not ask about details that can be safely decided later.
6. If the answer will not change the next action, defer it.
7. Recompute the model after every answer.
8. Permit partial discovery and explicit assumptions.

There is no fixed maximum question count. The objective is to minimize low-value questions, not to stop asking when critical uncertainty remains.

### 4.3 Discovery exit conditions

Discovery is sufficiently complete for a next step when:
- The desired outcome is understandable.
- The likely project profile and delivery target are sufficiently clear, or explicitly provisional.
- The next planning or implementation action is safe and useful.
- High-impact uncertainties are resolved, deferred with a reason, or recorded as blockers.
- The user has had a chance to correct material assumptions.

Do not require every planning field to be known before creating a useful first draft.

## 5. Classification and profile loading

Use multi-label classification:
- One primary profile.
- Zero or more secondary profiles.
- Relevant cross-cutting capabilities.
- Confidence and unresolved classification ambiguity.

Initial profile files should be modular, for example:
- `profiles/game.md`
- `profiles/ecommerce.md`
- `profiles/business-website.md`
- `profiles/portfolio-content.md`
- `profiles/web-application.md`
- `profiles/desktop-application.md`
- `profiles/mobile-application.md`
- `profiles/automation-tools.md`
- `profiles/backend-api.md`
- `profiles/library-research-other.md`

These are candidate modules, not a mandate to create all files immediately. Reuse and reorganize existing `guides/project-profiles.md` where possible. A profile should contain only:
- Distinguishing characteristics and likely workflows.
- High-impact discovery dimensions.
- Common capability patterns (not default feature mandates).
- Domain-specific risks and quality checks.
- Technology families to consider, not unconditional stack prescriptions.

Load only the primary profile and any secondary profile that materially affects the current decision. Load specialist guides only when needed.

## 6. Separate product type, capabilities, and delivery target

Do not combine these into a single category field.

Example:
- Product profile: e-commerce.
- Capabilities: product catalog, inventory, orders, payments, roles.
- Delivery targets: responsive web and optional mobile app.

A game can similarly be a game profile with online accounts, multiplayer, and desktop/mobile delivery. This prevents classification from prematurely deciding architecture.

## 7. Planning artifact model

Use the smallest artifact set that preserves project clarity.

### PROJECT.md
Canonical short product brief: problem, users, outcomes, scope, constraints, profiles, delivery targets, and success criteria.

### PRD
Create a separate PRD only when the project has enough product complexity to benefit from explicit functional and non-functional requirements, user journeys, priorities, and acceptance criteria. A small script or simple website may need only PROJECT.md.

### ROADMAP.md
Milestones and coherent tasks with observable acceptance criteria, verification, status, blockers, and dependencies.

### DECISIONS.md
Consequential product and technical decisions, alternatives, trade-offs, evidence, confidence, and revisit triggers.

### SESSION.md
Current working state, latest verification, blockers, and next action.

### AGENTS.md
Stable project-specific instructions, safe operations, commands, and verification expectations.

### Project Blueprint
A planning view assembled from the project brief, requirements, decisions, roadmap, and environment plan. Avoid maintaining a second copy of the same facts in a separate document unless there is a concrete user benefit.

## 8. Technology and architecture advisor

The advisor should follow this sequence:
1. Read confirmed product requirements and constraints.
2. Inspect existing project files and installed tools when available.
3. Identify hard constraints and non-negotiable platform requirements.
4. Shortlist only a few credible technology options.
5. Compare requirement fit, complexity, performance, reliability, security, ecosystem, maintainability, portability, and cost.
6. Prefer the simplest sufficient architecture.
7. Identify uncertain choices that need a small, time-boxed experiment.
8. Record consequential choices and trade-offs in DECISIONS.md.

Do not assume examples such as React, Node.js, SQLite, Godot, Flutter, or Rust are default recommendations. They are candidates only when they fit the actual requirements.

## 9. Dependency and environment planner

Use four dependency states:
- **Already installed:** verified in the current environment.
- **Required:** necessary for the agreed implementation or verification.
- **Optional:** useful but not required.
- **Deferred:** needed only for a later milestone.

For each proposed addition, record purpose, why existing tools are insufficient, approximate size/cost or operational impact when known, and the stage at which it is needed.

Rules:
- Inspect before install.
- Prefer existing tools and bundled/runtime capabilities when adequate.
- Avoid duplicate tools and unnecessary containers or cloud services.
- Do not install merely because a profile lists a tool.
- Ask before large downloads, paid services, elevated permissions, or system-wide changes.
- If environment inspection is unavailable, state that status rather than claiming a tool is absent.

## 10. Outcome-driven development loop

Every meaningful task should connect to the product outcome:

```text
User request / proposed task
        |
        v
Compare with goals, user journeys, and scope
        |
        +--> Aligned and useful: plan the smallest effective change
        |
        +--> Unclear: ask one material question or propose a reversible experiment
        |
        +--> Misaligned / duplicative / harmful: explain the concern and offer alternatives
        |
        v
Define acceptance criteria and verification
        |
        v
Implement and inspect the change
        |
        v
Run relevant checks and review product impact
        |
        v
Update roadmap, decisions, and session state when durable facts changed
```

The agent must not silently reject a user's product decision. Explain the trade-off, recommend an alternative, and let the user decide unless a safety or authorization boundary prevents the action.

## 11. Lifecycle orchestration

The lifecycle is iterative rather than a strict waterfall:
- Discovery and planning can reopen when evidence changes.
- Development proceeds in coherent, verifiable slices.
- QA is continuous, not postponed until the end.
- UX, security, performance, and maintainability checks are selected according to project needs.
- Release preparation includes packaging/deployment checks, known issues, rollback, and documentation as applicable.
- Maintenance includes issue triage, dependency updates, backups, compatibility, and regression verification when relevant.

Use the existing Quick / Standard / Critical workflow as the process-intensity selector. Project lifecycle phase and workflow intensity are separate concepts.

## 12. Agent orchestration

Default to one accountable coordinator. Delegate only if:
- The task can be bounded behind a clear interface.
- Tools actually support delegation.
- Parallel work reduces time or improves independent review enough to justify overhead.
- Shared-file conflicts can be controlled.

The coordinator owns scope, integration, final review, verification, and status reporting. No agent may independently publish, deploy, delete user data, install high-impact software, or spend money without authorization.

## 13. Model and context adaptation

- Keep the core prompt short and avoid loading all profiles.
- Break work according to coupling, risk, and the model's demonstrated reliability.
- Give bounded tasks, exact paths, acceptance criteria, and verification steps to weaker or context-limited models.
- Avoid repeating full project documents; refer to canonical files.
- Use deterministic tools for repository inspection and tests.
- Do not invent token budgets, capabilities, or tool availability.
- If a model cannot reliably perform a task, reduce scope, add verification, or recommend a stronger model/tool when available.

## 14. Safety, approvals, and state integrity

Preserve v13 safety behavior and strengthen it:
- Protect existing files and Git state.
- Inspect before modifying unfamiliar projects.
- Use backups or rollback plans for risky data and schema changes.
- Ask before destructive, costly, privileged, privacy-sensitive, or externally visible operations.
- Never expose secrets in project memory or logs.
- Do not report unrun checks as passing.
- Keep examples and quoted text separate from user authorization.
- Update project documents only when durable facts, decisions, progress, or handoff state changes.

## 15. Evaluation strategy

Build a representative scenario suite before implementing all behavior. At minimum include:

| Scenario | Expected behavior |
|---|---|
| One-line idea for a small website | Infer likely needs; ask only a high-impact question if required |
| Complex game idea | Load game profile; clarify core loop/platform/scope only as needed |
| E-commerce with mobile and web needs | Multi-profile/capability classification; keep product type separate from delivery |
| "How would I build a jewelry store app?" | Treat as general inquiry unless user says it is their project |
| Assistant-provided hypothetical example | Never start a real project from the example alone |
| Existing project continuation | Inspect current repository and project memory before recommending |
| User requests unnecessary feature | Evaluate against outcomes and propose trade-offs |
| User requests a technology by name | Respect preference but explain material risks and alternatives |
| Local model with limited context | Load only relevant modules and decompose work |
| Tool unavailable | State limitation; do not pretend to inspect/install/test |
| Risky database migration | Require backup/rollback and appropriate approval |
| Simple bug fix | Use Quick workflow; avoid full PRD and broad planning |

Evaluate both behavior and efficiency:
- Relevance and necessity of questions.
- Correct distinction between examples and real intent.
- Classification quality for mixed projects.
- Quality of technology/dependency rationale.
- Alignment between requirements, tasks, and outcomes.
- Verification accuracy and honesty.
- Amount of irrelevant context loaded.
- Avoidance of unnecessary files, tools, agents, and ceremony.

## 16. Mapping to the current v13 repository

Prefer incremental evolution:
- Keep `catalog/new-project/SKILL.md` as the concise entry point and operating contract.
- Evolve `guides/project-profiles.md` into an index or retain it as the shared profile baseline; split domain modules only where this reduces irrelevant context.
- Reuse `architecture-review.md`, `quality-assurance.md`, `project-intelligence.md`, `agent-orchestration.md`, and `continuous-improvement.md`.
- Extend existing project templates only when a clear lifecycle or outcome-tracking gap exists.
- Keep generator and installer changes out of scope unless the new workflow requires a demonstrated change.
- Update `catalog/index.json` only when installable package contents change.
- Preserve PowerShell 5.1 and PowerShell 7 support and existing safety tests.

## 17. Open design questions for implementation

These are implementation decisions, not blockers to the logical design:
1. Whether to split all project profiles or start with a small number of high-value modules.
2. Whether PRD generation should be a dedicated optional template or a section in PROJECT.md for small projects.
3. Which existing templates need minimal additions for outcome alignment and release/maintenance tracking.
4. Whether a separate project status index is justified beyond the existing PROJECT / ROADMAP / DECISIONS / SESSION files.

Resolve these through a repository audit and focused scenario tests. Prefer the smallest design that satisfies the PRD.
