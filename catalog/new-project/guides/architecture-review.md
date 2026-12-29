# Architecture and Technology Review

Use this guide when a choice has meaningful long-term cost. Do not perform a full architecture exercise for a disposable prototype or a trivial feature.

## 1. Start with constraints

Collect only facts that affect the decision:
- Product goals and primary user journeys.
- Target platforms, runtime, deployment, and integration points.
- Expected scale, latency, availability, and offline requirements.
- Data sensitivity, security boundaries, and regulatory constraints.
- Team skills, maintenance horizon, budget, and hosting cost.
- Existing code, migration cost, and compatibility requirements.

Separate confirmed facts from assumptions. Mark unknowns that could reverse the decision.

## 2. Compare viable options

Shortlist at most a few credible options; do not generate a huge technology catalog. Score each option from 1 (poor) to 5 (strong), and explain material differences.

| Criterion | Questions |
|---|---|
| Requirement fit | Does it directly satisfy required behavior and platforms? |
| Complexity | How much code, infrastructure, and operational work does it add? |
| Performance | Can it meet measured or defensible performance needs? |
| Reliability | How does it handle failure, recovery, and upgrades? |
| Security | Are safe defaults and needed controls available? |
| Ecosystem | Are libraries, tooling, documentation, and support adequate? |
| Maintainability | Can the expected maintainer understand and operate it? |
| Portability | How hard is migration across OS, hosting, or providers? |
| Cost | What are development, runtime, licensing, and maintenance costs? |

Do not treat the sum as an automatic winner. A hard constraint (for example, target OS or data residency) can disqualify an option regardless of score.

## 3. Prefer the simplest sufficient architecture

- Begin with a clear modular boundary inside the simplest deployable unit.
- Add services, queues, databases, frameworks, and abstractions only for a stated requirement.
- Separate domain rules from UI, transport, persistence, and external services where this reduces coupling.
- Define ownership of data and interfaces between modules.
- Prefer explicit contracts and dependency direction over shared mutable state.
- Avoid speculative microservices, plugin systems, generic frameworks, and premature optimization.
- For an existing project, preserve its working stack unless a concrete requirement or verified limitation justifies migration.

## 4. Validate uncertain choices cheaply

Use a time-boxed spike when documentation cannot answer a critical question. Define:
- The uncertainty being tested.
- A minimal representative workload or integration.
- A measurable pass/fail threshold.
- What evidence will be collected.
- A stop condition and the decision that follows.

Do not turn a spike into production code without reviewing its shortcuts and security assumptions.

## 5. Record an Architecture Decision Record

For consequential choices, add an ADR to `DECISIONS.md`:
- Context and constraints.
- Chosen option and why.
- Alternatives considered.
- Trade-offs and failure modes.
- Migration or rollback implications.
- Evidence, confidence, and revisit trigger.

Use `PROPOSED` when evidence is incomplete. Do not present assumptions as validated facts.

## 6. Revisit architecture when evidence changes

Re-evaluate only when a trigger occurs: requirements change, measured bottlenecks appear, operating cost grows, security risk changes, maintenance becomes difficult, or an external dependency becomes unavailable.

A good architecture is one that meets current needs with acceptable change cost—not the one with the most layers or newest tools.
