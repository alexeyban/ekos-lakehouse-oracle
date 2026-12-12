---
title: "ADEMPIERE__PP_MRP"
order: 960
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.9431cc
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__PP_MRP

The silver table `silver_ADEMPIERE.PP_MRP` holds the source table `ADEMPIERE.PP_MRP` cleaned and typed for use: 41 column(s) checked by 31 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.PP_MRP](../../../source/data-model/pp/pp_mrp.md) |
| Bronze | `bronze_idem_ADEMPIERE.PP_MRP` |
| Relation | `silver_ADEMPIERE.PP_MRP` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__PP_MRP.sql` |
| Materialized | table |
| Key | PP_MRP_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `NAME` | `varchar` |  | [ADEMPIERE.PP_MRP.NAME](../../../source/data-model/pp/pp_mrp.md) | `latest."name"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.PP_MRP.AD_ORG_ID](../../../source/data-model/pp/pp_mrp.md) | `latest."ad_org_id"` |
| `C_BPARTNER_ID` | `bigint` | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | [ADEMPIERE.PP_MRP.C_BPARTNER_ID](../../../source/data-model/pp/pp_mrp.md) | `latest."c_bpartner_id"` |
| `C_ORDERLINE_ID` | `bigint` | relationships → ADEMPIERE__C_ORDERLINE."C_ORDERLINE_ID" | [ADEMPIERE.PP_MRP.C_ORDERLINE_ID](../../../source/data-model/pp/pp_mrp.md) | `latest."c_orderline_id"` |
| `C_ORDER_ID` | `bigint` | relationships → ADEMPIERE__C_ORDER."C_ORDER_ID" | [ADEMPIERE.PP_MRP.C_ORDER_ID](../../../source/data-model/pp/pp_mrp.md) | `latest."c_order_id"` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.PP_MRP.CREATED](../../../source/data-model/pp/pp_mrp.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.PP_MRP.CREATEDBY](../../../source/data-model/pp/pp_mrp.md) | `latest."createdby"` |
| `DATECONFIRM` | `timestamp(6)` |  | [ADEMPIERE.PP_MRP.DATECONFIRM](../../../source/data-model/pp/pp_mrp.md) | `latest."dateconfirm"` |
| `DATEFINISHSCHEDULE` | `timestamp(6)` |  | [ADEMPIERE.PP_MRP.DATEFINISHSCHEDULE](../../../source/data-model/pp/pp_mrp.md) | `latest."datefinishschedule"` |
| `DATEORDERED` | `timestamp(6)` | not_null | [ADEMPIERE.PP_MRP.DATEORDERED](../../../source/data-model/pp/pp_mrp.md) | `latest."dateordered"` |
| `DATEPROMISED` | `timestamp(6)` | not_null | [ADEMPIERE.PP_MRP.DATEPROMISED](../../../source/data-model/pp/pp_mrp.md) | `latest."datepromised"` |
| `DATESIMULATION` | `timestamp(6)` |  | [ADEMPIERE.PP_MRP.DATESIMULATION](../../../source/data-model/pp/pp_mrp.md) | `latest."datesimulation"` |
| `DATESTART` | `timestamp(6)` |  | [ADEMPIERE.PP_MRP.DATESTART](../../../source/data-model/pp/pp_mrp.md) | `latest."datestart"` |
| `DATESTARTSCHEDULE` | `timestamp(6)` |  | [ADEMPIERE.PP_MRP.DATESTARTSCHEDULE](../../../source/data-model/pp/pp_mrp.md) | `latest."datestartschedule"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.PP_MRP.DESCRIPTION](../../../source/data-model/pp/pp_mrp.md) | `latest."description"` |
| `DOCSTATUS` | `varchar` | accepted values `??` Unknown, `AP` Approved, `CL` Closed, `CO` Completed, `DR` Drafted, `IN` Invalid, `IP` In Progress, `NA` Not Approved, `RE` Reversed, `VO` Voided, `WC` Waiting Confirmation, `WP` Waiting Payment | [ADEMPIERE.PP_MRP.DOCSTATUS](../../../source/data-model/pp/pp_mrp.md) | `latest."docstatus"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.PP_MRP.ISACTIVE](../../../source/data-model/pp/pp_mrp.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISAVAILABLE` | `boolean` |  | [ADEMPIERE.PP_MRP.ISAVAILABLE](../../../source/data-model/pp/pp_mrp.md) | `CASE latest."isavailable" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `M_FORECASTLINE_ID` | `bigint` | relationships → ADEMPIERE__M_FORECASTLINE."M_FORECASTLINE_ID" | [ADEMPIERE.PP_MRP.M_FORECASTLINE_ID](../../../source/data-model/pp/pp_mrp.md) | `latest."m_forecastline_id"` |
| `M_FORECAST_ID` | `bigint` | relationships → ADEMPIERE__M_FORECAST."M_FORECAST_ID" | [ADEMPIERE.PP_MRP.M_FORECAST_ID](../../../source/data-model/pp/pp_mrp.md) | `latest."m_forecast_id"` |
| `M_PRODUCT_ID` | `bigint` | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | [ADEMPIERE.PP_MRP.M_PRODUCT_ID](../../../source/data-model/pp/pp_mrp.md) | `latest."m_product_id"` |
| `M_REQUISITIONLINE_ID` | `bigint` | relationships → ADEMPIERE__M_REQUISITIONLINE."M_REQUISITIONLINE_ID" | [ADEMPIERE.PP_MRP.M_REQUISITIONLINE_ID](../../../source/data-model/pp/pp_mrp.md) | `latest."m_requisitionline_id"` |
| `M_REQUISITION_ID` | `bigint` | relationships → ADEMPIERE__M_REQUISITION."M_REQUISITION_ID" | [ADEMPIERE.PP_MRP.M_REQUISITION_ID](../../../source/data-model/pp/pp_mrp.md) | `latest."m_requisition_id"` |
| `M_WAREHOUSE_ID` | `bigint` | not_null, relationships → ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID" | [ADEMPIERE.PP_MRP.M_WAREHOUSE_ID](../../../source/data-model/pp/pp_mrp.md) | `latest."m_warehouse_id"` |
| `PP_MRP_ID` | `bigint` | unique, not_null | [ADEMPIERE.PP_MRP.PP_MRP_ID](../../../source/data-model/pp/pp_mrp.md) | `latest."pp_mrp_id"` |
| `PP_ORDER_BOMLINE_ID` | `bigint` | relationships → ADEMPIERE__PP_ORDER_BOMLINE."PP_ORDER_BOMLINE_ID" | [ADEMPIERE.PP_MRP.PP_ORDER_BOMLINE_ID](../../../source/data-model/pp/pp_mrp.md) | `latest."pp_order_bomline_id"` |
| `PP_ORDER_ID` | `bigint` | relationships → ADEMPIERE__PP_ORDER."PP_ORDER_ID" | [ADEMPIERE.PP_MRP.PP_ORDER_ID](../../../source/data-model/pp/pp_mrp.md) | `latest."pp_order_id"` |
| `PLANNER_ID` | `bigint` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | [ADEMPIERE.PP_MRP.PLANNER_ID](../../../source/data-model/pp/pp_mrp.md) | `latest."planner_id"` |
| `PRIORITY` | `varchar` |  | [ADEMPIERE.PP_MRP.PRIORITY](../../../source/data-model/pp/pp_mrp.md) | `latest."priority"` |
| `QTY` | `decimal(38,8)` |  | [ADEMPIERE.PP_MRP.QTY](../../../source/data-model/pp/pp_mrp.md) | `latest."qty"` |
| `S_RESOURCE_ID` | `bigint` | relationships → ADEMPIERE__S_RESOURCE."S_RESOURCE_ID" | [ADEMPIERE.PP_MRP.S_RESOURCE_ID](../../../source/data-model/pp/pp_mrp.md) | `latest."s_resource_id"` |
| `ORDERTYPE` | `varchar` | accepted values `DOO` Distribution Order, `FCT` Forecast, `MOP` Manufacturing Order, `POO` Purchase Order, `POR` Material Requisition, `SOO` Sales Order, `STK` Safety Stock | [ADEMPIERE.PP_MRP.ORDERTYPE](../../../source/data-model/pp/pp_mrp.md) | `latest."ordertype"` |
| `TYPEMRP` | `varchar` | accepted values `D` Demand, `S` Supply | [ADEMPIERE.PP_MRP.TYPEMRP](../../../source/data-model/pp/pp_mrp.md) | `latest."typemrp"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.PP_MRP.UPDATED](../../../source/data-model/pp/pp_mrp.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.PP_MRP.UPDATEDBY](../../../source/data-model/pp/pp_mrp.md) | `latest."updatedby"` |
| `VALUE` | `varchar` | not_null | [ADEMPIERE.PP_MRP.VALUE](../../../source/data-model/pp/pp_mrp.md) | `latest."value"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.PP_MRP.AD_CLIENT_ID](../../../source/data-model/pp/pp_mrp.md) | `latest."ad_client_id"` |
| `VERSION` | `decimal(38,10)` |  | [ADEMPIERE.PP_MRP.VERSION](../../../source/data-model/pp/pp_mrp.md) | `latest."version"` |
| `DD_ORDER_ID` | `bigint` | relationships → ADEMPIERE__DD_ORDER."DD_ORDER_ID" | [ADEMPIERE.PP_MRP.DD_ORDER_ID](../../../source/data-model/pp/pp_mrp.md) | `latest."dd_order_id"` |
| `DD_ORDERLINE_ID` | `bigint` | relationships → ADEMPIERE__DD_ORDERLINE."DD_ORDERLINE_ID" | [ADEMPIERE.PP_MRP.DD_ORDERLINE_ID](../../../source/data-model/pp/pp_mrp.md) | `latest."dd_orderline_id"` |
| `PP_MRP_UU` | `varchar` |  | [ADEMPIERE.PP_MRP.PP_MRP_UU](../../../source/data-model/pp/pp_mrp.md) | `latest."pp_mrp_uu"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `C_BPARTNER_ID` | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | foreign-key | foreign key CBPARTNER_PPMRP |
| `C_ORDERLINE_ID` | relationships → ADEMPIERE__C_ORDERLINE."C_ORDERLINE_ID" | foreign-key | foreign key CORDERLINE_PPMRP |
| `C_ORDER_ID` | relationships → ADEMPIERE__C_ORDER."C_ORDER_ID" | foreign-key | foreign key CORDER_PPMRP |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `DATEORDERED` | not_null | not-null | the source column is NOT NULL |
| `DATEPROMISED` | not_null | not-null | the source column is NOT NULL |
| `DOCSTATUS` | accepted values `??` Unknown, `AP` Approved, `CL` Closed, `CO` Completed, `DR` Drafted, `IN` Invalid, `IP` In Progress, `NA` Not Approved, `RE` Reversed, `VO` Voided, `WC` Waiting Confirmation, `WP` Waiting Payment | code-list | the application model's list (code-declared; the dictionary can add values) |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `M_FORECASTLINE_ID` | relationships → ADEMPIERE__M_FORECASTLINE."M_FORECASTLINE_ID" | foreign-key | foreign key MFORECASTLINE_PPMRP |
| `M_FORECAST_ID` | relationships → ADEMPIERE__M_FORECAST."M_FORECAST_ID" | foreign-key | foreign key MFORECAST_PPMRP |
| `M_PRODUCT_ID` | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | foreign-key | foreign key MPRODUCT_PPMRP |
| `M_REQUISITIONLINE_ID` | relationships → ADEMPIERE__M_REQUISITIONLINE."M_REQUISITIONLINE_ID" | foreign-key | foreign key MREQUISITIONLINE_PPMRP |
| `M_REQUISITION_ID` | relationships → ADEMPIERE__M_REQUISITION."M_REQUISITION_ID" | foreign-key | foreign key MREQUISITION_PPMRP |
| `M_WAREHOUSE_ID` | not_null | not-null | the source column is NOT NULL |
| `M_WAREHOUSE_ID` | relationships → ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID" | foreign-key | foreign key MWAREHOUSE_PPMRP |
| `PP_MRP_ID` | unique | primary-key | the source's primary key |
| `PP_MRP_ID` | not_null | not-null | the source column is NOT NULL |
| `PP_ORDER_BOMLINE_ID` | relationships → ADEMPIERE__PP_ORDER_BOMLINE."PP_ORDER_BOMLINE_ID" | foreign-key | foreign key PPORDERBOMLINE_PPMRP |
| `PP_ORDER_ID` | relationships → ADEMPIERE__PP_ORDER."PP_ORDER_ID" | foreign-key | foreign key PPORDER_PPMRP |
| `PLANNER_ID` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | foreign-key | foreign key PLANNER_PPMRP |
| `S_RESOURCE_ID` | relationships → ADEMPIERE__S_RESOURCE."S_RESOURCE_ID" | foreign-key | foreign key SRESOURCE_PPMRP |
| `ORDERTYPE` | accepted values `DOO` Distribution Order, `FCT` Forecast, `MOP` Manufacturing Order, `POO` Purchase Order, `POR` Material Requisition, `SOO` Sales Order, `STK` Safety Stock | code-list | the application model's list (code-declared; the dictionary can add values) |
| `TYPEMRP` | accepted values `D` Demand, `S` Supply | code-list | the application model's list (code-declared; the dictionary can add values) |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `VALUE` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `DD_ORDER_ID` | relationships → ADEMPIERE__DD_ORDER."DD_ORDER_ID" | foreign-key | foreign key DDORDER_PPMRP |
| `DD_ORDERLINE_ID` | relationships → ADEMPIERE__DD_ORDERLINE."DD_ORDERLINE_ID" | foreign-key | foreign key DDORDERLINE_PPMRP |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='PP_MRP') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'PP_MRP') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "PP_MRP_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "NAME",
    "AD_ORG_ID",
    "C_BPARTNER_ID",
    "C_ORDERLINE_ID",
    "C_ORDER_ID",
    "CREATED",
    "CREATEDBY",
    "DATECONFIRM",
    "DATEFINISHSCHEDULE",
    "DATEORDERED",
    "DATEPROMISED",
    "DATESIMULATION",
    "DATESTART",
    "DATESTARTSCHEDULE",
    "DESCRIPTION",
    "DOCSTATUS",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    case "ISAVAILABLE" when 'Y' then true when 'N' then false end as "ISAVAILABLE",
    "M_FORECASTLINE_ID",
    "M_FORECAST_ID",
    "M_PRODUCT_ID",
    "M_REQUISITIONLINE_ID",
    "M_REQUISITION_ID",
    "M_WAREHOUSE_ID",
    "PP_MRP_ID",
    "PP_ORDER_BOMLINE_ID",
    "PP_ORDER_ID",
    "PLANNER_ID",
    "PRIORITY",
    "QTY",
    "S_RESOURCE_ID",
    "ORDERTYPE",
    "TYPEMRP",
    "UPDATED",
    "UPDATEDBY",
    "VALUE",
    "AD_CLIENT_ID",
    "VERSION",
    "DD_ORDER_ID",
    "DD_ORDERLINE_ID",
    "PP_MRP_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
