---
title: "ASP_CLIENTEXCEPTION"
order: 1
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.4d401f
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ASP_CLIENTEXCEPTION

Area [ASP](../../../source/data-model/asp/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_ASP_ClientException`, access level 2 - Client.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_field_id` | numeric(10,0) |  |  | Field | [AD_FIELD](../../../source/data-model/ad/ad_field.md) |  |  |
| `ad_form_id` | numeric(10,0) |  |  | Special Form | [AD_FORM](../../../source/data-model/ad/ad_form.md) |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `ad_process_id` | numeric(10,0) |  |  | Process | [AD_PROCESS](../../../source/data-model/ad/ad_process.md) |  |  |
| `ad_process_para_id` | numeric(10,0) |  |  | Process Parameter | [AD_PROCESS_PARA](../../../source/data-model/ad/ad_process_para.md) |  |  |
| `ad_tab_id` | numeric(10,0) |  |  | Tab | [AD_TAB](../../../source/data-model/ad/ad_tab.md) |  |  |
| `ad_task_id` | numeric(10,0) |  |  | OS Task | [AD_TASK](../../../source/data-model/ad/ad_task.md) |  |  |
| `ad_wf_node_id` | numeric(10,0) |  |  | Node | [AD_WF_NODE](../../../source/data-model/ad/ad_wf_node.md) |  |  |
| `ad_window_id` | numeric(10,0) |  |  | Window | [AD_WINDOW](../../../source/data-model/ad/ad_window.md) |  |  |
| `ad_workflow_id` | numeric(10,0) |  |  | Workflow | [AD_WORKFLOW](../../../source/data-model/ad/ad_workflow.md) |  |  |
| `asp_clientexception_id` | numeric(10,0) | PK | yes | Tenant Exception |  |  |  |
| `asp_status` | character(1) |  | yes | ASP Status |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `asp_clientexception_uu` | character varying(36) |  |  | ASP_ClientException_UU |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `asp_clientexception.asp_clientexception_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_FIELD](../../../source/data-model/ad/ad_field.md) | asp_clientexception.ad_field_id → ad_field.ad_field_id | NO ACTION |
| [AD_FORM](../../../source/data-model/ad/ad_form.md) | asp_clientexception.ad_form_id → ad_form.ad_form_id | NO ACTION |
| [AD_PROCESS](../../../source/data-model/ad/ad_process.md) | asp_clientexception.ad_process_id → ad_process.ad_process_id | NO ACTION |
| [AD_PROCESS_PARA](../../../source/data-model/ad/ad_process_para.md) | asp_clientexception.ad_process_para_id → ad_process_para.ad_process_para_id | NO ACTION |
| [AD_TAB](../../../source/data-model/ad/ad_tab.md) | asp_clientexception.ad_tab_id → ad_tab.ad_tab_id | NO ACTION |
| [AD_TASK](../../../source/data-model/ad/ad_task.md) | asp_clientexception.ad_task_id → ad_task.ad_task_id | NO ACTION |
| [AD_WF_NODE](../../../source/data-model/ad/ad_wf_node.md) | asp_clientexception.ad_wf_node_id → ad_wf_node.ad_wf_node_id | NO ACTION |
| [AD_WINDOW](../../../source/data-model/ad/ad_window.md) | asp_clientexception.ad_window_id → ad_window.ad_window_id | NO ACTION |
| [AD_WORKFLOW](../../../source/data-model/ad/ad_workflow.md) | asp_clientexception.ad_workflow_id → ad_workflow.ad_workflow_id | NO ACTION |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  AD_FIELD ||--o{ ASP_CLIENTEXCEPTION : ""
  AD_FORM ||--o{ ASP_CLIENTEXCEPTION : ""
  AD_PROCESS ||--o{ ASP_CLIENTEXCEPTION : ""
  AD_PROCESS_PARA ||--o{ ASP_CLIENTEXCEPTION : ""
  AD_TAB ||--o{ ASP_CLIENTEXCEPTION : ""
  AD_TASK ||--o{ ASP_CLIENTEXCEPTION : ""
  AD_WF_NODE ||--o{ ASP_CLIENTEXCEPTION : ""
  AD_WINDOW ||--o{ ASP_CLIENTEXCEPTION : ""
  AD_WORKFLOW ||--o{ ASP_CLIENTEXCEPTION : ""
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
| component | `org.adempiere.ui` | read |  |  |
| component | `org.adempiere.ui.zk` | read |  |  |

## Schema history

34 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |

## Notes

<!-- ekos:manual id="table.asp_clientexception.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
