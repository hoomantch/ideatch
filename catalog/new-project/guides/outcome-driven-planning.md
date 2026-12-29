# Outcome-Driven Planning

Use this guide for meaningful feature requests, roadmap planning, and project-definition decisions. The purpose is to deliver the user's intended outcome—not to maximize feature count, documentation, or architectural sophistication.

## 1. Establish the source of truth

Before evaluating a request, inspect the relevant current project evidence:
- `PROJECT.md` for agreed goals, users, success criteria, constraints, and scope;
- `ROADMAP.md` for milestones, active tasks, acceptance criteria, and blockers;
- `DECISIONS.md` for durable choices and trade-offs;
- relevant `AGENTS.md`, `SESSION.md`, code, tests, and product flows.

Do not assume these files exist or are current. If absent, use the conversation and repository evidence, then create or update only what the next milestone needs. If sources conflict, identify the conflict and prefer recent explicit user decisions and verified implementation over stale notes.

## 2. Evaluate the request against outcomes

For a meaningful feature or architecture request, identify:
1. **User and problem:** who benefits, and what friction or need is addressed?
2. **Journey:** where does the change fit in the primary workflow?
3. **Outcome:** what observable improvement should result?
4. **Scope:** is it part of the agreed release, a necessary enabler, or a deferred idea?
5. **Quality:** what usability, reliability, security, privacy, accessibility, and performance expectations apply?
6. **Cost and complexity:** what new maintenance, dependencies, operational burden, migration, or failure modes does it introduce?

Use the lightest evaluation that fits the request. A tiny bug fix does not need a formal product review.

## 3. Respond constructively

Choose the appropriate path:

| Assessment | Response |
|---|---|
| Aligned and clear | Recommend the smallest coherent implementation that achieves the outcome. |
| Potentially useful but unclear | Ask one high-impact question, or propose a reversible prototype with explicit assumptions. |
| Duplicative | Point to the existing behavior and suggest extending or improving it instead. |
| Misaligned with agreed goals | Explain the specific conflict and user impact; offer a better-aligned alternative. |
| Disproportionately complex | Explain maintenance/cost/risk and propose a simpler option that preserves the user outcome. |
| Goal has changed | Confirm the meaningful change, then update the source of truth and affected roadmap items. |

Do not dismiss a request just because it changes the original plan. Explain trade-offs without being obstructive. The user retains final authority after receiving the relevant information, except where safety, permissions, or explicit approval gates prohibit an action.

## 4. Turn accepted work into a verifiable plan

For each meaningful feature or milestone, define:

- **Outcome:** what becomes better or possible for the user?
- **Scope:** what is included and explicitly excluded?
- **Acceptance criteria:** observable conditions that demonstrate the expected behavior.
- **Verification:** the test, command, inspection, or user-facing check that will prove each criterion.
- **Dependencies and risks:** only those that affect sequencing or safe delivery.
- **Status:** TODO, IN PROGRESS, BLOCKED, or DONE.

Write criteria as observable behavior, not implementation wishes. Prefer:
- "A user can save a draft and reopen it with the entered values intact."
over:
- "Add a database and draft service."

Implementation tasks can be included as subtasks, but connect them to a user outcome or necessary quality/enabling outcome. A task is not DONE merely because code was written; its criteria need evidence. If verification cannot be run, record the limitation and keep the result unverified or blocked.

## 5. Keep project artifacts proportional

Use the smallest durable documentation set that prevents meaningful confusion or repeated work.

| Project scale / risk | Appropriate definition |
|---|---|
| Tiny script, one-off automation, simple static page, or experiment | Compact brief in the conversation or a short `PROJECT.md`; no formal PRD by default. |
| Typical application, game, website, or multi-step tool | `PROJECT.md` for outcomes/scope, `ROADMAP.md` for verifiable milestones, and `DECISIONS.md` only for consequential choices. |
| Complex product with multiple user roles, workflows, integrations, significant data, or cross-team coordination | A structured PRD or equivalent specification, linked from `PROJECT.md`; roadmap tasks trace to its outcomes and acceptance criteria. |
| High-risk or regulated context | Add only the risk, security, privacy, compliance, data lifecycle, and release evidence required by the actual domain. |

A formal PRD is warranted when several of these are true: multiple user roles or journeys; complex business rules; many interacting capabilities; external integrations; significant data/security concerns; multiple contributors; expensive or difficult-to-reverse decisions. This is a judgment, not a rigid threshold.

Do not create a PRD just to satisfy a template. Do not copy the same facts into multiple files. Use links and stable IDs:
- `PROJECT.md` owns goals, users, success measures, constraints, and agreed scope.
- `ROADMAP.md` owns milestones, task status, acceptance criteria, verification, and blockers.
- `DECISIONS.md` owns durable decisions and trade-offs.
- `SESSION.md` owns the current handoff and next action.
- `AGENTS.md` owns stable working rules and verified commands.
- A PRD owns detailed requirements only when the project complexity warrants one.

## 6. Maintain traceability without bureaucracy

Use simple identifiers where they help:
- Outcomes: `O1`, `O2` in the project brief.
- Requirements/features: `F1`, `F2` when a larger specification needs them.
- Milestones/tasks: `M1`, `T1` in the roadmap.

A roadmap item should point to its outcome or requirement, and include acceptance criteria plus verification. For small projects, plain headings and a short checklist are enough; do not force IDs.

Keep assumptions, unknowns, deferred ideas, and out-of-scope items distinct from confirmed commitments. When a goal or requirement changes, update only affected artifacts and identify downstream tasks or decisions that need review.

## 7. Definition of planning readiness

Planning is ready for the next implementation step when:
- the immediate user outcome and scope are understood;
- no unresolved high-impact question blocks safe progress;
- consequential assumptions and trade-offs are visible;
- acceptance criteria are observable;
- a suitable verification method is known;
- dependencies and risks affecting the next step are identified.

Do not require the entire product to be specified before starting a safe, useful milestone. Plan progressively, validate early, and revise the roadmap when evidence or user priorities change.
