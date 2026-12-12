---
title: "C_REVENUERECOGNITION_RUN"
order: 154
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.23541d
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# C_REVENUERECOGNITION_RUN

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_RevenueRecognition_Run`, access level 1 - Org.

## Columns

14 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | notes |
|---|---|---|---|---|---|
| `c_revenuerecognition_run_id` | Revenue Recognition Run | numeric(10,0) | PK | yes | Revenue Recognition Run or Process |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes | User who updated this records |
| `c_revenuerecognition_plan_id` | Revenue Recognition Plan | numeric(10,0) | → [C_REVENUERECOGNITION_PLAN](../../../source/data-model/c/c_revenuerecognition_plan.md) | yes | Plan for recognizing or recording revenue |
| `gl_journal_id` | Journal | numeric(10,0) | → [GL_JOURNAL](../../../source/data-model/gl/gl_journal.md) |  | General Ledger Journal |
| `recognizedamt` | Recognized Amount | numeric |  | yes | Recognized Amount; default `0` |
| `c_revenuerecognition_run_uu` | C_RevenueRecognition_Run_UU | character varying(36) |  |  | C_RevenueRecognition_Run_UU; default `NULL::character varying` |
| `daterecognized` | Recognition Date | timestamp without time zone |  |  | Recognition Date |
| `c_revenuerecog_service_id` | Revenue Recognition Service | numeric(10,0) | → [C_REVENUERECOG_SERVICE](../../../source/data-model/c/c_revenuerecog_service.md) |  | Revenue Recognition Service; default `NULL::numeric` |

values is given for 1 of 14 rows only: `isactive` (`Y` yes, `N` no).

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

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.c_revenuerecognition_run.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
