# Agent Orchestration

Use this guide when a project benefits from multiple agents, specialist roles, or delegated work. Orchestration is optional: a single capable agent is often simpler and more reliable.

## Default: one accountable coordinator

Keep one primary agent responsible for understanding the user's goal and constraints, maintaining the plan and source of truth, assigning bounded tasks when delegation helps, integrating changes and resolving conflicts, running final verification, and reporting evidence.

Delegated agents provide work or review; they do not independently redefine scope, publish releases, or claim completion for the whole project.

## When to delegate

Delegate only when the task can be separated behind a clear boundary, subtasks have limited shared-file overlap, expected quality or time benefits exceed coordination overhead, and the environment actually provides usable sub-agent or parallel execution tools.

Good candidates include independent technology research, review of a self-contained diff, separate UI/accessibility/security reviews, independent modules with explicit interfaces, and test design alongside implementation on isolated files.

Keep tightly coupled changes, shared-file edits, schema/API decisions, migrations, destructive operations, and final integration sequential.

## Delegation contract

Every delegated task should specify:
- **Goal:** one observable outcome.
- **Context:** only the files, decisions, and constraints needed.
- **Allowed scope:** files or interfaces the agent may change.
- **Forbidden scope:** protected files, unrelated refactors, external actions.
- **Acceptance criteria:** how the result will be judged.
- **Verification:** checks to run and exact results to report.
- **Handoff:** changed files, decisions, risks, unresolved questions.

Ask for findings or a proposed patch instead of direct edits when file ownership is unclear.

## Integration protocol

1. Coordinator records task ownership and expected interfaces.
2. Delegates work only after dependencies and boundaries are clear.
3. Coordinator inspects every returned diff; delegated claims are not verification evidence.
4. Resolve interface mismatches before combining work.
5. Run relevant tests after integration, not just before it.
6. Update project memory once with the integrated state.

If agents disagree, compare evidence, constraints, and trade-offs. Do not decide by majority vote or model confidence alone.

## Tool and model awareness

Never assume named agents, parallel tools, shared worktrees, or model routing exist. Inspect available capabilities first. If unavailable, work sequentially or ask for a human review.

Use different models only when there is a concrete benefit, such as independent critique or a specialist capability. Keep interfaces and acceptance criteria model-neutral.

## Safety boundaries

Delegates must not independently expose secrets, copy sensitive project data into unapproved services, install dependencies, run destructive commands, change permissions, merge, publish, deploy, spend money, or contact third parties without authorization.

The coordinator must disclose uncertainty and partial completion. Delegation does not transfer accountability.


## Capability fallback

Before assigning work, confirm that the current environment exposes the required sub-agent, parallel execution, shared-file isolation, and review capabilities. A model name, editor integration, or user statement that agents are configured is not proof that a usable delegation tool is available.

If delegation is unavailable:
- Keep one agent accountable and work sequentially.
- Split work into reviewable steps only when that reduces coupling or risk.
- Use separate fresh-context reviews only when the environment supports them; otherwise perform a focused self-review and state that it is not independent.
- Ask the user to run a command, provide access, or perform a manual check only when the missing capability blocks safe progress.

If a delegate fails, returns incomplete work, or exceeds its scope, stop integration, inspect any changes already made, and either recover sequentially or ask for direction. Never assume a delegate's tool access, test results, or changes are valid without inspecting them.
