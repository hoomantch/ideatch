# E-commerce & Business Operations Profile

Load for online stores, ordering systems, inventory, point-of-sale, customer management, booking, and internal business operations. Combine with web-app, mobile, or desktop profiles when those delivery or interaction needs are substantial.

## Discovery dimensions
- Business model and actual workflow: catalog, quotation, order, payment, fulfillment, returns, or service delivery.
- Users and roles: owner, staff, customer, supplier, finance, or operator.
- Products/services, variants, stock locations, pricing rules, discounts, tax, and currencies as applicable.
- Source of truth for inventory and orders; integrations with payment, shipping, accounting, or marketplaces.
- Required auditability, offline operation, reconciliation, reporting, and data migration.

## Domain risks
- Incorrect prices, stock counts, order states, duplicate transactions, and race conditions.
- Unclear authority when data is changed by multiple staff, devices, or integrations.
- Payment handling, personal/customer data, fraud, refunds, and financial reconciliation.
- Fragile spreadsheet imports, missing audit history, and destructive bulk operations.

## Common capabilities (conditional)
Product catalog, variants, stock movements, purchasing, orders, customer records, invoicing, payments, shipping, returns, promotions, reporting, barcode support, and role permissions. Build only the workflows the business actually uses.

## Quality checks
- Trace representative workflows end-to-end, including cancellation, refund, return, and correction paths.
- Test price/discount calculations, stock reservation and adjustment, duplicate submissions, and concurrent updates.
- Preserve audit trails for financially or operationally important changes.
- Verify access controls, backups, restore, export, and reconciliation with external systems.
- Use sandbox/test integrations before real payments or production data; obtain approval before live transactions.

## Technology families
Compare hosted commerce platforms, custom web applications, POS solutions, and hybrid/local-first systems against workflow fit, customization, integrations, offline needs, ownership, cost, and maintenance. Do not default to a custom build when an established platform fits.
