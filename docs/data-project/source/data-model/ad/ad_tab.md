---
title: "AD_TAB"
order: 177
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.d37a15
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# AD_TAB

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_Tab`, access level 4 - System.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `ad_tab_id` | numeric(10,0) | PK | yes | Tab |  |  |  |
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
| `ad_window_id` | numeric(10,0) |  | yes | Window | [AD_WINDOW](../../../source/data-model/ad/ad_window.md) |  |  |
| `seqno` | numeric(10,0) |  | yes | Sequence |  |  |  |
| `tablevel` | numeric(10,0) |  | yes | Tab Level |  |  |  |
| `issinglerow` | character(1) |  | yes | Single Row Layout |  |  |  |
| `isinfotab` | character(1) |  |  | Accounting Tab |  |  |  |
| `istranslationtab` | character(1) |  | yes | Translation Tab |  |  |  |
| `isreadonly` | character(1) |  | yes | Read Only |  |  |  |
| `ad_column_id` | numeric(10,0) |  |  | Column | [AD_COLUMN](../../../source/data-model/ad/ad_column.md) |  |  |
| `hastree` | character(1) |  | yes | Has Tree |  |  |  |
| `whereclause` | character varying(2000) |  |  | Sql WHERE |  |  |  |
| `orderbyclause` | character varying(2000) |  |  | Sql ORDER BY |  |  |  |
| `commitwarning` | character varying(2000) |  |  | Commit Warning |  |  |  |
| `ad_process_id` | numeric(10,0) |  |  | Process | [AD_PROCESS](../../../source/data-model/ad/ad_process.md) |  |  |
| `processing` | character(1) |  |  | Process Now |  |  |  |
| `ad_image_id` | numeric(10,0) |  |  | Image | [AD_IMAGE](../../../source/data-model/ad/ad_image.md) |  |  |
| `importfields` | character(1) |  |  | Import Fields |  |  |  |
| `ad_columnsortorder_id` | numeric(10,0) |  |  | Order Column | [AD_COLUMN](../../../source/data-model/ad/ad_column.md) |  |  |
| `ad_columnsortyesno_id` | numeric(10,0) |  |  | Included Column | [AD_COLUMN](../../../source/data-model/ad/ad_column.md) |  |  |
| `issorttab` | character(1) |  | yes | Order Tab |  |  |  |
| `entitytype` | character varying(40) |  | yes | Entity Type |  |  |  |
| `included_tab_id` | numeric(10,0) |  |  | Included Tab | [AD_TAB](../../../source/data-model/ad/ad_tab.md) |  |  |
| `readonlylogic` | character varying(2000) |  |  | Read Only Logic |  |  |  |
| `displaylogic` | character varying(2000) |  |  | Display Logic |  |  |  |
| `isinsertrecord` | character(1) |  | yes | Insert Record |  |  |  |
| `isadvancedtab` | character(1) |  | yes | Advanced Tab |  |  |  |
| `parent_column_id` | numeric(10,0) |  |  | Parent Column | [AD_COLUMN](../../../source/data-model/ad/ad_column.md) |  |  |
| `ad_tab_uu` | character varying(36) |  |  | AD_Tab_UU |  |  |  |
| `ad_ctxhelp_id` | numeric(10,0) |  |  | Context Help | [AD_CTXHELP](../../../source/data-model/ad/ad_ctxhelp.md) |  |  |
| `treedisplayedon` | character(1) |  | yes | Tree displayed |  |  |  |
| `maxqueryrecords` | numeric(10,0) |  |  | Max Query Records |  |  |  |
| `islookuponlyselection` | character(1) |  |  | Lookup Only Selection Columns |  |  |  |
| `isallowadvancedlookup` | character(1) |  |  | Allow Advanced Lookup |  |  |  |
| `ad_tabtype` | character varying(40) |  |  | Tab Type |  |  |  |
| `ishighvolume` | character(1) |  |  | High Volume |  |  |  |
| `deleteconfirmationlogic` | character varying(255) |  |  | Delete Confirmation Logic |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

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

## How it changes

- updates: **po_only**
- deletes: **deleted_by_cascade**
- change log: **unknown**
- evidence: 1 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base` | read |  |  |
| component | `org.adempiere.base.process` | read |  |  |
| component | `org.adempiere.pipo.handlers` | read |  |  |
| component | `org.adempiere.ui` | read |  |  |
| component | `org.adempiere.ui.zk` | read |  |  |
| routine | [AD_Synchronize](../../../source/logic/ad_synchronize.md) | read |  |  |
| routine | `ad_field_v` | read |  |  |
| routine | `ad_field_vt` | read |  |  |
| routine | `ad_tab_v` | read |  |  |
| routine | `ad_tab_vt` | read |  |  |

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

## Notes

<!-- ekos:manual id="table.ad_tab.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
