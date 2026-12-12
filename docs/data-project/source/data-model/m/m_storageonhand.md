---
title: "M_STORAGEONHAND"
order: 117
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.4b0287
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# M_STORAGEONHAND

Area [M](../../../source/data-model/m/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_M_StorageOnHand`, access level 3 - Client - Org.

## Columns

14 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | notes |
|---|---|---|---|---|---|
| `ad_client_id` | Tenant | numeric(10,0) |  | yes | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes | Organizational entity within tenant |
| `created` | Created | timestamp without time zone |  | yes | Date this record was created; default `statement_timestamp()` |
| `createdby` | Created By | numeric(10,0) |  | yes | User who created this records |
| `datelastinventory` | Date Last Inventory Count | timestamp without time zone |  |  | Date of Last Inventory Count |
| `isactive` | Active | character(1) |  | yes | The record is active in the system; default `'Y'::bpchar` |
| `m_attributesetinstance_id` | Attribute Set Instance | numeric(10,0) | PK → [M_ATTRIBUTESETINSTANCE](../../../source/data-model/m/m_attributesetinstance.md) | yes | Product Attribute Set Instance |
| `m_locator_id` | Locator | numeric(10,0) | PK → [M_LOCATOR](../../../source/data-model/m/m_locator.md) | yes | Warehouse Locator |
| `m_product_id` | Product | numeric(10,0) | PK → [M_PRODUCT](../../../source/data-model/m/m_product.md) | yes | Product, Service, Item |
| `qtyonhand` | On Hand Quantity | numeric |  | yes | On Hand Quantity |
| `updated` | Updated | timestamp without time zone |  | yes | Date this record was updated; default `statement_timestamp()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes | User who updated this records |
| `m_storageonhand_uu` | M_StorageOnHand_UU | character varying(36) |  |  | M_StorageOnHand_UU; default `NULL::character varying` |
| `datematerialpolicy` | Date  Material Policy | timestamp without time zone | PK | yes | Time used for LIFO and FIFO Material Policy |

values is given for 1 of 14 rows only: `isactive` (`Y` yes, `N` no).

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

| actor | name | declared |
|---|---|---|
| component | `org.adempiere.base` | read, update, delete |
| component | `org.adempiere.base.process` | read, insert, update, delete |
| component | `org.adempiere.ui.zk` | read |
| routine | [BOMQTYONHAND](../../../source/logic/bomqtyonhand.md) | read |
| routine | [BOMQTYONHANDFORRESERVATION](../../../source/logic/bomqtyonhandforreservation.md) | read |
| routine | [BOMQtyOnHand](../../../source/logic/bomqtyonhand.md) | read |
| routine | [BOMQtyOnHandForReservation](../../../source/logic/bomqtyonhandforreservation.md) | read |
| routine | `m_product_stock_v` | read |
| routine | `m_product_substituterelated_v` | read |
| routine | `m_storage` | read |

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

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.m_storageonhand.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
