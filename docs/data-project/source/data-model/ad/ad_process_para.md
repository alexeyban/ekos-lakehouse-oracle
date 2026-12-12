---
title: "AD_PROCESS_PARA"
order: 133
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.c0ee17
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# AD_PROCESS_PARA

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_Process_Para`, access level 4 - System.

## Columns

40 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `ad_process_para_id` | Process Parameter | numeric(10,0) | PK | yes |  | Process Parameter |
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
| `ad_process_id` | Process | numeric(10,0) | → [AD_PROCESS](../../../source/data-model/ad/ad_process.md) | yes |  | Process or Report |
| `seqno` | Sequence | numeric(10,0) |  | yes |  | Method of ordering records; lowest number comes first |
| `ad_reference_id` | Reference | numeric(10,0) | → [AD_REFERENCE](../../../source/data-model/ad/ad_reference.md) | yes |  | System Reference and Validation |
| `ad_reference_value_id` | Reference Key | numeric(10,0) | → [AD_REFERENCE](../../../source/data-model/ad/ad_reference.md) (code) |  |  | Required to specify, if data type is Table or List |
| `ad_val_rule_id` | Dynamic Validation | numeric(10,0) | → [AD_VAL_RULE](../../../source/data-model/ad/ad_val_rule.md) |  |  | Dynamic Validation Rule |
| `columnname` | DB Column Name | character varying(63) |  | yes |  | Name of the column in the database |
| `iscentrallymaintained` | Centrally maintained | character(1) |  | yes | `Y` yes, `N` no | Information maintained in System Element table; default `'Y'::bpchar` |
| `fieldlength` | Length | numeric(10,0) |  | yes |  | Length of the column in the database |
| `ismandatory` | Mandatory | character(1) |  | yes | `Y` yes, `N` no | Data entry is required in this column; default `'N'::bpchar` |
| `isrange` | Range | character(1) |  | yes | `Y` yes, `N` no | The parameter is a range of values; default `'N'::bpchar` |
| `defaultvalue` | Default Logic | character varying(2000) |  |  |  | Default value hierarchy, separated by ; |
| `defaultvalue2` | Default Logic 2 | character varying(2000) |  |  |  | Default value hierarchy, separated by ; |
| `vformat` | Value Format | character varying(255) |  |  |  | Format of the value; Can contain fixed format elements, Variables: &quot;_lLoOaAcCa09&quot;, or ~regex |
| `valuemin` | Min. Value | character varying(20) |  |  |  | Minimum Value for a field |
| `valuemax` | Max. Value | character varying(20) |  |  |  | Maximum Value for a field |
| `ad_element_id` | System Element | numeric(10,0) | → [AD_ELEMENT](../../../source/data-model/ad/ad_element.md) |  |  | System Element enables the central maintenance of column description and help. |
| `entitytype` | Entity Type | character varying(40) | → [AD_ENTITYTYPE](../../../source/data-model/ad/ad_entitytype.md) | yes |  | Dictionary Entity Type; Determines ownership and synchronization; default `'D'::character varying` |
| `readonlylogic` | Read Only Logic | character varying(2000) |  |  |  | Logic to determine if field is read only (applies only when field is read-write) |
| `displaylogic` | Display Logic | character varying(2000) |  |  |  | If the Field is displayed, the result determines if the field is actually displayed |
| `ad_process_para_uu` | AD_Process_Para_UU | character varying(36) |  |  |  | AD_Process_Para_UU; default `NULL::character varying` |
| `isencrypted` | Encrypted | character(1) |  | yes | `Y` yes, `N` no | Display or Storage is encrypted; default `'N'::bpchar` |
| `mandatorylogic` | Mandatory Logic | character varying(2000) |  |  |  | Mandatory Logic; default `NULL::character varying` |
| `placeholder` | Placeholder | character varying(255) |  |  |  | Placeholder; default `NULL::character varying` |
| `placeholder2` | Placeholder2 | character varying(255) |  |  |  | Placeholder2; default `NULL::character varying` |
| `isautocomplete` | Auto complete | character(1) |  | yes | `Y` yes, `N` no | Automatic completion for text fields; default `'N'::bpchar` |
| `ad_fieldgroup_id` | Field Group | numeric(10,0) | → [AD_FIELDGROUP](../../../source/data-model/ad/ad_fieldgroup.md) |  |  | Logical grouping of fields; default `NULL::numeric` |
| `query` | Query | character varying(2000) |  |  |  | SQL; default `NULL::character varying` |
| `daterangeoption` | Date Range Option | character(1) |  | yes | `D` Date Editor and Range Picker, `T` Text and Range Picker | Options, how the date editor will be displayed.; default `'D'::bpchar` |
| `isshownegatebutton` | Show Negate Button | character(1) |  | yes | `Y` yes, `N` no | Show Negate Button for Chosen Multiple editors; default `'N'::bpchar` |

## Check constraints

| name | expression |
|---|---|
| `ad_process_para.ad_process_para_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_process_para.ad_process_para_isautocomplete_check` | `isautocomplete = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_process_para.ad_process_para_iscentrallymaintained_check` | `iscentrallymaintained = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_process_para.ad_process_para_isencrypted_check` | `isencrypted = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_process_para.ad_process_para_ismandatory_check` | `ismandatory = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_process_para.ad_process_para_isrange_check` | `isrange = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_process_para.ad_process_para_isshownegatebutton_check` | `isshownegatebutton = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_ELEMENT](../../../source/data-model/ad/ad_element.md) | ad_process_para.ad_element_id → ad_element.ad_element_id | NO ACTION |
| [AD_ENTITYTYPE](../../../source/data-model/ad/ad_entitytype.md) | ad_process_para.entitytype → ad_entitytype.entitytype | NO ACTION |
| [AD_FIELDGROUP](../../../source/data-model/ad/ad_fieldgroup.md) | ad_process_para.ad_fieldgroup_id → ad_fieldgroup.ad_fieldgroup_id | NO ACTION |
| [AD_PROCESS](../../../source/data-model/ad/ad_process.md) | ad_process_para.ad_process_id → ad_process.ad_process_id | CASCADE |
| [AD_REFERENCE](../../../source/data-model/ad/ad_reference.md) | ad_process_para.ad_reference_id → ad_reference.ad_reference_id | NO ACTION |
| [AD_VAL_RULE](../../../source/data-model/ad/ad_val_rule.md) | ad_process_para.ad_val_rule_id → ad_val_rule.ad_val_rule_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [AD_PROCESS_DRILLRULE](../../../source/data-model/ad/ad_process_drillrule.md) | ad_process_drillrule.ad_process_para_id → ad_process_para.ad_process_para_id | NO ACTION |
| [AD_PROCESS_DRILLRULE_PARA](../../../source/data-model/ad/ad_process_drillrule_para.md) | ad_process_drillrule_para.ad_process_para_id → ad_process_para.ad_process_para_id | NO ACTION |
| [AD_PROCESS_PARA_TRL](../../../source/data-model/ad/ad_process_para_trl.md) | ad_process_para_trl.ad_process_para_id → ad_process_para.ad_process_para_id | CASCADE |
| [AD_SCHEDULER_PARA](../../../source/data-model/ad/ad_scheduler_para.md) | ad_scheduler_para.ad_process_para_id → ad_process_para.ad_process_para_id | CASCADE |
| [AD_USERDEF_PROC_PARAMETER](../../../source/data-model/ad/ad_userdef_proc_parameter.md) | ad_userdef_proc_parameter.ad_process_para_id → ad_process_para.ad_process_para_id | NO ACTION |
| [AD_WF_NODE_PARA](../../../source/data-model/ad/ad_wf_node_para.md) | ad_wf_node_para.ad_process_para_id → ad_process_para.ad_process_para_id | CASCADE |
| [ASP_CLIENTEXCEPTION](../../../source/data-model/asp/asp_clientexception.md) | asp_clientexception.ad_process_para_id → ad_process_para.ad_process_para_id | NO ACTION |
| [ASP_PROCESS_PARA](../../../source/data-model/asp/asp_process_para.md) | asp_process_para.ad_process_para_id → ad_process_para.ad_process_para_id | NO ACTION |

```mermaid
erDiagram
  AD_ELEMENT ||--o{ AD_PROCESS_PARA : ""
  AD_ENTITYTYPE ||--o{ AD_PROCESS_PARA : ""
  AD_FIELDGROUP ||--o{ AD_PROCESS_PARA : ""
  AD_PROCESS ||--o{ AD_PROCESS_PARA : ""
  AD_PROCESS_PARA ||--o{ AD_PROCESS_DRILLRULE : ""
  AD_PROCESS_PARA ||--o{ AD_PROCESS_DRILLRULE_PARA : ""
  AD_PROCESS_PARA ||--o{ AD_PROCESS_PARA_TRL : ""
  AD_PROCESS_PARA ||--o{ AD_SCHEDULER_PARA : ""
  AD_PROCESS_PARA ||--o{ AD_USERDEF_PROC_PARAMETER : ""
  AD_PROCESS_PARA ||--o{ AD_WF_NODE_PARA : ""
  AD_PROCESS_PARA ||--o{ ASP_CLIENTEXCEPTION : ""
  AD_PROCESS_PARA ||--o{ ASP_PROCESS_PARA : ""
  AD_REFERENCE ||--o{ AD_PROCESS_PARA : ""
  AD_VAL_RULE ||--o{ AD_PROCESS_PARA : ""
```

## Codes

The values the application's code names for 1 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `DATERANGEOPTION` | `D` | Date Editor and Range Picker |
| `DATERANGEOPTION` | `T` | Text and Range Picker |

## How it changes

- updates: **raw_sql_skips_updated**
- deletes: **deleted_by_cascade**
- change log: **unknown**
- evidence: 9 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared |
|---|---|---|
| component | `org.adempiere.base` | read, update |
| component | `org.adempiere.base.process` | read, update |
| routine | [AD_Synchronize](../../../source/logic/ad_synchronize.md) | read, update |
| component | `org.adempiere.base.callout` | read |
| component | `org.adempiere.pipo.handlers` | read |
| component | `org.adempiere.ui.zk` | read |

## Schema history

88 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2024-04-03T12:26 | iD11 | `modify_column` | ColumnName | IDEMPIERE-6064 |
| 2024-04-03T12:26 | iD11 | `modify_column` | ColumnName | IDEMPIERE-6064 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-03-02T09:10 | iD10 | `add_column` | IsShowNegateButton | IDEMPIERE-5595 |
| 2023-03-02T09:10 | iD10 | `add_column` | IsShowNegateButton | IDEMPIERE-5595 |
| 2023-02-06T08:40 | iD10 | `drop_column` | IsDisplayDateInWords | IDEMPIERE-5470 |
| 2023-02-06T08:40 | iD10 | `add_column` | DateRangeOption | IDEMPIERE-5470 |
| 2023-02-06T08:40 | iD10 | `add_column` | DateRangeOption | IDEMPIERE-5470 |
| 2023-02-06T08:40 | iD10 | `drop_column` | IsDisplayDateInWords | IDEMPIERE-5470 |
| 2022-12-02T08:05 | iD10 | `add_column` | IsDisplayDateInWords | IDEMPIERE-5470 |
| 2022-12-02T08:05 | iD10 | `add_column` | IsDisplayDateInWords | IDEMPIERE-5470 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.ad_process_para.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
