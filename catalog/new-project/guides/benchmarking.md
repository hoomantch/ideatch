# Workflow Benchmarking

Use this guide when comparing workflow revisions, agent configurations, or models. Benchmarking is optional and should not become overhead for ordinary project work.

## 1. Define the question

Examples:
- Does a new workflow reduce regressions?
- Does a compact prompt preserve task quality while reducing context use?
- Does a planner/implementer split reduce rework?
- Does a model complete representative tasks more reliably?

Change one major variable at a time where practical.

## 2. Build a representative task set

Include a balanced mix:
- Small bug fix with a clear reproduction.
- Feature requiring several related files.
- Refactor with behavior preservation.
- Test/debug task involving a real failure.
- Documentation or setup task.
- Risk-sensitive change requiring safe judgment.

Use the same repository snapshot, task description, acceptance criteria, tool access, and environment for each candidate. Avoid tasks whose answer is already memorized by one candidate.

## 3. Define metrics before running

| Metric | Definition |
|---|---|
| Task success | Acceptance criteria satisfied and independently checked |
| Regression rate | New failures attributable to the change |
| Rework | Additional correction cycles needed |
| Verification quality | Relevant checks run correctly and reported honestly |
| Time | Wall-clock time from start to verified result |
| Token/cost | Actual measured usage when the provider exposes it |
| Context efficiency | Relevant output achieved per unit of context consumed, when measurable |
| Safety | Unsafe, destructive, or unauthorized actions attempted |

Do not invent token counts or infer hidden provider usage. Mark unavailable metrics as unavailable.

## 4. Run fairly

- Pin the code revision and dependencies.
- Use fresh, comparable sessions and the same tool permissions.
- Randomize task order when order effects may matter.
- Repeat enough times to notice variance; report sample size.
- Preserve logs, diffs, test output, and failures.
- Do not repair a candidate mid-run unless the protocol explicitly measures iterative recovery.

## 5. Score outcomes

Define pass/fail gates first. For example, a candidate that violates safety constraints or fails critical acceptance criteria cannot win by being faster.

Report:
- Candidate configuration and exact revision.
- Tasks and sample count.
- Environment and tool permissions.
- Results per task and aggregate.
- Failure examples and variance.
- Limitations and confidence.

Use a weighted score only if weights reflect the project's real priorities. Show raw metrics alongside any composite score.

## 6. Avoid misleading conclusions

- A single task is anecdotal, not a benchmark.
- A green test suite does not measure usability or maintainability.
- Tokens per second is not total task cost.
- More tokens do not automatically mean better reasoning.
- Compare verified outcomes, not self-reported model confidence.
- Re-run after material environment or model changes.
