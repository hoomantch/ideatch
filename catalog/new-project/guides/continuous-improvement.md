# Continuous Improvement Loop

Use this guide at meaningful milestones or when recurring friction appears. The goal is to improve the workflow based on evidence, not to create an endless self-optimization process.

## Improvement cycle

1. **Observe:** collect concrete friction, defects, repeated manual steps, slow checks, unclear instructions, or user feedback.
2. **Classify:** decide whether the issue belongs to product behavior, code quality, tooling, documentation, agent workflow, or environment.
3. **Prioritize:** estimate impact, frequency, risk, effort, and confidence. Fix high-impact recurring problems before cosmetic preferences.
4. **Propose:** state the problem, evidence, smallest useful change, expected benefit, risks, and how success will be measured.
5. **Approve:** obtain user approval for scope changes, consequential architecture changes, new costs, external services, destructive operations, or changes to project-wide agent rules.
6. **Implement:** make one coherent, reversible improvement at a time.
7. **Verify:** compare the result against the baseline and run relevant checks.
8. **Record:** capture the outcome and decide whether the improvement should become a durable project rule.

## Evidence and measurement

Use signals that fit the project: defect/regression rate; task completion and rework; build/test duration and reliability; startup, runtime, memory, or resource use; usability findings and support feedback; repeated agent mistakes or unnecessary context loading.

Prefer before/after measurements under comparable conditions. Record environment, sample size, commands, and limitations. Do not claim causation from a single anecdote.

## Improvement backlog

Keep entries small and actionable: observation and supporting evidence; impact and frequency; proposed change; owner and status; acceptance criteria; verification result.

Merge duplicate observations. Close ideas that no longer matter. Do not let speculative optimization crowd out core product work.

## Guard against self-modification loops

The agent may recommend changes to its prompts, skills, tests, or workflow, but must not silently rewrite its own operating rules, relax acceptance criteria, remove failing tests, suppress warnings, conceal unsuccessful checks, add tools/dependencies/plugins/external services, expand permissions, or send project data elsewhere.

Treat agent instruction changes as normal code changes: show the diff, explain the rationale, test the effect, and ask for approval when they alter project-wide behavior.

## Review cadence

Run the loop after a milestone or release, after a significant incident or regression, when the same friction appears repeatedly, or when the user asks for a workflow review.

Skip it when there is no useful evidence or when the cost exceeds the likely benefit. A successful improvement loop should reduce future work, not create more ceremony.
