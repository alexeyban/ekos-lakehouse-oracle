---
title: "AD_INFOWINDOW"
order: 67
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.9f499d
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# AD_INFOWINDOW

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_InfoWindow`, access level 4 - System.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `ad_infowindow_id` | numeric(10,0) | PK | yes | Info Window |  |  |  |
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
| `ad_table_id` | numeric(10,0) |  | yes | Table | [AD_TABLE](../../../source/data-model/ad/ad_table.md) |  |  |
| `entitytype` | character varying(40) |  | yes | Entity Type |  |  |  |
| `fromclause` | character varying(2000) |  | yes | Sql FROM |  |  |  |
| `otherclause` | character varying(2000) |  |  | Other SQL Clause |  |  |  |
| `processing` | character(1) |  |  | Process Now |  |  |  |
| `ad_infowindow_uu` | character varying(36) |  |  | AD_InfoWindow_UU |  |  |  |
| `whereclause` | character varying(2000) |  |  | Sql WHERE |  |  |  |
| `isdefault` | character(1) |  | yes | Default |  |  |  |
| `isdistinct` | character(1) |  | yes | Distinct |  |  |  |
| `orderbyclause` | character varying(2000) |  |  | Sql ORDER BY |  |  |  |
| `isvalid` | character(1) |  | yes | Valid |  |  |  |
| `ad_ctxhelp_id` | numeric(10,0) |  |  | Context Help | [AD_CTXHELP](../../../source/data-model/ad/ad_ctxhelp.md) |  |  |
| `imageurl` | character varying(120) |  |  | Image URL |  |  |  |
| `seqno` | numeric(10,0) |  |  | Sequence |  |  |  |
| `isshowindashboard` | character(1) |  | yes | Show in Dashboard |  |  |  |
| `ad_process_id` | numeric(10,0) |  |  |  |  |  |  |
| `maxqueryrecords` | numeric(10,0) |  | yes | Max Query Records |  |  |  |
| `isloadpagenum` | character(1) |  |  | Load Page Num |  |  |  |
| `pagingsize` | numeric(10,0) |  | yes | Paging Size |  |  |  |
| `ad_window_id` | numeric(10,0) |  |  | Window | [AD_WINDOW](../../../source/data-model/ad/ad_window.md) |  |  |
| `po_window_id` | numeric(10,0) |  |  | PO Window | [AD_WINDOW](../../../source/data-model/ad/ad_window.md) |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `ad_infowindow.ad_infowindow_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_infowindow.ad_infowindow_isdefault_check` | `isdefault = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_infowindow.ad_infowindow_isdistinct_check` | `isdistinct = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_infowindow.ad_infowindow_isloadpagenum_check` | `isloadpagenum = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_infowindow.ad_infowindow_isshowindashboard_check` | `isshowindashboard = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_infowindow.ad_infowindow_isvalid_check` | `isvalid = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_CTXHELP](../../../source/data-model/ad/ad_ctxhelp.md) | ad_infowindow.ad_ctxhelp_id → ad_ctxhelp.ad_ctxhelp_id | NO ACTION |
| [AD_ENTITYTYPE](../../../source/data-model/ad/ad_entitytype.md) | ad_infowindow.entitytype → ad_entitytype.entitytype | NO ACTION |
| [AD_PROCESS](../../../source/data-model/ad/ad_process.md) | ad_infowindow.ad_process_id → ad_process.ad_process_id | NO ACTION |
| [AD_TABLE](../../../source/data-model/ad/ad_table.md) | ad_infowindow.ad_table_id → ad_table.ad_table_id | NO ACTION |
| [AD_WINDOW](../../../source/data-model/ad/ad_window.md) | ad_infowindow.ad_window_id → ad_window.ad_window_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [AD_COLUMN](../../../source/data-model/ad/ad_column.md) | ad_column.ad_infowindow_id → ad_infowindow.ad_infowindow_id | SET NULL |
| [AD_INFOCOLUMN](../../../source/data-model/ad/ad_infocolumn.md) | ad_infocolumn.ad_infowindow_id → ad_infowindow.ad_infowindow_id | CASCADE |
| [AD_INFOPROCESS](../../../source/data-model/ad/ad_infoprocess.md) | ad_infoprocess.ad_infowindow_id → ad_infowindow.ad_infowindow_id | CASCADE |
| [AD_INFORELATED](../../../source/data-model/ad/ad_inforelated.md) | ad_inforelated.ad_infowindow_id → ad_infowindow.ad_infowindow_id | NO ACTION |
| [AD_INFOWINDOW_ACCESS](../../../source/data-model/ad/ad_infowindow_access.md) | ad_infowindow_access.ad_infowindow_id → ad_infowindow.ad_infowindow_id | CASCADE |
| [AD_INFOWINDOW_TRL](../../../source/data-model/ad/ad_infowindow_trl.md) | ad_infowindow_trl.ad_infowindow_id → ad_infowindow.ad_infowindow_id | CASCADE |
| [AD_MENU](../../../source/data-model/ad/ad_menu.md) | ad_menu.ad_infowindow_id → ad_infowindow.ad_infowindow_id | NO ACTION |
| [AD_PACKAGE_EXP_DETAIL](../../../source/data-model/ad/ad_package_exp_detail.md) | ad_package_exp_detail.ad_infowindow_id → ad_infowindow.ad_infowindow_id | NO ACTION |
| [AD_PREFERENCE](../../../source/data-model/ad/ad_preference.md) | ad_preference.ad_infowindow_id → ad_infowindow.ad_infowindow_id | NO ACTION |
| [AD_REF_TABLE](../../../source/data-model/ad/ad_ref_table.md) | ad_ref_table.ad_infowindow_id → ad_infowindow.ad_infowindow_id | NO ACTION |
| [AD_STATUSLINEUSEDIN](../../../source/data-model/ad/ad_statuslineusedin.md) | ad_statuslineusedin.ad_infowindow_id → ad_infowindow.ad_infowindow_id | CASCADE |
| [AD_USERDEF_INFO](../../../source/data-model/ad/ad_userdef_info.md) | ad_userdef_info.ad_infowindow_id → ad_infowindow.ad_infowindow_id | CASCADE |
| [AD_WF_NODE](../../../source/data-model/ad/ad_wf_node.md) | ad_wf_node.ad_infowindow_id → ad_infowindow.ad_infowindow_id | NO ACTION |

```mermaid
erDiagram
  AD_CTXHELP ||--o{ AD_INFOWINDOW : ""
  AD_ENTITYTYPE ||--o{ AD_INFOWINDOW : ""
  AD_INFOWINDOW ||--o{ AD_COLUMN : ""
  AD_INFOWINDOW ||--o{ AD_INFOCOLUMN : ""
  AD_INFOWINDOW ||--o{ AD_INFOPROCESS : ""
  AD_INFOWINDOW ||--o{ AD_INFORELATED : ""
  AD_INFOWINDOW ||--o{ AD_INFOWINDOW_ACCESS : ""
  AD_INFOWINDOW ||--o{ AD_INFOWINDOW_TRL : ""
  AD_INFOWINDOW ||--o{ AD_MENU : ""
  AD_INFOWINDOW ||--o{ AD_PACKAGE_EXP_DETAIL : ""
  AD_INFOWINDOW ||--o{ AD_PREFERENCE : ""
  AD_INFOWINDOW ||--o{ AD_REF_TABLE : ""
  AD_INFOWINDOW ||--o{ AD_STATUSLINEUSEDIN : ""
  AD_INFOWINDOW ||--o{ AD_USERDEF_INFO : ""
  AD_INFOWINDOW ||--o{ AD_WF_NODE : ""
  AD_PROCESS ||--o{ AD_INFOWINDOW : ""
  AD_TABLE ||--o{ AD_INFOWINDOW : ""
  AD_WINDOW ||--o{ AD_INFOWINDOW : ""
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
| component | `org.adempiere.base.process` | read |  |  |
| component | `org.adempiere.ui.zk` | read |  |  |

## Schema history

79 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2022-01-03T11:30 | i9 | `add_constraint` |  | IDEMPIERE-3561 |
| 2022-01-03T11:30 | i9 | `add_column` | AD_Window_ID | IDEMPIERE-3561 |
| 2022-01-03T11:30 | i9 | `add_column` | AD_Window_ID | IDEMPIERE-3561 |
| 2022-01-03T11:30 | i9 | `add_constraint` |  | IDEMPIERE-3561 |
| 2022-01-03T11:30 | i9 | `add_constraint` |  | IDEMPIERE-3561 |
| 2022-01-03T11:30 | i9 | `add_constraint` |  | IDEMPIERE-3561 |
| 2022-01-03T11:30 | i9 | `add_column` | PO_Window_ID | IDEMPIERE-3561 |
| 2022-01-03T11:30 | i9 | `add_column` | PO_Window_ID | IDEMPIERE-3561 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | FROMCLAUSE | IDEMPIERE-3862 |

## Notes

<!-- ekos:manual id="table.ad_infowindow.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
