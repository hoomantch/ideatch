# Quality Assurance and Independent Review

Use checks that can reveal defects in the changed behavior. A checklist is not evidence that a check passed.

## 1. Define the verification plan before implementation

For each acceptance criterion, identify one or more:
- Automated test or reproducible command.
- Manual scenario and expected observation.
- Static analysis or security check.
- Build/package/deployment validation.

Prefer deterministic, repeatable checks. Record prerequisites and known limitations.

## 2. Test at the right level

- **Unit:** isolated business rules, calculations, parsing, and state transitions.
- **Integration:** boundaries such as database, filesystem, network, and external services.
- **Contract:** API schemas, serialization, compatibility, and consumer expectations.
- **End-to-end:** critical user journeys across the real application boundary.
- **Smoke:** prove the app starts and its essential path works.
- **Performance:** measure representative workloads when latency, throughput, memory, or frame time matters.

Do not chase coverage percentages at the expense of meaningful assertions. Test behavior and failure modes, not implementation details.

## 3. Minimum change review

After the final edit:
- Inspect the complete diff, including generated files and configuration.
- Check error handling, boundary conditions, input validation, and resource cleanup.
- Check permissions, authentication/authorization, secrets, and sensitive logging.
- Check backwards compatibility, migrations, save formats, and public interfaces.
- Check dependency additions, licenses, and supply-chain exposure.
- Check accessibility and responsive behavior when UI is affected.
- Confirm tests were not weakened, skipped, or rewritten merely to pass.

## 4. Risk-based expansion

Increase verification for:
- Authentication, authorization, cryptography, and personal data.
- Payments, billing, financial calculations, or irreversible transactions.
- Database/schema changes, data deletion, import/export, and migrations.
- Concurrency, distributed jobs, retries, and external integrations.
- Production deployment, update mechanisms, and privileged operations.

For high-impact changes, require a backup/restore or rollback plan and an independent review when practical. Keep approval gates around destructive or externally visible actions.

## 5. Independent review protocol

A reviewer should receive:
- User requirement and acceptance criteria.
- Changed files/diff and relevant architecture context.
- Commands already run and their actual output.
- Known limitations and risk areas.

Ask the reviewer to find concrete defects, not to praise the implementation. Each finding should include severity, location, impact, reproduction/evidence, and a proposed fix. Do not ask a second model to rubber-stamp a summary without inspecting the diff.

Resolve or explicitly accept findings. A review that finds no issues is not proof of correctness.

## 6. Honest completion report

Use this format:
- **Verified:** exact commands/scenarios and outcomes.
- **Not verified:** checks not run and why.
- **Findings fixed:** defect and evidence of resolution.
- **Remaining risks:** impact and mitigation.
- **Next step:** one actionable item.

Never report a green build based on stale output from before the final edit.
