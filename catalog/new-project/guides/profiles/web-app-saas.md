# Web Application & SaaS Profile

Load for interactive browser applications, dashboards, multi-user systems, subscription products, and browser-based internal tools.

## Discovery dimensions
- User roles, permissions, primary journeys, and the problem each role solves.
- Data ownership, persistence, retention, import/export, and audit requirements.
- Authentication, tenant boundaries, collaboration, integrations, and expected scale.
- Real-time needs, offline behavior, supported browsers/devices, and deployment model.
- Billing or subscriptions only if explicitly in scope.

## Domain risks
- Treating authentication as authorization; missing server-side permission checks.
- Tenant/data leakage, insecure direct object access, and unsafe file handling.
- Unclear data lifecycle, migrations, backup/restore, and concurrency behavior.
- Premature microservices, complex state management, or infrastructure without a demonstrated need.

## Common capabilities (conditional)
Accounts, role-based access, admin tools, search/filtering, notifications, file uploads, audit logs, reporting, APIs, billing, and real-time updates. Do not assume every SaaS needs subscriptions or multi-tenancy.

## Quality checks
- Test critical user journeys, role/permission boundaries, validation, and error states.
- Verify server-side authorization and tenant isolation where applicable.
- Test migrations, transaction boundaries, backup/restore, and data export for important data.
- Check keyboard/mobile usability, loading/empty states, accessibility, and performance.
- Validate API contracts, rate limits, secrets handling, and operational observability proportionate to risk.

## Technology families
Evaluate frontend/backend frameworks, database choices, hosting, and application architecture based on interaction complexity, data relationships, team familiarity, operations, cost, and scale. Start with a modular monolith unless evidence justifies distributed services.
