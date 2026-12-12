---
title: "AD_INFOWINDOW"
order: 67
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.03866f
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# AD_INFOWINDOW

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_InfoWindow`, access level 4 - System.

## Columns

32 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `ad_infowindow_id` | Info Window | numeric(10,0) | PK | yes |  | Info and search/select Window |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `name` | Name | character varying(60) |  | yes |  | Alphanumeric identifier of the entity |
| `description` | Description | character varying(255) |  |  |  | Optional short description of the record |
| `help` | Comment/Help | character varying(2000) |  |  |  | Comment or Hint |
| `ad_table_id` | Table | numeric(10,0) | → [AD_TABLE](../../../source/data-model/ad/ad_table.md) | yes |  | Database Table information |
| `entitytype` | Entity Type | character varying(40) | → [AD_ENTITYTYPE](../../../source/data-model/ad/ad_entitytype.md) | yes |  | Dictionary Entity Type; Determines ownership and synchronization; default `'D'::character varying` |
| `fromclause` | Sql FROM | character varying(2000) |  | yes |  | SQL FROM clause |
| `otherclause` | Other SQL Clause | character varying(2000) |  |  |  | Other SQL Clause |
| `processing` | Process Now | character(1) |  |  | `Y` yes, `N` no | Process Now |
| `ad_infowindow_uu` | AD_InfoWindow_UU | character varying(36) |  |  |  | AD_InfoWindow_UU; default `NULL::character varying` |
| `whereclause` | Sql WHERE | character varying(2000) |  |  |  | Fully qualified SQL WHERE clause; default `NULL::character varying` |
| `isdefault` | Default | character(1) |  | yes | `Y` yes, `N` no | Default value; default `'N'::bpchar` |
| `isdistinct` | Distinct | character(1) |  | yes | `Y` yes, `N` no | Select Distinct; default `'N'::bpchar` |
| `orderbyclause` | Sql ORDER BY | character varying(2000) |  |  |  | Fully qualified ORDER BY clause; default `NULL::character varying` |
| `isvalid` | Valid | character(1) |  | yes | `Y` yes, `N` no | Element is valid; default `'N'::bpchar` |
| `ad_ctxhelp_id` | Context Help | numeric(10,0) | → [AD_CTXHELP](../../../source/data-model/ad/ad_ctxhelp.md) |  |  | Context Help; default `NULL::numeric` |
| `imageurl` | Image URL | character varying(120) |  |  |  | URL of  image; default `NULL::character varying` |
| `seqno` | Sequence | numeric(10,0) |  |  |  | Method of ordering records; lowest number comes first; default `NULL::numeric` |
| `isshowindashboard` | Show in Dashboard | character(1) |  | yes | `Y` yes, `N` no | Show the dashlet in the dashboard; default `'Y'::bpchar` |
| `ad_process_id` |  | numeric(10,0) | → [AD_PROCESS](../../../source/data-model/ad/ad_process.md) |  |  | default `NULL::numeric` |
| `maxqueryrecords` | Max Query Records | numeric(10,0) |  | yes |  | If defined, you cannot query more records as defined - the query criteria needs to be changed to query less records; default `(0)::numeric` |
| `isloadpagenum` | Load Page Num | character(1) |  |  | `Y` yes, `N` no | When load data for info window, also load number of paging; default `'Y'::bpchar` |
| `pagingsize` | Paging Size | numeric(10,0) |  | yes |  | Paging Size; default `'0'::numeric` |
| `ad_window_id` | Window | numeric(10,0) | → [AD_WINDOW](../../../source/data-model/ad/ad_window.md) |  |  | Data entry or display window; default `NULL::numeric` |
| `po_window_id` | PO Window | numeric(10,0) | → [AD_WINDOW](../../../source/data-model/ad/ad_window.md) (code) |  |  | Purchase Order Window; default `NULL::numeric` |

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

| actor | name | declared |
|---|---|---|
| component | `org.adempiere.base` | read |
| component | `org.adempiere.base.process` | read |
| component | `org.adempiere.ui.zk` | read |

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

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.ad_infowindow.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
