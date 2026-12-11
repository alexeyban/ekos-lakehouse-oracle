---
title: "M_PERPETUALINV"
order: 64
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.d60b65
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# M_PERPETUALINV

Area [M](../../../source/data-model/m/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_M_PerpetualInv`, access level 3 - Client - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `m_perpetualinv_id` | numeric(10,0) | PK | yes | Perpetual Inventory |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `name` | character varying(60) |  | yes | Name |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `noinventorycount` | numeric(10,0) |  | yes | Number of Inventory counts |  |  |  |
| `noproductcount` | numeric(10,0) |  | yes | Number of Product counts |  |  |  |
| `counthighmovement` | character(1) |  | yes | Count high turnover items |  |  |  |
| `processing` | character(1) |  |  | Process Now |  |  |  |
| `datelastrun` | timestamp without time zone |  |  | Date Last Run |  |  |  |
| `datenextrun` | timestamp without time zone |  | yes | Date Next Run |  |  |  |
| `numberofruns` | numeric(10,0) |  | yes | Number of runs |  |  |  |
| `m_product_category_id` | numeric(10,0) |  |  | Product Category | [M_PRODUCT_CATEGORY](../../../source/data-model/m/m_product_category.md) |  |  |
| `m_warehouse_id` | numeric(10,0) |  |  | Warehouse | [M_WAREHOUSE](../../../source/data-model/m/m_warehouse.md) |  |  |
| `m_perpetualinv_uu` | character varying(36) |  |  | M_PerpetualInv_UU |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `m_perpetualinv.m_perpetualinv_counthighmovement_check` | `counthighmovement = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `m_perpetualinv.m_perpetualinv_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [M_PRODUCT_CATEGORY](../../../source/data-model/m/m_product_category.md) | m_perpetualinv.m_product_category_id → m_product_category.m_product_category_id | NO ACTION |
| [M_WAREHOUSE](../../../source/data-model/m/m_warehouse.md) | m_perpetualinv.m_warehouse_id → m_warehouse.m_warehouse_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [M_INVENTORY](../../../source/data-model/m/m_inventory.md) | m_inventory.m_perpetualinv_id → m_perpetualinv.m_perpetualinv_id | NO ACTION |

```mermaid
erDiagram
  M_PERPETUALINV ||--o{ M_INVENTORY : ""
  M_PRODUCT_CATEGORY ||--o{ M_PERPETUALINV : ""
  M_WAREHOUSE ||--o{ M_PERPETUALINV : ""
```

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Schema history

17 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | M_PERPETUALINV_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | DESCRIPTION | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_2_tmp | IDEMPIERE-3862 |

## Notes

<!-- ekos:manual id="table.m_perpetualinv.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
