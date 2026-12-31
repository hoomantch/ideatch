# Platform, Technology & Dependency Planning

Use this guide when choosing a delivery platform, technology stack, architecture, or dependencies. The goal is a justified, maintainable solution that fits requirements and the environment—not the newest stack or the largest toolchain.

## 1. Follow the decision order

1. **Outcome and requirements:** users, workflows, must-have behavior, quality needs, constraints, and non-goals.
2. **Delivery platform:** web, desktop, mobile, backend/server, local-only, hosted, or hybrid. Identify required OS/device APIs, distribution channel, and offline behavior.
3. **Technology candidates:** shortlist a few credible languages, runtimes, frameworks, and storage options that satisfy hard constraints.
4. **Architecture:** choose the simplest sufficient boundaries, deployment shape, and data ownership.
5. **Environment and dependencies:** inspect what is available; identify only what the next milestone needs.
6. **Validation:** verify versions, compatibility, licensing, security posture, and material cost assumptions before committing.

A product profile informs domain risks and quality checks; it does not prescribe a stack or delivery platform.

## 2. Inspect the existing environment first

For an existing repository or user machine, inspect relevant evidence before recommending installation or migration:
- project manifests and lockfiles;
- runtime and compiler versions;
- package manager and existing dependencies;
- build, test, lint, and run commands;
- installed SDKs, tools, containers, and platform tooling when observable;
- OS, target devices, deployment environment, and network constraints;
- existing architecture and conventions.

Use the least invasive reliable inspection. Do not run destructive cleanup or change system configuration merely to discover the environment. If tools or environment cannot be inspected, mark the state **Unknown** and ask for evidence only when it blocks the next decision.

Never claim a tool is installed because it appears in documentation or a previous conversation. Use the shared evidence states: Confirmed, Inferred, Assumed, Unknown, or Not applicable. For environment inventory, also record the operational result separately: installed, missing, unavailable to inspect, or not needed. A user-reported installation remains **Inferred** until checked in the current environment.
- **Verified:** directly confirmed by current inspection or successful command.
- **Reported:** stated by the user but not independently checked in this session.
- **Unknown:** not checked or not observable.
- **Unavailable:** inspection or access failed; state why.

For a new project with no local environment details, recommend a stack based on requirements and state the minimum prerequisites to verify before setup.

## 3. Classify dependencies by need

| Category | Meaning | Action |
|---|---|---|
| Already installed | Verified present and suitable | Reuse; avoid duplicate installation |
| Required now | Needed for the next agreed milestone | Explain purpose, version/compatibility, size or cost when material |
| Required later | Needed only for a later approved milestone | Defer installation until that milestone |
| Optional | Improves convenience or adds a nonessential capability | Do not install by default; explain benefit and trade-off |
| Deferred / rejected | Not currently justified, or deliberately excluded | Record only if the decision matters |

A package being common in the ecosystem does not make it required. Prefer built-in platform features or existing dependencies when they meet the need. Check whether a proposed dependency duplicates current functionality or adds avoidable maintenance, licensing, supply-chain, or operational risk.

Do not add a database, Docker, cloud service, framework, queue, or orchestration layer without a requirement that justifies it.

## 4. Compare local, hosted, and hybrid operation

- **Local-only:** data and processing stay on the user's device or local network; consider backup, local storage security, updates, and offline behavior.
- **Hosted:** services run remotely; consider recurring cost, availability, authentication, data location, network dependency, backups, and operations.
- **Hybrid:** define which data and processing live locally versus remotely, sync direction, conflict handling, and degraded/offline behavior.

Do not assume cloud hosting, account login, telemetry, or third-party APIs are desirable. Explain what functionality is lost or gained with each model.

## 5. Recommend technologies with reasons

Shortlist only credible options and explain requirement/platform fit, development and operational complexity, performance and reliability, ecosystem and maintenance, security and compatibility, portability and migration cost, licensing, hosting, and total cost.

Respect an existing project's established stack unless there is evidence that it cannot meet a requirement or has an unacceptable risk. A migration must include the reason, affected components, cost, compatibility risks, and a staged/rollback approach.

For changing versions, platform support, pricing, or licensing, verify authoritative current sources when available. Otherwise label the fact **TO VERIFY**; do not invent version numbers or compatibility claims.

## 6. Installation and change approval

Before installing or changing dependencies:
1. Confirm the dependency is required for the next agreed milestone.
2. Check whether an adequate alternative is already installed.
3. Explain material download size, recurring cost, license, permissions, and system impact.
4. Ask before large downloads, paid services, elevated permissions, system-wide changes, or modifications that are hard to reverse.
5. Use the project's existing package manager and lockfile; pin or constrain versions according to project conventions.
6. Verify installation and record the actual version and result.

Do not install optional or future-phase dependencies "just in case". Do not execute untrusted install scripts or copy commands that expose credentials.

## 7. Record only durable decisions

Record a technology or dependency decision in DECISIONS.md when it materially affects architecture, cost, security, compatibility, portability, or future maintenance. Include the chosen option, alternatives, evidence, trade-offs, and revisit trigger.

Keep routine package additions in the normal manifest and lockfile. Do not duplicate the full dependency inventory in project documentation; summarize only key prerequisites, constraints, and operational dependencies.
