---
title: "M_ATTRIBUTEINSTANCE"
order: 2
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.821a2e
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# M_ATTRIBUTEINSTANCE

Area [M](../../../source/data-model/m/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_M_AttributeInstance`, access level 3 - Client - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `m_attributesetinstance_id` | numeric(10,0) | PK | yes | Attribute Set Instance | [M_ATTRIBUTESETINSTANCE](../../../source/data-model/m/m_attributesetinstance.md) |  |  |
| `m_attribute_id` | numeric(10,0) | PK | yes | Attribute | [M_ATTRIBUTE](../../../source/data-model/m/m_attribute.md) |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `m_attributevalue_id` | numeric(10,0) |  |  | Attribute Value | [M_ATTRIBUTEVALUE](../../../source/data-model/m/m_attributevalue.md) |  |  |
| `value` | character varying(255) |  |  | Search Key |  |  |  |
| `valuenumber` | numeric |  |  | Value |  |  |  |
| `m_attributeinstance_uu` | character varying(36) |  |  | M_AttributeInstance_UU |  |  |  |
| `valuedate` | timestamp without time zone |  |  | Value Date |  |  |  |
| `valuemultipleselection` | character varying(255) |  |  | Value Multiple Selection |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `m_attributeinstance.m_attributeinstance_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [M_ATTRIBUTE](../../../source/data-model/m/m_attribute.md) | m_attributeinstance.m_attribute_id → m_attribute.m_attribute_id | NO ACTION |
| [M_ATTRIBUTESETINSTANCE](../../../source/data-model/m/m_attributesetinstance.md) | m_attributeinstance.m_attributesetinstance_id → m_attributesetinstance.m_attributesetinstance_id | CASCADE |
| [M_ATTRIBUTEVALUE](../../../source/data-model/m/m_attributevalue.md) | m_attributeinstance.m_attributevalue_id → m_attributevalue.m_attributevalue_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [M_ATTRIBUTEINSTANCELINE](../../../source/data-model/m/m_attributeinstanceline.md) | m_attributeinstanceline.m_attributeinstance_uu → m_attributeinstance.m_attributeinstance_uu | CASCADE |

```mermaid
erDiagram
  M_ATTRIBUTE ||--o{ M_ATTRIBUTEINSTANCE : ""
  M_ATTRIBUTEINSTANCE ||--o{ M_ATTRIBUTEINSTANCELINE : ""
  M_ATTRIBUTESETINSTANCE ||--o{ M_ATTRIBUTEINSTANCE : ""
  M_ATTRIBUTEVALUE ||--o{ M_ATTRIBUTEINSTANCE : ""
```

## How it changes

- updates: **po_only**
- deletes: **deleted_by_cascade**
- change log: **unknown**
- evidence: 1 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base` | read |  |  |
| component | `org.adempiere.ui.zk` | read |  |  |
| routine | [ProductAttribute](../../../source/logic/productattribute.md) | read |  |  |

## Schema history

20 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2024-02-26T15:06 | iD12 | `modify_column` | Value | IDEMPIERE-5859 |
| 2024-02-26T15:06 | iD12 | `modify_column` | Value | IDEMPIERE-5859 |
| 2024-02-26T10:25 | iD12 | `add_column` | ValueMultipleSelection | IDEMPIERE-5859 |
| 2024-02-26T10:25 | iD12 | `add_column` | ValueMultipleSelection | IDEMPIERE-5859 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | M_ATTRIBUTEINSTANCE_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |

## Notes

<!-- ekos:manual id="table.m_attributeinstance.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
