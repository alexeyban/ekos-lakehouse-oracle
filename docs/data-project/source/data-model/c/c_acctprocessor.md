---
title: "C_ACCTPROCESSOR"
order: 2
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.f9fd53
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# C_ACCTPROCESSOR

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_AcctProcessor`, access level 2 - Client.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `c_acctprocessor_id` | numeric(10,0) | PK | yes | Accounting Processor |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `name` | character varying(60) |  | yes | Name |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `frequencytype` | character(1) |  |  |  |  |  |  |
| `frequency` | numeric(10,0) |  |  |  |  |  |  |
| `datelastrun` | timestamp without time zone |  |  | Date Last Run |  |  |  |
| `datenextrun` | timestamp without time zone |  |  | Date Next Run |  |  |  |
| `supervisor_id` | numeric(10,0) |  | yes | Supervisor | [AD_USER](../../../source/data-model/ad/ad_user.md) |  |  |
| `keeplogdays` | numeric(10,0) |  | yes | Days to keep Log |  |  |  |
| `processing` | character(1) |  |  | Process Now |  |  |  |
| `c_acctschema_id` | numeric(10,0) |  |  | Accounting Schema | [C_ACCTSCHEMA](../../../source/data-model/c/c_acctschema.md) |  |  |
| `ad_table_id` | numeric(10,0) |  |  | Table | [AD_TABLE](../../../source/data-model/ad/ad_table.md) |  |  |
| `c_acctprocessor_uu` | character varying(36) |  |  | C_AcctProcessor_UU |  |  |  |
| `ad_schedule_id` | numeric(10,0) |  | yes | Schedule | [AD_SCHEDULE](../../../source/data-model/ad/ad_schedule.md) |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_SCHEDULE](../../../source/data-model/ad/ad_schedule.md) | c_acctprocessor.ad_schedule_id → ad_schedule.ad_schedule_id | NO ACTION |
| [AD_TABLE](../../../source/data-model/ad/ad_table.md) | c_acctprocessor.ad_table_id → ad_table.ad_table_id | NO ACTION |
| [AD_USER](../../../source/data-model/ad/ad_user.md) | c_acctprocessor.supervisor_id → ad_user.ad_user_id | NO ACTION |
| [C_ACCTSCHEMA](../../../source/data-model/c/c_acctschema.md) | c_acctprocessor.c_acctschema_id → c_acctschema.c_acctschema_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| `C_ACCTPROCESSORLOG` | c_acctprocessorlog.c_acctprocessor_id → c_acctprocessor.c_acctprocessor_id | CASCADE |

```mermaid
erDiagram
  AD_SCHEDULE ||--o{ C_ACCTPROCESSOR : ""
  AD_TABLE ||--o{ C_ACCTPROCESSOR : ""
  AD_USER ||--o{ C_ACCTPROCESSOR : ""
  C_ACCTPROCESSOR ||--o{ C_ACCTPROCESSORLOG : ""
  C_ACCTSCHEMA ||--o{ C_ACCTPROCESSOR : ""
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

21 change(s); the latest:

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
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | C_ACCTPROCESSOR_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |

## Notes

<!-- ekos:manual id="table.c_acctprocessor.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
