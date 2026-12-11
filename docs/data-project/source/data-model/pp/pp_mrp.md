---
title: "PP_MRP"
order: 3
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.27a78a
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# PP_MRP

Area [PP](../../../source/data-model/pp/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.eevolution.model.X_PP_MRP`, access level 3 - Client - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `name` | character varying(120) |  |  | Name |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `c_bpartner_id` | numeric(10,0) |  |  | Business Partner | [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) |  |  |
| `c_orderline_id` | numeric(10,0) |  |  | Sales Order Line | [C_ORDERLINE](../../../source/data-model/c/c_orderline.md) |  |  |
| `c_order_id` | numeric(10,0) |  |  | Order | [C_ORDER](../../../source/data-model/c/c_order.md) |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `dateconfirm` | timestamp without time zone |  |  | Date Confirm |  |  |  |
| `datefinishschedule` | timestamp without time zone |  |  | Date Finish Schedule |  |  |  |
| `dateordered` | timestamp without time zone |  | yes | Date Ordered |  |  |  |
| `datepromised` | timestamp without time zone |  | yes | Date Promised |  |  |  |
| `datesimulation` | timestamp without time zone |  |  | Date Simulation |  |  |  |
| `datestart` | timestamp without time zone |  |  | Date Start |  |  |  |
| `datestartschedule` | timestamp without time zone |  |  | Date Start Schedule |  |  |  |
| `description` | character varying(1020) |  |  | Description |  |  |  |
| `docstatus` | character varying(2) |  |  | Document Status |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `isavailable` | character(1) |  |  | Available |  |  |  |
| `m_forecastline_id` | numeric(10,0) |  |  | Forecast Line | [M_FORECASTLINE](../../../source/data-model/m/m_forecastline.md) |  |  |
| `m_forecast_id` | numeric(10,0) |  |  | Forecast | [M_FORECAST](../../../source/data-model/m/m_forecast.md) |  |  |
| `m_product_id` | numeric(10,0) |  |  | Product | [M_PRODUCT](../../../source/data-model/m/m_product.md) |  |  |
| `m_requisitionline_id` | numeric(10,0) |  |  | Requisition Line | [M_REQUISITIONLINE](../../../source/data-model/m/m_requisitionline.md) |  |  |
| `m_requisition_id` | numeric(10,0) |  |  | Requisition | [M_REQUISITION](../../../source/data-model/m/m_requisition.md) |  |  |
| `m_warehouse_id` | numeric(10,0) |  | yes | Warehouse | [M_WAREHOUSE](../../../source/data-model/m/m_warehouse.md) |  |  |
| `pp_mrp_id` | numeric(10,0) | PK | yes | Material Requirement Planning |  |  |  |
| `pp_order_bomline_id` | numeric(10,0) |  |  | Manufacturing Order BOM Line | [PP_ORDER_BOMLINE](../../../source/data-model/pp/pp_order_bomline.md) |  |  |
| `pp_order_id` | numeric(10,0) |  |  | Manufacturing Order | [PP_ORDER](../../../source/data-model/pp/pp_order.md) |  |  |
| `planner_id` | numeric(10,0) |  |  | Planner | [AD_USER](../../../source/data-model/ad/ad_user.md) |  |  |
| `priority` | character varying(10) |  |  | Priority |  |  |  |
| `qty` | numeric |  |  | Quantity |  |  |  |
| `s_resource_id` | numeric(10,0) |  |  | Resource | [S_RESOURCE](../../../source/data-model/s/s_resource.md) |  |  |
| `ordertype` | character varying(3) |  |  | Order Type |  |  |  |
| `typemrp` | character(1) |  |  | MRP Type |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `value` | character varying(80) |  | yes | Search Key |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `version` | numeric |  |  | Version |  |  |  |
| `dd_order_id` | numeric(10,0) |  |  | Distribution Order | [DD_ORDER](../../../source/data-model/dd/dd_order.md) |  |  |
| `dd_orderline_id` | numeric(10,0) |  |  | Distribution Order Line | [DD_ORDERLINE](../../../source/data-model/dd/dd_orderline.md) |  |  |
| `pp_mrp_uu` | character varying(36) |  |  | PP_MRP_UU |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `pp_mrp.pp_mrp_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `pp_mrp.pp_mrp_isavailable_check` | `isavailable = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_USER](../../../source/data-model/ad/ad_user.md) | pp_mrp.planner_id → ad_user.ad_user_id | NO ACTION |
| [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) | pp_mrp.c_bpartner_id → c_bpartner.c_bpartner_id | NO ACTION |
| [C_ORDER](../../../source/data-model/c/c_order.md) | pp_mrp.c_order_id → c_order.c_order_id | NO ACTION |
| [C_ORDERLINE](../../../source/data-model/c/c_orderline.md) | pp_mrp.c_orderline_id → c_orderline.c_orderline_id | NO ACTION |
| [DD_ORDER](../../../source/data-model/dd/dd_order.md) | pp_mrp.dd_order_id → dd_order.dd_order_id | NO ACTION |
| [DD_ORDERLINE](../../../source/data-model/dd/dd_orderline.md) | pp_mrp.dd_orderline_id → dd_orderline.dd_orderline_id | NO ACTION |
| [M_FORECAST](../../../source/data-model/m/m_forecast.md) | pp_mrp.m_forecast_id → m_forecast.m_forecast_id | NO ACTION |
| [M_FORECASTLINE](../../../source/data-model/m/m_forecastline.md) | pp_mrp.m_forecastline_id → m_forecastline.m_forecastline_id | NO ACTION |
| [M_PRODUCT](../../../source/data-model/m/m_product.md) | pp_mrp.m_product_id → m_product.m_product_id | NO ACTION |
| [M_REQUISITION](../../../source/data-model/m/m_requisition.md) | pp_mrp.m_requisition_id → m_requisition.m_requisition_id | NO ACTION |
| [M_REQUISITIONLINE](../../../source/data-model/m/m_requisitionline.md) | pp_mrp.m_requisitionline_id → m_requisitionline.m_requisitionline_id | NO ACTION |
| [M_WAREHOUSE](../../../source/data-model/m/m_warehouse.md) | pp_mrp.m_warehouse_id → m_warehouse.m_warehouse_id | NO ACTION |
| [PP_ORDER](../../../source/data-model/pp/pp_order.md) | pp_mrp.pp_order_id → pp_order.pp_order_id | NO ACTION |
| [PP_ORDER_BOMLINE](../../../source/data-model/pp/pp_order_bomline.md) | pp_mrp.pp_order_bomline_id → pp_order_bomline.pp_order_bomline_id | NO ACTION |
| [S_RESOURCE](../../../source/data-model/s/s_resource.md) | pp_mrp.s_resource_id → s_resource.s_resource_id | NO ACTION |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  AD_USER ||--o{ PP_MRP : ""
  C_BPARTNER ||--o{ PP_MRP : ""
  C_ORDER ||--o{ PP_MRP : ""
  C_ORDERLINE ||--o{ PP_MRP : ""
  DD_ORDER ||--o{ PP_MRP : ""
  DD_ORDERLINE ||--o{ PP_MRP : ""
  M_FORECAST ||--o{ PP_MRP : ""
  M_FORECASTLINE ||--o{ PP_MRP : ""
  M_PRODUCT ||--o{ PP_MRP : ""
  M_REQUISITION ||--o{ PP_MRP : ""
  M_REQUISITIONLINE ||--o{ PP_MRP : ""
  M_WAREHOUSE ||--o{ PP_MRP : ""
  PP_ORDER ||--o{ PP_MRP : ""
  PP_ORDER_BOMLINE ||--o{ PP_MRP : ""
  S_RESOURCE ||--o{ PP_MRP : ""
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
| routine | [documentNo](../../../source/logic/documentno.md) | read |  |  |
| routine | `rv_pp_mrp` | read |  |  |

## Schema history

63 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |

## Notes

<!-- ekos:manual id="table.pp_mrp.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
