---
title: "M_STORAGEONHAND"
order: 117
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.236166
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# M_STORAGEONHAND

Area [M](../../../source/data-model/m/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_M_StorageOnHand`, access level 3 - Client - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `datelastinventory` | timestamp without time zone |  |  | Date Last Inventory Count |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `m_attributesetinstance_id` | numeric(10,0) | PK | yes | Attribute Set Instance | [M_ATTRIBUTESETINSTANCE](../../../source/data-model/m/m_attributesetinstance.md) |  |  |
| `m_locator_id` | numeric(10,0) | PK | yes | Locator | [M_LOCATOR](../../../source/data-model/m/m_locator.md) |  |  |
| `m_product_id` | numeric(10,0) | PK | yes | Product | [M_PRODUCT](../../../source/data-model/m/m_product.md) |  |  |
| `qtyonhand` | numeric |  | yes | On Hand Quantity |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `m_storageonhand_uu` | character varying(36) |  |  | M_StorageOnHand_UU |  |  |  |
| `datematerialpolicy` | timestamp without time zone | PK | yes | Date  Material Policy |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `m_storageonhand.m_storageonhand_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [M_ATTRIBUTESETINSTANCE](../../../source/data-model/m/m_attributesetinstance.md) | m_storageonhand.m_attributesetinstance_id → m_attributesetinstance.m_attributesetinstance_id | NO ACTION |
| [M_LOCATOR](../../../source/data-model/m/m_locator.md) | m_storageonhand.m_locator_id → m_locator.m_locator_id | NO ACTION |
| [M_PRODUCT](../../../source/data-model/m/m_product.md) | m_storageonhand.m_product_id → m_product.m_product_id | NO ACTION |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  M_ATTRIBUTESETINSTANCE ||--o{ M_STORAGEONHAND : ""
  M_LOCATOR ||--o{ M_STORAGEONHAND : ""
  M_PRODUCT ||--o{ M_STORAGEONHAND : ""
```

## How it changes

- updates: **raw_sql_skips_updated**
- deletes: **deleted_by_app, purged**
- change log: **unknown**
- evidence: 14 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base` | read, update, delete |  |  |
| component | `org.adempiere.base.process` | read, insert, update, delete |  |  |
| component | `org.adempiere.ui.zk` | read |  |  |
| routine | [BOMQTYONHAND](../../../source/logic/bomqtyonhand.md) | read |  |  |
| routine | [BOMQTYONHANDFORRESERVATION](../../../source/logic/bomqtyonhandforreservation.md) | read |  |  |
| routine | [BOMQtyOnHand](../../../source/logic/bomqtyonhand.md) | read |  |  |
| routine | [BOMQtyOnHandForReservation](../../../source/logic/bomqtyonhandforreservation.md) | read |  |  |
| routine | `m_product_stock_v` | read |  |  |
| routine | `m_product_substituterelated_v` | read |  |  |
| routine | `m_storage` | read |  |  |

## Schema history

39 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | M_STORAGEONHAND_UU | IDEMPIERE-3862 |
| 2014-05-02T10:09 | i2.0 | `modify_column` | updated | IDEMPIERE-709 |
| 2014-05-02T10:09 | i2.0 | `modify_column` | created | IDEMPIERE-709 |
| 2014-04-17T15:00 | i2.0 | `modify_column` | updated | IDEMPIERE-709 |
| 2014-04-17T15:00 | i2.0 | `modify_column` | updated | IDEMPIERE-709 |
| 2014-04-17T15:00 | i2.0 | `modify_column` | created | IDEMPIERE-709 |
| 2014-04-17T15:00 | i2.0 | `modify_column` | updated | IDEMPIERE-709 |
| 2014-04-17T15:00 | i2.0 | `modify_column` | created | IDEMPIERE-709 |
| 2014-04-17T15:00 | i2.0 | `modify_column` | created | IDEMPIERE-709 |
| 2013-10-14T12:46 | i1.0z | `modify_column` | DateMaterialPolicy | IDEMPIERE-386 |
| 2013-10-14T12:46 | i1.0z | `drop_constraint` |  | IDEMPIERE-386 |

## Notes

<!-- ekos:manual id="table.m_storageonhand.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
