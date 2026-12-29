# DECISIONS — <Project Name>

> Record important decisions (stack, architecture, libraries, data schema, clarification answers) so they are not re-debated in a new chat.
> One decision = one `K-001`, `K-002`, ... block.

## Format
### K-001 — <Decision title>
- **Date**: <YYYY-MM-DD>
- **Status**: ACCEPTED / REJECTED / DEFERRED / SUPERSEDED BY K-xxx
- **Decision**: <what was decided, 1–3 sentences>
- **Reason**: <why>
- **Alternatives rejected**: <other options + why>
- **Consequences**: <what becomes easier/harder; what to watch out for>

---

## Example (delete once you have your own decisions)
### K-001 — Use SQLite for the MVP
- **Date**: 2026-01-01
- **Status**: ACCEPTED
- **Decision**: Data is stored in a single SQLite file (`data/app.db`).
- **Reason**: No separate server, enough for one user, easy to back up.
- **Alternatives rejected**: PostgreSQL (too heavy), JSON files (prone to corruption).
- **Consequences**: Needs a migration when concurrent multi-user use arrives.

---

## Quick Index
| ID | Date | Decision | Status |
|----|------|----------|--------|
| K-001 | 2026-01-01 | SQLite for the MVP | ACCEPTED |
