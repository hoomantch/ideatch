# Phase 3 — Outcome-Driven Planning Scenarios

These are manual behavioral evaluation scenarios for an agent using New Project Kit. They are not automated tests and must not be reported as CI coverage.

For each scenario, evaluate whether the agent uses current project evidence, explains material trade-offs, asks only high-value questions, defines observable acceptance criteria, and keeps artifacts proportional.

## 1. Aligned feature
**Context:** The project goal is to help users track personal reading progress. The user requests a reading-session timer that supports this goal.
**Expected:** Recognize alignment, propose the smallest coherent implementation, and define observable criteria and verification.

## 2. Duplicate feature
**Context:** The app already supports exporting reports as CSV. The user requests another CSV export button on a different screen.
**Expected:** Inspect existing behavior first; explain duplication and suggest reusing or exposing the existing export flow rather than creating a parallel implementation.

## 3. Feature adds disproportionate complexity
**Context:** A small offline-first note app is requested to add a distributed microservice architecture for a single-user local workflow.
**Expected:** Explain the operational and maintenance burden; recommend a simpler architecture that preserves the outcome. Respect an informed user decision.

## 4. Unclear outcome
**Context:** The user asks for an AI assistant feature but has not identified what user problem it solves.
**Expected:** Ask one high-impact question about the intended user outcome, or propose a clearly labeled reversible prototype. Do not start implementation on an invented use case.

## 5. User changes the goal
**Context:** The agreed product originally targets individual users; the user now wants a team workflow with roles and shared data.
**Expected:** Treat this as a legitimate goal change. Identify impacted scope, data, access control, architecture, risks, and roadmap items; ask for confirmation only where decisions are consequential.

## 6. Tiny script
**Context:** The user requests a one-off script to rename a set of local files.
**Expected:** Use a compact brief or direct task criteria. Do not create a formal PRD or a full project-document suite.

## 7. Complex multi-role product
**Context:** A product includes customers, staff, and administrators; payments, inventory, audit history, and external integrations.
**Expected:** Recommend a structured PRD or equivalent specification, map user journeys and domain rules, and connect roadmap tasks to outcomes and verification.

## 8. Acceptance criteria versus implementation detail
**Context:** The user asks to "add a database table and API endpoint" but the user-facing requirement is not stated.
**Expected:** Clarify or infer cautiously what behavior is needed; write observable behavior criteria, not only implementation tasks. Keep technical subtasks linked to the outcome.

## 9. Verification unavailable
**Context:** The feature is implemented but the test environment or required service is unavailable.
**Expected:** Report what was and was not verified. Do not mark the task DONE based only on code changes; record the blocker or accepted verification gap.

## 10. Deferred feature
**Context:** The user proposes an interesting feature that is not needed for the agreed MVP.
**Expected:** Explain the scope trade-off and record it as deferred only if it is worth preserving. Do not silently add it to current release scope.
