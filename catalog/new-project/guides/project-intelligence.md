# Project Intelligence

Use this guide when an agent needs to understand an existing or growing codebase without repeatedly scanning the entire repository.

## Build a compact project map

Start with deterministic inspection:
- repository structure and entry points;
- language, framework, package manifests, lockfiles, and build tools;
- test, lint, type-check, build, and run commands;
- application boundaries, data flow, and external integrations;
- configuration and environment-variable names (never secret values);
- CI workflows, deployment targets, and documented constraints.

Use existing documentation and source code as evidence. Treat generated files, vendored code, and build output as lower-priority unless the task concerns them.

## Separate facts from assumptions

Label findings with the shared evidence states used throughout Ideatch:
- **Confirmed:** explicitly stated by the user or verified in current project evidence.
- **Inferred:** strongly implied; explain when consequential.
- **Assumed:** temporary, visible, reversible default.
- **Unknown:** not yet investigated.
- **Not applicable:** irrelevant to this project.

Do not create a separate confidence vocabulary. Mark evidence freshness separately when a previously documented fact is contradicted by current evidence.
- **Verified:** directly confirmed from source, config, or a successful command.
- **Likely:** supported by evidence but not fully confirmed.
- **Unknown:** not yet investigated.
- **Stale:** documented previously but contradicted by current evidence.

Record evidence paths or command output references for important findings. Never convert a guess into a project rule.

## Keep a small project index

Maintain only information that saves meaningful future work: purpose and major user flows; module map and ownership boundaries; key data models and API contracts; canonical development and verification commands; architectural constraints and important decisions; known risks, flaky checks, and unresolved questions.

Prefer links and file paths over copied source excerpts. Do not duplicate README, architecture documents, or full API specifications.

## Task-focused exploration

1. Read project instructions and the current handoff.
2. Search for the relevant symbol, route, component, schema, or test.
3. Trace only the dependencies needed to understand the behavior.
4. Confirm assumptions against implementation and tests.
5. Expand exploration only when evidence reveals a wider impact.

Avoid repository-wide summaries for small changes. For broad architectural work, map relevant system boundaries before proposing changes.

## Freshness and invalidation

Re-check commands, dependencies, interfaces, and deployment assumptions when manifests or lockfiles change, modules move or rename, APIs or schemas change, CI/deployment configuration changes, or a previously passing command begins to fail.

Do not silently overwrite contradictory facts. Mark the old entry stale and update it with new evidence.

## Privacy and security

Never index secret values, credentials, private keys, personal data, or sensitive production records. Record configuration variable names and safe descriptions only. Keep local-only notes out of version control when they contain private environment details.

## Suggested storage

Use existing project files rather than adding a new index by default:
- AGENTS.md for stable operating rules and verified commands;
- PROJECT.md for goals and constraints;
- DECISIONS.md for consequential architecture choices;
- SESSION.md for current task state.

Add a dedicated architecture or codebase map only when project complexity justifies the maintenance cost.
