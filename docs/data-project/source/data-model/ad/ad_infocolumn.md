---
title: "AD_INFOCOLUMN"
order: 63
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.43fa82
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# AD_INFOCOLUMN

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_InfoColumn`, access level 4 - System.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `ad_infocolumn_id` | numeric(10,0) | PK | yes | Info Column |  |  |  |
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
| `ad_infowindow_id` | numeric(10,0) |  | yes | Info Window | [AD_INFOWINDOW](../../../source/data-model/ad/ad_infowindow.md) |  |  |
| `entitytype` | character varying(40) |  | yes | Entity Type |  |  |  |
| `selectclause` | character varying(2000) |  | yes | Sql SELECT |  |  |  |
| `seqno` | numeric(10,0) |  | yes | Sequence |  |  |  |
| `isdisplayed` | character(1) |  | yes | Displayed |  |  |  |
| `isquerycriteria` | character(1) |  | yes | Query Criteria |  |  |  |
| `ad_element_id` | numeric(10,0) |  |  | System Element | [AD_ELEMENT](../../../source/data-model/ad/ad_element.md) |  |  |
| `ad_reference_id` | numeric(10,0) |  | yes | Reference | [AD_REFERENCE](../../../source/data-model/ad/ad_reference.md) |  |  |
| `ad_infocolumn_uu` | character varying(36) |  |  | AD_InfoColumn_UU |  |  |  |
| `ad_reference_value_id` | numeric(10,0) |  |  | Reference Key | [AD_REFERENCE](../../../source/data-model/ad/ad_reference.md) |  |  |
| `ad_val_rule_id` | numeric(10,0) |  |  | Dynamic Validation | [AD_VAL_RULE](../../../source/data-model/ad/ad_val_rule.md) |  |  |
| `iscentrallymaintained` | character(1) |  | yes | Centrally maintained |  |  |  |
| `displaylogic` | character varying(2000) |  |  | Display Logic |  |  |  |
| `columnname` | character varying(63) |  | yes | DB Column Name |  |  |  |
| `queryoperator` | character varying(10) |  |  | Query Operator |  |  |  |
| `queryfunction` | character varying(255) |  |  | Query Function |  |  |  |
| `isidentifier` | character(1) |  | yes | Identifier |  |  |  |
| `seqnoselection` | numeric(10,0) |  |  | Selection Column Sequence |  |  |  |
| `defaultvalue` | character varying(2000) |  |  | Default Logic |  |  |  |
| `ismandatory` | character(1) |  | yes | Mandatory |  |  |  |
| `iskey` | character(1) |  |  | Key column |  |  |  |
| `isreadonly` | character(1) |  | yes | Read Only |  |  |  |
| `placeholder` | character varying(255) |  |  | Placeholder |  |  |  |
| `inputfieldvalidation` | character varying(2000) |  |  | Input field validation |  |  |  |
| `ad_fieldstyle_id` | numeric(10,0) |  |  | Field Style | [AD_STYLE](../../../source/data-model/ad/ad_style.md) |  |  |
| `isautocomplete` | character(1) |  | yes | Auto complete |  |  |  |
| `isqueryafterchange` | character(1) |  | yes | Query After Change |  |  |  |
| `isrange` | character(1) |  | yes | Range |  |  |  |
| `defaultvalue2` | character varying(2000) |  |  | Default Logic 2 |  |  |  |
| `placeholder2` | character varying(255) |  |  | Placeholder2 |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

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

## How it changes

- updates: **raw_sql_skips_updated**
- deletes: **deleted_by_cascade**
- change log: **unknown**
- evidence: 3 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base` | read, update |  |  |
| component | `org.adempiere.base.process` | read, update |  |  |
| component | `org.adempiere.pipo.handlers` | read |  |  |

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

## Notes

<!-- ekos:manual id="table.ad_infocolumn.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
