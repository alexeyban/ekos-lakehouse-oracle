---
title: "ASP_CLIENTEXCEPTION"
order: 1
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.a4a8ca
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ASP_CLIENTEXCEPTION

Area [ASP](../../../source/data-model/asp/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_ASP_ClientException`, access level 2 - Client.

## Columns

19 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `ad_field_id` | Field | numeric(10,0) | → [AD_FIELD](../../../source/data-model/ad/ad_field.md) |  |  | Field on a database table |
| `ad_form_id` | Special Form | numeric(10,0) | → [AD_FORM](../../../source/data-model/ad/ad_form.md) |  |  | Special Form |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant; default `0` |
| `ad_process_id` | Process | numeric(10,0) | → [AD_PROCESS](../../../source/data-model/ad/ad_process.md) |  |  | Process or Report |
| `ad_process_para_id` | Process Parameter | numeric(10,0) | → [AD_PROCESS_PARA](../../../source/data-model/ad/ad_process_para.md) |  |  | Process Parameter |
| `ad_tab_id` | Tab | numeric(10,0) | → [AD_TAB](../../../source/data-model/ad/ad_tab.md) |  |  | Tab within a Window |
| `ad_task_id` | OS Task | numeric(10,0) | → [AD_TASK](../../../source/data-model/ad/ad_task.md) |  |  | Operation System Task |
| `ad_wf_node_id` | Node | numeric(10,0) | → [AD_WF_NODE](../../../source/data-model/ad/ad_wf_node.md) |  |  | Workflow Node (activity), step or process |
| `ad_window_id` | Window | numeric(10,0) | → [AD_WINDOW](../../../source/data-model/ad/ad_window.md) |  |  | Data entry or display window |
| `ad_workflow_id` | Workflow | numeric(10,0) | → [AD_WORKFLOW](../../../source/data-model/ad/ad_workflow.md) |  |  | Workflow or combination of tasks |
| `asp_clientexception_id` | Tenant Exception | numeric(10,0) | PK | yes |  | Tenant Exception |
| `asp_status` | ASP Status | character(1) |  | yes | `H` Hide, `S` Show, `U` Undefined | ASP Status; default `'U'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `statement_timestamp()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `statement_timestamp()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `asp_clientexception_uu` | ASP_ClientException_UU | character varying(36) |  |  |  | ASP_ClientException_UU; default `NULL::character varying` |

## Check constraints

| name | expression |
|---|---|
| `asp_clientexception.asp_clientexception_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

on delete: NO ACTION (all 9 rows).

| table | columns |
|---|---|
| [AD_FIELD](../../../source/data-model/ad/ad_field.md) | asp_clientexception.ad_field_id → ad_field.ad_field_id |
| [AD_FORM](../../../source/data-model/ad/ad_form.md) | asp_clientexception.ad_form_id → ad_form.ad_form_id |
| [AD_PROCESS](../../../source/data-model/ad/ad_process.md) | asp_clientexception.ad_process_id → ad_process.ad_process_id |
| [AD_PROCESS_PARA](../../../source/data-model/ad/ad_process_para.md) | asp_clientexception.ad_process_para_id → ad_process_para.ad_process_para_id |
| [AD_TAB](../../../source/data-model/ad/ad_tab.md) | asp_clientexception.ad_tab_id → ad_tab.ad_tab_id |
| [AD_TASK](../../../source/data-model/ad/ad_task.md) | asp_clientexception.ad_task_id → ad_task.ad_task_id |
| [AD_WF_NODE](../../../source/data-model/ad/ad_wf_node.md) | asp_clientexception.ad_wf_node_id → ad_wf_node.ad_wf_node_id |
| [AD_WINDOW](../../../source/data-model/ad/ad_window.md) | asp_clientexception.ad_window_id → ad_window.ad_window_id |
| [AD_WORKFLOW](../../../source/data-model/ad/ad_workflow.md) | asp_clientexception.ad_workflow_id → ad_workflow.ad_workflow_id |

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

## Codes

The values the application's code names for 1 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `ASP_STATUS` | `H` | Hide |
| `ASP_STATUS` | `S` | Show |
| `ASP_STATUS` | `U` | Undefined |

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared |
|---|---|---|
| component | `org.adempiere.base` | read |
| component | `org.adempiere.ui` | read |
| component | `org.adempiere.ui.zk` | read |

## Schema history

34 change(s); the latest:

| applied | release | operation | tickets |
|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.asp_clientexception.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
