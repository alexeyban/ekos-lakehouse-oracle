---
title: "M_ATTRIBUTE"
order: 1
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.9805a8
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# M_ATTRIBUTE

Area [M](../../../source/data-model/m/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_M_Attribute`, access level 7 - System - Client - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `m_attribute_id` | numeric(10,0) | PK | yes | Attribute |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `name` | character varying(60) |  | yes | Name |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `ismandatory` | character(1) |  | yes | Mandatory |  |  |  |
| `isinstanceattribute` | character(1) |  | yes | Instance Attribute |  |  |  |
| `m_attributesearch_id` | numeric(10,0) |  |  | Attribute Search | [M_ATTRIBUTESEARCH](../../../source/data-model/m/m_attributesearch.md) |  |  |
| `attributevaluetype` | character(1) |  | yes | Attribute Value Type |  |  |  |
| `m_attribute_uu` | character varying(36) |  |  | M_Attribute_UU |  |  |  |
| `dateformat` | character varying(20) |  |  | Date Format |  |  |  |
| `ad_reference_id` | numeric(10,0) |  |  | Reference | [AD_REFERENCE](../../../source/data-model/ad/ad_reference.md) |  |  |
| `ad_reference_value_id` | numeric(10,0) |  |  | Reference Key | [AD_REFERENCE](../../../source/data-model/ad/ad_reference.md) |  |  |
| `ad_val_rule_id` | numeric(10,0) |  |  | Dynamic Validation | [AD_VAL_RULE](../../../source/data-model/ad/ad_val_rule.md) |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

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
| component | `org.adempiere.ui.zk` | read |  |  |
| routine | [ProductAttribute](../../../source/logic/productattribute.md) | read |  |  |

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

## Notes

<!-- ekos:manual id="table.m_attribute.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
