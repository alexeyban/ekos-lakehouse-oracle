---
title: "M_SHIPPER"
order: 105
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.fa8934
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# M_SHIPPER

Area [M](../../../source/data-model/m/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_M_Shipper`, access level 3 - Client - Org.

## Columns

14 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | notes |
|---|---|---|---|---|---|
| `m_shipper_id` | Shipper | numeric(10,0) | PK | yes | Method or manner of product delivery |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes | User who updated this records |
| `c_bpartner_id` | Business Partner | numeric(10,0) | → [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) |  | Identifies a Business Partner |
| `m_shipper_uu` | M_Shipper_UU | character varying(36) |  |  | M_Shipper_UU; default `NULL::character varying` |
| `m_shippingprocessor_id` | Shipping Processor | numeric(10,0) | → [M_SHIPPINGPROCESSOR](../../../source/data-model/m/m_shippingprocessor.md) |  | Shipping Processor; default `NULL::numeric` |
| `m_shippercfg_id` | Shipper Configuration | numeric(10,0) | → [M_SHIPPERCFG](../../../source/data-model/m/m_shippercfg.md) |  | Shipper Configuration; default `NULL::numeric` |
| `createfrom` | Create lines from | character(1) |  |  | Process which will generate a new document lines based on an existing document; default `NULL::bpchar` |
| `name` | Name | character varying(60) |  | yes | Alphanumeric identifier of the entity; default `NULL::character varying` |

values is given for 1 of 14 rows only: `isactive` (`Y` yes, `N` no).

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

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.m_shipper.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
