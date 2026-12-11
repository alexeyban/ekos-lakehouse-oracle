---
title: "AD_TASK"
order: 189
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.db52fc
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# AD_TASK

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_Task`, access level 6 - System - Client.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `ad_task_id` | numeric(10,0) | PK | yes | OS Task |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `name` | character varying(60) |  | yes | Name |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `help` | character varying(2000) |  |  | Comment/Help |  |  |  |
| `accesslevel` | character(1) |  | yes | Data Access Level |  |  |  |
| `os_command` | character varying(2000) |  | yes | OS Command |  |  |  |
| `entitytype` | character varying(40) |  | yes | Entity Type |  |  |  |
| `isserverprocess` | character(1) |  |  |  |  |  |  |
| `ad_task_uu` | character varying(36) |  |  | AD_Task_UU |  |  |  |
| `ad_ctxhelp_id` | numeric(10,0) |  |  | Context Help | [AD_CTXHELP](../../../source/data-model/ad/ad_ctxhelp.md) |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `ad_task.ad_task_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | ad_task.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [AD_CTXHELP](../../../source/data-model/ad/ad_ctxhelp.md) | ad_task.ad_ctxhelp_id → ad_ctxhelp.ad_ctxhelp_id | NO ACTION |
| [AD_ENTITYTYPE](../../../source/data-model/ad/ad_entitytype.md) | ad_task.entitytype → ad_entitytype.entitytype | NO ACTION |
| [AD_ORG](../../../source/data-model/ad/ad_org.md) | ad_task.ad_org_id → ad_org.ad_org_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [AD_MENU](../../../source/data-model/ad/ad_menu.md) | ad_menu.ad_task_id → ad_task.ad_task_id | NO ACTION |
| [AD_TASKINSTANCE](../../../source/data-model/ad/ad_taskinstance.md) | ad_taskinstance.ad_task_id → ad_task.ad_task_id | CASCADE |
| [AD_TASK_ACCESS](../../../source/data-model/ad/ad_task_access.md) | ad_task_access.ad_task_id → ad_task.ad_task_id | CASCADE |
| [AD_TASK_TRL](../../../source/data-model/ad/ad_task_trl.md) | ad_task_trl.ad_task_id → ad_task.ad_task_id | CASCADE |
| [AD_WF_NODE](../../../source/data-model/ad/ad_wf_node.md) | ad_wf_node.ad_task_id → ad_task.ad_task_id | NO ACTION |
| [AD_WORKBENCHWINDOW](../../../source/data-model/ad/ad_workbenchwindow.md) | ad_workbenchwindow.ad_task_id → ad_task.ad_task_id | NO ACTION |
| [ASP_CLIENTEXCEPTION](../../../source/data-model/asp/asp_clientexception.md) | asp_clientexception.ad_task_id → ad_task.ad_task_id | NO ACTION |
| [ASP_TASK](../../../source/data-model/asp/asp_task.md) | asp_task.ad_task_id → ad_task.ad_task_id | NO ACTION |
| [PP_ORDER_NODE](../../../source/data-model/pp/pp_order_node.md) | pp_order_node.ad_task_id → ad_task.ad_task_id | NO ACTION |

```mermaid
erDiagram
  AD_CLIENT ||--o{ AD_TASK : ""
  AD_CTXHELP ||--o{ AD_TASK : ""
  AD_ENTITYTYPE ||--o{ AD_TASK : ""
  AD_ORG ||--o{ AD_TASK : ""
  AD_TASK ||--o{ AD_MENU : ""
  AD_TASK ||--o{ AD_TASKINSTANCE : ""
  AD_TASK ||--o{ AD_TASK_ACCESS : ""
  AD_TASK ||--o{ AD_TASK_TRL : ""
  AD_TASK ||--o{ AD_WF_NODE : ""
  AD_TASK ||--o{ AD_WORKBENCHWINDOW : ""
  AD_TASK ||--o{ ASP_CLIENTEXCEPTION : ""
  AD_TASK ||--o{ ASP_TASK : ""
  AD_TASK ||--o{ PP_ORDER_NODE : ""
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
| routine | [AD_Synchronize](../../../source/logic/ad_synchronize.md) | read |  |  |

## Schema history

37 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2020-12-14T02:40 | i8.1z | `modify_column` | IsServerProcess | IDEMPIERE-4598 |
| 2020-12-14T02:40 | i8.1z | `modify_column` | IsServerProcess | IDEMPIERE-4598 |
| 2020-12-14T02:40 | i8.1z | `modify_column` | IsServerProcess | IDEMPIERE-4598 |
| 2020-12-14T02:40 | i8.1z | `modify_column` | IsServerProcess | IDEMPIERE-4598 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | ENTITYTYPE | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_3_tmp | IDEMPIERE-3862 |

## Notes

<!-- ekos:manual id="table.ad_task.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
