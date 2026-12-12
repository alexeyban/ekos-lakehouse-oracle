---
title: "M_ATTRIBUTE"
order: 1
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.b4b62d
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# M_ATTRIBUTE

Area [M](../../../source/data-model/m/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_M_Attribute`, access level 7 - System - Client - Org.

## Columns

19 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `m_attribute_id` | Attribute | numeric(10,0) | PK | yes |  | Product Attribute |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `name` | Name | character varying(60) |  | yes |  | Alphanumeric identifier of the entity |
| `description` | Description | character varying(255) |  |  |  | Optional short description of the record |
| `ismandatory` | Mandatory | character(1) |  | yes | `Y` yes, `N` no | Data entry is required in this column; default `'N'::bpchar` |
| `isinstanceattribute` | Instance Attribute | character(1) |  | yes | `Y` yes, `N` no | The product attribute is specific to the instance (like Serial No, Lot or Guarantee Date); default `'N'::bpchar` |
| `m_attributesearch_id` | Attribute Search | numeric(10,0) | → [M_ATTRIBUTESEARCH](../../../source/data-model/m/m_attributesearch.md) |  |  | Common Search Attribute |
| `attributevaluetype` | Attribute Value Type | character(1) |  | yes | `C` Chosen Multiple Selection List, `D` Date, `L` List, [3 more](#codes) | Type of Attribute Value; default `'S'::bpchar` |
| `m_attribute_uu` | M_Attribute_UU | character varying(36) |  |  |  | M_Attribute_UU; default `NULL::character varying` |
| `dateformat` | Date Format | character varying(20) |  |  |  | Date format used in the input format; default `NULL::character varying` |
| `ad_reference_id` | Reference | numeric(10,0) | → [AD_REFERENCE](../../../source/data-model/ad/ad_reference.md) |  |  | System Reference and Validation; default `NULL::numeric` |
| `ad_reference_value_id` | Reference Key | numeric(10,0) | → [AD_REFERENCE](../../../source/data-model/ad/ad_reference.md) (code) |  |  | Required to specify, if data type is Table or List; default `NULL::numeric` |
| `ad_val_rule_id` | Dynamic Validation | numeric(10,0) | → [AD_VAL_RULE](../../../source/data-model/ad/ad_val_rule.md) |  |  | Dynamic Validation Rule; default `NULL::numeric` |

## Check constraints

| name | expression |
|---|---|
| `m_attribute.m_attribute_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `m_attribute.m_attribute_isinstanceattribute_check` | `isinstanceattribute = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `m_attribute.m_attribute_ismandatory_check` | `ismandatory = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_REFERENCE](../../../source/data-model/ad/ad_reference.md) | m_attribute.ad_reference_id → ad_reference.ad_reference_id | NO ACTION |
| [AD_VAL_RULE](../../../source/data-model/ad/ad_val_rule.md) | m_attribute.ad_val_rule_id → ad_val_rule.ad_val_rule_id | NO ACTION |
| [M_ATTRIBUTESEARCH](../../../source/data-model/m/m_attributesearch.md) | m_attribute.m_attributesearch_id → m_attributesearch.m_attributesearch_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [M_ATTRIBUTEINSTANCE](../../../source/data-model/m/m_attributeinstance.md) | m_attributeinstance.m_attribute_id → m_attribute.m_attribute_id | NO ACTION |
| [M_ATTRIBUTEUSE](../../../source/data-model/m/m_attributeuse.md) | m_attributeuse.m_attribute_id → m_attribute.m_attribute_id | NO ACTION |
| [M_ATTRIBUTEVALUE](../../../source/data-model/m/m_attributevalue.md) | m_attributevalue.m_attribute_id → m_attribute.m_attribute_id | CASCADE |
| [QM_SPECIFICATIONLINE](../../../source/data-model/qm/qm_specificationline.md) | qm_specificationline.m_attribute_id → m_attribute.m_attribute_id | NO ACTION |

```mermaid
erDiagram
  AD_REFERENCE ||--o{ M_ATTRIBUTE : ""
  AD_VAL_RULE ||--o{ M_ATTRIBUTE : ""
  M_ATTRIBUTE ||--o{ M_ATTRIBUTEINSTANCE : ""
  M_ATTRIBUTE ||--o{ M_ATTRIBUTEUSE : ""
  M_ATTRIBUTE ||--o{ M_ATTRIBUTEVALUE : ""
  M_ATTRIBUTE ||--o{ QM_SPECIFICATIONLINE : ""
  M_ATTRIBUTESEARCH ||--o{ M_ATTRIBUTE : ""
```

## Codes

The values the application's code names for 1 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `ATTRIBUTEVALUETYPE` | `C` | Chosen Multiple Selection List |
| `ATTRIBUTEVALUETYPE` | `D` | Date |
| `ATTRIBUTEVALUETYPE` | `L` | List |
| `ATTRIBUTEVALUETYPE` | `N` | Number |
| `ATTRIBUTEVALUETYPE` | `R` | Reference |
| `ATTRIBUTEVALUETYPE` | `S` | String (max 40) |

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared |
|---|---|---|
| component | `org.adempiere.base` | read |
| component | `org.adempiere.ui.zk` | read |
| routine | [ProductAttribute](../../../source/logic/productattribute.md) | read |

## Schema history

36 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2024-07-23T16:30 | iD13 | `add_column` | EntityType | IDEMPIERE-4224 |
| 2024-07-23T16:30 | iD13 | `add_column` | DefaultValue | IDEMPIERE-4224 |
| 2024-07-23T16:30 | iD13 | `add_constraint` |  | IDEMPIERE-4224 |
| 2024-07-23T16:30 | iD13 | `add_column` | DefaultValue | IDEMPIERE-4224 |
| 2024-07-23T16:30 | iD13 | `add_constraint` |  | IDEMPIERE-4224 |
| 2024-07-23T16:30 | iD13 | `add_column` | EntityType | IDEMPIERE-4224 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | DESCRIPTION | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_2_tmp | IDEMPIERE-3862 |

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `model_column_missing` | `columns.DefaultValue` | unexplained |
| `model_column_missing` | `columns.EntityType` | unexplained |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.m_attribute.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
