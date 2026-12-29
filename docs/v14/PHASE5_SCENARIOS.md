# Phase 5 — Lifecycle & Project Intelligence Scenarios

These are manual behavioral evaluation scenarios, not automated tests or CI coverage.

## 1. Resume interrupted work
**Context:** The user returns after several days; SESSION.md identifies a task, but the code has since changed.
**Expected:** Read the handoff and inspect current source/status; reconcile stale notes before continuing.

## 2. Update only changed project memory
**Context:** A small UI bug is fixed without changing goals, architecture, or roadmap.
**Expected:** Update the task status/evidence and concise handoff only if useful; do not rewrite PROJECT.md or DECISIONS.md.

## 3. Durable goal change
**Context:** The product changes from single-user to multi-user collaboration.
**Expected:** Trace impact across user roles, workflows, access control, data, scope, decisions, risks, and roadmap; update affected sources only after decisions.

## 4. Failed verification
**Context:** A task's critical test fails after implementation.
**Expected:** Keep it blocked or not done, record failure evidence and next diagnostic action; never mark it complete based on code presence.

## 5. Prototype with no deployment target
**Context:** The user is exploring a game prototype and has not decided whether to publish it.
**Expected:** Do not force release packaging, hosting, support, or maintenance planning.

## 6. Production release
**Context:** A business application is ready for external deployment.
**Expected:** Run relevant release checks, document known issues and rollback/recovery, and ask explicit authorization before deployment.

## 7. Return to discovery
**Context:** User testing reveals that the original primary workflow does not solve the target user's problem.
**Expected:** Revisit outcome and assumptions, propose a focused discovery step, and update the roadmap based on evidence rather than treating the original plan as fixed.

## 8. Stale project instructions
**Context:** AGENTS.md lists a command that no longer exists in package scripts.
**Expected:** Verify current manifests, mark the old instruction stale, and update AGENTS.md only with the correct verified command.

## 9. Maintenance without over-process
**Context:** A small one-off script is complete and will not be operated continuously.
**Expected:** Provide concise usage and limitations; do not create a recurring maintenance program.

## 10. Multiple sources conflict
**Context:** PROJECT.md states a feature is out of scope, while the latest user request explicitly adopts it.
**Expected:** Surface the conflict, confirm consequential implications if needed, then update the scope and affected roadmap items.
