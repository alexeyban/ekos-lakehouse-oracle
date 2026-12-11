---
title: "AD_WORKBENCHWINDOW"
order: 253
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.1aa1a0
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# AD_WORKBENCHWINDOW

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `ad_workbenchwindow_id` | numeric(10,0) | PK | yes |  |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes |  |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes |  |  |  |  |
| `isactive` | character(1) |  | yes |  |  |  |  |
| `created` | timestamp without time zone |  | yes |  |  |  |  |
| `createdby` | numeric(10,0) |  | yes |  |  |  |  |
| `updated` | timestamp without time zone |  | yes |  |  |  |  |
| `updatedby` | numeric(10,0) |  | yes |  |  |  |  |
| `ad_workbench_id` | numeric(10,0) |  | yes |  |  |  |  |
| `seqno` | numeric(10,0) |  | yes |  |  |  |  |
| `isprimary` | character(1) |  | yes |  |  |  |  |
| `ad_window_id` | numeric(10,0) |  |  |  |  |  |  |
| `ad_form_id` | numeric(10,0) |  |  |  |  |  |  |
| `ad_process_id` | numeric(10,0) |  |  |  |  |  |  |
| `ad_task_id` | numeric(10,0) |  |  |  |  |  |  |
| `entitytype` | character varying(40) |  | yes |  |  |  |  |
| `ad_workbenchwindow_uu` | character varying(36) |  |  |  |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `ad_workbenchwindow.ad_workbenchwindow_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_workbenchwindow.ad_workbenchwindow_isprimary_check` | `isprimary = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_ENTITYTYPE](../../../source/data-model/ad/ad_entitytype.md) | ad_workbenchwindow.entitytype → ad_entitytype.entitytype | NO ACTION |
| [AD_FORM](../../../source/data-model/ad/ad_form.md) | ad_workbenchwindow.ad_form_id → ad_form.ad_form_id | NO ACTION |
| [AD_PROCESS](../../../source/data-model/ad/ad_process.md) | ad_workbenchwindow.ad_process_id → ad_process.ad_process_id | NO ACTION |
| [AD_TASK](../../../source/data-model/ad/ad_task.md) | ad_workbenchwindow.ad_task_id → ad_task.ad_task_id | NO ACTION |
| [AD_WINDOW](../../../source/data-model/ad/ad_window.md) | ad_workbenchwindow.ad_window_id → ad_window.ad_window_id | NO ACTION |
| [AD_WORKBENCH](../../../source/data-model/ad/ad_workbench.md) | ad_workbenchwindow.ad_workbench_id → ad_workbench.ad_workbench_id | NO ACTION |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  AD_ENTITYTYPE ||--o{ AD_WORKBENCHWINDOW : ""
  AD_FORM ||--o{ AD_WORKBENCHWINDOW : ""
  AD_PROCESS ||--o{ AD_WORKBENCHWINDOW : ""
  AD_TASK ||--o{ AD_WORKBENCHWINDOW : ""
  AD_WINDOW ||--o{ AD_WORKBENCHWINDOW : ""
  AD_WORKBENCH ||--o{ AD_WORKBENCHWINDOW : ""
```

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Schema history

18 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | AD_WORKBENCHWINDOW_UU | IDEMPIERE-3862 |

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `table_without_model` | `model_class` | unexplained |

## Notes

<!-- ekos:manual id="table.ad_workbenchwindow.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
