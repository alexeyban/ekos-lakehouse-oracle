---
title: "M_FORECASTLINE"
order: 36
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.8639c0
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# M_FORECASTLINE

Area [M](../../../source/data-model/m/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_M_ForecastLine`, access level 3 - Client - Org.

## Columns

17 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | notes |
|---|---|---|---|---|---|
| `m_forecastline_id` | Forecast Line | numeric(10,0) | PK | yes | Forecast Line |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes | User who updated this records |
| `m_forecast_id` | Forecast | numeric(10,0) | → [M_FORECAST](../../../source/data-model/m/m_forecast.md) | yes | Material Forecast |
| `c_period_id` | Period | numeric(10,0) | → [C_PERIOD](../../../source/data-model/c/c_period.md) | yes | Period of the Calendar |
| `qty` | Quantity | numeric |  | yes | Quantity; default `0` |
| `m_product_id` | Product | numeric(10,0) | → [M_PRODUCT](../../../source/data-model/m/m_product.md) | yes | Product, Service, Item |
| `qtycalculated` | Calculated Quantity | numeric |  | yes | Calculated Quantity; default `0` |
| `m_warehouse_id` | Warehouse | numeric(10,0) | → [M_WAREHOUSE](../../../source/data-model/m/m_warehouse.md) | yes | Storage Warehouse and Service Point |
| `datepromised` | Date Promised | timestamp without time zone |  | yes | Date Order was promised |
| `salesrep_id` | Sales Representative | numeric(10,0) | → [AD_USER](../../../source/data-model/ad/ad_user.md) |  | Sales Representative or Company Agent |
| `m_forecastline_uu` | M_ForecastLine_UU | character varying(36) |  |  | M_ForecastLine_UU; default `NULL::character varying` |

values is given for 1 of 17 rows only: `isactive` (`Y` yes, `N` no).

## Check constraints

| name | expression |
|---|---|
| `m_forecastline.m_forecastline_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_USER](../../../source/data-model/ad/ad_user.md) | m_forecastline.salesrep_id → ad_user.ad_user_id | NO ACTION |
| [C_PERIOD](../../../source/data-model/c/c_period.md) | m_forecastline.c_period_id → c_period.c_period_id | NO ACTION |
| [M_FORECAST](../../../source/data-model/m/m_forecast.md) | m_forecastline.m_forecast_id → m_forecast.m_forecast_id | CASCADE |
| [M_PRODUCT](../../../source/data-model/m/m_product.md) | m_forecastline.m_product_id → m_product.m_product_id | CASCADE |
| [M_WAREHOUSE](../../../source/data-model/m/m_warehouse.md) | m_forecastline.m_warehouse_id → m_warehouse.m_warehouse_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| `I_PRODUCTPLANNING` | i_productplanning.m_forecastline_id → m_forecastline.m_forecastline_id | NO ACTION |
| [M_DEMANDDETAIL](../../../source/data-model/m/m_demanddetail.md) | m_demanddetail.m_forecastline_id → m_forecastline.m_forecastline_id | CASCADE |
| [PP_MRP](../../../source/data-model/pp/pp_mrp.md) | pp_mrp.m_forecastline_id → m_forecastline.m_forecastline_id | NO ACTION |

```mermaid
erDiagram
  AD_USER ||--o{ M_FORECASTLINE : ""
  C_PERIOD ||--o{ M_FORECASTLINE : ""
  M_FORECAST ||--o{ M_FORECASTLINE : ""
  M_FORECASTLINE ||--o{ I_PRODUCTPLANNING : ""
  M_FORECASTLINE ||--o{ M_DEMANDDETAIL : ""
  M_FORECASTLINE ||--o{ PP_MRP : ""
  M_PRODUCT ||--o{ M_FORECASTLINE : ""
  M_WAREHOUSE ||--o{ M_FORECASTLINE : ""
```

## How it changes

- updates: **po_only**
- deletes: **deleted_by_cascade**
- change log: **unknown**
- evidence: 2 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| routine | `rv_m_forecast` | read |  |  |

## Schema history

15 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | M_FORECASTLINE_UU | IDEMPIERE-3862 |
| 2013-04-18T15:26 | i1.0a-i1.0b | `add_constraint` |  |  |
| 2013-04-18T15:26 | i1.0a-i1.0b | `add_constraint` |  |  |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.m_forecastline.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
