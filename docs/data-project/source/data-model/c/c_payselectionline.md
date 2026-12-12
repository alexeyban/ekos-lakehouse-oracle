---
title: "C_PAYSELECTIONLINE"
order: 129
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.a4ff45
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# C_PAYSELECTIONLINE

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_PaySelectionLine`, access level 1 - Org.

## Columns

23 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `c_payselectionline_id` | Payment Selection Line | numeric(10,0) | PK | yes |  | Payment Selection Line |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `c_payselection_id` | Payment Selection | numeric(10,0) | → [C_PAYSELECTION](../../../source/data-model/c/c_payselection.md) | yes |  | Payment Selection |
| `line` | Line No | numeric(10,0) |  | yes |  | Unique line for this document |
| `description` | Description | character varying(255) |  |  |  | Optional short description of the record |
| `paymentrule` | Payment Rule | character(1) |  | yes | `B` Cash, `D` Direct Debit, `K` Credit Card, [4 more](#codes) | How you pay the invoice |
| `ismanual` | Manual | character(1) |  | yes | `Y` yes, `N` no | This is a manual process; default `'Y'::bpchar` |
| `c_invoice_id` | Invoice | numeric(10,0) | → [C_INVOICE](../../../source/data-model/c/c_invoice.md) | yes |  | Invoice Identifier |
| `payamt` | Payment amount | numeric |  | yes |  | Amount being paid; default `0` |
| `differenceamt` | Difference | numeric |  | yes |  | Difference Amount; default `0` |
| `c_payselectioncheck_id` | Pay Selection Check | numeric(10,0) | → [C_PAYSELECTIONCHECK](../../../source/data-model/c/c_payselectioncheck.md) |  |  | Payment Selection Check |
| `processed` | Processed | character(1) |  | yes | `Y` yes, `N` no | The document has been processed; default `'N'::bpchar` |
| `discountamt` | Discount Amount | numeric |  | yes |  | Calculated amount of discount; default `0` |
| `openamt` | Open Amount | numeric |  | yes |  | Open item amount; default `0` |
| `issotrx` | Sales Transaction | character(1) |  | yes | `Y` yes, `N` no | This is a Sales Transaction; default `'N'::bpchar` |
| `c_payselectionline_uu` | C_PaySelectionLine_UU | character varying(36) |  |  |  | C_PaySelectionLine_UU; default `NULL::character varying` |
| `writeoffamt` | Write-off Amount | numeric |  | yes |  | Amount to write-off; default `(0)::numeric` |

## Check constraints

| name | expression |
|---|---|
| `c_payselectionline.c_payselectionline_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_payselectionline.c_payselectionline_ismanual_check` | `ismanual = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [C_INVOICE](../../../source/data-model/c/c_invoice.md) | c_payselectionline.c_invoice_id → c_invoice.c_invoice_id | NO ACTION |
| [C_PAYSELECTION](../../../source/data-model/c/c_payselection.md) | c_payselectionline.c_payselection_id → c_payselection.c_payselection_id | CASCADE |
| [C_PAYSELECTIONCHECK](../../../source/data-model/c/c_payselectioncheck.md) | c_payselectionline.c_payselectioncheck_id → c_payselectioncheck.c_payselectioncheck_id | NO ACTION |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  C_INVOICE ||--o{ C_PAYSELECTIONLINE : ""
  C_PAYSELECTION ||--o{ C_PAYSELECTIONLINE : ""
  C_PAYSELECTIONCHECK ||--o{ C_PAYSELECTIONLINE : ""
```

## Codes

The values the application's code names for 1 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `PAYMENTRULE` | `B` | Cash |
| `PAYMENTRULE` | `D` | Direct Debit |
| `PAYMENTRULE` | `K` | Credit Card |
| `PAYMENTRULE` | `M` | Mixed POS Payment |
| `PAYMENTRULE` | `P` | On Credit |
| `PAYMENTRULE` | `S` | Check |
| `PAYMENTRULE` | `T` | Direct Deposit |

## How it changes

- updates: **po_only**
- deletes: **deleted_by_app, deleted_by_cascade**
- change log: **unknown**
- evidence: 2 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared |
|---|---|---|
| component | `org.adempiere.base` | read |
| routine | `c_payselection_remittance_v` | read |
| routine | `c_payselection_remittance_vt` | read |

## Schema history

16 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | DESCRIPTION | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | C_PAYSELECTIONLINE_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2017-01-13T14:46 | i4.1 | `add_column` | WriteOffAmt | IDEMPIERE-3279 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.c_payselectionline.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
