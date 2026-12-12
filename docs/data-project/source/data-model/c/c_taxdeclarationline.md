---
title: "C_TAXDECLARATIONLINE"
order: 182
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.c8c5c1
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# C_TAXDECLARATIONLINE

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_TaxDeclarationLine`, access level 3 - Client - Org.

## Columns

22 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | notes |
|---|---|---|---|---|---|
| `c_taxdeclarationline_id` | Tax Declaration Line | numeric(10,0) | PK | yes | Tax Declaration Document Information |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes | User who updated this records |
| `line` | Line No | numeric(10,0) |  | yes | Unique line for this document; default `0` |
| `description` | Description | character varying(255) |  |  | Optional short description of the record |
| `ismanual` | Manual | character(1) |  | yes | This is a manual process; default `'N'::bpchar` |
| `c_taxdeclaration_id` | Tax Declaration | numeric(10,0) | → [C_TAXDECLARATION](../../../source/data-model/c/c_taxdeclaration.md) | yes | Define the declaration to the tax authorities |
| `c_bpartner_id` | Business Partner | numeric(10,0) | → [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) | yes | Identifies a Business Partner |
| `c_tax_id` | Tax | numeric(10,0) | → [C_TAX](../../../source/data-model/c/c_tax.md) | yes | Tax identifier |
| `c_invoice_id` | Invoice | numeric(10,0) | → [C_INVOICE](../../../source/data-model/c/c_invoice.md) |  | Invoice Identifier |
| `c_invoiceline_id` | Invoice Line | numeric(10,0) | → [C_INVOICELINE](../../../source/data-model/c/c_invoiceline.md) |  | Invoice Detail Line |
| `c_allocationline_id` | Allocation Line | numeric(10,0) | → [C_ALLOCATIONLINE](../../../source/data-model/c/c_allocationline.md) |  | Allocation Line |
| `c_currency_id` | Currency | numeric(10,0) | → [C_CURRENCY](../../../source/data-model/c/c_currency.md) | yes | The Currency for this record |
| `taxbaseamt` | Tax base Amount | numeric |  | yes | Base for calculating the tax amount; default `0` |
| `taxamt` | Tax Amount | numeric |  | yes | Tax Amount for a document; default `0` |
| `dateacct` | Account Date | timestamp without time zone |  | yes | Accounting Date |
| `c_taxdeclarationline_uu` | C_TaxDeclarationLine_UU | character varying(36) |  |  | C_TaxDeclarationLine_UU; default `NULL::character varying` |

values is given for 2 of 22 rows only: `isactive` (`Y` yes, `N` no); `ismanual` (`Y` yes, `N` no).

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

| applied | release | operation | tickets |
|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.c_taxdeclarationline.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
