# Project Profile Modules

Load this index first when classifying a project. Then load only the primary profile and any secondary profile whose concerns materially affect the next decision or task.

| Profile | Select when | Module |
|---|---|---|
| Game development | Game loop, interactive entertainment, simulation/game systems | [game.md](game.md) |
| Website / portfolio / content | Mostly public content, marketing, publishing, portfolio | [website-content.md](website-content.md) |
| Web application / SaaS | Interactive browser workflows, accounts, dashboards, multi-user tools | [web-app-saas.md](web-app-saas.md) |
| E-commerce / business operations | Catalog, orders, inventory, POS, booking, business workflows | [commerce-operations.md](commerce-operations.md) |
| Desktop / mobile app | Installed apps, native device/OS capabilities, packaging | [desktop-mobile.md](desktop-mobile.md) |
| Automation / backend | Scripts, CLI, APIs, integrations, pipelines, services | [automation-backend.md](automation-backend.md) |

## Selection rules

1. Choose one primary profile based on the product's dominant user outcome.
2. Add a secondary profile only when it contributes distinct concerns. Example: an inventory app with staff using phones may need commerce operations + desktop/mobile; do not load every related module.
3. Keep product type, capabilities, and delivery platform separate. A web-delivered game is still a game; a mobile inventory tool is still a business-operations product.
4. Capabilities such as authentication, payments, offline, sync, multiplayer, analytics, AI, admin, and integrations are overlays—not standalone product categories.
5. For novel or unclear products, use the shared classification and discovery rules; do not force a poor match. Continue with a general workflow and add a profile only when evidence supports it.
6. Reassess profiles when goals or scope change. Do not keep irrelevant modules loaded out of habit.

Profiles provide concerns and checks, not mandatory feature lists or fixed technology stacks.
