---
title: "ADEMPIERE__PP_PRODUCT_PLANNING"
order: 978
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.0eb014
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__PP_PRODUCT_PLANNING

The silver table `silver_ADEMPIERE.PP_PRODUCT_PLANNING` holds the source table `ADEMPIERE.PP_PRODUCT_PLANNING` cleaned and typed for use: 34 column(s) checked by 23 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.PP_PRODUCT_PLANNING](../../../source/data-model/pp/pp_product_planning.md) |
| Bronze | `bronze_idem_ADEMPIERE.PP_PRODUCT_PLANNING` |
| Relation | `silver_ADEMPIERE.PP_PRODUCT_PLANNING` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__PP_PRODUCT_PLANNING.sql` |
| Materialized | table |
| Key | PP_PRODUCT_PLANNING_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.PP_PRODUCT_PLANNING.AD_CLIENT_ID](../../../source/data-model/pp/pp_product_planning.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.PP_PRODUCT_PLANNING.AD_ORG_ID](../../../source/data-model/pp/pp_product_planning.md) | `latest."ad_org_id"` |
| `AD_WORKFLOW_ID` | `bigint` | relationships → ADEMPIERE__AD_WORKFLOW."AD_WORKFLOW_ID" | [ADEMPIERE.PP_PRODUCT_PLANNING.AD_WORKFLOW_ID](../../../source/data-model/pp/pp_product_planning.md) | `latest."ad_workflow_id"` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.PP_PRODUCT_PLANNING.CREATED](../../../source/data-model/pp/pp_product_planning.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.PP_PRODUCT_PLANNING.CREATEDBY](../../../source/data-model/pp/pp_product_planning.md) | `latest."createdby"` |
| `DELIVERYTIME_PROMISED` | `decimal(38,0)` |  | [ADEMPIERE.PP_PRODUCT_PLANNING.DELIVERYTIME_PROMISED](../../../source/data-model/pp/pp_product_planning.md) | `latest."deliverytime_promised"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.PP_PRODUCT_PLANNING.ISACTIVE](../../../source/data-model/pp/pp_product_planning.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISCREATEPLAN` | `boolean` | not_null | [ADEMPIERE.PP_PRODUCT_PLANNING.ISCREATEPLAN](../../../source/data-model/pp/pp_product_planning.md) | `CASE latest."iscreateplan" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISISSUE` | `boolean` | not_null | [ADEMPIERE.PP_PRODUCT_PLANNING.ISISSUE](../../../source/data-model/pp/pp_product_planning.md) | `CASE latest."isissue" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISMPS` | `boolean` |  | [ADEMPIERE.PP_PRODUCT_PLANNING.ISMPS](../../../source/data-model/pp/pp_product_planning.md) | `CASE latest."ismps" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISPHANTOM` | `boolean` | not_null | [ADEMPIERE.PP_PRODUCT_PLANNING.ISPHANTOM](../../../source/data-model/pp/pp_product_planning.md) | `CASE latest."isphantom" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISREQUIREDMRP` | `boolean` | not_null | [ADEMPIERE.PP_PRODUCT_PLANNING.ISREQUIREDMRP](../../../source/data-model/pp/pp_product_planning.md) | `CASE latest."isrequiredmrp" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `M_PRODUCT_ID` | `bigint` | not_null, relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | [ADEMPIERE.PP_PRODUCT_PLANNING.M_PRODUCT_ID](../../../source/data-model/pp/pp_product_planning.md) | `latest."m_product_id"` |
| `M_WAREHOUSE_ID` | `bigint` | relationships → ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID" | [ADEMPIERE.PP_PRODUCT_PLANNING.M_WAREHOUSE_ID](../../../source/data-model/pp/pp_product_planning.md) | `latest."m_warehouse_id"` |
| `ORDER_MAX` | `decimal(38,0)` |  | [ADEMPIERE.PP_PRODUCT_PLANNING.ORDER_MAX](../../../source/data-model/pp/pp_product_planning.md) | `latest."order_max"` |
| `ORDER_MIN` | `decimal(38,0)` |  | [ADEMPIERE.PP_PRODUCT_PLANNING.ORDER_MIN](../../../source/data-model/pp/pp_product_planning.md) | `latest."order_min"` |
| `ORDER_PACK` | `decimal(38,0)` |  | [ADEMPIERE.PP_PRODUCT_PLANNING.ORDER_PACK](../../../source/data-model/pp/pp_product_planning.md) | `latest."order_pack"` |
| `ORDER_PERIOD` | `decimal(38,0)` |  | [ADEMPIERE.PP_PRODUCT_PLANNING.ORDER_PERIOD](../../../source/data-model/pp/pp_product_planning.md) | `latest."order_period"` |
| `ORDER_POLICY` | `varchar` | accepted values `FOQ` Fixed Order Quantity, `LFL` Lot-for-Lot, `POQ` Period Order Quantity | [ADEMPIERE.PP_PRODUCT_PLANNING.ORDER_POLICY](../../../source/data-model/pp/pp_product_planning.md) | `latest."order_policy"` |
| `ORDER_QTY` | `decimal(38,0)` |  | [ADEMPIERE.PP_PRODUCT_PLANNING.ORDER_QTY](../../../source/data-model/pp/pp_product_planning.md) | `latest."order_qty"` |
| `PP_PRODUCT_BOM_ID` | `bigint` | relationships → ADEMPIERE__PP_PRODUCT_BOM."PP_PRODUCT_BOM_ID" | [ADEMPIERE.PP_PRODUCT_PLANNING.PP_PRODUCT_BOM_ID](../../../source/data-model/pp/pp_product_planning.md) | `latest."pp_product_bom_id"` |
| `PP_PRODUCT_PLANNING_ID` | `bigint` | unique, not_null | [ADEMPIERE.PP_PRODUCT_PLANNING.PP_PRODUCT_PLANNING_ID](../../../source/data-model/pp/pp_product_planning.md) | `latest."pp_product_planning_id"` |
| `PLANNER_ID` | `bigint` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | [ADEMPIERE.PP_PRODUCT_PLANNING.PLANNER_ID](../../../source/data-model/pp/pp_product_planning.md) | `latest."planner_id"` |
| `S_RESOURCE_ID` | `bigint` | relationships → ADEMPIERE__S_RESOURCE."S_RESOURCE_ID" | [ADEMPIERE.PP_PRODUCT_PLANNING.S_RESOURCE_ID](../../../source/data-model/pp/pp_product_planning.md) | `latest."s_resource_id"` |
| `TIMEFENCE` | `decimal(38,0)` |  | [ADEMPIERE.PP_PRODUCT_PLANNING.TIMEFENCE](../../../source/data-model/pp/pp_product_planning.md) | `latest."timefence"` |
| `TRANSFERTTIME` | `decimal(38,0)` |  | [ADEMPIERE.PP_PRODUCT_PLANNING.TRANSFERTTIME](../../../source/data-model/pp/pp_product_planning.md) | `latest."transferttime"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.PP_PRODUCT_PLANNING.UPDATED](../../../source/data-model/pp/pp_product_planning.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.PP_PRODUCT_PLANNING.UPDATEDBY](../../../source/data-model/pp/pp_product_planning.md) | `latest."updatedby"` |
| `WORKINGTIME` | `decimal(38,0)` |  | [ADEMPIERE.PP_PRODUCT_PLANNING.WORKINGTIME](../../../source/data-model/pp/pp_product_planning.md) | `latest."workingtime"` |
| `YIELD` | `bigint` |  | [ADEMPIERE.PP_PRODUCT_PLANNING.YIELD](../../../source/data-model/pp/pp_product_planning.md) | `latest."yield"` |
| `DD_NETWORKDISTRIBUTION_ID` | `bigint` | relationships → ADEMPIERE__DD_NETWORKDISTRIBUTION."DD_NETWORKDISTRIBUTION_ID" | [ADEMPIERE.PP_PRODUCT_PLANNING.DD_NETWORKDISTRIBUTION_ID](../../../source/data-model/pp/pp_product_planning.md) | `latest."dd_networkdistribution_id"` |
| `SAFETYSTOCK` | `decimal(38,0)` |  | [ADEMPIERE.PP_PRODUCT_PLANNING.SAFETYSTOCK](../../../source/data-model/pp/pp_product_planning.md) | `latest."safetystock"` |
| `ISREQUIREDDRP` | `boolean` | not_null | [ADEMPIERE.PP_PRODUCT_PLANNING.ISREQUIREDDRP](../../../source/data-model/pp/pp_product_planning.md) | `CASE latest."isrequireddrp" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `PP_PRODUCT_PLANNING_UU` | `varchar` |  | [ADEMPIERE.PP_PRODUCT_PLANNING.PP_PRODUCT_PLANNING_UU](../../../source/data-model/pp/pp_product_planning.md) | `latest."pp_product_planning_uu"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_WORKFLOW_ID` | relationships → ADEMPIERE__AD_WORKFLOW."AD_WORKFLOW_ID" | foreign-key | foreign key ADWORKFLOW_PPPRODUCTPLANNING |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `ISCREATEPLAN` | not_null | not-null | the source column is NOT NULL |
| `ISISSUE` | not_null | not-null | the source column is NOT NULL |
| `ISPHANTOM` | not_null | not-null | the source column is NOT NULL |
| `ISREQUIREDMRP` | not_null | not-null | the source column is NOT NULL |
| `M_PRODUCT_ID` | not_null | not-null | the source column is NOT NULL |
| `M_PRODUCT_ID` | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | foreign-key | foreign key MPRODUCT_PPPRODUCTPLANNING |
| `M_WAREHOUSE_ID` | relationships → ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID" | foreign-key | foreign key MWAREHOUSE_PPPRODUCTPLANNING |
| `ORDER_POLICY` | accepted values `FOQ` Fixed Order Quantity, `LFL` Lot-for-Lot, `POQ` Period Order Quantity | code-list | the application model's list (code-declared; the dictionary can add values) |
| `PP_PRODUCT_BOM_ID` | relationships → ADEMPIERE__PP_PRODUCT_BOM."PP_PRODUCT_BOM_ID" | foreign-key | foreign key PPPRODUCTBOM_PPPRODUCTPLANNING |
| `PP_PRODUCT_PLANNING_ID` | unique | primary-key | the source's primary key |
| `PP_PRODUCT_PLANNING_ID` | not_null | not-null | the source column is NOT NULL |
| `PLANNER_ID` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | foreign-key | foreign key PLANNER_PPPRODUCTPLANNING |
| `S_RESOURCE_ID` | relationships → ADEMPIERE__S_RESOURCE."S_RESOURCE_ID" | foreign-key | foreign key SRESOURCE_PPPRODUCTPLANNING |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `DD_NETWORKDISTRIBUTION_ID` | relationships → ADEMPIERE__DD_NETWORKDISTRIBUTION."DD_NETWORKDISTRIBUTION_ID" | foreign-key | foreign key DDNETWORKDISTRIBUTION_PPPRODUC |
| `ISREQUIREDDRP` | not_null | not-null | the source column is NOT NULL |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='PP_PRODUCT_PLANNING') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'PP_PRODUCT_PLANNING') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "PP_PRODUCT_PLANNING_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    "AD_WORKFLOW_ID",
    "CREATED",
    "CREATEDBY",
    "DELIVERYTIME_PROMISED",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    case "ISCREATEPLAN" when 'Y' then true when 'N' then false end as "ISCREATEPLAN",
    case "ISISSUE" when 'Y' then true when 'N' then false end as "ISISSUE",
    case "ISMPS" when 'Y' then true when 'N' then false end as "ISMPS",
    case "ISPHANTOM" when 'Y' then true when 'N' then false end as "ISPHANTOM",
    case "ISREQUIREDMRP" when 'Y' then true when 'N' then false end as "ISREQUIREDMRP",
    "M_PRODUCT_ID",
    "M_WAREHOUSE_ID",
    "ORDER_MAX",
    "ORDER_MIN",
    "ORDER_PACK",
    "ORDER_PERIOD",
    "ORDER_POLICY",
    "ORDER_QTY",
    "PP_PRODUCT_BOM_ID",
    "PP_PRODUCT_PLANNING_ID",
    "PLANNER_ID",
    "S_RESOURCE_ID",
    "TIMEFENCE",
    "TRANSFERTTIME",
    "UPDATED",
    "UPDATEDBY",
    "WORKINGTIME",
    "YIELD",
    "DD_NETWORKDISTRIBUTION_ID",
    "SAFETYSTOCK",
    case "ISREQUIREDDRP" when 'Y' then true when 'N' then false end as "ISREQUIREDDRP",
    "PP_PRODUCT_PLANNING_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
