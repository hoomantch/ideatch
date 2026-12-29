# Automation, CLI & Backend Profile

Load for scripts, command-line tools, scheduled jobs, integrations, data pipelines, APIs, and backend services.

## Discovery dimensions
- Trigger and input/output contracts; interactive, scheduled, event-driven, or request/response.
- Data volume, frequency, latency, concurrency, and reliability expectations.
- Source/destination systems, authentication, rate limits, and ownership of credentials.
- Idempotency, retries, partial failure, observability, and recovery requirements.
- Runtime environment, shell/OS compatibility, deployment, and operator skill.

## Domain risks
- Destructive or duplicate operations, partial writes, unsafe retries, and unbounded resource use.
- Leaked secrets, excessive permissions, injection, and untrusted input.
- Silent data loss, schema drift, missing checkpoints, and poor diagnostics.
- Unnecessary servers, queues, containers, or orchestration for a small task.

## Common capabilities (conditional)
CLI arguments, config files, API endpoints, schedulers, queues, retries, checkpoints, caching, webhooks, authentication, metrics, and audit logs. Add only where workload and failure modes justify them.

## Quality checks
- Test malformed, missing, oversized, duplicate, and adversarial inputs.
- Verify exit codes, logs, timeouts, retries, idempotency, and interruption recovery.
- Test least-privilege credentials and ensure secrets never enter logs or artifacts.
- Use synthetic fixtures; avoid production data without approval.
- Test deployment/runtime compatibility and rollback or replay procedures where relevant.

## Technology families
Compare a single script, CLI framework, serverless function, conventional service, and distributed pipeline based on workload, runtime constraints, operations, and failure recovery. Prefer the smallest reliable execution model.
