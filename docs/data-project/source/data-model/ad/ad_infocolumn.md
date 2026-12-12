---
title: "AD_INFOCOLUMN"
order: 63
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.da70d4
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# AD_INFOCOLUMN

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_InfoColumn`, access level 4 - System.

## Columns

41 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `ad_infocolumn_id` | Info Column | numeric(10,0) | PK | yes |  | Info Window Column |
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
| `ad_infowindow_id` | Info Window | numeric(10,0) | → [AD_INFOWINDOW](../../../source/data-model/ad/ad_infowindow.md) | yes |  | Info and search/select Window |
| `entitytype` | Entity Type | character varying(40) | → [AD_ENTITYTYPE](../../../source/data-model/ad/ad_entitytype.md) | yes |  | Dictionary Entity Type; Determines ownership and synchronization; default `'D'::character varying` |
| `selectclause` | Sql SELECT | character varying(2000) |  | yes |  | SQL SELECT clause |
| `seqno` | Sequence | numeric(10,0) |  | yes |  | Method of ordering records; lowest number comes first; default `0` |
| `isdisplayed` | Displayed | character(1) |  | yes | `Y` yes, `N` no | Determines, if this field is displayed; default `'Y'::bpchar` |
| `isquerycriteria` | Query Criteria | character(1) |  | yes | `Y` yes, `N` no | The column is also used as a query criteria; default `'N'::bpchar` |
| `ad_element_id` | System Element | numeric(10,0) | → [AD_ELEMENT](../../../source/data-model/ad/ad_element.md) |  |  | System Element enables the central maintenance of column description and help. |
| `ad_reference_id` | Reference | numeric(10,0) | → [AD_REFERENCE](../../../source/data-model/ad/ad_reference.md) | yes |  | System Reference and Validation |
| `ad_infocolumn_uu` | AD_InfoColumn_UU | character varying(36) |  |  |  | AD_InfoColumn_UU; default `NULL::character varying` |
| `ad_reference_value_id` | Reference Key | numeric(10,0) | → [AD_REFERENCE](../../../source/data-model/ad/ad_reference.md) (code) |  |  | Required to specify, if data type is Table or List; default `NULL::numeric` |
| `ad_val_rule_id` | Dynamic Validation | numeric(10,0) | → [AD_VAL_RULE](../../../source/data-model/ad/ad_val_rule.md) |  |  | Dynamic Validation Rule; default `NULL::numeric` |
| `iscentrallymaintained` | Centrally maintained | character(1) |  | yes | `Y` yes, `N` no | Information maintained in System Element table; default `'Y'::bpchar` |
| `displaylogic` | Display Logic | character varying(2000) |  |  |  | If the Field is displayed, the result determines if the field is actually displayed; default `NULL::character varying` |
| `columnname` | DB Column Name | character varying(63) |  | yes |  | Name of the column in the database |
| `queryoperator` | Query Operator | character varying(10) |  |  | `!=` !=, `<` &lt;, `<=` &lt;=, [5 more](#codes) | Operator for database query; default `NULL::character varying` |
| `queryfunction` | Query Function | character varying(255) |  |  |  | Database function for query; default `NULL::character varying` |
| `isidentifier` | Identifier | character(1) |  | yes | `Y` yes, `N` no | This column is part of the record identifier; default `'N'::bpchar` |
| `seqnoselection` | Selection Column Sequence | numeric(10,0) |  |  |  | Selection Column Sequence; default `(0)::numeric` |
| `defaultvalue` | Default Logic | character varying(2000) |  |  |  | Default value hierarchy, separated by ;; default `NULL::character varying` |
| `ismandatory` | Mandatory | character(1) |  | yes | `Y` yes, `N` no | Data entry is required in this column; default `'N'::bpchar` |
| `iskey` | Key column | character(1) |  |  | `Y` yes, `N` no | This column is the key in this table; default `NULL::bpchar` |
| `isreadonly` | Read Only | character(1) |  | yes | `Y` yes, `N` no | Field is read only; default `'Y'::bpchar` |
| `placeholder` | Placeholder | character varying(255) |  |  |  | Placeholder; default `NULL::character varying` |
| `inputfieldvalidation` | Input field validation | character varying(2000) |  |  |  | Input field validation query; default `NULL::character varying` |
| `ad_fieldstyle_id` | Field Style | numeric(10,0) | → [AD_STYLE](../../../source/data-model/ad/ad_style.md) |  |  | Field CSS Style; default `NULL::numeric` |
| `isautocomplete` | Auto complete | character(1) |  | yes | `Y` yes, `N` no | Automatic completion for text fields; default `'N'::bpchar` |
| `isqueryafterchange` | Query After Change | character(1) |  | yes | `Y` yes, `N` no | Issues a query request after the user has made changes to the field; default `'N'::bpchar` |
| `isrange` | Range | character(1) |  | yes | `Y` yes, `N` no | The parameter is a range of values; default `'N'::bpchar` |
| `defaultvalue2` | Default Logic 2 | character varying(2000) |  |  |  | Default value hierarchy, separated by ;; default `NULL::character varying` |
| `placeholder2` | Placeholder2 | character varying(255) |  |  |  | Placeholder2; default `NULL::character varying` |

## Check constraints

| name | expression |
|---|---|
| `ad_infocolumn.ad_infocolumn_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_infocolumn.ad_infocolumn_isautocomplete_check` | `isautocomplete = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_infocolumn.ad_infocolumn_iscentrallymaintained_check` | `iscentrallymaintained = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_infocolumn.ad_infocolumn_isdisplayed_check` | `isdisplayed = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_infocolumn.ad_infocolumn_isidentifier_check` | `isidentifier = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_infocolumn.ad_infocolumn_iskey_check` | `iskey = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_infocolumn.ad_infocolumn_ismandatory_check` | `ismandatory = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_infocolumn.ad_infocolumn_isqueryafterchange_check` | `isqueryafterchange = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_infocolumn.ad_infocolumn_isquerycriteria_check` | `isquerycriteria = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_infocolumn.ad_infocolumn_isrange_check` | `isrange = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_infocolumn.ad_infocolumn_isreadonly_check` | `isreadonly = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_ELEMENT](../../../source/data-model/ad/ad_element.md) | ad_infocolumn.ad_element_id → ad_element.ad_element_id | NO ACTION |
| [AD_ENTITYTYPE](../../../source/data-model/ad/ad_entitytype.md) | ad_infocolumn.entitytype → ad_entitytype.entitytype | NO ACTION |
| [AD_INFOWINDOW](../../../source/data-model/ad/ad_infowindow.md) | ad_infocolumn.ad_infowindow_id → ad_infowindow.ad_infowindow_id | CASCADE |
| [AD_REFERENCE](../../../source/data-model/ad/ad_reference.md) | ad_infocolumn.ad_reference_id → ad_reference.ad_reference_id | NO ACTION |
| [AD_STYLE](../../../source/data-model/ad/ad_style.md) | ad_infocolumn.ad_fieldstyle_id → ad_style.ad_style_id | NO ACTION |
| [AD_VAL_RULE](../../../source/data-model/ad/ad_val_rule.md) | ad_infocolumn.ad_val_rule_id → ad_val_rule.ad_val_rule_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [AD_INFOCOLUMN_TRL](../../../source/data-model/ad/ad_infocolumn_trl.md) | ad_infocolumn_trl.ad_infocolumn_id → ad_infocolumn.ad_infocolumn_id | CASCADE |
| [AD_INFOPROCESS](../../../source/data-model/ad/ad_infoprocess.md) | ad_infoprocess.ad_infocolumn_id → ad_infocolumn.ad_infocolumn_id | NO ACTION |
| [AD_INFORELATED](../../../source/data-model/ad/ad_inforelated.md) | ad_inforelated.parentrelatedcolumn_id → ad_infocolumn.ad_infocolumn_id | NO ACTION |
| [AD_USERDEF_INFO_COLUMN](../../../source/data-model/ad/ad_userdef_info_column.md) | ad_userdef_info_column.ad_infocolumn_id → ad_infocolumn.ad_infocolumn_id | NO ACTION |

```mermaid
erDiagram
  AD_ELEMENT ||--o{ AD_INFOCOLUMN : ""
  AD_ENTITYTYPE ||--o{ AD_INFOCOLUMN : ""
  AD_INFOCOLUMN ||--o{ AD_INFOCOLUMN_TRL : ""
  AD_INFOCOLUMN ||--o{ AD_INFOPROCESS : ""
  AD_INFOCOLUMN ||--o{ AD_INFORELATED : ""
  AD_INFOCOLUMN ||--o{ AD_USERDEF_INFO_COLUMN : ""
  AD_INFOWINDOW ||--o{ AD_INFOCOLUMN : ""
  AD_REFERENCE ||--o{ AD_INFOCOLUMN : ""
  AD_STYLE ||--o{ AD_INFOCOLUMN : ""
  AD_VAL_RULE ||--o{ AD_INFOCOLUMN : ""
```

## Codes

The values the application's code names for 1 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `QUERYOPERATOR` | `!=` | != |
| `QUERYOPERATOR` | `<` | &lt; |
| `QUERYOPERATOR` | `<=` | &lt;= |
| `QUERYOPERATOR` | `=` | = |
| `QUERYOPERATOR` | `>` | &gt; |
| `QUERYOPERATOR` | `>=` | &gt;= |
| `QUERYOPERATOR` | `LIKE` | Full Like |
| `QUERYOPERATOR` | `Like` | Like |

## How it changes

- updates: **raw_sql_skips_updated**
- deletes: **deleted_by_cascade**
- change log: **unknown**
- evidence: 3 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared |
|---|---|---|
| component | `org.adempiere.base` | read, update |
| component | `org.adempiere.base.process` | read, update |
| component | `org.adempiere.pipo.handlers` | read |

## Schema history

105 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2024-04-03T12:26 | iD11 | `modify_column` | ColumnName | IDEMPIERE-6064 |
| 2024-04-03T12:26 | iD11 | `modify_column` | ColumnName | IDEMPIERE-6064 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2022-10-31T15:29 | iD10 | `add_column` | DefaultValue2 | IDEMPIERE-5467 |
| 2022-10-31T15:29 | iD10 | `add_column` | IsRange | IDEMPIERE-5467 |
| 2022-10-31T15:29 | iD10 | `add_column` | IsRange | IDEMPIERE-5467 |
| 2022-10-31T15:29 | iD10 | `add_column` | Placeholder2 | IDEMPIERE-5467 |
| 2022-10-31T15:29 | iD10 | `add_column` | Placeholder2 | IDEMPIERE-5467 |
| 2022-10-31T15:29 | iD10 | `add_column` | DefaultValue2 | IDEMPIERE-5467 |
| 2022-09-14T12:37 | i9 | `add_column` | IsQueryAfterChange | IDEMPIERE-5396 |
| 2022-09-14T12:37 | i9 | `add_column` | IsQueryAfterChange | IDEMPIERE-5396 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.ad_infocolumn.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
