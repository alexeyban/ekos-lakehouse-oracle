---
title: "M_REPLENISH"
order: 96
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.a03566
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# M_REPLENISH

Area [M](../../../source/data-model/m/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_M_Replenish`, access level 3 - Client - Org.

## Columns

16 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `m_product_id` | Product | numeric(10,0) | PK → [M_PRODUCT](../../../source/data-model/m/m_product.md) | yes |  | Product, Service, Item |
| `m_warehouse_id` | Warehouse | numeric(10,0) | PK → [M_WAREHOUSE](../../../source/data-model/m/m_warehouse.md) | yes |  | Storage Warehouse and Service Point |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `replenishtype` | Replenish Type | character(1) |  | yes | `0` Manual, `1` Reorder below Minimum Level, `2` Maintain Maximum Level, [1 more](#codes) | Method for re-ordering a product |
| `level_min` | Minimum Level | numeric |  | yes |  | Minimum Inventory level for this product; default `0` |
| `level_max` | Maximum Level | numeric |  | yes |  | Maximum Inventory level for this product; default `0` |
| `m_warehousesource_id` | Source Warehouse | numeric(10,0) | → [M_WAREHOUSE](../../../source/data-model/m/m_warehouse.md) (code) |  |  | Optional Warehouse to replenish from |
| `m_locator_id` | Locator | numeric(10,0) | → [M_LOCATOR](../../../source/data-model/m/m_locator.md) |  |  | Warehouse Locator |
| `m_replenish_uu` | M_Replenish_UU | character varying(36) |  |  |  | M_Replenish_UU; default `NULL::character varying` |
| `qtybatchsize` | Qty Batch Size | numeric |  |  |  | Qty Batch Size |

## Check constraints

| name | expression |
|---|---|
| `m_replenish.m_replenish_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [M_LOCATOR](../../../source/data-model/m/m_locator.md) | m_replenish.m_locator_id → m_locator.m_locator_id | NO ACTION |
| [M_PRODUCT](../../../source/data-model/m/m_product.md) | m_replenish.m_product_id → m_product.m_product_id | CASCADE |
| [M_WAREHOUSE](../../../source/data-model/m/m_warehouse.md) | m_replenish.m_warehouse_id → m_warehouse.m_warehouse_id | CASCADE |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  M_LOCATOR ||--o{ M_REPLENISH : ""
  M_PRODUCT ||--o{ M_REPLENISH : ""
  M_WAREHOUSE ||--o{ M_REPLENISH : ""
```

## Codes

The values the application's code names for 1 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `REPLENISHTYPE` | `0` | Manual |
| `REPLENISHTYPE` | `1` | Reorder below Minimum Level |
| `REPLENISHTYPE` | `2` | Maintain Maximum Level |
| `REPLENISHTYPE` | `9` | Custom |

## How it changes

- updates: **raw_sql_skips_updated**
- deletes: **deleted_by_cascade**
- change log: **unknown**
- evidence: 5 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base.process` | read, update |  |  |
| component | `org.adempiere.base` | read |  |  |

## Schema history

13 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | M_REPLENISH_UU | IDEMPIERE-3862 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.m_replenish.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
