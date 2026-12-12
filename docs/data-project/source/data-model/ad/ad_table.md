---
title: "AD_TABLE"
order: 178
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.d7c3d3
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# AD_TABLE

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_Table`, access level 4 - System.

## Columns

35 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `ad_table_id` | Table | numeric(10,0) | PK | yes |  | Database Table information |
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
| `tablename` | DB Table Name | character varying(60) |  | yes |  | Name of the table in the database |
| `isview` | View | character(1) |  | yes | `Y` yes, `N` no | This is a view; default `'N'::bpchar` |
| `accesslevel` | Data Access Level | character(1) |  | yes | `1` Organization, `2` Client only, `3` Client+Organization, [3 more](#codes) | Access Level required |
| `entitytype` | Entity Type | character varying(40) | → [AD_ENTITYTYPE](../../../source/data-model/ad/ad_entitytype.md) | yes |  | Dictionary Entity Type; Determines ownership and synchronization; default `'D'::character varying` |
| `ad_window_id` | Window | numeric(10,0) | → [AD_WINDOW](../../../source/data-model/ad/ad_window.md) |  |  | Data entry or display window |
| `ad_val_rule_id` | Dynamic Validation | numeric(10,0) | → [AD_VAL_RULE](../../../source/data-model/ad/ad_val_rule.md) |  |  | Dynamic Validation Rule |
| `loadseq` | Sequence | numeric(10,0) |  |  |  | Sequence |
| `issecurityenabled` | Security enabled | character(1) |  | yes | `Y` yes, `N` no | If security is enabled, user access to data can be restricted via Roles; default `'N'::bpchar` |
| `isdeleteable` | Records deletable | character(1) |  | yes | `Y` yes, `N` no | Indicates if records can be deleted from the database; default `'Y'::bpchar` |
| `ishighvolume` | High Volume | character(1) |  | yes | `Y` yes, `N` no | Use Search instead of Pick list; default `'N'::bpchar` |
| `importtable` | Import Table | character(1) |  |  |  | Import Table Columns from Database |
| `ischangelog` | Maintain Change Log | character(1) |  | yes | `Y` yes, `N` no | Maintain a log of changes; default `'N'::bpchar` |
| `replicationtype` | Replication Type | character(1) |  | yes | `B` Broadcast, `L` Local, `M` Merge, [1 more](#codes) | Type of Data Replication; default `'L'::bpchar` |
| `po_window_id` | PO Window | numeric(10,0) | → [AD_WINDOW](../../../source/data-model/ad/ad_window.md) (code) |  |  | Purchase Order Window |
| `copycolumnsfromtable` | Copy Columns From Table | character varying(1) |  |  |  | Copy Columns From Table |
| `iscentrallymaintained` | Centrally maintained | character(1) |  |  | `Y` yes, `N` no | Information maintained in System Element table; default `'Y'::bpchar` |
| `ad_table_uu` | AD_Table_UU | character varying(36) |  |  |  | AD_Table_UU; default `NULL::character varying` |
| `processing` | Process Now | character(1) |  |  | `Y` yes, `N` no | Process Now; default `NULL::bpchar` |
| `databaseviewdrop` | Drop view | character(1) |  |  |  | Drop view; default `NULL::bpchar` |
| `copycomponentsfromview` | Copy Components From View | character(1) |  |  |  | Copy Components From View; default `NULL::bpchar` |
| `createwindowfromtable` | Create Window From Table | character(1) |  |  |  | Create Window From Table; default `NULL::bpchar` |
| `isshowindrilloptions` | Show In Drill Options | character(1) |  |  | `Y` yes, `N` no | This parameter enables the table to be displayed in Drill Assistant - Table tab; default `'Y'::bpchar` |
| `ispartition` | Partition | character(1) |  | yes | `Y` yes, `N` no | This is a partitioned table; default `'N'::bpchar` |
| `createpartition` | Create/update partition | character(1) |  |  |  | Process which create or update table partitions based on the table and column records; default `NULL::bpchar` |

## Check constraints

| name | expression |
|---|---|
| `ad_table.ad_table_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_table.ad_table_iscentrallymaintained_check` | `iscentrallymaintained = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_table.ad_table_isdeleteable_check` | `isdeleteable = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_table.ad_table_ishighvolume_check` | `ishighvolume = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_table.ad_table_ispartition_check` | `ispartition = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_table.ad_table_issecurityenabled_check` | `issecurityenabled = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_table.ad_table_isshowindrilloptions_check` | `isshowindrilloptions = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_table.ad_table_isview_check` | `isview = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | ad_table.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [AD_ENTITYTYPE](../../../source/data-model/ad/ad_entitytype.md) | ad_table.entitytype → ad_entitytype.entitytype | NO ACTION |
| [AD_ORG](../../../source/data-model/ad/ad_org.md) | ad_table.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [AD_VAL_RULE](../../../source/data-model/ad/ad_val_rule.md) | ad_table.ad_val_rule_id → ad_val_rule.ad_val_rule_id | NO ACTION |
| [AD_WINDOW](../../../source/data-model/ad/ad_window.md) | ad_table.ad_window_id → ad_window.ad_window_id | SET NULL |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| `AD_ACCESSLOG` | ad_accesslog.ad_table_id → ad_table.ad_table_id | NO ACTION |
| [AD_ALERTRULE](../../../source/data-model/ad/ad_alertrule.md) | ad_alertrule.ad_table_id → ad_table.ad_table_id | NO ACTION |
| [AD_ARCHIVE](../../../source/data-model/ad/ad_archive.md) | ad_archive.ad_table_id → ad_table.ad_table_id | NO ACTION |
| [AD_ATTACHMENT](../../../source/data-model/ad/ad_attachment.md) | ad_attachment.ad_table_id → ad_table.ad_table_id | NO ACTION |
| [AD_ATTRIBUTE](../../../source/data-model/ad/ad_attribute.md) | ad_attribute.ad_table_id → ad_table.ad_table_id | CASCADE |
| `AD_CHANGELOG` | ad_changelog.ad_table_id → ad_table.ad_table_id | CASCADE |
| [AD_CHARTDATASOURCE](../../../source/data-model/ad/ad_chartdatasource.md) | ad_chartdatasource.ad_table_id → ad_table.ad_table_id | NO ACTION |
| [AD_CLIENTSHARE](../../../source/data-model/ad/ad_clientshare.md) | ad_clientshare.ad_table_id → ad_table.ad_table_id | NO ACTION |
| [AD_COLUMN](../../../source/data-model/ad/ad_column.md) | ad_column.ad_table_id → ad_table.ad_table_id | CASCADE |
| [AD_COLUMN_ACCESS](../../../source/data-model/ad/ad_column_access.md) | ad_column_access.ad_table_id → ad_table.ad_table_id | NO ACTION |
| [AD_HOUSEKEEPING](../../../source/data-model/ad/ad_housekeeping.md) | ad_housekeeping.ad_table_id → ad_table.ad_table_id | NO ACTION |
| [AD_IMPFORMAT](../../../source/data-model/ad/ad_impformat.md) | ad_impformat.ad_table_id → ad_table.ad_table_id | NO ACTION |
| [AD_INFOWINDOW](../../../source/data-model/ad/ad_infowindow.md) | ad_infowindow.ad_table_id → ad_table.ad_table_id | NO ACTION |
| [AD_LABELASSIGNMENT](../../../source/data-model/ad/ad_labelassignment.md) | ad_labelassignment.ad_table_id → ad_table.ad_table_id | NO ACTION |
| [AD_LABELCATEGORYTABLE](../../../source/data-model/ad/ad_labelcategorytable.md) | ad_labelcategorytable.ad_table_id → ad_table.ad_table_id | NO ACTION |
| [AD_NOTE](../../../source/data-model/ad/ad_note.md) | ad_note.ad_table_id → ad_table.ad_table_id | NO ACTION |
| [AD_PACKAGE_EXP_COMMON](../../../source/data-model/ad/ad_package_exp_common.md) | ad_package_exp_common.ad_table_id → ad_table.ad_table_id | NO ACTION |
| [AD_PACKAGE_EXP_DETAIL](../../../source/data-model/ad/ad_package_exp_detail.md) | ad_package_exp_detail.ad_table_id → ad_table.ad_table_id | NO ACTION |
| [AD_PACKAGE_IMP_DETAIL](../../../source/data-model/ad/ad_package_imp_detail.md) | ad_package_imp_detail.ad_table_id → ad_table.ad_table_id | NO ACTION |
| [AD_PACKAGE_UUID_MAP](../../../source/data-model/ad/ad_package_uuid_map.md) | ad_package_uuid_map.ad_table_id → ad_table.ad_table_id | NO ACTION |
| [AD_PINSTANCE](../../../source/data-model/ad/ad_pinstance.md) | ad_pinstance.ad_table_id → ad_table.ad_table_id | NO ACTION |
| `AD_PINSTANCE_LOG` | ad_pinstance_log.ad_table_id → ad_table.ad_table_id | NO ACTION |
| [AD_POSTIT](../../../source/data-model/ad/ad_postit.md) | ad_postit.ad_table_id → ad_table.ad_table_id | NO ACTION |
| [AD_PRINTFORMAT](../../../source/data-model/ad/ad_printformat.md) | ad_printformat.ad_table_id → ad_table.ad_table_id | NO ACTION |
| [AD_PRINTLABEL](../../../source/data-model/ad/ad_printlabel.md) | ad_printlabel.ad_table_id → ad_table.ad_table_id | NO ACTION |
| [AD_PRIVATE_ACCESS](../../../source/data-model/ad/ad_private_access.md) | ad_private_access.ad_table_id → ad_table.ad_table_id | NO ACTION |
| [AD_PROCESS_DRILLRULE](../../../source/data-model/ad/ad_process_drillrule.md) | ad_process_drillrule.ad_table_id → ad_table.ad_table_id | NO ACTION |
| [AD_RECENTITEM](../../../source/data-model/ad/ad_recentitem.md) | ad_recentitem.ad_table_id → ad_table.ad_table_id | CASCADE |
| [AD_RECORD_ACCESS](../../../source/data-model/ad/ad_record_access.md) | ad_record_access.ad_table_id → ad_table.ad_table_id | NO ACTION |
| [AD_REF_TABLE](../../../source/data-model/ad/ad_ref_table.md) | ad_ref_table.ad_table_id → ad_table.ad_table_id | NO ACTION |
| [AD_REPLICATIONDOCUMENT](../../../source/data-model/ad/ad_replicationdocument.md) | ad_replicationdocument.ad_table_id → ad_table.ad_table_id | NO ACTION |
| [AD_REPLICATIONTABLE](../../../source/data-model/ad/ad_replicationtable.md) | ad_replicationtable.ad_table_id → ad_table.ad_table_id | CASCADE |
| [AD_REPORTVIEW](../../../source/data-model/ad/ad_reportview.md) | ad_reportview.ad_table_id → ad_table.ad_table_id | CASCADE |
| [AD_SCHEDULER](../../../source/data-model/ad/ad_scheduler.md) | ad_scheduler.ad_table_id → ad_table.ad_table_id | NO ACTION |
| [AD_SEARCHDEFINITION](../../../source/data-model/ad/ad_searchdefinition.md) | ad_searchdefinition.ad_table_id → ad_table.ad_table_id | NO ACTION |
| [AD_SEQUENCE_AUDIT](../../../source/data-model/ad/ad_sequence_audit.md) | ad_sequence_audit.ad_table_id → ad_table.ad_table_id | CASCADE |
| [AD_STATUSLINEUSEDIN](../../../source/data-model/ad/ad_statuslineusedin.md) | ad_statuslineusedin.ad_table_id → ad_table.ad_table_id | NO ACTION |
| [AD_TAB](../../../source/data-model/ad/ad_tab.md) | ad_tab.ad_table_id → ad_table.ad_table_id | NO ACTION |
| [AD_TABLEINDEX](../../../source/data-model/ad/ad_tableindex.md) | ad_tableindex.ad_table_id → ad_table.ad_table_id | NO ACTION |
| [AD_TABLEPARTITION](../../../source/data-model/ad/ad_tablepartition.md) | ad_tablepartition.ad_table_id → ad_table.ad_table_id | NO ACTION |
| [AD_TABLEVALRULE](../../../source/data-model/ad/ad_tablevalrule.md) | ad_tablevalrule.ad_table_id → ad_table.ad_table_id | NO ACTION |
| [AD_TABLE_ACCESS](../../../source/data-model/ad/ad_table_access.md) | ad_table_access.ad_table_id → ad_table.ad_table_id | CASCADE |
| [AD_TABLE_SCRIPTVALIDATOR](../../../source/data-model/ad/ad_table_scriptvalidator.md) | ad_table_scriptvalidator.ad_table_id → ad_table.ad_table_id | NO ACTION |
| [AD_TABLE_TRL](../../../source/data-model/ad/ad_table_trl.md) | ad_table_trl.ad_table_id → ad_table.ad_table_id | CASCADE |
| [AD_TREE](../../../source/data-model/ad/ad_tree.md) | ad_tree.ad_table_id → ad_table.ad_table_id | NO ACTION |
| [AD_USERQUERY](../../../source/data-model/ad/ad_userquery.md) | ad_userquery.ad_table_id → ad_table.ad_table_id | CASCADE |
| [AD_VERIFYMIGRATION](../../../source/data-model/ad/ad_verifymigration.md) | ad_verifymigration.ad_table_id → ad_table.ad_table_id | NO ACTION |
| [AD_VIEWCOMPONENT](../../../source/data-model/ad/ad_viewcomponent.md) | ad_viewcomponent.ad_table_id → ad_table.ad_table_id | NO ACTION |
| [AD_WF_ACTIVITY](../../../source/data-model/ad/ad_wf_activity.md) | ad_wf_activity.ad_table_id → ad_table.ad_table_id | NO ACTION |
| [AD_WF_EVENTAUDIT](../../../source/data-model/ad/ad_wf_eventaudit.md) | ad_wf_eventaudit.ad_table_id → ad_table.ad_table_id | NO ACTION |
| [AD_WF_PROCESS](../../../source/data-model/ad/ad_wf_process.md) | ad_wf_process.ad_table_id → ad_table.ad_table_id | NO ACTION |
| [AD_WORKFLOW](../../../source/data-model/ad/ad_workflow.md) | ad_workflow.ad_table_id → ad_table.ad_table_id | NO ACTION |
| [AD_ZOOMCONDITION](../../../source/data-model/ad/ad_zoomcondition.md) | ad_zoomcondition.ad_table_id → ad_table.ad_table_id | NO ACTION |
| [CM_CHAT](../../../source/data-model/cm/cm_chat.md) | cm_chat.ad_table_id → ad_table.ad_table_id | CASCADE |
| [CM_CHATTYPE](../../../source/data-model/cm/cm_chattype.md) | cm_chattype.ad_table_id → ad_table.ad_table_id | CASCADE |
| [CM_TEMPLATETABLE](../../../source/data-model/cm/cm_templatetable.md) | cm_templatetable.ad_table_id → ad_table.ad_table_id | NO ACTION |
| [CM_WIKITOKEN](../../../source/data-model/cm/cm_wikitoken.md) | cm_wikitoken.ad_table_id → ad_table.ad_table_id | NO ACTION |
| [C_ACCTPROCESSOR](../../../source/data-model/c/c_acctprocessor.md) | c_acctprocessor.ad_table_id → ad_table.ad_table_id | NO ACTION |
| [C_ONLINETRXHISTORY](../../../source/data-model/c/c_onlinetrxhistory.md) | c_onlinetrxhistory.ad_table_id → ad_table.ad_table_id | NO ACTION |
| [EXP_FORMAT](../../../source/data-model/exp/exp_format.md) | exp_format.ad_table_id → ad_table.ad_table_id | NO ACTION |
| [FACT_ACCT](../../../source/data-model/fact/fact_acct.md) | fact_acct.ad_table_id → ad_table.ad_table_id | NO ACTION |
| [K_INDEX](../../../source/data-model/k/k_index.md) | k_index.ad_table_id → ad_table.ad_table_id | CASCADE |
| [M_ATTRIBUTESETEXCLUDE](../../../source/data-model/m/m_attributesetexclude.md) | m_attributesetexclude.ad_table_id → ad_table.ad_table_id | NO ACTION |
| [M_LOTCTLEXCLUDE](../../../source/data-model/m/m_lotctlexclude.md) | m_lotctlexclude.ad_table_id → ad_table.ad_table_id | NO ACTION |
| [M_SERNOCTLEXCLUDE](../../../source/data-model/m/m_sernoctlexclude.md) | m_sernoctlexclude.ad_table_id → ad_table.ad_table_id | NO ACTION |
| `M_STORAGERESERVATIONLOG` | m_storagereservationlog.ad_table_id → ad_table.ad_table_id | NO ACTION |
| [PA_DOCUMENTSTATUS](../../../source/data-model/pa/pa_documentstatus.md) | pa_documentstatus.ad_table_id → ad_table.ad_table_id | NO ACTION |
| [PA_MEASURECALC](../../../source/data-model/pa/pa_measurecalc.md) | pa_measurecalc.ad_table_id → ad_table.ad_table_id | NO ACTION |
| [PA_SLA_MEASURE](../../../source/data-model/pa/pa_sla_measure.md) | pa_sla_measure.ad_table_id → ad_table.ad_table_id | NO ACTION |
| [PP_ORDER_WORKFLOW](../../../source/data-model/pp/pp_order_workflow.md) | pp_order_workflow.ad_table_id → ad_table.ad_table_id | NO ACTION |
| [R_REQUEST](../../../source/data-model/r/r_request.md) | r_request.ad_table_id → ad_table.ad_table_id | NO ACTION |
| [TEST](../../../source/data-model/other/test.md) | test.ad_table_id → ad_table.ad_table_id | NO ACTION |
| [WS_WEBSERVICETYPE](../../../source/data-model/ws/ws_webservicetype.md) | ws_webservicetype.ad_table_id → ad_table.ad_table_id | NO ACTION |

```mermaid
erDiagram
  AD_CLIENT ||--o{ AD_TABLE : ""
  AD_ENTITYTYPE ||--o{ AD_TABLE : ""
  AD_ORG ||--o{ AD_TABLE : ""
  AD_TABLE ||--o{ AD_ACCESSLOG : ""
  AD_TABLE ||--o{ AD_ALERTRULE : ""
  AD_TABLE ||--o{ AD_ARCHIVE : ""
  AD_TABLE ||--o{ AD_ATTACHMENT : ""
  AD_TABLE ||--o{ AD_ATTRIBUTE : ""
  AD_TABLE ||--o{ AD_CHANGELOG : ""
  AD_TABLE ||--o{ AD_CHARTDATASOURCE : ""
  AD_TABLE ||--o{ AD_CLIENTSHARE : ""
  AD_TABLE ||--o{ AD_COLUMN : ""
  AD_TABLE ||--o{ AD_COLUMN_ACCESS : ""
  AD_TABLE ||--o{ AD_HOUSEKEEPING : ""
  AD_TABLE ||--o{ AD_IMPFORMAT : ""
  AD_TABLE ||--o{ AD_INFOWINDOW : ""
  AD_TABLE ||--o{ AD_LABELASSIGNMENT : ""
  AD_TABLE ||--o{ AD_LABELCATEGORYTABLE : ""
  AD_TABLE ||--o{ AD_NOTE : ""
  AD_TABLE ||--o{ AD_PACKAGE_EXP_COMMON : ""
  AD_TABLE ||--o{ AD_PACKAGE_EXP_DETAIL : ""
  AD_TABLE ||--o{ AD_PACKAGE_IMP_DETAIL : ""
  AD_TABLE ||--o{ AD_PACKAGE_UUID_MAP : ""
  AD_TABLE ||--o{ AD_PINSTANCE : ""
  AD_TABLE ||--o{ AD_PINSTANCE_LOG : ""
  AD_TABLE ||--o{ AD_POSTIT : ""
  AD_TABLE ||--o{ AD_PRINTFORMAT : ""
  AD_TABLE ||--o{ AD_PRINTLABEL : ""
  AD_TABLE ||--o{ AD_PRIVATE_ACCESS : ""
```

49 more neighbour(s) not drawn.

## Codes

The values the application's code names for 2 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `ACCESSLEVEL` | `1` | Organization |
| `ACCESSLEVEL` | `2` | Client only |
| `ACCESSLEVEL` | `3` | Client+Organization |
| `ACCESSLEVEL` | `4` | System only |
| `ACCESSLEVEL` | `6` | System+Client |
| `ACCESSLEVEL` | `7` | All |
| `REPLICATIONTYPE` | `B` | Broadcast |
| `REPLICATIONTYPE` | `L` | Local |
| `REPLICATIONTYPE` | `M` | Merge |
| `REPLICATIONTYPE` | `R` | Reference |

## How it changes

- updates: **raw_sql_skips_updated**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 4 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared |
|---|---|---|
| component | `org.adempiere.base.process` | read, update |
| routine | [AD_Synchronize](../../../source/logic/ad_synchronize.md) | read, update |
| component | `org.adempiere.base` | read |
| component | `org.adempiere.ui` | read |
| component | `org.adempiere.ui.zk` | read |
| component | `org.idempiere.tablepartition` | read |
| component | `org.idempiere.webservices` | read |
| routine | [AD_Column_Sync](../../../source/logic/ad_column_sync.md) | read |
| routine | [DBA_Cleanup](../../../source/logic/dba_cleanup.md) | read |
| routine | `ad_changelog_v` | read |
| routine | `ad_field_v` | read |
| routine | `ad_field_vt` | read |
| routine | `ad_tab_v` | read |
| routine | `ad_tab_vt` | read |
| routine | [add_missing_translations](../../../source/logic/add_missing_translations.md) | read |
| routine | `rv_fact_adaxa` | read |
| routine | [torecordid](../../../source/logic/torecordid.md) | read |
| routine | [update_sequences](../../../source/logic/update_sequences.md) | read |

## Schema history

53 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2024-04-03T12:26 | iD11 | `modify_column` | TableName | IDEMPIERE-6064 |
| 2024-04-03T12:26 | iD11 | `modify_column` | TableName | IDEMPIERE-6064 |
| 2024-04-03T12:26 | iD11 | `create_index` |  | IDEMPIERE-6064 |
| 2023-12-04T15:49 | iD11 | `add_column` | CreatePartition | IDEMPIERE-5943 |
| 2023-12-04T15:49 | iD11 | `add_column` | IsPartition | IDEMPIERE-5943 |
| 2023-12-04T15:49 | iD11 | `add_column` | CreatePartition | IDEMPIERE-5943 |
| 2023-12-04T15:49 | iD11 | `add_column` | IsPartition | IDEMPIERE-5943 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2022-07-08T17:47 | iD10 | `add_column` | IsShowInDrillOptions | IDEMPIERE-5302 |
| 2022-07-08T17:47 | iD10 | `add_column` | IsShowInDrillOptions | IDEMPIERE-5302 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.ad_table.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
