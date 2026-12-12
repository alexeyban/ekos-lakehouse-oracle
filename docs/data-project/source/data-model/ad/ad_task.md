---
title: "AD_TASK"
order: 189
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.f4f6e6
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# AD_TASK

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_Task`, access level 6 - System - Client.

## Columns

17 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `ad_task_id` | OS Task | numeric(10,0) | PK | yes |  | Operation System Task |
| `ad_client_id` | Tenant | numeric(10,0) | → [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) | → [AD_ORG](../../../source/data-model/ad/ad_org.md) | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `name` | Name | character varying(60) |  | yes |  | Alphanumeric identifier of the entity |
| `description` | Description | character varying(255) |  |  |  | Optional short description of the record |
| `help` | Comment/Help | character varying(2000) |  |  |  | Comment or Hint |
| `accesslevel` | Data Access Level | character(1) |  | yes | `1` Organization, `2` Client only, `3` Client+Organization, [3 more](#codes) | Access Level required |
| `os_command` | OS Command | character varying(2000) |  | yes |  | Operating System Command |
| `entitytype` | Entity Type | character varying(40) | → [AD_ENTITYTYPE](../../../source/data-model/ad/ad_entitytype.md) | yes |  | Dictionary Entity Type; Determines ownership and synchronization; default `'D'::character varying` |
| `isserverprocess` |  | character(1) |  |  |  | default `'N'::bpchar` |
| `ad_task_uu` | AD_Task_UU | character varying(36) |  |  |  | AD_Task_UU; default `NULL::character varying` |
| `ad_ctxhelp_id` | Context Help | numeric(10,0) | → [AD_CTXHELP](../../../source/data-model/ad/ad_ctxhelp.md) |  |  | Context Help; default `NULL::numeric` |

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

## Codes

The values the application's code names for 1 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `ACCESSLEVEL` | `1` | Organization |
| `ACCESSLEVEL` | `2` | Client only |
| `ACCESSLEVEL` | `3` | Client+Organization |
| `ACCESSLEVEL` | `4` | System only |
| `ACCESSLEVEL` | `6` | System+Client |
| `ACCESSLEVEL` | `7` | All |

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

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.ad_task.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
