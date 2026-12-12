---
title: "C_INVOICETAX"
order: 100
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.f86356
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# C_INVOICETAX

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_InvoiceTax`, access level 1 - Org.

## Columns

15 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `c_tax_id` | Tax | numeric(10,0) | PK → [C_TAX](../../../source/data-model/c/c_tax.md) | yes |  | Tax identifier |
| `c_invoice_id` | Invoice | numeric(10,0) | PK → [C_INVOICE](../../../source/data-model/c/c_invoice.md) | yes |  | Invoice Identifier |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `taxbaseamt` | Tax base Amount | numeric |  | yes |  | Base for calculating the tax amount; default `0` |
| `taxamt` | Tax Amount | numeric |  | yes |  | Tax Amount for a document; default `0` |
| `processed` | Processed | character(1) |  | yes | `Y` yes, `N` no | The document has been processed; default `'N'::bpchar` |
| `istaxincluded` | Price includes Tax | character(1) |  | yes | `Y` yes, `N` no | Tax is included in the price; default `'N'::bpchar` |
| `c_invoicetax_uu` | C_InvoiceTax_UU | character varying(36) |  |  |  | C_InvoiceTax_UU; default `NULL::character varying` |
| `c_taxprovider_id` | Tax Provider | numeric(10,0) | → [C_TAXPROVIDER](../../../source/data-model/c/c_taxprovider.md) |  |  | Tax Provider; default `NULL::numeric` |

## Check constraints

| name | expression |
|---|---|
| `c_invoicetax.c_invoicetax_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [C_INVOICE](../../../source/data-model/c/c_invoice.md) | c_invoicetax.c_invoice_id → c_invoice.c_invoice_id | CASCADE |
| [C_TAX](../../../source/data-model/c/c_tax.md) | c_invoicetax.c_tax_id → c_tax.c_tax_id | NO ACTION |
| [C_TAXPROVIDER](../../../source/data-model/c/c_taxprovider.md) | c_invoicetax.c_taxprovider_id → c_taxprovider.c_taxprovider_id | NO ACTION |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  C_INVOICE ||--o{ C_INVOICETAX : ""
  C_TAX ||--o{ C_INVOICETAX : ""
  C_TAXPROVIDER ||--o{ C_INVOICETAX : ""
```

## How it changes

- updates: **raw_sql_skips_updated**
- deletes: **deleted_by_app, deleted_by_cascade**
- change log: **unknown**
- evidence: 4 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared |
|---|---|---|
| component | `org.adempiere.base` | read, update, delete |
| routine | `c_invoice_linetax_v` | read |
| routine | `c_invoice_linetax_vt` | read |
| routine | `rv_c_invoicetax` | read |

## Schema history

17 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | C_INVOICETAX_UU | IDEMPIERE-3862 |
| 2013-12-11T17:45 | i2.0 | `add_constraint` |  | IDEMPIERE-1132 |
| 2013-12-11T17:45 | i2.0 | `add_constraint` |  | IDEMPIERE-1132 |
| 2013-12-11T17:45 | i2.0 | `drop_constraint` |  | IDEMPIERE-1132 |
| 2013-12-11T17:45 | i2.0 | `drop_constraint` |  | IDEMPIERE-1132 |
| 2013-08-27T12:43 | i1.0z | `add_constraint` |  | IDEMPIERE-1269 |
| 2013-08-27T12:43 | i1.0z | `add_column` | C_TaxProvider_ID | IDEMPIERE-1269 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.c_invoicetax.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
