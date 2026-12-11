---
title: "C_PAYSCHEDULE"
order: 126
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.2dc8bf
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# C_PAYSCHEDULE

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_PaySchedule`, access level 3 - Client - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `c_payschedule_id` | numeric(10,0) | PK | yes | Payment Schedule |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `c_paymentterm_id` | numeric(10,0) |  | yes | Payment Term | [C_PAYMENTTERM](../../../source/data-model/c/c_paymentterm.md) |  |  |
| `percentage` | numeric |  | yes | Percentage |  |  |  |
| `netdays` | numeric(10,0) |  | yes | Net Days |  |  |  |
| `netday` | character(1) |  |  | Net Day |  |  |  |
| `discountdays` | numeric(10,0) |  | yes | Discount Days |  |  |  |
| `discount` | numeric |  | yes | Discount % |  |  |  |
| `isvalid` | character(1) |  | yes | Valid |  |  |  |
| `gracedays` | numeric(10,0) |  | yes | Grace Days |  |  |  |
| `c_payschedule_uu` | character varying(36) |  |  | C_PaySchedule_UU |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `c_payschedule.c_payschedule_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_payschedule.c_payschedule_isvalid_check` | `isvalid = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [C_PAYMENTTERM](../../../source/data-model/c/c_paymentterm.md) | c_payschedule.c_paymentterm_id → c_paymentterm.c_paymentterm_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [C_INVOICEPAYSCHEDULE](../../../source/data-model/c/c_invoicepayschedule.md) | c_invoicepayschedule.c_payschedule_id → c_payschedule.c_payschedule_id | NO ACTION |
| [C_ORDERPAYSCHEDULE](../../../source/data-model/c/c_orderpayschedule.md) | c_orderpayschedule.c_payschedule_id → c_payschedule.c_payschedule_id | NO ACTION |

```mermaid
erDiagram
  C_PAYMENTTERM ||--o{ C_PAYSCHEDULE : ""
  C_PAYSCHEDULE ||--o{ C_INVOICEPAYSCHEDULE : ""
  C_PAYSCHEDULE ||--o{ C_ORDERPAYSCHEDULE : ""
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
| component | `org.adempiere.base` | read |  |  |

## Schema history

7 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | C_PAYSCHEDULE_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |

## Notes

<!-- ekos:manual id="table.c_payschedule.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
