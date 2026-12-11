---
title: "AD_USERDEF_INFO_COLUMN"
order: 216
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.728484
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# AD_USERDEF_INFO_COLUMN

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_UserDef_Info_Column`, access level 6 - System - Client.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `ad_userdef_info_column_id` | numeric(10,0) | PK | yes | User defined Info Column |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `ad_infocolumn_id` | numeric(10,0) |  | yes | Info Column | [AD_INFOCOLUMN](../../../source/data-model/ad/ad_infocolumn.md) |  |  |
| `name` | character varying(60) |  |  | Name |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `help` | character varying(2000) |  |  | Comment/Help |  |  |  |
| `ad_userdef_info_column_uu` | character varying(36) |  |  | AD_UserDef_Info_Column_UU |  |  |  |
| `seqno` | numeric(10,0) |  |  | Sequence |  |  |  |
| `isdisplayed` | character(1) |  |  | Displayed |  |  |  |
| `isquerycriteria` | character(1) |  |  | Query Criteria |  |  |  |
| `ad_reference_id` | numeric(10,0) |  |  | Reference | [AD_REFERENCE](../../../source/data-model/ad/ad_reference.md) |  |  |
| `ad_reference_value_id` | numeric(10,0) |  |  | Reference Key | [AD_REFERENCE](../../../source/data-model/ad/ad_reference.md) |  |  |
| `ad_val_rule_id` | numeric(10,0) |  |  | Dynamic Validation | [AD_VAL_RULE](../../../source/data-model/ad/ad_val_rule.md) |  |  |
| `displaylogic` | character varying(2000) |  |  | Display Logic |  |  |  |
| `queryoperator` | character varying(10) |  |  | Query Operator |  |  |  |
| `queryfunction` | character varying(2000) |  |  | Query Function |  |  |  |
| `seqnoselection` | numeric(10,0) |  |  | Selection Column Sequence |  |  |  |
| `defaultvalue` | character varying(2000) |  |  | Default Logic |  |  |  |
| `ismandatory` | character(1) |  |  | Mandatory |  |  |  |
| `isreadonly` | character(1) |  |  | Read Only |  |  |  |
| `placeholder` | character varying(255) |  |  | Placeholder |  |  |  |
| `inputfieldvalidation` | character varying(2000) |  |  | Input field validation |  |  |  |
| `ad_fieldstyle_id` | numeric(10,0) |  |  | Field Style | [AD_STYLE](../../../source/data-model/ad/ad_style.md) |  |  |
| `isautocomplete` | character(1) |  |  | Auto complete |  |  |  |
| `ad_userdef_info_id` | numeric(10,0) |  | yes | User defined Info Window | [AD_USERDEF_INFO](../../../source/data-model/ad/ad_userdef_info.md) |  |  |
| `isqueryafterchange` | character(1) |  |  | Query After Change |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `ad_userdef_info_column.ad_userdef_info_column_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_INFOCOLUMN](../../../source/data-model/ad/ad_infocolumn.md) | ad_userdef_info_column.ad_infocolumn_id → ad_infocolumn.ad_infocolumn_id | NO ACTION |
| [AD_REFERENCE](../../../source/data-model/ad/ad_reference.md) | ad_userdef_info_column.ad_reference_id → ad_reference.ad_reference_id | NO ACTION |
| [AD_STYLE](../../../source/data-model/ad/ad_style.md) | ad_userdef_info_column.ad_fieldstyle_id → ad_style.ad_style_id | NO ACTION |
| [AD_USERDEF_INFO](../../../source/data-model/ad/ad_userdef_info.md) | ad_userdef_info_column.ad_userdef_info_id → ad_userdef_info.ad_userdef_info_id | NO ACTION |
| [AD_USERDEF_INFO](../../../source/data-model/ad/ad_userdef_info.md) | ad_userdef_info_column.AD_UserDef_Info_ID → ad_userdef_info.ad_userdef_info_id |  |
| [AD_VAL_RULE](../../../source/data-model/ad/ad_val_rule.md) | ad_userdef_info_column.ad_val_rule_id → ad_val_rule.ad_val_rule_id | NO ACTION |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  AD_INFOCOLUMN ||--o{ AD_USERDEF_INFO_COLUMN : ""
  AD_REFERENCE ||--o{ AD_USERDEF_INFO_COLUMN : ""
  AD_STYLE ||--o{ AD_USERDEF_INFO_COLUMN : ""
  AD_USERDEF_INFO ||--o{ AD_USERDEF_INFO_COLUMN : ""
  AD_VAL_RULE ||--o{ AD_USERDEF_INFO_COLUMN : ""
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

84 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2022-09-14T12:37 | i9 | `add_column` | IsQueryAfterChange | IDEMPIERE-5396 |
| 2022-09-14T12:37 | i9 | `add_column` | IsQueryAfterChange | IDEMPIERE-5396 |
| 2021-10-05T17:00 | i8.2z | `create_index` |  | IDEMPIERE-4985 |
| 2021-10-05T17:00 | i8.2z | `create_index` |  | IDEMPIERE-4985 |
| 2020-09-29T07:30 | i7.1z | `add_column` | IsActive | IDEMPIERE-4459 |
| 2020-09-29T07:30 | i7.1z | `add_column` | AD_Org_ID | IDEMPIERE-4459 |
| 2020-09-29T07:30 | i7.1z | `add_column` | IsMandatory | IDEMPIERE-4459 |
| 2020-09-29T07:30 | i7.1z | `add_column` | Help | IDEMPIERE-4459 |
| 2020-09-29T07:30 | i7.1z | `add_column` | AD_Reference_Value_ID | IDEMPIERE-4459 |
| 2020-09-29T07:30 | i7.1z | `add_column` | AD_InfoColumn_ID | IDEMPIERE-4459 |
| 2020-09-29T07:30 | i7.1z | `add_column` | AD_UserDef_Info_Column_UU | IDEMPIERE-4459 |
| 2020-09-29T07:30 | i7.1z | `add_column` | AD_UserDef_Info_ID | IDEMPIERE-4459 |
| 2020-09-29T07:30 | i7.1z | `add_column` | QueryOperator | IDEMPIERE-4459 |
| 2020-09-29T07:30 | i7.1z | `add_column` | QueryFunction | IDEMPIERE-4459 |
| 2020-09-29T07:30 | i7.1z | `add_column` | DisplayLogic | IDEMPIERE-4459 |

## Notes

<!-- ekos:manual id="table.ad_userdef_info_column.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
