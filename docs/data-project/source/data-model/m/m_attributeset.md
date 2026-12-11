---
title: "M_ATTRIBUTESET"
order: 5
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.2688b5
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# M_ATTRIBUTESET

Area [M](../../../source/data-model/m/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_M_AttributeSet`, access level 7 - System - Client - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `m_attributeset_id` | numeric(10,0) | PK | yes | Attribute Set |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `name` | character varying(60) |  | yes | Name |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `isserno` | character(1) |  | yes | Serial No |  |  |  |
| `m_sernoctl_id` | numeric(10,0) |  |  | Serial No Control | [M_SERNOCTL](../../../source/data-model/m/m_sernoctl.md) |  |  |
| `islot` | character(1) |  | yes | Lot |  |  |  |
| `m_lotctl_id` | numeric(10,0) |  |  | Lot Control | [M_LOTCTL](../../../source/data-model/m/m_lotctl.md) |  |  |
| `isguaranteedate` | character(1) |  | yes | Guarantee Date |  |  |  |
| `guaranteedays` | numeric(10,0) |  |  | Guarantee Days |  |  |  |
| `isinstanceattribute` | character(1) |  | yes | Instance Attribute |  |  |  |
| `mandatorytype` | character(1) |  | yes | Mandatory Type |  |  |  |
| `isguaranteedatemandatory` | character(1) |  | yes | Mandatory Guarantee Date |  |  |  |
| `islotmandatory` | character(1) |  | yes | Mandatory Lot |  |  |  |
| `issernomandatory` | character(1) |  | yes | Mandatory Serial No |  |  |  |
| `sernocharsoverwrite` | character(1) |  |  | Ser No Char Start Overwrite |  |  |  |
| `lotcharsoverwrite` | character(1) |  |  | Lot Char Start Overwrite |  |  |  |
| `lotchareoverwrite` | character(1) |  |  | Lot Char End Overwrite |  |  |  |
| `sernochareoverwrite` | character(1) |  |  | Ser No Char End Overwrite |  |  |  |
| `m_attributeset_uu` | character varying(36) |  |  | M_AttributeSet_UU |  |  |  |
| `useguaranteedateformpolicy` | character(1) |  |  | Use Guarantee Date for Material Policy |  |  |  |
| `isautogeneratelot` | character(1) |  |  | Is Auto Generate Lot |  |  |  |
| `m_attributeset_type` | character varying(3) |  |  | Attribute Set Type |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `m_attributeset.m_attributeset_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `m_attributeset.m_attributeset_isautogeneratelot_check` | `isautogeneratelot = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `m_attributeset.m_attributeset_isguaranteedate_check` | `isguaranteedate = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `m_attributeset.m_attributeset_islot_check` | `islot = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `m_attributeset.m_attributeset_isserno_check` | `isserno = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `m_attributeset.m_attributeset_useguaranteedateformpolicy_check` | `useguaranteedateformpolicy = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [M_LOTCTL](../../../source/data-model/m/m_lotctl.md) | m_attributeset.m_lotctl_id → m_lotctl.m_lotctl_id | NO ACTION |
| [M_SERNOCTL](../../../source/data-model/m/m_sernoctl.md) | m_attributeset.m_sernoctl_id → m_sernoctl.m_sernoctl_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| `I_PRODUCT` | i_product.m_attributeset_id → m_attributeset.m_attributeset_id | SET NULL |
| [M_ATTRIBUTESETEXCLUDE](../../../source/data-model/m/m_attributesetexclude.md) | m_attributesetexclude.m_attributeset_id → m_attributeset.m_attributeset_id | NO ACTION |
| [M_ATTRIBUTESETINSTANCE](../../../source/data-model/m/m_attributesetinstance.md) | m_attributesetinstance.m_attributeset_id → m_attributeset.m_attributeset_id | NO ACTION |
| [M_ATTRIBUTEUSE](../../../source/data-model/m/m_attributeuse.md) | m_attributeuse.m_attributeset_id → m_attributeset.m_attributeset_id | NO ACTION |
| [M_PRODUCT](../../../source/data-model/m/m_product.md) | m_product.m_attributeset_id → m_attributeset.m_attributeset_id | CASCADE |
| [QM_SPECIFICATION](../../../source/data-model/qm/qm_specification.md) | qm_specification.m_attributeset_id → m_attributeset.m_attributeset_id | NO ACTION |

```mermaid
erDiagram
  M_ATTRIBUTESET ||--o{ I_PRODUCT : ""
  M_ATTRIBUTESET ||--o{ M_ATTRIBUTESETEXCLUDE : ""
  M_ATTRIBUTESET ||--o{ M_ATTRIBUTESETINSTANCE : ""
  M_ATTRIBUTESET ||--o{ M_ATTRIBUTEUSE : ""
  M_ATTRIBUTESET ||--o{ M_PRODUCT : ""
  M_ATTRIBUTESET ||--o{ QM_SPECIFICATION : ""
  M_LOTCTL ||--o{ M_ATTRIBUTESET : ""
  M_SERNOCTL ||--o{ M_ATTRIBUTESET : ""
```

## How it changes

- updates: **raw_sql_skips_updated**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 5 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base` | read, update |  |  |
| component | `org.adempiere.base.process` | read |  |  |
| component | `org.adempiere.ui.zk` | read |  |  |
| routine | [ProductAttribute](../../../source/logic/productattribute.md) | read |  |  |
| routine | [productAttribute](../../../source/logic/productattribute.md) | read |  |  |
| routine | `rv_warehouseprice` | read |  |  |

## Schema history

31 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2024-07-23T16:30 | iD13 | `add_column` | EntityType | IDEMPIERE-4224 |
| 2024-07-23T16:30 | iD13 | `add_constraint` |  | IDEMPIERE-4224 |
| 2024-07-23T16:30 | iD13 | `add_constraint` |  | IDEMPIERE-4224 |
| 2024-07-23T16:30 | iD13 | `add_column` | EntityType | IDEMPIERE-4224 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2020-11-12T09:40 | i8.1z | `modify_column` | SERNOCHAREOVERWRITE | IDEMPIERE-3862 |
| 2020-11-12T09:40 | i8.1z | `modify_column` | SERNOCHARSOVERWRITE | IDEMPIERE-3862 |
| 2020-11-12T09:40 | i8.1z | `modify_column` | LOTCHAREOVERWRITE | IDEMPIERE-3862 |
| 2020-11-12T09:40 | i8.1z | `modify_column` | LOTCHARSOVERWRITE | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_2_tmp | IDEMPIERE-3862 |

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `model_column_missing` | `columns.EntityType` | unexplained |
| `mandatory_but_nullable` | `columns.M_AttributeSet_Type.nullable` | unexplained |

## Notes

<!-- ekos:manual id="table.m_attributeset.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
