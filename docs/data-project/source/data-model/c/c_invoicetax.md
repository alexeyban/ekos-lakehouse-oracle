---
title: "C_INVOICETAX"
order: 100
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.b6eb72
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# C_INVOICETAX

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_InvoiceTax`, access level 1 - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `c_tax_id` | numeric(10,0) | PK | yes | Tax | [C_TAX](../../../source/data-model/c/c_tax.md) |  |  |
| `c_invoice_id` | numeric(10,0) | PK | yes | Invoice | [C_INVOICE](../../../source/data-model/c/c_invoice.md) |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `taxbaseamt` | numeric |  | yes | Tax base Amount |  |  |  |
| `taxamt` | numeric |  | yes | Tax Amount |  |  |  |
| `processed` | character(1) |  | yes | Processed |  |  |  |
| `istaxincluded` | character(1) |  | yes | Price includes Tax |  |  |  |
| `c_invoicetax_uu` | character varying(36) |  |  | C_InvoiceTax_UU |  |  |  |
| `c_taxprovider_id` | numeric(10,0) |  |  | Tax Provider | [C_TAXPROVIDER](../../../source/data-model/c/c_taxprovider.md) |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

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

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base` | read, update, delete |  |  |
| routine | `c_invoice_linetax_v` | read |  |  |
| routine | `c_invoice_linetax_vt` | read |  |  |
| routine | `rv_c_invoicetax` | read |  |  |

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

## Notes

<!-- ekos:manual id="table.c_invoicetax.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
