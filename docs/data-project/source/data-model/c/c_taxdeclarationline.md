---
title: "C_TAXDECLARATIONLINE"
order: 182
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.16c0ea
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# C_TAXDECLARATIONLINE

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_TaxDeclarationLine`, access level 3 - Client - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `c_taxdeclarationline_id` | numeric(10,0) | PK | yes | Tax Declaration Line |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `line` | numeric(10,0) |  | yes | Line No |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `ismanual` | character(1) |  | yes | Manual |  |  |  |
| `c_taxdeclaration_id` | numeric(10,0) |  | yes | Tax Declaration | [C_TAXDECLARATION](../../../source/data-model/c/c_taxdeclaration.md) |  |  |
| `c_bpartner_id` | numeric(10,0) |  | yes | Business Partner | [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) |  |  |
| `c_tax_id` | numeric(10,0) |  | yes | Tax | [C_TAX](../../../source/data-model/c/c_tax.md) |  |  |
| `c_invoice_id` | numeric(10,0) |  |  | Invoice | [C_INVOICE](../../../source/data-model/c/c_invoice.md) |  |  |
| `c_invoiceline_id` | numeric(10,0) |  |  | Invoice Line | [C_INVOICELINE](../../../source/data-model/c/c_invoiceline.md) |  |  |
| `c_allocationline_id` | numeric(10,0) |  |  | Allocation Line | [C_ALLOCATIONLINE](../../../source/data-model/c/c_allocationline.md) |  |  |
| `c_currency_id` | numeric(10,0) |  | yes | Currency | [C_CURRENCY](../../../source/data-model/c/c_currency.md) |  |  |
| `taxbaseamt` | numeric |  | yes | Tax base Amount |  |  |  |
| `taxamt` | numeric |  | yes | Tax Amount |  |  |  |
| `dateacct` | timestamp without time zone |  | yes | Account Date |  |  |  |
| `c_taxdeclarationline_uu` | character varying(36) |  |  | C_TaxDeclarationLine_UU |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `c_taxdeclarationline.c_taxdeclarationline_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_taxdeclarationline.c_taxdeclarationline_ismanual_check` | `ismanual = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [C_ALLOCATIONLINE](../../../source/data-model/c/c_allocationline.md) | c_taxdeclarationline.c_allocationline_id → c_allocationline.c_allocationline_id | NO ACTION |
| [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) | c_taxdeclarationline.c_bpartner_id → c_bpartner.c_bpartner_id | NO ACTION |
| [C_CURRENCY](../../../source/data-model/c/c_currency.md) | c_taxdeclarationline.c_currency_id → c_currency.c_currency_id | NO ACTION |
| [C_INVOICE](../../../source/data-model/c/c_invoice.md) | c_taxdeclarationline.c_invoice_id → c_invoice.c_invoice_id | NO ACTION |
| [C_INVOICELINE](../../../source/data-model/c/c_invoiceline.md) | c_taxdeclarationline.c_invoiceline_id → c_invoiceline.c_invoiceline_id | NO ACTION |
| [C_TAX](../../../source/data-model/c/c_tax.md) | c_taxdeclarationline.c_tax_id → c_tax.c_tax_id | NO ACTION |
| [C_TAXDECLARATION](../../../source/data-model/c/c_taxdeclaration.md) | c_taxdeclarationline.c_taxdeclaration_id → c_taxdeclaration.c_taxdeclaration_id | CASCADE |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  C_ALLOCATIONLINE ||--o{ C_TAXDECLARATIONLINE : ""
  C_BPARTNER ||--o{ C_TAXDECLARATIONLINE : ""
  C_CURRENCY ||--o{ C_TAXDECLARATIONLINE : ""
  C_INVOICE ||--o{ C_TAXDECLARATIONLINE : ""
  C_INVOICELINE ||--o{ C_TAXDECLARATIONLINE : ""
  C_TAX ||--o{ C_TAXDECLARATIONLINE : ""
  C_TAXDECLARATION ||--o{ C_TAXDECLARATIONLINE : ""
```

## How it changes

- updates: **po_only**
- deletes: **deleted_by_app, deleted_by_cascade**
- change log: **unknown**
- evidence: 2 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base.process` | read, delete |  |  |

## Schema history

22 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |

## Notes

<!-- ekos:manual id="table.c_taxdeclarationline.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
