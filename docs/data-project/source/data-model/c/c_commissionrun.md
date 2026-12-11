---
title: "C_COMMISSIONRUN"
order: 58
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.cae2a6
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# C_COMMISSIONRUN

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_CommissionRun`, access level 1 - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `c_commissionrun_id` | numeric(10,0) | PK | yes | Commission Run |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `documentno` | character varying(30) |  | yes | Document No |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `c_commission_id` | numeric(10,0) |  | yes | Commission | [C_COMMISSION](../../../source/data-model/c/c_commission.md) |  |  |
| `startdate` | timestamp without time zone |  | yes | Start Date |  |  |  |
| `grandtotal` | numeric |  | yes | Grand Total |  |  |  |
| `processing` | character(1) |  |  | Process Now |  |  |  |
| `processed` | character(1) |  | yes | Processed |  |  |  |
| `c_commissionrun_uu` | character varying(36) |  |  | C_CommissionRun_UU |  |  |  |
| `c_invoice_id` | numeric(10,0) |  |  | Invoice | [C_INVOICE](../../../source/data-model/c/c_invoice.md) |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `c_commissionrun.c_commissionrun_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_commissionrun.c_commissionrun_processed_check` | `processed = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [C_COMMISSION](../../../source/data-model/c/c_commission.md) | c_commissionrun.c_commission_id → c_commission.c_commission_id | NO ACTION |
| [C_INVOICE](../../../source/data-model/c/c_invoice.md) | c_commissionrun.c_invoice_id → c_invoice.c_invoice_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [C_COMMISSIONAMT](../../../source/data-model/c/c_commissionamt.md) | c_commissionamt.c_commissionrun_id → c_commissionrun.c_commissionrun_id | CASCADE |

```mermaid
erDiagram
  C_COMMISSION ||--o{ C_COMMISSIONRUN : ""
  C_COMMISSIONRUN ||--o{ C_COMMISSIONAMT : ""
  C_INVOICE ||--o{ C_COMMISSIONRUN : ""
```

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| routine | `rv_commissionrundetail` | read |  |  |

## Schema history

19 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2022-03-17T17:04 | i9 | `add_column` | C_Invoice_ID | IDEMPIERE-5233 |
| 2022-03-17T17:04 | i9 | `add_constraint` |  | IDEMPIERE-5233 |
| 2022-03-17T17:04 | i9 | `add_constraint` |  | IDEMPIERE-5233 |
| 2022-03-17T17:04 | i9 | `add_column` | C_Invoice_ID | IDEMPIERE-5233 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | DOCUMENTNO | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_2_tmp | IDEMPIERE-3862 |

## Notes

<!-- ekos:manual id="table.c_commissionrun.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
