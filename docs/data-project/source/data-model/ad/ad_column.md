---
title: "AD_COLUMN"
order: 31
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.f8d4c3
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# AD_COLUMN

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_Column`, access level 4 - System.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `ad_column_id` | numeric(10,0) | PK | yes | Column |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `name` | character varying(60) |  | yes | Name |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `help` | character varying(2000) |  |  | Comment/Help |  |  |  |
| `version` | numeric |  | yes | Version |  |  |  |
| `entitytype` | character varying(40) |  | yes | Entity Type |  |  |  |
| `columnname` | character varying(63) |  | yes | DB Column Name |  |  |  |
| `ad_table_id` | numeric(10,0) |  | yes | Table | [AD_TABLE](../../../source/data-model/ad/ad_table.md) |  |  |
| `ad_reference_id` | numeric(10,0) |  | yes | Reference | [AD_REFERENCE](../../../source/data-model/ad/ad_reference.md) |  |  |
| `ad_reference_value_id` | numeric(10,0) |  |  | Reference Key | [AD_REFERENCE](../../../source/data-model/ad/ad_reference.md) |  |  |
| `ad_val_rule_id` | numeric(10,0) |  |  | Dynamic Validation | [AD_VAL_RULE](../../../source/data-model/ad/ad_val_rule.md) |  |  |
| `fieldlength` | numeric(10,0) |  |  | Length |  |  |  |
| `defaultvalue` | character varying(2000) |  |  | Default Logic |  |  |  |
| `iskey` | character(1) |  | yes | Key column |  |  |  |
| `isparent` | character(1) |  | yes | Parent link column |  |  |  |
| `ismandatory` | character(1) |  | yes | Mandatory |  |  |  |
| `isupdateable` | character(1) |  | yes | Updatable |  |  |  |
| `readonlylogic` | character varying(2000) |  |  | Read Only Logic |  |  |  |
| `isidentifier` | character(1) |  | yes | Identifier |  |  |  |
| `seqno` | numeric(10,0) |  |  | Sequence |  |  |  |
| `istranslated` | character(1) |  | yes | Translated |  |  |  |
| `isencrypted` | character(1) |  | yes | Encrypted |  |  |  |
| `callout` | character varying(255) |  |  | Callout |  |  |  |
| `vformat` | character varying(255) |  |  | Value Format |  |  |  |
| `valuemin` | character varying(20) |  |  | Min. Value |  |  |  |
| `valuemax` | character varying(20) |  |  | Max. Value |  |  |  |
| `isselectioncolumn` | character(1) |  | yes | Selection Column |  |  |  |
| `ad_element_id` | numeric(10,0) |  |  | System Element | [AD_ELEMENT](../../../source/data-model/ad/ad_element.md) |  |  |
| `ad_process_id` | numeric(10,0) |  |  | Process | [AD_PROCESS](../../../source/data-model/ad/ad_process.md) |  |  |
| `issyncdatabase` | character(1) |  |  | Synchronize Database |  |  |  |
| `isalwaysupdateable` | character(1) |  | yes | Always Updatable |  |  |  |
| `columnsql` | character varying(4000) |  |  | Column SQL |  |  |  |
| `mandatorylogic` | character varying(2000) |  |  | Mandatory Logic |  |  |  |
| `infofactoryclass` | character varying(255) |  |  |  |  |  |  |
| `isautocomplete` | character(1) |  | yes | Auto complete |  |  |  |
| `isallowlogging` | character(1) |  |  | Allow Logging |  |  |  |
| `formatpattern` | character varying(22) |  |  | Format Pattern |  |  |  |
| `ad_column_uu` | character varying(36) |  |  | AD_Column_UU |  |  |  |
| `isallowcopy` | character(1) |  | yes | Allow Copy |  |  |  |
| `seqnoselection` | numeric(10,0) |  |  | Selection Column Sequence |  |  |  |
| `istoolbarbutton` | character(1) |  | yes | Toolbar Button |  |  |  |
| `issecure` | character(1) |  | yes | Secure content |  |  |  |
| `ad_chart_id` | numeric(10,0) |  |  | Chart | [AD_CHART](../../../source/data-model/ad/ad_chart.md) |  |  |
| `fkconstraintname` | character varying(63) |  |  | Constraint Name |  |  |  |
| `fkconstrainttype` | character(1) |  |  | Constraint Type |  |  |  |
| `pa_dashboardcontent_id` | numeric(10,0) |  |  | Dashboard Content | [PA_DASHBOARDCONTENT](../../../source/data-model/pa/pa_dashboardcontent.md) |  |  |
| `placeholder` | character varying(255) |  |  | Placeholder |  |  |  |
| `ishtml` | character(1) |  |  | HTML |  |  |  |
| `ad_val_rule_lookup_id` | numeric(10,0) |  |  | Dynamic Validation (Lookup) | [AD_VAL_RULE](../../../source/data-model/ad/ad_val_rule.md) |  |  |
| `ad_infowindow_id` | numeric(10,0) |  |  | Info Window | [AD_INFOWINDOW](../../../source/data-model/ad/ad_infowindow.md) |  |  |
| `alwaysupdatablelogic` | character varying(2000) |  |  | Always Updatable Logic |  |  |  |
| `fkconstraintmsg_id` | numeric(10,0) |  |  | Constraint Message | [AD_MESSAGE](../../../source/data-model/ad/ad_message.md) |  |  |
| `partitioningmethod` | character varying(2) |  |  | Partitioning Method |  |  |  |
| `ispartitionkey` | character(1) |  | yes | Partition Key |  |  |  |
| `seqnopartition` | numeric(10,0) |  |  | Partition Key Sequence |  |  |  |
| `rangepartitioninterval` | character varying(30) |  |  | Range Partition Interval |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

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

## How it changes

- updates: **raw_sql_skips_updated**
- deletes: **deleted_by_cascade**
- change log: **unknown**
- evidence: 7 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base` | read, update |  |  |
| component | `org.adempiere.base.process` | read, update |  |  |
| routine | [AD_Synchronize](../../../source/logic/ad_synchronize.md) | read, update |  |  |
| component | `org.adempiere.base.callout` | read |  |  |
| component | `org.adempiere.pipo` | read |  |  |
| component | `org.adempiere.pipo.handlers` | read |  |  |
| component | `org.adempiere.ui` | read |  |  |
| component | `org.adempiere.ui.zk` | read |  |  |
| component | `org.idempiere.tablepartition` | read |  |  |
| component | `org.idempiere.webservices` | read |  |  |
| routine | [AD_Column_Sync](../../../source/logic/ad_column_sync.md) | read |  |  |
| routine | `ad_changelog_v` | read |  |  |
| routine | `ad_field_v` | read |  |  |
| routine | `ad_field_vt` | read |  |  |
| routine | [add_missing_translations](../../../source/logic/add_missing_translations.md) | read |  |  |
| routine | [torecordid](../../../source/logic/torecordid.md) | read |  |  |
| routine | [update_sequences](../../../source/logic/update_sequences.md) | read |  |  |

## Schema history

148 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2024-04-03T12:26 | iD11 | `modify_column` | ColumnName | IDEMPIERE-6064 |
| 2024-04-03T12:26 | iD11 | `modify_column` | ColumnName | IDEMPIERE-6064 |
| 2024-04-03T12:26 | iD11 | `modify_column` | FKConstraintName | IDEMPIERE-6064 |
| 2024-04-03T12:26 | iD11 | `create_index` |  | IDEMPIERE-6064 |
| 2024-04-03T12:26 | iD11 | `create_index` |  | IDEMPIERE-6064 |
| 2024-04-03T12:26 | iD11 | `modify_column` | FKConstraintName | IDEMPIERE-6064 |
| 2023-12-13T10:39 | iD11 | `add_column` | RangePartitionInterval | IDEMPIERE-5943 |
| 2023-12-13T10:39 | iD11 | `add_column` | RangePartitionInterval | IDEMPIERE-5943 |
| 2023-12-04T15:49 | iD11 | `add_column` | SeqNoPartition | IDEMPIERE-5943 |
| 2023-12-04T15:49 | iD11 | `add_column` | IsPartitionKey | IDEMPIERE-5943 |
| 2023-12-04T15:49 | iD11 | `add_column` | PartitioningMethod | IDEMPIERE-5943 |
| 2023-12-04T15:49 | iD11 | `add_column` | SeqNoPartition | IDEMPIERE-5943 |
| 2023-12-04T15:49 | iD11 | `add_column` | IsPartitionKey | IDEMPIERE-5943 |
| 2023-12-04T15:49 | iD11 | `add_column` | PartitioningMethod | IDEMPIERE-5943 |
| 2023-10-17T12:31 | iD11 | `add_column` | FKConstraintMsg_ID | IDEMPIERE-5886 |

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `mandatory_but_nullable` | `columns.AD_Element_ID.nullable` | unexplained |

## Notes

<!-- ekos:manual id="table.ad_column.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
