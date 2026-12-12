---
title: "AD_CTXHELP"
order: 34
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.deae0d
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# AD_CTXHELP

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_CtxHelp`, access level 7 - System - Client - Org.

## Columns

19 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | required | values | notes |
|---|---|---|---|---|---|
| `ad_client_id` | Tenant | numeric(10,0) | yes |  | Tenant for this installation. |
| `ad_ctxhelp_id` | Context Help | numeric(10,0) | yes |  | Context Help |
| `ad_ctxhelp_uu` | AD_CtxHelp_UU | character varying(36) |  |  | AD_CtxHelp_UU; default `NULL::character varying` |
| `ad_form_id` |  | numeric(10,0) |  |  | default `NULL::numeric` |
| `ad_org_id` | Organization | numeric(10,0) | yes |  | Organizational entity within tenant |
| `ad_process_id` |  | numeric(10,0) |  |  | default `NULL::numeric` |
| `ad_tab_id` |  | numeric(10,0) |  |  | default `NULL::numeric` |
| `created` | Created | timestamp without time zone | yes |  | Date this record was created; default `statement_timestamp()` |
| `createdby` | Created By | numeric(10,0) | yes |  | User who created this records |
| `ctxtype` | Context Type | character(1) |  | `A` All, `F` Form, `H` Home, [6 more](#codes) | Type of Context Help |
| `description` | Description | character varying(255) |  |  | Optional short description of the record; default `NULL::character varying` |
| `isactive` | Active | character(1) | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `name` | Name | character varying(120) | yes |  | Alphanumeric identifier of the entity |
| `updated` | Updated | timestamp without time zone | yes |  | Date this record was updated; default `statement_timestamp()` |
| `updatedby` | Updated By | numeric(10,0) | yes |  | User who updated this records |
| `ad_infowindow_id` |  | numeric(10,0) |  |  |  |
| `ad_workflow_id` |  | numeric(10,0) |  |  | default `NULL::numeric` |
| `ad_task_id` |  | numeric(10,0) |  |  | default `NULL::numeric` |
| `ad_table_id` |  | numeric(10,0) |  |  | default `NULL::numeric` |

key is given for 1 of 19 rows only: `ad_ctxhelp_id` (PK).

## Check constraints

| name | expression |
|---|---|
| `ad_ctxhelp.ad_ctxhelp_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

_None._

**Declared — referenced by**

on delete: NO ACTION (all 9 rows).

| table | columns |
|---|---|
| [AD_CTXHELPMSG](../../../source/data-model/ad/ad_ctxhelpmsg.md) | ad_ctxhelpmsg.ad_ctxhelp_id → ad_ctxhelp.ad_ctxhelp_id |
| [AD_CTXHELPSUGGESTION](../../../source/data-model/ad/ad_ctxhelpsuggestion.md) | ad_ctxhelpsuggestion.ad_ctxhelp_id → ad_ctxhelp.ad_ctxhelp_id |
| [AD_FORM](../../../source/data-model/ad/ad_form.md) | ad_form.ad_ctxhelp_id → ad_ctxhelp.ad_ctxhelp_id |
| [AD_INFOWINDOW](../../../source/data-model/ad/ad_infowindow.md) | ad_infowindow.ad_ctxhelp_id → ad_ctxhelp.ad_ctxhelp_id |
| [AD_PROCESS](../../../source/data-model/ad/ad_process.md) | ad_process.ad_ctxhelp_id → ad_ctxhelp.ad_ctxhelp_id |
| [AD_TAB](../../../source/data-model/ad/ad_tab.md) | ad_tab.ad_ctxhelp_id → ad_ctxhelp.ad_ctxhelp_id |
| [AD_TASK](../../../source/data-model/ad/ad_task.md) | ad_task.ad_ctxhelp_id → ad_ctxhelp.ad_ctxhelp_id |
| [AD_WF_NODE](../../../source/data-model/ad/ad_wf_node.md) | ad_wf_node.ad_ctxhelp_id → ad_ctxhelp.ad_ctxhelp_id |
| [AD_WORKFLOW](../../../source/data-model/ad/ad_workflow.md) | ad_workflow.ad_ctxhelp_id → ad_ctxhelp.ad_ctxhelp_id |

```mermaid
erDiagram
  AD_CTXHELP ||--o{ AD_CTXHELPMSG : ""
  AD_CTXHELP ||--o{ AD_CTXHELPSUGGESTION : ""
  AD_CTXHELP ||--o{ AD_FORM : ""
  AD_CTXHELP ||--o{ AD_INFOWINDOW : ""
  AD_CTXHELP ||--o{ AD_PROCESS : ""
  AD_CTXHELP ||--o{ AD_TAB : ""
  AD_CTXHELP ||--o{ AD_TASK : ""
  AD_CTXHELP ||--o{ AD_WF_NODE : ""
  AD_CTXHELP ||--o{ AD_WORKFLOW : ""
```

## Codes

The values the application's code names for 1 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `CTXTYPE` | `A` | All |
| `CTXTYPE` | `F` | Form |
| `CTXTYPE` | `H` | Home |
| `CTXTYPE` | `I` | Info |
| `CTXTYPE` | `K` | Task |
| `CTXTYPE` | `N` | Node |
| `CTXTYPE` | `P` | Process |
| `CTXTYPE` | `T` | Tab |
| `CTXTYPE` | `W` | Workflow |

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Schema history

39 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | AD_CTXHELP_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | DESCRIPTION | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2014-05-02T10:09 | i2.0 | `modify_column` | updated | IDEMPIERE-709 |
| 2014-05-02T10:09 | i2.0 | `modify_column` | created | IDEMPIERE-709 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.ad_ctxhelp.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
