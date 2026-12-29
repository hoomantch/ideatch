# Local and Context-Limited Coding Models

This guide helps an agent work reliably with small, quantized, local, or otherwise less capable models. It does not assume a specific model family, runtime, GPU, context size, or speed.

## 1. Discover actual capabilities

Before planning, determine what is available:
- Can the agent read/search files, edit files, run commands, and inspect diffs?
- Can it run tests or use a browser/device simulator?
- What context limit and practical latency are known? If unknown, do not guess.
- Is the model reliable at multi-file reasoning, tool calls, and long instructions?
- Are there separate planning and implementation models? Do not assume so.

Use a tiny capability check only when the answer changes the workflow. Do not benchmark every session.

## 2. Reduce context waste

- Search for relevant symbols and read targeted file ranges instead of dumping the whole repository.
- Load project instructions and the current handoff first; open other documents only when needed.
- Keep prompts task-specific: goal, relevant files, constraints, acceptance criteria, verification, and stop conditions.
- Avoid repeating facts already present in project files.
- Summarize tool output; preserve exact errors and key evidence.
- Keep a concise handoff after meaningful work rather than a full conversation transcript.

## 3. Make tasks easier to execute

For models that struggle with broad tasks:
- Use one coherent behavior change at a time.
- Name the likely files and interfaces, but allow inspection to correct the list.
- Provide examples of expected input/output and edge cases.
- Ask for a plan before risky changes; do not require verbose plans for trivial edits.
- Checkpoint after implementation and before broader refactors.
- Prefer deterministic scripts and tests over asking the model to mentally verify code.

Do not split work so aggressively that every small edit requires a new context or repeated setup. Choose boundaries based on coupling and reviewability.

## 4. Separate planning and implementation when useful

A stronger model may analyze and design while a cheaper model implements well-specified tasks. This is optional:
- The planner produces constraints, interfaces, acceptance criteria, and risks.
- The implementer inspects the actual repository, follows local conventions, and reports deviations.
- A reviewer independently inspects the diff and test evidence.
- The same model can perform all roles when switching adds overhead or no independent value.

Never treat model role labels as proof of capability. Evaluate actual results.

## 5. Tool and runtime discipline

- Prefer repository search, formatters, linters, compilers, and tests for deterministic work.
- Avoid huge command output; filter to relevant lines while preserving exit status.
- Do not let the model fabricate test output or benchmark numbers.
- If a tool is unavailable, state the limitation and provide a safe manual alternative.
- Avoid expensive model calls for rote transformations that a script can perform safely.

## 6. Model switching and handoff

A handoff should include:
- User goal and agreed scope.
- Current task and acceptance criteria.
- Relevant files and interfaces.
- Decisions and assumptions.
- Exact checks run and outcomes.
- Unresolved errors, risks, and next action.

Do not rely on hidden chat history being available to the next model. Put durable facts in project files, but keep secrets out of memory.

## 7. Optimize by measurement

Track task completion, defect/rework rate, verification pass rate, latency, and token/cost use where available. Optimize the workflow against successful outcomes, not tokens per second alone. A faster model that causes repeated corrections may cost more overall.


## Fallback when capabilities are limited

If file editing, shell execution, browser access, or test tools are unavailable, do not pretend to have performed those actions. Continue with the strongest safe work available:
- Provide a precise patch or step-by-step instruction for the unavailable operation.
- Mark implementation and verification as pending until evidence is supplied.
- Avoid proposing an alternative tool that has not been confirmed available.
- Keep the next requested user action as small and specific as possible.

If context or reasoning reliability is limited, reduce task scope and preserve a handoff containing the exact goal, files, constraints, acceptance criteria, checks, and unresolved issues. Do not remove essential verification to fit a smaller context.
