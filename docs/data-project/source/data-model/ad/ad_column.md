---
title: "AD_COLUMN"
order: 31
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.9103a4
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# AD_COLUMN

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_Column`, access level 4 - System.

## Columns

63 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `ad_column_id` | Column | numeric(10,0) | PK | yes |  | Column in the table |
| `ad_client_id` | Tenant | numeric(10,0) | → [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) | → [AD_ORG](../../../source/data-model/ad/ad_org.md) | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `now()` |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `name` | Name | character varying(60) |  | yes |  | Alphanumeric identifier of the entity |
| `description` | Description | character varying(255) |  |  |  | Optional short description of the record |
| `help` | Comment/Help | character varying(2000) |  |  |  | Comment or Hint |
| `version` | Version | numeric |  | yes |  | Version of the table definition |
| `entitytype` | Entity Type | character varying(40) | → [AD_ENTITYTYPE](../../../source/data-model/ad/ad_entitytype.md) | yes |  | Dictionary Entity Type; Determines ownership and synchronization; default `'D'::character varying` |
| `columnname` | DB Column Name | character varying(63) |  | yes |  | Name of the column in the database |
| `ad_table_id` | Table | numeric(10,0) | → [AD_TABLE](../../../source/data-model/ad/ad_table.md) | yes |  | Database Table information |
| `ad_reference_id` | Reference | numeric(10,0) | → [AD_REFERENCE](../../../source/data-model/ad/ad_reference.md) | yes |  | System Reference and Validation |
| `ad_reference_value_id` | Reference Key | numeric(10,0) | → [AD_REFERENCE](../../../source/data-model/ad/ad_reference.md) (code) |  |  | Required to specify, if data type is Table or List |
| `ad_val_rule_id` | Dynamic Validation | numeric(10,0) | → [AD_VAL_RULE](../../../source/data-model/ad/ad_val_rule.md) |  |  | Dynamic Validation Rule |
| `fieldlength` | Length | numeric(10,0) |  |  |  | Length of the column in the database |
| `defaultvalue` | Default Logic | character varying(2000) |  |  |  | Default value hierarchy, separated by ; |
| `iskey` | Key column | character(1) |  | yes | `Y` yes, `N` no | This column is the key in this table; default `'N'::bpchar` |
| `isparent` | Parent link column | character(1) |  | yes | `Y` yes, `N` no | This column is a link to the parent table (e.g. header from lines) - incl. Association key columns; default `'N'::bpchar` |
| `ismandatory` | Mandatory | character(1) |  | yes | `Y` yes, `N` no | Data entry is required in this column; default `'N'::bpchar` |
| `isupdateable` | Updatable | character(1) |  | yes | `Y` yes, `N` no | Determines, if the field can be updated; default `'Y'::bpchar` |
| `readonlylogic` | Read Only Logic | character varying(2000) |  |  |  | Logic to determine if field is read only (applies only when field is read-write) |
| `isidentifier` | Identifier | character(1) |  | yes | `Y` yes, `N` no | This column is part of the record identifier; default `'N'::bpchar` |
| `seqno` | Sequence | numeric(10,0) |  |  |  | Method of ordering records; lowest number comes first |
| `istranslated` | Translated | character(1) |  | yes | `Y` yes, `N` no | This column is translated; default `'N'::bpchar` |
| `isencrypted` | Encrypted | character(1) |  | yes | `N` Not Encrypted, `Y` Encrypted | Display or Storage is encrypted; default `'N'::bpchar` |
| `callout` | Callout | character varying(255) |  |  |  | Fully qualified class names and method - separated by semicolons |
| `vformat` | Value Format | character varying(255) |  |  |  | Format of the value; Can contain fixed format elements, Variables: &quot;_lLoOaAcCa09&quot;, or ~regex |
| `valuemin` | Min. Value | character varying(20) |  |  |  | Minimum Value for a field |
| `valuemax` | Max. Value | character varying(20) |  |  |  | Maximum Value for a field |
| `isselectioncolumn` | Selection Column | character(1) |  | yes | `Y` yes, `N` no | Is this column used for finding rows in windows; default `'N'::bpchar` |
| `ad_element_id` | System Element | numeric(10,0) | → [AD_ELEMENT](../../../source/data-model/ad/ad_element.md) |  |  | System Element enables the central maintenance of column description and help. |
| `ad_process_id` | Process | numeric(10,0) | → [AD_PROCESS](../../../source/data-model/ad/ad_process.md) |  |  | Process or Report |
| `issyncdatabase` | Synchronize Database | character(1) |  |  |  | Change database table definition when changing dictionary definition; default `'N'::bpchar` |
| `isalwaysupdateable` | Always Updatable | character(1) |  | yes | `Y` yes, `N` no | The column is always updateable, even if the record is not active or processed; default `'N'::bpchar` |
| `columnsql` | Column SQL | character varying(4000) |  |  |  | Virtual Column (r/o) |
| `mandatorylogic` | Mandatory Logic | character varying(2000) |  |  |  | Mandatory Logic |
| `infofactoryclass` |  | character varying(255) |  |  |  |  |
| `isautocomplete` | Auto complete | character(1) |  | yes | `Y` yes, `N` no | Automatic completion for text fields; default `'N'::bpchar` |
| `isallowlogging` | Allow Logging | character(1) |  |  | `Y` yes, `N` no | Determine if a column must be recorded into the change log; default `'Y'::bpchar` |
| `formatpattern` | Format Pattern | character varying(22) |  |  |  | The pattern used to format a number or date. |
| `ad_column_uu` | AD_Column_UU | character varying(36) |  |  |  | AD_Column_UU; default `NULL::character varying` |
| `isallowcopy` | Allow Copy | character(1) |  | yes | `Y` yes, `N` no | Determine if a column must be copied when pushing the button to copy record; default `'Y'::bpchar` |
| `seqnoselection` | Selection Column Sequence | numeric(10,0) |  |  |  | Selection Column Sequence; default `NULL::numeric` |
| `istoolbarbutton` | Toolbar Button | character(1) |  | yes | `B` Both, `N` Window, `Y` Toolbar | Show the button on the toolbar, the window, or both; default `'Y'::bpchar` |
| `issecure` | Secure content | character(1) |  | yes | `Y` yes, `N` no | Defines whether content must be treated as secure; default `'N'::bpchar` |
| `ad_chart_id` | Chart | numeric(10,0) | → [AD_CHART](../../../source/data-model/ad/ad_chart.md) |  |  | Chart; default `NULL::numeric` |
| `fkconstraintname` | Constraint Name | character varying(63) |  |  |  | Constraint Name |
| `fkconstrainttype` | Constraint Type | character(1) |  |  | `C` Cascade, `D` Do Not Create - Ignore, `M` Model Cascade, [4 more](#codes) | Constraint Type; default `'N'::bpchar` |
| `pa_dashboardcontent_id` | Dashboard Content | numeric(10,0) | → [PA_DASHBOARDCONTENT](../../../source/data-model/pa/pa_dashboardcontent.md) |  |  | Dashboard Content; default `NULL::numeric` |
| `placeholder` | Placeholder | character varying(255) |  |  |  | Placeholder; default `NULL::character varying` |
| `ishtml` | HTML | character(1) |  |  | `Y` yes, `N` no | Text has HTML tags; default `'N'::bpchar` |
| `ad_val_rule_lookup_id` | Dynamic Validation (Lookup) | numeric(10,0) | → [AD_VAL_RULE](../../../source/data-model/ad/ad_val_rule.md) (code) |  |  | Override Dynamic Validation Rule for Lookup Window; default `NULL::numeric` |
| `ad_infowindow_id` | Info Window | numeric(10,0) | → [AD_INFOWINDOW](../../../source/data-model/ad/ad_infowindow.md) |  |  | Info and search/select Window |
| `alwaysupdatablelogic` | Always Updatable Logic | character varying(2000) |  |  |  | Logic to determine if field is Updatable irrespective if record&#039;s active status or processed status. This logic Applicable only if Always Updatable is N.; default `NULL::character varying` |
| `fkconstraintmsg_id` | Constraint Message | numeric(10,0) | → [AD_MESSAGE](../../../source/data-model/ad/ad_message.md) |  |  | Constraint Message; default `NULL::numeric` |
| `partitioningmethod` | Partitioning Method | character varying(2) |  |  | `L` List, `R` Range | Indicates how the Table is partitioned; default `NULL::character varying` |
| `ispartitionkey` | Partition Key | character(1) |  | yes | `Y` yes, `N` no | This is a partition key; default `'N'::bpchar` |
| `seqnopartition` | Partition Key Sequence | numeric(10,0) |  |  |  | Indicates the order of partition keys; default `NULL::numeric` |
| `rangepartitioninterval` | Range Partition Interval | character varying(30) |  |  |  | Indicates the interval used in a range partitioning; default `NULL::character varying` |

## Check constraints

| name | expression |
|---|---|
| `ad_column.ad_column_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_column.ad_column_isallowcopy_check` | `isallowcopy = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_column.ad_column_isallowlogging_check` | `isallowlogging = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_column.ad_column_isautocomplete_check` | `isautocomplete = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_column.ad_column_isencrypted_check` | `isencrypted = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_column.ad_column_ishtml_check` | `ishtml = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_column.ad_column_isidentifier_check` | `isidentifier = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_column.ad_column_iskey_check` | `iskey = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_column.ad_column_ismandatory_check` | `ismandatory = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_column.ad_column_isparent_check` | `isparent = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_column.ad_column_ispartitionkey_check` | `ispartitionkey = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_column.ad_column_issecure_check` | `issecure = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_column.ad_column_isselectioncolumn_check` | `isselectioncolumn = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_column.ad_column_issyncdatabase_check` | `issyncdatabase = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_column.ad_column_istranslated_check` | `istranslated = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_column.ad_column_isupdateable_check` | `isupdateable = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_CHART](../../../source/data-model/ad/ad_chart.md) | ad_column.ad_chart_id → ad_chart.ad_chart_id | NO ACTION |
| [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | ad_column.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [AD_ELEMENT](../../../source/data-model/ad/ad_element.md) | ad_column.ad_element_id → ad_element.ad_element_id | NO ACTION |
| [AD_ENTITYTYPE](../../../source/data-model/ad/ad_entitytype.md) | ad_column.entitytype → ad_entitytype.entitytype | NO ACTION |
| [AD_INFOWINDOW](../../../source/data-model/ad/ad_infowindow.md) | ad_column.ad_infowindow_id → ad_infowindow.ad_infowindow_id | SET NULL |
| [AD_MESSAGE](../../../source/data-model/ad/ad_message.md) | ad_column.fkconstraintmsg_id → ad_message.ad_message_id | NO ACTION |
| [AD_ORG](../../../source/data-model/ad/ad_org.md) | ad_column.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [AD_PROCESS](../../../source/data-model/ad/ad_process.md) | ad_column.ad_process_id → ad_process.ad_process_id | SET NULL |
| [AD_REFERENCE](../../../source/data-model/ad/ad_reference.md) | ad_column.ad_reference_id → ad_reference.ad_reference_id | NO ACTION |
| [AD_TABLE](../../../source/data-model/ad/ad_table.md) | ad_column.ad_table_id → ad_table.ad_table_id | CASCADE |
| [AD_VAL_RULE](../../../source/data-model/ad/ad_val_rule.md) | ad_column.ad_val_rule_id → ad_val_rule.ad_val_rule_id | NO ACTION |
| [PA_DASHBOARDCONTENT](../../../source/data-model/pa/pa_dashboardcontent.md) | ad_column.pa_dashboardcontent_id → pa_dashboardcontent.pa_dashboardcontent_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| `AD_ACCESSLOG` | ad_accesslog.ad_column_id → ad_column.ad_column_id | CASCADE |
| `AD_CHANGELOG` | ad_changelog.ad_column_id → ad_column.ad_column_id | CASCADE |
| [AD_COLUMN_ACCESS](../../../source/data-model/ad/ad_column_access.md) | ad_column_access.ad_column_id → ad_column.ad_column_id | NO ACTION |
| [AD_COLUMN_TRL](../../../source/data-model/ad/ad_column_trl.md) | ad_column_trl.ad_column_id → ad_column.ad_column_id | CASCADE |
| [AD_FIELD](../../../source/data-model/ad/ad_field.md) | ad_field.ad_column_id → ad_column.ad_column_id | NO ACTION |
| [AD_FIND](../../../source/data-model/ad/ad_find.md) | ad_find.ad_column_id → ad_column.ad_column_id | NO ACTION |
| [AD_IMPFORMAT_ROW](../../../source/data-model/ad/ad_impformat_row.md) | ad_impformat_row.ad_column_id → ad_column.ad_column_id | NO ACTION |
| [AD_INDEXCOLUMN](../../../source/data-model/ad/ad_indexcolumn.md) | ad_indexcolumn.ad_column_id → ad_column.ad_column_id | NO ACTION |
| [AD_PACKAGE_IMP_BACKUP](../../../source/data-model/ad/ad_package_imp_backup.md) | ad_package_imp_backup.ad_column_id → ad_column.ad_column_id | NO ACTION |
| [AD_PRINTFORMATITEM](../../../source/data-model/ad/ad_printformatitem.md) | ad_printformatitem.ad_column_id → ad_column.ad_column_id | NO ACTION |
| [AD_PRINTLABELLINE](../../../source/data-model/ad/ad_printlabelline.md) | ad_printlabelline.ad_column_id → ad_column.ad_column_id | NO ACTION |
| [AD_REF_TABLE](../../../source/data-model/ad/ad_ref_table.md) | ad_ref_table.ad_display → ad_column.ad_column_id | NO ACTION |
| [AD_REPORTVIEW_COL](../../../source/data-model/ad/ad_reportview_col.md) | ad_reportview_col.ad_column_id → ad_column.ad_column_id | NO ACTION |
| [AD_REPORTVIEW_COLUMN](../../../source/data-model/ad/ad_reportview_column.md) | ad_reportview_column.ad_column_id → ad_column.ad_column_id | NO ACTION |
| [AD_SEARCHDEFINITION](../../../source/data-model/ad/ad_searchdefinition.md) | ad_searchdefinition.ad_column_id → ad_column.ad_column_id | NO ACTION |
| [AD_TAB](../../../source/data-model/ad/ad_tab.md) | ad_tab.ad_column_id → ad_column.ad_column_id | NO ACTION |
| [AD_TABLEPARTITION](../../../source/data-model/ad/ad_tablepartition.md) | ad_tablepartition.ad_column_id → ad_column.ad_column_id | NO ACTION |
| [AD_TREE](../../../source/data-model/ad/ad_tree.md) | ad_tree.parent_column_id → ad_column.ad_column_id | NO ACTION |
| [AD_VERIFYMIGRATION](../../../source/data-model/ad/ad_verifymigration.md) | ad_verifymigration.ad_column_id → ad_column.ad_column_id | NO ACTION |
| [AD_WF_NEXTCONDITION](../../../source/data-model/ad/ad_wf_nextcondition.md) | ad_wf_nextcondition.ad_column_id → ad_column.ad_column_id | NO ACTION |
| [AD_WF_NODE](../../../source/data-model/ad/ad_wf_node.md) | ad_wf_node.ad_column_id → ad_column.ad_column_id | NO ACTION |
| [AD_WORKBENCH](../../../source/data-model/ad/ad_workbench.md) | ad_workbench.ad_column_id → ad_column.ad_column_id | NO ACTION |
| [C_ACCTSCHEMA_ELEMENT](../../../source/data-model/c/c_acctschema_element.md) | c_acctschema_element.ad_column_id → ad_column.ad_column_id | NO ACTION |
| [EXP_FORMATLINE](../../../source/data-model/exp/exp_formatline.md) | exp_formatline.ad_column_id → ad_column.ad_column_id | NO ACTION |
| `I_ELEMENTVALUE` | i_elementvalue.ad_column_id → ad_column.ad_column_id | SET NULL |
| [PP_ORDER_NODE](../../../source/data-model/pp/pp_order_node.md) | pp_order_node.ad_column_id → ad_column.ad_column_id | NO ACTION |
| [WS_WEBSERVICEFIELDINPUT](../../../source/data-model/ws/ws_webservicefieldinput.md) | ws_webservicefieldinput.ad_column_id → ad_column.ad_column_id | NO ACTION |
| [WS_WEBSERVICEFIELDOUTPUT](../../../source/data-model/ws/ws_webservicefieldoutput.md) | ws_webservicefieldoutput.ad_column_id → ad_column.ad_column_id | NO ACTION |

```mermaid
erDiagram
  AD_CHART ||--o{ AD_COLUMN : ""
  AD_CLIENT ||--o{ AD_COLUMN : ""
  AD_COLUMN ||--o{ AD_ACCESSLOG : ""
  AD_COLUMN ||--o{ AD_CHANGELOG : ""
  AD_COLUMN ||--o{ AD_COLUMN_ACCESS : ""
  AD_COLUMN ||--o{ AD_COLUMN_TRL : ""
  AD_COLUMN ||--o{ AD_FIELD : ""
  AD_COLUMN ||--o{ AD_FIND : ""
  AD_COLUMN ||--o{ AD_IMPFORMAT_ROW : ""
  AD_COLUMN ||--o{ AD_INDEXCOLUMN : ""
  AD_COLUMN ||--o{ AD_PACKAGE_IMP_BACKUP : ""
  AD_COLUMN ||--o{ AD_PRINTFORMATITEM : ""
  AD_COLUMN ||--o{ AD_PRINTLABELLINE : ""
  AD_COLUMN ||--o{ AD_REF_TABLE : ""
  AD_COLUMN ||--o{ AD_REPORTVIEW_COL : ""
  AD_COLUMN ||--o{ AD_REPORTVIEW_COLUMN : ""
  AD_COLUMN ||--o{ AD_SEARCHDEFINITION : ""
  AD_COLUMN ||--o{ AD_TAB : ""
  AD_COLUMN ||--o{ AD_TABLEPARTITION : ""
  AD_COLUMN ||--o{ AD_TREE : ""
  AD_ELEMENT ||--o{ AD_COLUMN : ""
  AD_ENTITYTYPE ||--o{ AD_COLUMN : ""
  AD_INFOWINDOW ||--o{ AD_COLUMN : ""
  AD_MESSAGE ||--o{ AD_COLUMN : ""
  AD_ORG ||--o{ AD_COLUMN : ""
  AD_PROCESS ||--o{ AD_COLUMN : ""
  AD_REFERENCE ||--o{ AD_COLUMN : ""
  AD_TABLE ||--o{ AD_COLUMN : ""
  AD_VAL_RULE ||--o{ AD_COLUMN : ""
```

11 more neighbour(s) not drawn.

## Codes

The values the application's code names for 4 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `FKCONSTRAINTTYPE` | `C` | Cascade |
| `FKCONSTRAINTTYPE` | `D` | Do Not Create - Ignore |
| `FKCONSTRAINTTYPE` | `M` | Model Cascade |
| `FKCONSTRAINTTYPE` | `N` | No Action - Forbid Deletion |
| `FKCONSTRAINTTYPE` | `O` | Model No Action - Forbid Deletion |
| `FKCONSTRAINTTYPE` | `S` | Set Null |
| `FKCONSTRAINTTYPE` | `T` | Model Set Null |
| `ISENCRYPTED` | `N` | Not Encrypted |
| `ISENCRYPTED` | `Y` | Encrypted |
| `ISTOOLBARBUTTON` | `B` | Both |
| `ISTOOLBARBUTTON` | `N` | Window |
| `ISTOOLBARBUTTON` | `Y` | Toolbar |
| `PARTITIONINGMETHOD` | `L` | List |
| `PARTITIONINGMETHOD` | `R` | Range |

## How it changes

- updates: **raw_sql_skips_updated**
- deletes: **deleted_by_cascade**
- change log: **unknown**
- evidence: 7 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared |
|---|---|---|
| component | `org.adempiere.base` | read, update |
| component | `org.adempiere.base.process` | read, update |
| routine | [AD_Synchronize](../../../source/logic/ad_synchronize.md) | read, update |
| component | `org.adempiere.base.callout` | read |
| component | `org.adempiere.pipo` | read |
| component | `org.adempiere.pipo.handlers` | read |
| component | `org.adempiere.ui` | read |
| component | `org.adempiere.ui.zk` | read |
| component | `org.idempiere.tablepartition` | read |
| component | `org.idempiere.webservices` | read |
| routine | [AD_Column_Sync](../../../source/logic/ad_column_sync.md) | read |
| routine | `ad_changelog_v` | read |
| routine | `ad_field_v` | read |
| routine | `ad_field_vt` | read |
| routine | [add_missing_translations](../../../source/logic/add_missing_translations.md) | read |
| routine | [torecordid](../../../source/logic/torecordid.md) | read |
| routine | [update_sequences](../../../source/logic/update_sequences.md) | read |

## Schema history

148 change(s); the latest:

release: iD11 (all 15 rows).

| applied | operation | column | tickets |
|---|---|---|---|
| 2024-04-03T12:26 | `modify_column` | ColumnName | IDEMPIERE-6064 |
| 2024-04-03T12:26 | `modify_column` | ColumnName | IDEMPIERE-6064 |
| 2024-04-03T12:26 | `modify_column` | FKConstraintName | IDEMPIERE-6064 |
| 2024-04-03T12:26 | `create_index` |  | IDEMPIERE-6064 |
| 2024-04-03T12:26 | `create_index` |  | IDEMPIERE-6064 |
| 2024-04-03T12:26 | `modify_column` | FKConstraintName | IDEMPIERE-6064 |
| 2023-12-13T10:39 | `add_column` | RangePartitionInterval | IDEMPIERE-5943 |
| 2023-12-13T10:39 | `add_column` | RangePartitionInterval | IDEMPIERE-5943 |
| 2023-12-04T15:49 | `add_column` | SeqNoPartition | IDEMPIERE-5943 |
| 2023-12-04T15:49 | `add_column` | IsPartitionKey | IDEMPIERE-5943 |
| 2023-12-04T15:49 | `add_column` | PartitioningMethod | IDEMPIERE-5943 |
| 2023-12-04T15:49 | `add_column` | SeqNoPartition | IDEMPIERE-5943 |
| 2023-12-04T15:49 | `add_column` | IsPartitionKey | IDEMPIERE-5943 |
| 2023-12-04T15:49 | `add_column` | PartitioningMethod | IDEMPIERE-5943 |
| 2023-10-17T12:31 | `add_column` | FKConstraintMsg_ID | IDEMPIERE-5886 |

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `mandatory_but_nullable` | `columns.AD_Element_ID.nullable` | unexplained |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.ad_column.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
