---
title: "C_REVENUERECOGNITION_RUN"
order: 154
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.f3886c
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# C_REVENUERECOGNITION_RUN

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_RevenueRecognition_Run`, access level 1 - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `c_revenuerecognition_run_id` | numeric(10,0) | PK | yes | Revenue Recognition Run |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `c_revenuerecognition_plan_id` | numeric(10,0) |  | yes | Revenue Recognition Plan | [C_REVENUERECOGNITION_PLAN](../../../source/data-model/c/c_revenuerecognition_plan.md) |  |  |
| `gl_journal_id` | numeric(10,0) |  |  | Journal | [GL_JOURNAL](../../../source/data-model/gl/gl_journal.md) |  |  |
| `recognizedamt` | numeric |  | yes | Recognized Amount |  |  |  |
| `c_revenuerecognition_run_uu` | character varying(36) |  |  | C_RevenueRecognition_Run_UU |  |  |  |
| `daterecognized` | timestamp without time zone |  |  | Recognition Date |  |  |  |
| `c_revenuerecog_service_id` | numeric(10,0) |  |  | Revenue Recognition Service | [C_REVENUERECOG_SERVICE](../../../source/data-model/c/c_revenuerecog_service.md) |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `c_revenuerecognition_run.c_revenuerecognition_run_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [C_REVENUERECOGNITION_PLAN](../../../source/data-model/c/c_revenuerecognition_plan.md) | c_revenuerecognition_run.c_revenuerecognition_plan_id → c_revenuerecognition_plan.c_revenuerecognition_plan_id | NO ACTION |
| [C_REVENUERECOG_SERVICE](../../../source/data-model/c/c_revenuerecog_service.md) | c_revenuerecognition_run.c_revenuerecog_service_id → c_revenuerecog_service.c_revenuerecog_service_id | NO ACTION |
| [GL_JOURNAL](../../../source/data-model/gl/gl_journal.md) | c_revenuerecognition_run.gl_journal_id → gl_journal.gl_journal_id | NO ACTION |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  C_REVENUERECOGNITION_PLAN ||--o{ C_REVENUERECOGNITION_RUN : ""
  C_REVENUERECOG_SERVICE ||--o{ C_REVENUERECOGNITION_RUN : ""
  GL_JOURNAL ||--o{ C_REVENUERECOGNITION_RUN : ""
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
| component | `org.adempiere.base.process` | read |  |  |

## Schema history

21 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | C_REVENUERECOGNITION_RUN_UU | IDEMPIERE-3862 |
| 2018-11-27T19:28 | i6.1 | `modify_column` | GL_Journal_ID |  |
| 2018-11-27T19:28 | i6.1 | `modify_column` | GL_Journal_ID |  |
| 2018-11-27T19:28 | i6.1 | `modify_column` | GL_Journal_ID |  |
| 2018-11-27T19:28 | i6.1 | `modify_column` | GL_Journal_ID |  |
| 2018-11-27T19:28 | i6.1 | `add_column` | C_RevenueRecog_Service_ID |  |
| 2018-11-27T19:28 | i6.1 | `add_column` | C_RevenueRecog_Service_ID |  |

## Notes

<!-- ekos:manual id="table.c_revenuerecognition_run.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
