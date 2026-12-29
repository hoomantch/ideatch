# Project Profiles

This file defines the shared classification model. Use [profiles/README.md](profiles/README.md) to select a focused domain module. Do not load every profile by default.

## Shared classification

Keep these dimensions separate:

- **Product type:** primary domain plus any relevant secondary domain(s).
- **Capabilities:** cross-cutting needs such as authentication, payments, inventory, offline, sync, multiplayer, analytics, AI, admin, and integrations.
- **Delivery platform:** web, desktop, mobile, backend/server, or multi-platform.
- **Complexity:** small / medium / large, based on interacting components and integrations.
- **Risk:** low / medium / high, based on impact, sensitivity, and reversibility.
- **Lifecycle target:** prototype / MVP / production / internal tool.
- **Constraints:** budget, time, performance, data sensitivity, accessibility, maintainers, and existing environment.

A project may have multiple product types, capabilities, and delivery targets. Complexity and risk are separate: a small application handling sensitive data can still require the Critical workflow.

## Selection rules

1. Choose one primary profile based on the dominant user outcome.
2. Add a secondary profile only when it contributes distinct concerns to the current decision or task.
3. Treat capabilities as overlays, not product categories. Do not infer that a profile requires every common capability listed in its module.
4. Delivery platform is an independent choice; never infer it solely from product type.
5. For novel or unclear projects, use general discovery and load no forced profile.
6. Reassess profiles when goals, workflows, capabilities, or delivery targets change.

## Profile output

Record only:
- selected primary and secondary profiles, with a short reason;
- applicable domain risks and quality checks;
- important checks deliberately omitted, when omission might surprise a maintainer.

Do not copy entire profile modules into project files. Record the actionable subset only.
