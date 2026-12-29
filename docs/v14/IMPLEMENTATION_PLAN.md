# New Project Kit v14 — Implementation Plan

- **Status:** Phases 0–6 implemented and merged; Phase 7 in progress; Phase 8 final regression/release audit pending
- **Prerequisites:** [PRD](PRD.md) and [System Design](SYSTEM_DESIGN.md)
- **Baseline:** New Project Kit v13 on `main`
- **Delivery principle:** Incremental, test-first where practical, backward-compatible

## 1. Execution strategy

Implement v14 as a sequence of small, reviewable increments. Each increment must:
1. Solve a specific behavior gap identified in the PRD.
2. Reuse existing v13 instructions, guides, templates, and tests where suitable.
3. Add or update focused scenario tests.
4. Preserve installer and generator safety.
5. Update documentation only when it is the source of truth for the changed behavior.
6. Pass relevant CI checks before moving to the next dependent increment.

Do not perform a broad rewrite. Do not add a runtime dependency merely to implement behavior that can be expressed clearly through the existing skill and Markdown guide structure.

## 2. Phase 0 — Baseline audit and behavior map

**Goal:** Understand the actual v13 implementation before changing it.

### Work
- Read the current skill entry point, guide index, all relevant guides, templates, catalog metadata, installer/generator behavior, and CI tests.
- Map each PRD capability to existing files and mark it as: reuse, extend, split, replace, or missing.
- Identify duplicate or conflicting instructions.
- Record current package version and installer compatibility expectations.
- Establish baseline tests and current CI status.

### Likely files to inspect
- `catalog/new-project/SKILL.md`
- `catalog/new-project/guides/*`
- `catalog/new-project/templates/*`
- `catalog/index.json`
- installer and generator scripts
- test and workflow files

### Deliverables
- A concise capability-to-file map.
- A list of behavior gaps with evidence.
- A minimal change plan for the first implementation increment.

### Exit criteria
- No implementation change is proposed without identifying its current counterpart or confirming it is missing.
- Existing tests and package behavior are understood.
- Any v13 regression risks are recorded.

## 3. Phase 1 — Adaptive Consultant core

**Goal:** Make the main skill analyze user intent and project context before asking questions or initiating work.

### Work
- Add explicit intent distinction: actual project request, general inquiry, hypothetical/example, and continuation of an existing project.
- Add an example/hypothetical safeguard so demonstrations are never treated as authorization to create a project.
- Define the compact project understanding model: goals, users, outcome, scope, profile, capabilities, delivery target, constraints, quality needs, uncertainty, and next action.
- Define evidence labels: confirmed, inferred, assumed, unknown, and not applicable.
- Add the question-value rule: ask only when the answer could materially change the next decision or action.
- Default to one high-value question at a time; offer a sensible recommendation / "not sure" path.
- Define discovery exit conditions and allow partial plans with explicit assumptions.
- Preserve existing Quick / Standard / Critical workflow selection, but clarify that workflow intensity is separate from project lifecycle phase.

### Likely files
- `catalog/new-project/SKILL.md`
- New or existing discovery guide(s), selected after Phase 0 audit.

### Tests
- User gives a one-line actual project idea.
- User asks a general "how would I build..." question.
- User quotes an example prompt.
- Assistant previously supplied a hypothetical example and user answers within that hypothetical.
- User continues an existing project.
- User does not know technical choices and asks for a recommendation.
- Low-impact unknown can safely be assumed or deferred.
- High-impact uncertainty triggers a focused question.

### Exit criteria
- The skill distinguishes actual project intent from examples.
- It does not force a fixed questionnaire.
- It does not ask users to choose technologies prematurely.
- It records assumptions and unresolved high-impact questions.
- Quick tasks do not trigger heavyweight discovery.

## 4. Phase 2 — Classification and modular profiles

**Goal:** Classify products flexibly and load only relevant domain guidance.

### Work
- Separate product category, cross-cutting capabilities, and delivery platform.
- Support one primary profile plus relevant secondary profiles.
- Audit existing `project-profiles.md`; retain useful shared content and split only where selective loading materially reduces irrelevant context.
- Prioritize initial profiles based on existing user scenarios and common project types:
  1. Game development.
  2. Website / portfolio / content.
  3. Web application / SaaS.
  4. E-commerce / business operations.
  5. Desktop / mobile application.
  6. Automation / developer tools / backend API.
- Keep profile files concise and use a consistent schema: domain concerns, discovery dimensions, common capabilities, risks, quality checks, and technology families.
- Add a profile index that explains when each module should be loaded.

### Tests
- Pure game, pure portfolio, e-commerce, and management application.
- Mixed e-commerce + inventory + mobile delivery.
- Game with online accounts and multiplayer.
- Unknown or novel project type.
- Profile should not mandate optional features or a fixed stack.

### Exit criteria
- Mixed projects can be represented without forcing one exclusive category.
- Delivery target is not inferred solely from product category.
- Irrelevant profile content is not loaded by default.
- Unknown categories fall back to a general profile without blocking progress.

## 5. Phase 3 — Outcome-driven planning and artifacts

**Goal:** Ensure the plan is tied to product outcomes and proportionate to project complexity.

### Work
- Add a requirement-to-outcome evaluation before accepting meaningful feature work.
- Define a constructive response pattern for misaligned, duplicative, risky, or overcomplicated requests: explain concern, impact, and alternative; preserve user authority.
- Connect requirements to user journeys, acceptance criteria, roadmap tasks, and verification.
- Audit existing `PROJECT.md`, `ROADMAP.md`, `DECISIONS.md`, `SESSION.md`, and `AGENTS.md` templates.
- Add only missing fields; avoid duplicate project facts.
- Define when a formal PRD is warranted versus a compact project brief.
- Ensure project plans distinguish confirmed decisions, assumptions, deferred questions, and out-of-scope work.

### Tests
- Requested feature strengthens the agreed outcome.
- Requested feature duplicates existing functionality.
- Requested feature harms usability or adds disproportionate complexity.
- User knowingly chooses a trade-off after receiving advice.
- Tiny script / small static site does not receive excessive documentation.
- Complex multi-role application receives sufficient requirements and acceptance criteria.

### Exit criteria
- Meaningful work can be traced to an agreed outcome or explicit user decision.
- Tasks have observable acceptance criteria.
- Planning artifacts are proportional to project complexity.
- The user can correct assumptions and change scope.

## 6. Phase 4 — Platform, technology, and dependency planning

**Goal:** Make technical choices grounded in requirements and the actual environment.

### Work
- Define a decision sequence: requirements and constraints → platform → technology candidates → architecture → environment and dependencies.
- Require concise reasons and trade-offs for material recommendations.
- Include cost, maintenance, ecosystem, performance, portability, security, and existing project constraints where relevant.
- Require environment inspection before asserting that tools are installed or missing.
- Categorize dependencies as already installed, required, optional, or deferred.
- Distinguish local-only, hosted, and hybrid requirements without assuming cloud.
- Ask before large downloads, paid services, elevated permissions, or system-wide changes.
- Avoid prescribing a specific stack from a profile alone.

### Tests
- Simple static website.
- Interactive web app with persistent data.
- Offline-first desktop application.
- Mobile app requiring device capabilities.
- Existing repository with an established stack.
- Environment inspection unavailable.
- Optional database/container/cloud tool is not installed but is not yet needed.

### Exit criteria
- Recommendations are explainable and requirement-driven.
- Existing project technology is respected unless a migration is justified.
- No unnecessary installation is proposed as mandatory.
- Unknown environment state is reported honestly.

## 7. Phase 5 — Lifecycle and project intelligence integration

**Goal:** Connect planning to implementation and preserve a reliable project state.

### Work
- Map discovery and planning outputs into the existing project-memory model.
- Define update rules for PROJECT, ROADMAP, DECISIONS, SESSION, and AGENTS.
- Make the roadmap the execution source for milestones, task status, blockers, and acceptance criteria.
- Add task-cycle guidance that checks product outcome, scope, acceptance criteria, and relevant verification.
- Ensure QA is continuous and risk-based, not a final-stage-only checklist.
- Define iteration behavior when requirements, evidence, or architecture change.
- Add release and maintenance guidance for applicable project types.

### Tests
- Resume an interrupted project from documentation.
- Implement a feature and update only durable project state.
- Change a requirement and propagate the impact to roadmap/decisions.
- Failed verification remains visible as a blocker.
- Simple bug fix uses a lightweight workflow.
- Release preparation includes relevant known issues and rollback considerations.

### Exit criteria
- Planning, implementation, and verification share one source of truth.
- Session handoff identifies the next useful action.
- Documentation is not rewritten unnecessarily.
- Lifecycle phases can be revisited without losing history.

## 8. Phase 6 — Agent orchestration and model adaptation

**Goal:** Use agents and model capabilities efficiently without making them mandatory.

### Work
- Preserve one accountable coordinator as the default.
- Delegate only bounded tasks with clear interfaces and measurable benefit.
- Define integration, conflict handling, review, and verification responsibilities.
- Adapt task size and instruction detail to available model and tool capability.
- Load only relevant guides and avoid repeating entire project context.
- Define fallback behavior when delegation, shell, browser, or other tools are unavailable.

### Tests
- Small change with no delegation.
- Independent research and implementation tasks that can safely run in parallel.
- Shared-file conflict between agents.
- Limited-context local model.
- Missing tool or unavailable sub-agent capability.

### Exit criteria
- Delegation is justified, bounded, and reviewable.
- Coordinator remains accountable.
- The skill never assumes tools or model capabilities that were not detected.

## 9. Phase 7 — Quality, release, and maintenance

**Goal:** Evaluate product quality and support a safe path to delivery.

### Work
- Refine project-specific QA selection and evidence reporting.
- Connect test results to acceptance criteria and roadmap status.
- Add UX, accessibility, performance, security, and reliability checks when relevant.
- Define release-readiness review proportional to deployment risk.
- Add packaging, deployment, documentation, backup, rollback, and maintenance guidance as applicable.
- Preserve explicit authorization for external publication, deployment, destructive actions, and other consequential operations.

### Tests
- Browser-based application.
- Desktop packaged application.
- Game with core loop and input handling.
- API with authentication and data persistence.
- Project with no deployment target.
- Release with a failing critical test.
- Maintenance task requiring regression checks.

### Exit criteria
- Release readiness is evidence-based.
- Failed or unrun checks are never reported as passing.
- Deployment/publication is not performed without authorization.
- Maintenance guidance is relevant, not forced on throwaway prototypes.

## 10. Phase 8 — Regression, compatibility, and release

**Goal:** Verify v14 as a coherent, installable evolution of v13.

### Work
- Run all new discovery and profile scenario tests.
- Run all existing installer, generator, cleanup, PowerShell 5.1, and PowerShell 7 tests.
- Run markdown link and script analysis checks.
- Review changed files for unnecessary duplication and context growth.
- Verify catalog metadata and package version only after installable files are ready.
- Update README and changelog for user-visible behavior changes.
- Use release checklist and prepare a versioned release only after checks pass.

### Exit criteria
- All required CI checks pass or have explicitly documented, approved exceptions.
- Existing v13 installation and safety behavior remains intact.
- New behavior is documented and discoverable.
- Version metadata matches the actual shipped package.
- Release notes describe verified behavior only.

## 11. Recommended work order and dependencies

| Order | Increment | Depends on |
|---:|---|---|
| 0 | Baseline audit | None |
| 1 | Adaptive Consultant core | Phase 0 |
| 2 | Classification and profiles | Phases 0–1 |
| 3 | Outcome-driven planning and artifacts | Phases 0–1 |
| 4 | Platform, technology, dependencies | Phases 1–3 |
| 5 | Lifecycle and project intelligence | Phases 1–4 |
| 6 | Agent orchestration and model adaptation | Phases 0–5 |
| 7 | Quality, release, maintenance | Phases 3–6 |
| 8 | Regression and release | All implementation phases |

Phases may be combined into smaller PRs when changes are tightly coupled, but avoid one oversized implementation PR.

## 12. Pull request and verification policy

- Keep documentation/design PR separate from implementation PRs.
- Prefer one coherent behavior change per implementation PR.
- Include changed-file summary, rationale, tests, and known limitations.
- Do not merge while required checks are failing or still pending.
- Do not bump package version for design-only documentation.
- Preserve the existing release approval process.
- Review the diff for scope creep and accidental changes to installer/generator behavior.

## 13. Initial implementation backlog

The first implementation PR should be limited to Phase 0 audit findings and Phase 1 Adaptive Consultant core. It should not simultaneously rewrite all project profiles, templates, technology guides, and QA workflows.

Proposed first-PR acceptance checks:
- Intent guard distinguishes real project requests from examples and general inquiries.
- Discovery asks one material question at a time by default.
- Confirmed, inferred, assumed, unknown, and not-applicable states are defined.
- Discovery can stop with explicit assumptions and deferred questions.
- Existing Quick / Standard / Critical workflows remain intact.
- Tests cover real request, general inquiry, hypothetical, assistant-generated example, and project continuation.

The exact file list must be chosen after the Phase 0 audit, not guessed in advance.
