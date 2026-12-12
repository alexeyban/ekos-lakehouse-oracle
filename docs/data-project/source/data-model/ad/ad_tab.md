---
title: "AD_TAB"
order: 177
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.19424d
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# AD_TAB

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_Tab`, access level 4 - System.

## Columns

47 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `ad_tab_id` | Tab | numeric(10,0) | PK | yes |  | Tab within a Window |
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
| `ad_table_id` | Table | numeric(10,0) | → [AD_TABLE](../../../source/data-model/ad/ad_table.md) | yes |  | Database Table information |
| `ad_window_id` | Window | numeric(10,0) | → [AD_WINDOW](../../../source/data-model/ad/ad_window.md) | yes |  | Data entry or display window |
| `seqno` | Sequence | numeric(10,0) |  | yes |  | Method of ordering records; lowest number comes first |
| `tablevel` | Tab Level | numeric(10,0) |  | yes |  | Hierarchical Tab Level (0 = top) |
| `issinglerow` | Single Row Layout | character(1) |  | yes | `Y` yes, `N` no | Default for toggle between Single- and Multi-Row (Grid) Layout; default `'Y'::bpchar` |
| `isinfotab` | Accounting Tab | character(1) |  |  | `Y` yes, `N` no | This Tab contains accounting information; default `'N'::bpchar` |
| `istranslationtab` | Translation Tab | character(1) |  | yes | `Y` yes, `N` no | This Tab contains translation information; default `'N'::bpchar` |
| `isreadonly` | Read Only | character(1) |  | yes | `Y` yes, `N` no | Field is read only; default `'N'::bpchar` |
| `ad_column_id` | Column | numeric(10,0) | → [AD_COLUMN](../../../source/data-model/ad/ad_column.md) |  |  | Column in the table |
| `hastree` | Has Tree | character(1) |  | yes | `Y` yes, `N` no | Window has Tree Graph; default `'N'::bpchar` |
| `whereclause` | Sql WHERE | character varying(2000) |  |  |  | Fully qualified SQL WHERE clause |
| `orderbyclause` | Sql ORDER BY | character varying(2000) |  |  |  | Fully qualified ORDER BY clause |
| `commitwarning` | Commit Warning | character varying(2000) |  |  |  | Warning displayed when saving |
| `ad_process_id` | Process | numeric(10,0) | → [AD_PROCESS](../../../source/data-model/ad/ad_process.md) |  |  | Process or Report |
| `processing` | Process Now | character(1) |  |  | `Y` yes, `N` no | Process Now |
| `ad_image_id` | Image | numeric(10,0) | → [AD_IMAGE](../../../source/data-model/ad/ad_image.md) |  |  | Image or Icon |
| `importfields` | Import Fields | character(1) |  |  |  | Create Fields from Table Columns |
| `ad_columnsortorder_id` | Order Column | numeric(10,0) | → [AD_COLUMN](../../../source/data-model/ad/ad_column.md) (code) |  |  | Column determining the order |
| `ad_columnsortyesno_id` | Included Column | numeric(10,0) | → [AD_COLUMN](../../../source/data-model/ad/ad_column.md) (code) |  |  | Column determining if a Table Column is included in Ordering |
| `issorttab` | Order Tab | character(1) |  | yes | `Y` yes, `N` no | The Tab determines the Order; default `'N'::bpchar` |
| `entitytype` | Entity Type | character varying(40) | → [AD_ENTITYTYPE](../../../source/data-model/ad/ad_entitytype.md) | yes |  | Dictionary Entity Type; Determines ownership and synchronization; default `'D'::character varying` |
| `included_tab_id` | Included Tab | numeric(10,0) | → [AD_TAB](../../../source/data-model/ad/ad_tab.md) |  |  | Included Tab in this Tab (Master Detail) |
| `readonlylogic` | Read Only Logic | character varying(2000) |  |  |  | Logic to determine if field is read only (applies only when field is read-write) |
| `displaylogic` | Display Logic | character varying(2000) |  |  |  | If the Field is displayed, the result determines if the field is actually displayed |
| `isinsertrecord` | Insert Record | character(1) |  | yes | `Y` yes, `N` no | The user can insert a new Record; default `'Y'::bpchar` |
| `isadvancedtab` | Advanced Tab | character(1) |  | yes | `Y` yes, `N` no | This Tab contains advanced Functionality; default `'N'::bpchar` |
| `parent_column_id` | Parent Column | numeric(10,0) | → [AD_COLUMN](../../../source/data-model/ad/ad_column.md) (code) |  |  | The link column on the parent tab.; default `NULL::numeric` |
| `ad_tab_uu` | AD_Tab_UU | character varying(36) |  |  |  | AD_Tab_UU; default `NULL::character varying` |
| `ad_ctxhelp_id` | Context Help | numeric(10,0) | → [AD_CTXHELP](../../../source/data-model/ad/ad_ctxhelp.md) |  |  | Context Help; default `NULL::numeric` |
| `treedisplayedon` | Tree displayed | character(1) |  | yes | `B` Both, `D` Detail Tab, `M` Master Tab | The tree can be displayed on master tab, detail tab or both; default `'B'::bpchar` |
| `maxqueryrecords` | Max Query Records | numeric(10,0) |  |  |  | If defined, you cannot query more records as defined - the query criteria needs to be changed to query less records; default `'0'::numeric` |
| `islookuponlyselection` | Lookup Only Selection Columns | character(1) |  |  | `Y` yes, `N` no | When defined to true Lookup panel will display only selection columns. Default to false.; default `'N'::bpchar` |
| `isallowadvancedlookup` | Allow Advanced Lookup | character(1) |  |  | `Y` yes, `N` no | Allow Advanced Lookup; default `'Y'::bpchar` |
| `ad_tabtype` | Tab Type | character varying(40) |  |  | `FORM` Form, `SORT` Sort | Defines Tab Type; default `NULL::character varying` |
| `ishighvolume` | High Volume | character(1) |  |  | `N` No, `Y` Yes | Use Search instead of Pick list; default `NULL::bpchar` |
| `deleteconfirmationlogic` | Delete Confirmation Logic | character varying(255) |  |  |  | Delete Confirmation Logic; default `NULL::character varying` |

## Check constraints

| name | expression |
|---|---|
| `ad_tab.ad_tab_hastree_check` | `hastree = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_tab.ad_tab_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_tab.ad_tab_isallowadvancedlookup_check` | `isallowadvancedlookup = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_tab.ad_tab_isinfotab_check` | `isinfotab = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_tab.ad_tab_islookuponlyselection_check` | `islookuponlyselection = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_tab.ad_tab_isreadonly_check` | `isreadonly = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_tab.ad_tab_issinglerow_check` | `issinglerow = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_tab.ad_tab_istranslationtab_check` | `istranslationtab = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | ad_tab.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [AD_COLUMN](../../../source/data-model/ad/ad_column.md) | ad_tab.ad_column_id → ad_column.ad_column_id | NO ACTION |
| [AD_CTXHELP](../../../source/data-model/ad/ad_ctxhelp.md) | ad_tab.ad_ctxhelp_id → ad_ctxhelp.ad_ctxhelp_id | NO ACTION |
| [AD_ENTITYTYPE](../../../source/data-model/ad/ad_entitytype.md) | ad_tab.entitytype → ad_entitytype.entitytype | NO ACTION |
| [AD_IMAGE](../../../source/data-model/ad/ad_image.md) | ad_tab.ad_image_id → ad_image.ad_image_id | NO ACTION |
| [AD_ORG](../../../source/data-model/ad/ad_org.md) | ad_tab.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [AD_PROCESS](../../../source/data-model/ad/ad_process.md) | ad_tab.ad_process_id → ad_process.ad_process_id | NO ACTION |
| [AD_TAB](../../../source/data-model/ad/ad_tab.md) | ad_tab.included_tab_id → ad_tab.ad_tab_id | NO ACTION |
| [AD_TABLE](../../../source/data-model/ad/ad_table.md) | ad_tab.ad_table_id → ad_table.ad_table_id | NO ACTION |
| [AD_WINDOW](../../../source/data-model/ad/ad_window.md) | ad_tab.ad_window_id → ad_window.ad_window_id | CASCADE |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [AD_FIELD](../../../source/data-model/ad/ad_field.md) | ad_field.ad_tab_id → ad_tab.ad_tab_id | CASCADE |
| [AD_IMPORTTEMPLATE](../../../source/data-model/ad/ad_importtemplate.md) | ad_importtemplate.ad_tab_id → ad_tab.ad_tab_id | NO ACTION |
| [AD_RECENTITEM](../../../source/data-model/ad/ad_recentitem.md) | ad_recentitem.ad_tab_id → ad_tab.ad_tab_id | CASCADE |
| [AD_STATUSLINEUSEDIN](../../../source/data-model/ad/ad_statuslineusedin.md) | ad_statuslineusedin.ad_tab_id → ad_tab.ad_tab_id | NO ACTION |
| [AD_TAB](../../../source/data-model/ad/ad_tab.md) | ad_tab.included_tab_id → ad_tab.ad_tab_id | NO ACTION |
| [AD_TAB_CUSTOMIZATION](../../../source/data-model/ad/ad_tab_customization.md) | ad_tab_customization.ad_tab_id → ad_tab.ad_tab_id | NO ACTION |
| [AD_TAB_TRL](../../../source/data-model/ad/ad_tab_trl.md) | ad_tab_trl.ad_tab_id → ad_tab.ad_tab_id | CASCADE |
| [AD_TOOLBARBUTTON](../../../source/data-model/ad/ad_toolbarbutton.md) | ad_toolbarbutton.ad_tab_id → ad_tab.ad_tab_id | NO ACTION |
| [AD_TOOLBARBUTTONRESTRICT](../../../source/data-model/ad/ad_toolbarbuttonrestrict.md) | ad_toolbarbuttonrestrict.ad_tab_id → ad_tab.ad_tab_id | NO ACTION |
| [AD_USERDEF_TAB](../../../source/data-model/ad/ad_userdef_tab.md) | ad_userdef_tab.ad_tab_id → ad_tab.ad_tab_id | NO ACTION |
| [AD_USERQUERY](../../../source/data-model/ad/ad_userquery.md) | ad_userquery.ad_tab_id → ad_tab.ad_tab_id | NO ACTION |
| [ASP_CLIENTEXCEPTION](../../../source/data-model/asp/asp_clientexception.md) | asp_clientexception.ad_tab_id → ad_tab.ad_tab_id | NO ACTION |
| [ASP_TAB](../../../source/data-model/asp/asp_tab.md) | asp_tab.ad_tab_id → ad_tab.ad_tab_id | NO ACTION |

```mermaid
erDiagram
  AD_CLIENT ||--o{ AD_TAB : ""
  AD_COLUMN ||--o{ AD_TAB : ""
  AD_CTXHELP ||--o{ AD_TAB : ""
  AD_ENTITYTYPE ||--o{ AD_TAB : ""
  AD_IMAGE ||--o{ AD_TAB : ""
  AD_ORG ||--o{ AD_TAB : ""
  AD_PROCESS ||--o{ AD_TAB : ""
  AD_TAB ||--o{ AD_FIELD : ""
  AD_TAB ||--o{ AD_IMPORTTEMPLATE : ""
  AD_TAB ||--o{ AD_RECENTITEM : ""
  AD_TAB ||--o{ AD_STATUSLINEUSEDIN : ""
  AD_TAB ||--o{ AD_TAB : ""
  AD_TAB ||--o{ AD_TAB_CUSTOMIZATION : ""
  AD_TAB ||--o{ AD_TAB_TRL : ""
  AD_TAB ||--o{ AD_TOOLBARBUTTON : ""
  AD_TAB ||--o{ AD_TOOLBARBUTTONRESTRICT : ""
  AD_TAB ||--o{ AD_USERDEF_TAB : ""
  AD_TAB ||--o{ AD_USERQUERY : ""
  AD_TAB ||--o{ ASP_CLIENTEXCEPTION : ""
  AD_TAB ||--o{ ASP_TAB : ""
  AD_TABLE ||--o{ AD_TAB : ""
  AD_WINDOW ||--o{ AD_TAB : ""
```

## Codes

The values the application's code names for 3 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `AD_TABTYPE` | `FORM` | Form |
| `AD_TABTYPE` | `SORT` | Sort |
| `ISHIGHVOLUME` | `N` | No |
| `ISHIGHVOLUME` | `Y` | Yes |
| `TREEDISPLAYEDON` | `B` | Both |
| `TREEDISPLAYEDON` | `D` | Detail Tab |
| `TREEDISPLAYEDON` | `M` | Master Tab |

## How it changes

- updates: **po_only**
- deletes: **deleted_by_cascade**
- change log: **unknown**
- evidence: 1 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

declared: read (all 10 rows).

| actor | name |
|---|---|
| component | `org.adempiere.base` |
| component | `org.adempiere.base.process` |
| component | `org.adempiere.pipo.handlers` |
| component | `org.adempiere.ui` |
| component | `org.adempiere.ui.zk` |
| routine | [AD_Synchronize](../../../source/logic/ad_synchronize.md) |
| routine | `ad_field_v` |
| routine | `ad_field_vt` |
| routine | `ad_tab_v` |
| routine | `ad_tab_vt` |

## Schema history

76 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2022-06-17T12:31 | iD10 | `add_column` | DeleteConfirmationLogic | IDEMPIERE-5319 |
| 2022-06-17T12:31 | iD10 | `add_column` | DeleteConfirmationLogic | IDEMPIERE-5319 |
| 2022-01-19T10:00 | i9 | `add_column` | IsHighVolume | IDEMPIERE-3044 |
| 2022-01-19T10:00 | i9 | `add_column` | IsHighVolume | IDEMPIERE-3044 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.ad_tab.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
