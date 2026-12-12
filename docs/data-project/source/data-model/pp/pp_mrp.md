---
title: "PP_MRP"
order: 3
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.10e968
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# PP_MRP

Area [PP](../../../source/data-model/pp/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.eevolution.model.X_PP_MRP`, access level 3 - Client - Org.

## Columns

41 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `name` | Name | character varying(120) |  |  |  | Alphanumeric identifier of the entity |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `c_bpartner_id` | Business Partner | numeric(10,0) | → [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) |  |  | Identifies a Business Partner |
| `c_orderline_id` | Sales Order Line | numeric(10,0) | → [C_ORDERLINE](../../../source/data-model/c/c_orderline.md) |  |  | Sales Order Line |
| `c_order_id` | Order | numeric(10,0) | → [C_ORDER](../../../source/data-model/c/c_order.md) |  |  | Order |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `statement_timestamp()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `dateconfirm` | Date Confirm | timestamp without time zone |  |  |  | Date Confirm of this Order |
| `datefinishschedule` | Date Finish Schedule | timestamp without time zone |  |  |  | Scheduled Finish date for this Order |
| `dateordered` | Date Ordered | timestamp without time zone |  | yes |  | Date of Order |
| `datepromised` | Date Promised | timestamp without time zone |  | yes |  | Date Order was promised |
| `datesimulation` | Date Simulation | timestamp without time zone |  |  |  | Simulation date for this Material Plan |
| `datestart` | Date Start | timestamp without time zone |  |  |  | Date Start for this Order |
| `datestartschedule` | Date Start Schedule | timestamp without time zone |  |  |  | Scheduled start date for this Order |
| `description` | Description | character varying(1020) |  |  |  | Optional short description of the record |
| `docstatus` | Document Status | character varying(2) |  |  | `??` Unknown, `AP` Approved, `CL` Closed, [9 more](#codes) | The current status of the document |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system |
| `isavailable` | Available | character(1) |  |  | `Y` yes, `N` no | Resource is available |
| `m_forecastline_id` | Forecast Line | numeric(10,0) | → [M_FORECASTLINE](../../../source/data-model/m/m_forecastline.md) |  |  | Forecast Line |
| `m_forecast_id` | Forecast | numeric(10,0) | → [M_FORECAST](../../../source/data-model/m/m_forecast.md) |  |  | Material Forecast |
| `m_product_id` | Product | numeric(10,0) | → [M_PRODUCT](../../../source/data-model/m/m_product.md) |  |  | Product, Service, Item |
| `m_requisitionline_id` | Requisition Line | numeric(10,0) | → [M_REQUISITIONLINE](../../../source/data-model/m/m_requisitionline.md) |  |  | Material Requisition Line |
| `m_requisition_id` | Requisition | numeric(10,0) | → [M_REQUISITION](../../../source/data-model/m/m_requisition.md) |  |  | Material Requisition |
| `m_warehouse_id` | Warehouse | numeric(10,0) | → [M_WAREHOUSE](../../../source/data-model/m/m_warehouse.md) | yes |  | Storage Warehouse and Service Point |
| `pp_mrp_id` | Material Requirement Planning | numeric(10,0) | PK | yes |  | MRP ID |
| `pp_order_bomline_id` | Manufacturing Order BOM Line | numeric(10,0) | → [PP_ORDER_BOMLINE](../../../source/data-model/pp/pp_order_bomline.md) |  |  | Manufacturing Order BOM Line |
| `pp_order_id` | Manufacturing Order | numeric(10,0) | → [PP_ORDER](../../../source/data-model/pp/pp_order.md) |  |  | Manufacturing Order |
| `planner_id` | Planner | numeric(10,0) | → [AD_USER](../../../source/data-model/ad/ad_user.md) |  |  | Planner |
| `priority` | Priority | character varying(10) |  |  |  | Indicates if this request is of a high, medium or low priority. |
| `qty` | Quantity | numeric |  |  |  | Quantity |
| `s_resource_id` | Resource | numeric(10,0) | → [S_RESOURCE](../../../source/data-model/s/s_resource.md) |  |  | Resource |
| `ordertype` | Order Type | character varying(3) |  |  | `DOO` Distribution Order, `FCT` Forecast, `MOP` Manufacturing Order, [4 more](#codes) | Type of Order: MRP records grouped by source (Sales Order, Purchase Order, Distribution Order, Requisition) |
| `typemrp` | MRP Type | character(1) |  |  | `D` Demand, `S` Supply | MRP Type determines whether a record is demand or supply |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `statement_timestamp()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `value` | Search Key | character varying(80) |  | yes |  | Search key for the record in the format required - must be unique |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `version` | Version | numeric |  |  |  | Version of the table definition |
| `dd_order_id` | Distribution Order | numeric(10,0) | → [DD_ORDER](../../../source/data-model/dd/dd_order.md) |  |  | Distribution Order |
| `dd_orderline_id` | Distribution Order Line | numeric(10,0) | → [DD_ORDERLINE](../../../source/data-model/dd/dd_orderline.md) |  |  | Distribution Order Line |
| `pp_mrp_uu` | PP_MRP_UU | character varying(36) |  |  |  | PP_MRP_UU; default `NULL::character varying` |

## Check constraints

| name | expression |
|---|---|
| `pp_mrp.pp_mrp_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `pp_mrp.pp_mrp_isavailable_check` | `isavailable = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

on delete: NO ACTION (all 15 rows).

| table | columns |
|---|---|
| [AD_USER](../../../source/data-model/ad/ad_user.md) | pp_mrp.planner_id → ad_user.ad_user_id |
| [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) | pp_mrp.c_bpartner_id → c_bpartner.c_bpartner_id |
| [C_ORDER](../../../source/data-model/c/c_order.md) | pp_mrp.c_order_id → c_order.c_order_id |
| [C_ORDERLINE](../../../source/data-model/c/c_orderline.md) | pp_mrp.c_orderline_id → c_orderline.c_orderline_id |
| [DD_ORDER](../../../source/data-model/dd/dd_order.md) | pp_mrp.dd_order_id → dd_order.dd_order_id |
| [DD_ORDERLINE](../../../source/data-model/dd/dd_orderline.md) | pp_mrp.dd_orderline_id → dd_orderline.dd_orderline_id |
| [M_FORECAST](../../../source/data-model/m/m_forecast.md) | pp_mrp.m_forecast_id → m_forecast.m_forecast_id |
| [M_FORECASTLINE](../../../source/data-model/m/m_forecastline.md) | pp_mrp.m_forecastline_id → m_forecastline.m_forecastline_id |
| [M_PRODUCT](../../../source/data-model/m/m_product.md) | pp_mrp.m_product_id → m_product.m_product_id |
| [M_REQUISITION](../../../source/data-model/m/m_requisition.md) | pp_mrp.m_requisition_id → m_requisition.m_requisition_id |
| [M_REQUISITIONLINE](../../../source/data-model/m/m_requisitionline.md) | pp_mrp.m_requisitionline_id → m_requisitionline.m_requisitionline_id |
| [M_WAREHOUSE](../../../source/data-model/m/m_warehouse.md) | pp_mrp.m_warehouse_id → m_warehouse.m_warehouse_id |
| [PP_ORDER](../../../source/data-model/pp/pp_order.md) | pp_mrp.pp_order_id → pp_order.pp_order_id |
| [PP_ORDER_BOMLINE](../../../source/data-model/pp/pp_order_bomline.md) | pp_mrp.pp_order_bomline_id → pp_order_bomline.pp_order_bomline_id |
| [S_RESOURCE](../../../source/data-model/s/s_resource.md) | pp_mrp.s_resource_id → s_resource.s_resource_id |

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

## Codes

The values the application's code names for 3 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `DOCSTATUS` | `??` | Unknown |
| `DOCSTATUS` | `AP` | Approved |
| `DOCSTATUS` | `CL` | Closed |
| `DOCSTATUS` | `CO` | Completed |
| `DOCSTATUS` | `DR` | Drafted |
| `DOCSTATUS` | `IN` | Invalid |
| `DOCSTATUS` | `IP` | In Progress |
| `DOCSTATUS` | `NA` | Not Approved |
| `DOCSTATUS` | `RE` | Reversed |
| `DOCSTATUS` | `VO` | Voided |
| `DOCSTATUS` | `WC` | Waiting Confirmation |
| `DOCSTATUS` | `WP` | Waiting Payment |
| `ORDERTYPE` | `DOO` | Distribution Order |
| `ORDERTYPE` | `FCT` | Forecast |
| `ORDERTYPE` | `MOP` | Manufacturing Order |
| `ORDERTYPE` | `POO` | Purchase Order |
| `ORDERTYPE` | `POR` | Material Requisition |
| `ORDERTYPE` | `SOO` | Sales Order |
| `ORDERTYPE` | `STK` | Safety Stock |
| `TYPEMRP` | `D` | Demand |
| `TYPEMRP` | `S` | Supply |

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

| applied | release | operation | tickets |
|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.pp_mrp.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
