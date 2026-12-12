---
title: "M_ATTRIBUTESET"
order: 5
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.f0a494
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# M_ATTRIBUTESET

Area [M](../../../source/data-model/m/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_M_AttributeSet`, access level 7 - System - Client - Org.

## Columns

29 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `m_attributeset_id` | Attribute Set | numeric(10,0) | PK | yes |  | Product Attribute Set |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `name` | Name | character varying(60) |  | yes |  | Alphanumeric identifier of the entity |
| `description` | Description | character varying(255) |  |  |  | Optional short description of the record |
| `isserno` | Serial No | character(1) |  | yes | `Y` yes, `N` no | The product instances have Serial Numbers; default `'Y'::bpchar` |
| `m_sernoctl_id` | Serial No Control | numeric(10,0) | → [M_SERNOCTL](../../../source/data-model/m/m_sernoctl.md) |  |  | Product Serial Number Control |
| `islot` | Lot | character(1) |  | yes | `Y` yes, `N` no | The product instances have a Lot Number; default `'Y'::bpchar` |
| `m_lotctl_id` | Lot Control | numeric(10,0) | → [M_LOTCTL](../../../source/data-model/m/m_lotctl.md) |  |  | Product Lot Control |
| `isguaranteedate` | Guarantee Date | character(1) |  | yes | `Y` yes, `N` no | Product has Guarantee or Expiry Date; default `'N'::bpchar` |
| `guaranteedays` | Guarantee Days | numeric(10,0) |  |  |  | Number of days the product is guaranteed or available |
| `isinstanceattribute` | Instance Attribute | character(1) |  | yes | `Y` yes, `N` no | The product attribute is specific to the instance (like Serial No, Lot or Guarantee Date); default `'N'::bpchar` |
| `mandatorytype` | Mandatory Type | character(1) |  | yes | `N` Not Mandatory, `S` When Shipping, `Y` Always Mandatory | The specification of a Product Attribute Instance is mandatory; default `'N'::bpchar` |
| `isguaranteedatemandatory` | Mandatory Guarantee Date | character(1) |  | yes | `Y` yes, `N` no | The entry of a Guarantee Date is mandatory when creating a Product Instance; default `'N'::bpchar` |
| `islotmandatory` | Mandatory Lot | character(1) |  | yes | `Y` yes, `N` no | The entry of Lot info is mandatory when creating a Product Instance; default `'N'::bpchar` |
| `issernomandatory` | Mandatory Serial No | character(1) |  | yes | `Y` yes, `N` no | The entry of a Serial No is mandatory when creating a Product Instance; default `'N'::bpchar` |
| `sernocharsoverwrite` | Ser No Char Start Overwrite | character(1) |  |  |  | Serial Number Start Indicator overwrite - default # |
| `lotcharsoverwrite` | Lot Char Start Overwrite | character(1) |  |  |  | Lot/Batch Start Indicator overwrite - default « |
| `lotchareoverwrite` | Lot Char End Overwrite | character(1) |  |  |  | Lot/Batch End Indicator overwrite - default » |
| `sernochareoverwrite` | Ser No Char End Overwrite | character(1) |  |  |  | Serial Number End Indicator overwrite - default empty |
| `m_attributeset_uu` | M_AttributeSet_UU | character varying(36) |  |  |  | M_AttributeSet_UU; default `NULL::character varying` |
| `useguaranteedateformpolicy` | Use Guarantee Date for Material Policy | character(1) |  |  | `Y` yes, `N` no | Use Guarantee Date for Material Policy; default `'N'::bpchar` |
| `isautogeneratelot` | Is Auto Generate Lot | character(1) |  |  | `Y` yes, `N` no | Is Auto Generate Lot; default `'N'::bpchar` |
| `m_attributeset_type` | Attribute Set Type | character varying(3) |  |  | `MMS` Material Management System, `TA` Table Attribute | Attribute Set Type; default `'MMS'::character varying` |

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

## Codes

The values the application's code names for 2 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `M_ATTRIBUTESET_TYPE` | `MMS` | Material Management System |
| `M_ATTRIBUTESET_TYPE` | `TA` | Table Attribute |
| `MANDATORYTYPE` | `N` | Not Mandatory |
| `MANDATORYTYPE` | `S` | When Shipping |
| `MANDATORYTYPE` | `Y` | Always Mandatory |

## How it changes

- updates: **raw_sql_skips_updated**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 5 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared |
|---|---|---|
| component | `org.adempiere.base` | read, update |
| component | `org.adempiere.base.process` | read |
| component | `org.adempiere.ui.zk` | read |
| routine | [ProductAttribute](../../../source/logic/productattribute.md) | read |
| routine | [productAttribute](../../../source/logic/productattribute.md) | read |
| routine | `rv_warehouseprice` | read |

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

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.m_attributeset.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
