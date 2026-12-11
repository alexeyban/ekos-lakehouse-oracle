---
title: "AD_USERDEF_PROC_PARAMETER"
order: 219
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.1004bc
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# AD_USERDEF_PROC_PARAMETER

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_UserDef_Proc_Parameter`, access level 6 - System - Client.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `ad_userdef_proc_parameter_id` | numeric(10,0) | PK | yes | AD_UserDef_Proc_Parameter_ID |  |  |  |
| `ad_userdef_proc_parameter_uu` | character varying(36) |  |  | AD_UserDef_Proc_Parameter_UU |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `ad_userdef_proc_id` | numeric(10,0) |  | yes | User defined Process | [AD_USERDEF_PROC](../../../source/data-model/ad/ad_userdef_proc.md) |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `help` | character varying(2000) |  |  | Comment/Help |  |  |  |
| `isdisplayed` | character(1) |  |  | Displayed |  |  |  |
| `displaylogic` | character varying(2000) |  |  | Display Logic |  |  |  |
| `defaultvalue` | character varying(2000) |  |  | Default Logic |  |  |  |
| `ad_process_para_id` | numeric(10,0) |  | yes | Process Parameter | [AD_PROCESS_PARA](../../../source/data-model/ad/ad_process_para.md) |  |  |
| `name` | character varying(60) |  |  | Name |  |  |  |
| `readonlylogic` | character varying(2000) |  |  | Read Only Logic |  |  |  |
| `mandatorylogic` | character varying(2000) |  |  | Mandatory Logic |  |  |  |
| `ad_reference_id` | numeric(10,0) |  |  | Reference | [AD_REFERENCE](../../../source/data-model/ad/ad_reference.md) |  |  |
| `ad_reference_value_id` | numeric(10,0) |  |  | Reference Key | [AD_REFERENCE](../../../source/data-model/ad/ad_reference.md) |  |  |
| `ad_val_rule_id` | numeric(10,0) |  |  | Dynamic Validation | [AD_VAL_RULE](../../../source/data-model/ad/ad_val_rule.md) |  |  |
| `defaultvalue2` | character varying(2000) |  |  | Default Logic 2 |  |  |  |
| `placeholder` | character varying(255) |  |  | Placeholder |  |  |  |
| `placeholder2` | character varying(255) |  |  | Placeholder2 |  |  |  |
| `isrange` | character(1) |  |  | Range |  |  |  |
| `ismandatory` | character(1) |  |  | Mandatory |  |  |  |
| `valuemin` | character varying(20) |  |  | Min. Value |  |  |  |
| `valuemax` | character varying(20) |  |  | Max. Value |  |  |  |
| `seqno` | numeric(10,0) |  |  | Sequence |  |  |  |
| `vformat` | character varying(40) |  |  | Value Format |  |  |  |
| `ad_fieldgroup_id` | numeric(10,0) |  |  | Field Group | [AD_FIELDGROUP](../../../source/data-model/ad/ad_fieldgroup.md) |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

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

## Notes

<!-- ekos:manual id="table.ad_userdef_proc_parameter.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
