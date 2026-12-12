---
title: "AD_WORKBENCHWINDOW"
order: 253
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.02cffb
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# AD_WORKBENCHWINDOW

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

## Columns

17 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | type | key | required | notes |
|---|---|---|---|---|
| `ad_workbenchwindow_id` | numeric(10,0) | PK | yes |  |
| `ad_client_id` | numeric(10,0) |  | yes |  |
| `ad_org_id` | numeric(10,0) |  | yes |  |
| `isactive` | character(1) |  | yes | default `'Y'::bpchar` |
| `created` | timestamp without time zone |  | yes | default `now()` |
| `createdby` | numeric(10,0) |  | yes |  |
| `updated` | timestamp without time zone |  | yes | default `now()` |
| `updatedby` | numeric(10,0) |  | yes |  |
| `ad_workbench_id` | numeric(10,0) | → [AD_WORKBENCH](../../../source/data-model/ad/ad_workbench.md) | yes |  |
| `seqno` | numeric(10,0) |  | yes |  |
| `isprimary` | character(1) |  | yes | default `'N'::bpchar` |
| `ad_window_id` | numeric(10,0) | → [AD_WINDOW](../../../source/data-model/ad/ad_window.md) |  |  |
| `ad_form_id` | numeric(10,0) | → [AD_FORM](../../../source/data-model/ad/ad_form.md) |  |  |
| `ad_process_id` | numeric(10,0) | → [AD_PROCESS](../../../source/data-model/ad/ad_process.md) |  |  |
| `ad_task_id` | numeric(10,0) | → [AD_TASK](../../../source/data-model/ad/ad_task.md) |  |  |
| `entitytype` | character varying(40) | → [AD_ENTITYTYPE](../../../source/data-model/ad/ad_entitytype.md) | yes | default `'D'::character varying` |
| `ad_workbenchwindow_uu` | character varying(36) |  |  | default `NULL::character varying` |

## Check constraints

| name | expression |
|---|---|
| `ad_workbenchwindow.ad_workbenchwindow_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_workbenchwindow.ad_workbenchwindow_isprimary_check` | `isprimary = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

on delete: NO ACTION (all 6 rows).

| table | columns |
|---|---|
| [AD_ENTITYTYPE](../../../source/data-model/ad/ad_entitytype.md) | ad_workbenchwindow.entitytype → ad_entitytype.entitytype |
| [AD_FORM](../../../source/data-model/ad/ad_form.md) | ad_workbenchwindow.ad_form_id → ad_form.ad_form_id |
| [AD_PROCESS](../../../source/data-model/ad/ad_process.md) | ad_workbenchwindow.ad_process_id → ad_process.ad_process_id |
| [AD_TASK](../../../source/data-model/ad/ad_task.md) | ad_workbenchwindow.ad_task_id → ad_task.ad_task_id |
| [AD_WINDOW](../../../source/data-model/ad/ad_window.md) | ad_workbenchwindow.ad_window_id → ad_window.ad_window_id |
| [AD_WORKBENCH](../../../source/data-model/ad/ad_workbench.md) | ad_workbenchwindow.ad_workbench_id → ad_workbench.ad_workbench_id |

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

| applied | release | operation | tickets |
|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | IDEMPIERE-3862 |

column is given for 1 of 15 rows only: 2020-08-04T01:00 i7.1z (AD_WORKBENCHWINDOW_UU).

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `table_without_model` | `model_class` | unexplained |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.ad_workbenchwindow.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
