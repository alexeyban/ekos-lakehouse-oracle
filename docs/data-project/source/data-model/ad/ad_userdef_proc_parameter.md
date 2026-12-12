---
title: "AD_USERDEF_PROC_PARAMETER"
order: 219
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.e5f331
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# AD_USERDEF_PROC_PARAMETER

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_UserDef_Proc_Parameter`, access level 6 - System - Client.

## Columns

32 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `ad_userdef_proc_parameter_id` | AD_UserDef_Proc_Parameter_ID | numeric(10,0) | PK | yes |  | Primary Key : User defined Process Parameter |
| `ad_userdef_proc_parameter_uu` | AD_UserDef_Proc_Parameter_UU | character varying(36) |  |  |  | AD_UserDef_Proc_Parameter_UU; default `NULL::character varying` |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `ad_userdef_proc_id` | User defined Process | numeric(10,0) | → [AD_USERDEF_PROC](../../../source/data-model/ad/ad_userdef_proc.md) | yes |  | Primary Key : User defined Process |
| `description` | Description | character varying(255) |  |  |  | Optional short description of the record; default `NULL::character varying` |
| `help` | Comment/Help | character varying(2000) |  |  |  | Comment or Hint; default `NULL::character varying` |
| `isdisplayed` | Displayed | character(1) |  |  | `N` No, `Y` Yes | Determines, if this field is displayed |
| `displaylogic` | Display Logic | character varying(2000) |  |  |  | If the Field is displayed, the result determines if the field is actually displayed; default `NULL::character varying` |
| `defaultvalue` | Default Logic | character varying(2000) |  |  |  | Default value hierarchy, separated by ;; default `NULL::character varying` |
| `ad_process_para_id` | Process Parameter | numeric(10,0) | → [AD_PROCESS_PARA](../../../source/data-model/ad/ad_process_para.md) | yes |  | Process Parameter |
| `name` | Name | character varying(60) |  |  |  | Alphanumeric identifier of the entity; default `NULL::character varying` |
| `readonlylogic` | Read Only Logic | character varying(2000) |  |  |  | Logic to determine if field is read only (applies only when field is read-write); default `NULL::character varying` |
| `mandatorylogic` | Mandatory Logic | character varying(2000) |  |  |  | Mandatory Logic; default `NULL::character varying` |
| `ad_reference_id` | Reference | numeric(10,0) | → [AD_REFERENCE](../../../source/data-model/ad/ad_reference.md) |  |  | System Reference and Validation; default `NULL::numeric` |
| `ad_reference_value_id` | Reference Key | numeric(10,0) | → [AD_REFERENCE](../../../source/data-model/ad/ad_reference.md) (code) |  |  | Required to specify, if data type is Table or List; default `NULL::numeric` |
| `ad_val_rule_id` | Dynamic Validation | numeric(10,0) | → [AD_VAL_RULE](../../../source/data-model/ad/ad_val_rule.md) |  |  | Dynamic Validation Rule; default `NULL::numeric` |
| `defaultvalue2` | Default Logic 2 | character varying(2000) |  |  |  | Default value hierarchy, separated by ;; default `NULL::character varying` |
| `placeholder` | Placeholder | character varying(255) |  |  |  | Placeholder; default `NULL::character varying` |
| `placeholder2` | Placeholder2 | character varying(255) |  |  |  | Placeholder2; default `NULL::character varying` |
| `isrange` | Range | character(1) |  |  | `Y` yes, `N` no | The parameter is a range of values; default `NULL::bpchar` |
| `ismandatory` | Mandatory | character(1) |  |  | `N` No, `Y` Yes | Data entry is required in this column; default `NULL::bpchar` |
| `valuemin` | Min. Value | character varying(20) |  |  |  | Minimum Value for a field; default `NULL::character varying` |
| `valuemax` | Max. Value | character varying(20) |  |  |  | Maximum Value for a field; default `NULL::character varying` |
| `seqno` | Sequence | numeric(10,0) |  |  |  | Method of ordering records; lowest number comes first; default `NULL::numeric` |
| `vformat` | Value Format | character varying(40) |  |  |  | Format of the value; Can contain fixed format elements, Variables: &quot;_lLoOaAcCa09&quot;, or ~regex; default `NULL::character varying` |
| `ad_fieldgroup_id` | Field Group | numeric(10,0) | → [AD_FIELDGROUP](../../../source/data-model/ad/ad_fieldgroup.md) |  |  | Logical grouping of fields; default `NULL::numeric` |

## Check constraints

| name | expression |
|---|---|
| `ad_userdef_proc_parameter.ad_userdef_proc_parameter_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_userdef_proc_parameter.ad_userdef_proc_parameter_isdisplayed_check` | `isdisplayed = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_userdef_proc_parameter.ad_userdef_proc_parameter_isrange_check` | `isrange = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_FIELDGROUP](../../../source/data-model/ad/ad_fieldgroup.md) | ad_userdef_proc_parameter.ad_fieldgroup_id → ad_fieldgroup.ad_fieldgroup_id | NO ACTION |
| [AD_PROCESS_PARA](../../../source/data-model/ad/ad_process_para.md) | ad_userdef_proc_parameter.ad_process_para_id → ad_process_para.ad_process_para_id | NO ACTION |
| [AD_REFERENCE](../../../source/data-model/ad/ad_reference.md) | ad_userdef_proc_parameter.ad_reference_id → ad_reference.ad_reference_id | NO ACTION |
| [AD_USERDEF_PROC](../../../source/data-model/ad/ad_userdef_proc.md) | ad_userdef_proc_parameter.ad_userdef_proc_id → ad_userdef_proc.ad_userdef_proc_id | NO ACTION |
| [AD_USERDEF_PROC](../../../source/data-model/ad/ad_userdef_proc.md) | ad_userdef_proc_parameter.AD_UserDef_Proc_ID → ad_userdef_proc.ad_userdef_proc_id |  |
| [AD_VAL_RULE](../../../source/data-model/ad/ad_val_rule.md) | ad_userdef_proc_parameter.ad_val_rule_id → ad_val_rule.ad_val_rule_id | NO ACTION |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  AD_FIELDGROUP ||--o{ AD_USERDEF_PROC_PARAMETER : ""
  AD_PROCESS_PARA ||--o{ AD_USERDEF_PROC_PARAMETER : ""
  AD_REFERENCE ||--o{ AD_USERDEF_PROC_PARAMETER : ""
  AD_USERDEF_PROC ||--o{ AD_USERDEF_PROC_PARAMETER : ""
  AD_VAL_RULE ||--o{ AD_USERDEF_PROC_PARAMETER : ""
```

## Codes

The values the application's code names for 2 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `ISDISPLAYED` | `N` | No |
| `ISDISPLAYED` | `Y` | Yes |
| `ISMANDATORY` | `N` | No |
| `ISMANDATORY` | `Y` | Yes |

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

## Schema history

98 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2021-10-05T17:00 | i8.2z | `create_index` |  | IDEMPIERE-4985 |
| 2021-10-05T17:00 | i8.2z | `create_index` |  | IDEMPIERE-4985 |
| 2021-07-23T02:28 | i8.2z | `add_constraint` |  | IDEMPIERE-1994 |
| 2021-07-23T02:28 | i8.2z | `add_constraint` |  | IDEMPIERE-1994 |
| 2021-07-23T02:28 | i8.2z | `add_column` | AD_FieldGroup_ID | IDEMPIERE-1994 |
| 2021-07-23T02:28 | i8.2z | `add_column` | AD_FieldGroup_ID | IDEMPIERE-1994 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | DEFAULTVALUE | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | VALUEMAX | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | DISPLAYLOGIC | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | MANDATORYLOGIC | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | HELP | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | DESCRIPTION | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | VFORMAT | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | VALUEMIN | IDEMPIERE-3862 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.ad_userdef_proc_parameter.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
