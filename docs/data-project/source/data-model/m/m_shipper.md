---
title: "M_SHIPPER"
order: 105
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.2dc3d9
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# M_SHIPPER

Area [M](../../../source/data-model/m/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_M_Shipper`, access level 3 - Client - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `m_shipper_id` | numeric(10,0) | PK | yes | Shipper |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `c_bpartner_id` | numeric(10,0) |  |  | Business Partner | [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) |  |  |
| `m_shipper_uu` | character varying(36) |  |  | M_Shipper_UU |  |  |  |
| `m_shippingprocessor_id` | numeric(10,0) |  |  | Shipping Processor | [M_SHIPPINGPROCESSOR](../../../source/data-model/m/m_shippingprocessor.md) |  |  |
| `m_shippercfg_id` | numeric(10,0) |  |  | Shipper Configuration | [M_SHIPPERCFG](../../../source/data-model/m/m_shippercfg.md) |  |  |
| `createfrom` | character(1) |  |  | Create lines from |  |  |  |
| `name` | character varying(60) |  | yes | Name |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `m_shipper.m_shipper_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) | m_shipper.c_bpartner_id → c_bpartner.c_bpartner_id | NO ACTION |
| [M_SHIPPERCFG](../../../source/data-model/m/m_shippercfg.md) | m_shipper.m_shippercfg_id → m_shippercfg.m_shippercfg_id | NO ACTION |
| [M_SHIPPINGPROCESSOR](../../../source/data-model/m/m_shippingprocessor.md) | m_shipper.m_shippingprocessor_id → m_shippingprocessor.m_shippingprocessor_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [C_ORDER](../../../source/data-model/c/c_order.md) | c_order.m_shipper_id → m_shipper.m_shipper_id | NO ACTION |
| [C_ORDERLINE](../../../source/data-model/c/c_orderline.md) | c_orderline.m_shipper_id → m_shipper.m_shipper_id | NO ACTION |
| [DD_NETWORKDISTRIBUTIONLINE](../../../source/data-model/dd/dd_networkdistributionline.md) | dd_networkdistributionline.m_shipper_id → m_shipper.m_shipper_id | NO ACTION |
| [DD_ORDER](../../../source/data-model/dd/dd_order.md) | dd_order.m_shipper_id → m_shipper.m_shipper_id | NO ACTION |
| [DD_ORDERLINE](../../../source/data-model/dd/dd_orderline.md) | dd_orderline.m_shipper_id → m_shipper.m_shipper_id | NO ACTION |
| `I_MOVEMENT` | i_movement.m_shipper_id → m_shipper.m_shipper_id | NO ACTION |
| `I_ORDER` | i_order.m_shipper_id → m_shipper.m_shipper_id | SET NULL |
| [M_FREIGHT](../../../source/data-model/m/m_freight.md) | m_freight.m_shipper_id → m_shipper.m_shipper_id | NO ACTION |
| [M_INOUT](../../../source/data-model/m/m_inout.md) | m_inout.m_shipper_id → m_shipper.m_shipper_id | NO ACTION |
| [M_MOVEMENT](../../../source/data-model/m/m_movement.md) | m_movement.m_shipper_id → m_shipper.m_shipper_id | NO ACTION |
| [M_PACKAGE](../../../source/data-model/m/m_package.md) | m_package.m_shipper_id → m_shipper.m_shipper_id | NO ACTION |
| [M_SHIPPERLABELS](../../../source/data-model/m/m_shipperlabels.md) | m_shipperlabels.m_shipper_id → m_shipper.m_shipper_id | NO ACTION |
| [M_SHIPPERPACKAGING](../../../source/data-model/m/m_shipperpackaging.md) | m_shipperpackaging.m_shipper_id → m_shipper.m_shipper_id | NO ACTION |
| [M_SHIPPERPICKUPTYPES](../../../source/data-model/m/m_shipperpickuptypes.md) | m_shipperpickuptypes.m_shipper_id → m_shipper.m_shipper_id | NO ACTION |
| [M_SHIPPINGTRANSACTION](../../../source/data-model/m/m_shippingtransaction.md) | m_shippingtransaction.m_shipper_id → m_shipper.m_shipper_id | NO ACTION |

```mermaid
erDiagram
  C_BPARTNER ||--o{ M_SHIPPER : ""
  M_SHIPPER ||--o{ C_ORDER : ""
  M_SHIPPER ||--o{ C_ORDERLINE : ""
  M_SHIPPER ||--o{ DD_NETWORKDISTRIBUTIONLINE : ""
  M_SHIPPER ||--o{ DD_ORDER : ""
  M_SHIPPER ||--o{ DD_ORDERLINE : ""
  M_SHIPPER ||--o{ I_MOVEMENT : ""
  M_SHIPPER ||--o{ I_ORDER : ""
  M_SHIPPER ||--o{ M_FREIGHT : ""
  M_SHIPPER ||--o{ M_INOUT : ""
  M_SHIPPER ||--o{ M_MOVEMENT : ""
  M_SHIPPER ||--o{ M_PACKAGE : ""
  M_SHIPPER ||--o{ M_SHIPPERLABELS : ""
  M_SHIPPER ||--o{ M_SHIPPERPACKAGING : ""
  M_SHIPPER ||--o{ M_SHIPPERPICKUPTYPES : ""
  M_SHIPPER ||--o{ M_SHIPPINGTRANSACTION : ""
  M_SHIPPERCFG ||--o{ M_SHIPPER : ""
  M_SHIPPINGPROCESSOR ||--o{ M_SHIPPER : ""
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

## Schema history

60 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | M_SHIPPER_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2013-04-18T15:26 | i1.0a-i1.0b | `add_constraint` |  |  |
| 2013-04-18T15:26 | i1.0a-i1.0b | `add_constraint` |  |  |
| 2013-04-18T15:26 | i1.0a-i1.0b | `add_constraint` |  |  |

## Notes

<!-- ekos:manual id="table.m_shipper.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
