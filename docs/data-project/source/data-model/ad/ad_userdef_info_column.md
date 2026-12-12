---
title: "AD_USERDEF_INFO_COLUMN"
order: 216
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.9adf4a
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# AD_USERDEF_INFO_COLUMN

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_UserDef_Info_Column`, access level 6 - System - Client.

## Columns

32 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `ad_userdef_info_column_id` | User defined Info Column | numeric(10,0) | PK | yes |  | User defined Info Column |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `statement_timestamp()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `statement_timestamp()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `ad_infocolumn_id` | Info Column | numeric(10,0) | → [AD_INFOCOLUMN](../../../source/data-model/ad/ad_infocolumn.md) | yes |  | Info Window Column |
| `name` | Name | character varying(60) |  |  |  | Alphanumeric identifier of the entity; default `NULL::character varying` |
| `description` | Description | character varying(255) |  |  |  | Optional short description of the record; default `NULL::character varying` |
| `help` | Comment/Help | character varying(2000) |  |  |  | Comment or Hint; default `NULL::character varying` |
| `ad_userdef_info_column_uu` | AD_UserDef_Info_Column_UU | character varying(36) |  |  |  | AD_UserDef_Info_Column_UU; default `NULL::character varying` |
| `seqno` | Sequence | numeric(10,0) |  |  |  | Method of ordering records; lowest number comes first |
| `isdisplayed` | Displayed | character(1) |  |  | `N` No, `Y` Yes | Determines, if this field is displayed; default `NULL::bpchar` |
| `isquerycriteria` | Query Criteria | character(1) |  |  | `N` No, `Y` Yes | The column is also used as a query criteria; default `NULL::bpchar` |
| `ad_reference_id` | Reference | numeric(10,0) | → [AD_REFERENCE](../../../source/data-model/ad/ad_reference.md) |  |  | System Reference and Validation; default `NULL::numeric` |
| `ad_reference_value_id` | Reference Key | numeric(10,0) | → [AD_REFERENCE](../../../source/data-model/ad/ad_reference.md) (code) |  |  | Required to specify, if data type is Table or List; default `NULL::numeric` |
| `ad_val_rule_id` | Dynamic Validation | numeric(10,0) | → [AD_VAL_RULE](../../../source/data-model/ad/ad_val_rule.md) |  |  | Dynamic Validation Rule; default `NULL::numeric` |
| `displaylogic` | Display Logic | character varying(2000) |  |  |  | If the Field is displayed, the result determines if the field is actually displayed; default `NULL::character varying` |
| `queryoperator` | Query Operator | character varying(10) |  |  | `!=` !=, `<` &lt;, `<=` &lt;=, [5 more](#codes) | Operator for database query; default `NULL::character varying` |
| `queryfunction` | Query Function | character varying(2000) |  |  |  | Database function for query; default `NULL::character varying` |
| `seqnoselection` | Selection Column Sequence | numeric(10,0) |  |  |  | Selection Column Sequence; default `'0'::numeric` |
| `defaultvalue` | Default Logic | character varying(2000) |  |  |  | Default value hierarchy, separated by ;; default `NULL::character varying` |
| `ismandatory` | Mandatory | character(1) |  |  | `N` No, `Y` Yes | Data entry is required in this column; default `NULL::bpchar` |
| `isreadonly` | Read Only | character(1) |  |  | `N` No, `Y` Yes | Field is read only; default `NULL::bpchar` |
| `placeholder` | Placeholder | character varying(255) |  |  |  | Placeholder; default `NULL::character varying` |
| `inputfieldvalidation` | Input field validation | character varying(2000) |  |  |  | Input field validation query; default `NULL::character varying` |
| `ad_fieldstyle_id` | Field Style | numeric(10,0) | → [AD_STYLE](../../../source/data-model/ad/ad_style.md) |  |  | Field CSS Style; default `NULL::numeric` |
| `isautocomplete` | Auto complete | character(1) |  |  | `N` No, `Y` Yes | Automatic completion for text fields; default `NULL::bpchar` |
| `ad_userdef_info_id` | User defined Info Window | numeric(10,0) | → [AD_USERDEF_INFO](../../../source/data-model/ad/ad_userdef_info.md) | yes |  | User defined Info Window |
| `isqueryafterchange` | Query After Change | character(1) |  |  | `N` No, `Y` Yes | Issues a query request after the user has made changes to the field; default `NULL::bpchar` |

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

## Codes

The values the application's code names for 7 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `ISAUTOCOMPLETE` | `N` | No |
| `ISAUTOCOMPLETE` | `Y` | Yes |
| `ISDISPLAYED` | `N` | No |
| `ISDISPLAYED` | `Y` | Yes |
| `ISMANDATORY` | `N` | No |
| `ISMANDATORY` | `Y` | Yes |
| `ISQUERYAFTERCHANGE` | `N` | No |
| `ISQUERYAFTERCHANGE` | `Y` | Yes |
| `ISQUERYCRITERIA` | `N` | No |
| `ISQUERYCRITERIA` | `Y` | Yes |
| `ISREADONLY` | `N` | No |
| `ISREADONLY` | `Y` | Yes |
| `QUERYOPERATOR` | `!=` | != |
| `QUERYOPERATOR` | `<` | &lt; |
| `QUERYOPERATOR` | `<=` | &lt;= |
| `QUERYOPERATOR` | `=` | = |
| `QUERYOPERATOR` | `>` | &gt; |
| `QUERYOPERATOR` | `>=` | &gt;= |
| `QUERYOPERATOR` | `LIKE` | Full Like |
| `QUERYOPERATOR` | `Like` | Like |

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

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.ad_userdef_info_column.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
