---
title: "C_PAYSELECTIONLINE"
order: 129
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.2ae23d
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# C_PAYSELECTIONLINE

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_PaySelectionLine`, access level 1 - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `c_payselectionline_id` | numeric(10,0) | PK | yes | Payment Selection Line |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `c_payselection_id` | numeric(10,0) |  | yes | Payment Selection | [C_PAYSELECTION](../../../source/data-model/c/c_payselection.md) |  |  |
| `line` | numeric(10,0) |  | yes | Line No |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `paymentrule` | character(1) |  | yes | Payment Rule |  |  |  |
| `ismanual` | character(1) |  | yes | Manual |  |  |  |
| `c_invoice_id` | numeric(10,0) |  | yes | Invoice | [C_INVOICE](../../../source/data-model/c/c_invoice.md) |  |  |
| `payamt` | numeric |  | yes | Payment amount |  |  |  |
| `differenceamt` | numeric |  | yes | Difference |  |  |  |
| `c_payselectioncheck_id` | numeric(10,0) |  |  | Pay Selection Check | [C_PAYSELECTIONCHECK](../../../source/data-model/c/c_payselectioncheck.md) |  |  |
| `processed` | character(1) |  | yes | Processed |  |  |  |
| `discountamt` | numeric |  | yes | Discount Amount |  |  |  |
| `openamt` | numeric |  | yes | Open Amount |  |  |  |
| `issotrx` | character(1) |  | yes | Sales Transaction |  |  |  |
| `c_payselectionline_uu` | character varying(36) |  |  | C_PaySelectionLine_UU |  |  |  |
| `writeoffamt` | numeric |  | yes | Write-off Amount |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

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
| component | `org.adempiere.base` | read |  |  |
| routine | `c_payselection_remittance_v` | read |  |  |
| routine | `c_payselection_remittance_vt` | read |  |  |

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

## Notes

<!-- ekos:manual id="table.c_payselectionline.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
