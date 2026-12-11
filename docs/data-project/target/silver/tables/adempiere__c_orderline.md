---
title: "ADEMPIERE__C_ORDERLINE"
order: 655
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.1d600f
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__C_ORDERLINE

|  |  |
|---|---|
| Source | [ADEMPIERE.C_ORDERLINE](../../../source/tables/adempiere.c_orderline.md) |
| Bronze | `bronze_idem_ADEMPIERE.C_ORDERLINE` |
| Relation | `silver_ADEMPIERE.C_ORDERLINE` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__C_ORDERLINE.sql` |
| Materialized | table |
| Key | C_ORDERLINE_ID |
| Read by | [gold__category_region_sales](../../../target/gold/marts/category_region_sales.md) |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `C_ORDERLINE_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.C_ORDERLINE.C_ORDERLINE_ID](../../../source/tables/adempiere.c_orderline.md) | `bronze."c_orderline_id"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.C_ORDERLINE.AD_CLIENT_ID](../../../source/tables/adempiere.c_orderline.md) | `bronze."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | [ADEMPIERE.C_ORDERLINE.AD_ORG_ID](../../../source/tables/adempiere.c_orderline.md) | `bronze."ad_org_id"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.C_ORDERLINE.ISACTIVE](../../../source/tables/adempiere.c_orderline.md) | `CASE bronze."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.C_ORDERLINE.CREATED](../../../source/tables/adempiere.c_orderline.md) | `bronze."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.C_ORDERLINE.CREATEDBY](../../../source/tables/adempiere.c_orderline.md) | `bronze."createdby"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.C_ORDERLINE.UPDATED](../../../source/tables/adempiere.c_orderline.md) | `bronze."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.C_ORDERLINE.UPDATEDBY](../../../source/tables/adempiere.c_orderline.md) | `bronze."updatedby"` |
| `C_ORDER_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__C_ORDER."C_ORDER_ID" | [ADEMPIERE.C_ORDERLINE.C_ORDER_ID](../../../source/tables/adempiere.c_orderline.md) | `bronze."c_order_id"` |
| `LINE` | `bigint` |  | not_null | [ADEMPIERE.C_ORDERLINE.LINE](../../../source/tables/adempiere.c_orderline.md) | `bronze."line"` |
| `C_BPARTNER_ID` | `bigint` |  | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | [ADEMPIERE.C_ORDERLINE.C_BPARTNER_ID](../../../source/tables/adempiere.c_orderline.md) | `bronze."c_bpartner_id"` |
| `C_BPARTNER_LOCATION_ID` | `bigint` |  | relationships → ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID" | [ADEMPIERE.C_ORDERLINE.C_BPARTNER_LOCATION_ID](../../../source/tables/adempiere.c_orderline.md) | `bronze."c_bpartner_location_id"` |
| `DATEORDERED` | `timestamp(6)` |  | not_null | [ADEMPIERE.C_ORDERLINE.DATEORDERED](../../../source/tables/adempiere.c_orderline.md) | `bronze."dateordered"` |
| `DATEPROMISED` | `timestamp(6)` |  |  | [ADEMPIERE.C_ORDERLINE.DATEPROMISED](../../../source/tables/adempiere.c_orderline.md) | `bronze."datepromised"` |
| `DATEDELIVERED` | `timestamp(6)` |  |  | [ADEMPIERE.C_ORDERLINE.DATEDELIVERED](../../../source/tables/adempiere.c_orderline.md) | `bronze."datedelivered"` |
| `DATEINVOICED` | `timestamp(6)` |  |  | [ADEMPIERE.C_ORDERLINE.DATEINVOICED](../../../source/tables/adempiere.c_orderline.md) | `bronze."dateinvoiced"` |
| `DESCRIPTION` | `varchar` |  |  | [ADEMPIERE.C_ORDERLINE.DESCRIPTION](../../../source/tables/adempiere.c_orderline.md) | `bronze."description"` |
| `M_PRODUCT_ID` | `bigint` |  | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | [ADEMPIERE.C_ORDERLINE.M_PRODUCT_ID](../../../source/tables/adempiere.c_orderline.md) | `bronze."m_product_id"` |
| `M_WAREHOUSE_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID" | [ADEMPIERE.C_ORDERLINE.M_WAREHOUSE_ID](../../../source/tables/adempiere.c_orderline.md) | `bronze."m_warehouse_id"` |
| `C_UOM_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__C_UOM."C_UOM_ID" | [ADEMPIERE.C_ORDERLINE.C_UOM_ID](../../../source/tables/adempiere.c_orderline.md) | `bronze."c_uom_id"` |
| `QTYORDERED` | `decimal(38,0)` |  | not_null | [ADEMPIERE.C_ORDERLINE.QTYORDERED](../../../source/tables/adempiere.c_orderline.md) | `bronze."qtyordered"` |
| `QTYRESERVED` | `decimal(38,0)` |  | not_null | [ADEMPIERE.C_ORDERLINE.QTYRESERVED](../../../source/tables/adempiere.c_orderline.md) | `bronze."qtyreserved"` |
| `QTYDELIVERED` | `decimal(38,0)` |  | not_null | [ADEMPIERE.C_ORDERLINE.QTYDELIVERED](../../../source/tables/adempiere.c_orderline.md) | `bronze."qtydelivered"` |
| `QTYINVOICED` | `decimal(38,0)` |  | not_null | [ADEMPIERE.C_ORDERLINE.QTYINVOICED](../../../source/tables/adempiere.c_orderline.md) | `bronze."qtyinvoiced"` |
| `M_SHIPPER_ID` | `bigint` |  | relationships → ADEMPIERE__M_SHIPPER."M_SHIPPER_ID" | [ADEMPIERE.C_ORDERLINE.M_SHIPPER_ID](../../../source/tables/adempiere.c_orderline.md) | `bronze."m_shipper_id"` |
| `C_CURRENCY_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID" | [ADEMPIERE.C_ORDERLINE.C_CURRENCY_ID](../../../source/tables/adempiere.c_orderline.md) | `bronze."c_currency_id"` |
| `PRICELIST` | `decimal(38,2)` |  | not_null | [ADEMPIERE.C_ORDERLINE.PRICELIST](../../../source/tables/adempiere.c_orderline.md) | `bronze."pricelist"` |
| `PRICEACTUAL` | `decimal(38,3)` |  | not_null | [ADEMPIERE.C_ORDERLINE.PRICEACTUAL](../../../source/tables/adempiere.c_orderline.md) | `bronze."priceactual"` |
| `PRICELIMIT` | `decimal(38,3)` |  | not_null | [ADEMPIERE.C_ORDERLINE.PRICELIMIT](../../../source/tables/adempiere.c_orderline.md) | `bronze."pricelimit"` |
| `LINENETAMT` | `decimal(38,2)` |  | not_null | [ADEMPIERE.C_ORDERLINE.LINENETAMT](../../../source/tables/adempiere.c_orderline.md) | `bronze."linenetamt"` |
| `DISCOUNT` | `decimal(38,2)` |  |  | [ADEMPIERE.C_ORDERLINE.DISCOUNT](../../../source/tables/adempiere.c_orderline.md) | `bronze."discount"` |
| `FREIGHTAMT` | `decimal(38,0)` |  | not_null | [ADEMPIERE.C_ORDERLINE.FREIGHTAMT](../../../source/tables/adempiere.c_orderline.md) | `bronze."freightamt"` |
| `C_CHARGE_ID` | `bigint` |  | relationships → ADEMPIERE__C_CHARGE."C_CHARGE_ID" | [ADEMPIERE.C_ORDERLINE.C_CHARGE_ID](../../../source/tables/adempiere.c_orderline.md) | `bronze."c_charge_id"` |
| `C_TAX_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__C_TAX."C_TAX_ID" | [ADEMPIERE.C_ORDERLINE.C_TAX_ID](../../../source/tables/adempiere.c_orderline.md) | `bronze."c_tax_id"` |
| `S_RESOURCEASSIGNMENT_ID` | `bigint` |  | relationships → ADEMPIERE__S_RESOURCEASSIGNMENT."S_RESOURCEASSIGNMENT_ID" | [ADEMPIERE.C_ORDERLINE.S_RESOURCEASSIGNMENT_ID](../../../source/tables/adempiere.c_orderline.md) | `bronze."s_resourceassignment_id"` |
| `REF_ORDERLINE_ID` | `bigint` |  | relationships → ADEMPIERE__C_ORDERLINE."C_ORDERLINE_ID" | [ADEMPIERE.C_ORDERLINE.REF_ORDERLINE_ID](../../../source/tables/adempiere.c_orderline.md) | `bronze."ref_orderline_id"` |
| `M_ATTRIBUTESETINSTANCE_ID` | `bigint` |  | relationships → ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID" | [ADEMPIERE.C_ORDERLINE.M_ATTRIBUTESETINSTANCE_ID](../../../source/tables/adempiere.c_orderline.md) | `bronze."m_attributesetinstance_id"` |
| `ISDESCRIPTION` | `boolean` |  | not_null | [ADEMPIERE.C_ORDERLINE.ISDESCRIPTION](../../../source/tables/adempiere.c_orderline.md) | `CASE bronze."isdescription" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `PROCESSED` | `boolean` |  | not_null | [ADEMPIERE.C_ORDERLINE.PROCESSED](../../../source/tables/adempiere.c_orderline.md) | `CASE bronze."processed" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `QTYENTERED` | `decimal(38,0)` |  | not_null | [ADEMPIERE.C_ORDERLINE.QTYENTERED](../../../source/tables/adempiere.c_orderline.md) | `bronze."qtyentered"` |
| `PRICEENTERED` | `decimal(38,3)` |  | not_null | [ADEMPIERE.C_ORDERLINE.PRICEENTERED](../../../source/tables/adempiere.c_orderline.md) | `bronze."priceentered"` |
| `C_PROJECT_ID` | `bigint` |  | relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID" | [ADEMPIERE.C_ORDERLINE.C_PROJECT_ID](../../../source/tables/adempiere.c_orderline.md) | `bronze."c_project_id"` |
| `PRICECOST` | `decimal(38,0)` |  |  | [ADEMPIERE.C_ORDERLINE.PRICECOST](../../../source/tables/adempiere.c_orderline.md) | `bronze."pricecost"` |
| `QTYLOSTSALES` | `decimal(38,0)` |  | not_null | [ADEMPIERE.C_ORDERLINE.QTYLOSTSALES](../../../source/tables/adempiere.c_orderline.md) | `bronze."qtylostsales"` |
| `C_PROJECTPHASE_ID` | `bigint` |  | relationships → ADEMPIERE__C_PROJECTPHASE."C_PROJECTPHASE_ID" | [ADEMPIERE.C_ORDERLINE.C_PROJECTPHASE_ID](../../../source/tables/adempiere.c_orderline.md) | `bronze."c_projectphase_id"` |
| `C_PROJECTTASK_ID` | `bigint` |  | relationships → ADEMPIERE__C_PROJECTTASK."C_PROJECTTASK_ID" | [ADEMPIERE.C_ORDERLINE.C_PROJECTTASK_ID](../../../source/tables/adempiere.c_orderline.md) | `bronze."c_projecttask_id"` |
| `RRSTARTDATE` | `timestamp(6)` |  |  | [ADEMPIERE.C_ORDERLINE.RRSTARTDATE](../../../source/tables/adempiere.c_orderline.md) | `bronze."rrstartdate"` |
| `RRAMT` | `decimal(38,0)` |  |  | [ADEMPIERE.C_ORDERLINE.RRAMT](../../../source/tables/adempiere.c_orderline.md) | `bronze."rramt"` |
| `C_CAMPAIGN_ID` | `bigint` |  | relationships → ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID" | [ADEMPIERE.C_ORDERLINE.C_CAMPAIGN_ID](../../../source/tables/adempiere.c_orderline.md) | `bronze."c_campaign_id"` |
| `C_ACTIVITY_ID` | `bigint` |  | relationships → ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID" | [ADEMPIERE.C_ORDERLINE.C_ACTIVITY_ID](../../../source/tables/adempiere.c_orderline.md) | `bronze."c_activity_id"` |
| `USER1_ID` | `bigint` |  | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID" | [ADEMPIERE.C_ORDERLINE.USER1_ID](../../../source/tables/adempiere.c_orderline.md) | `bronze."user1_id"` |
| `USER2_ID` | `bigint` |  | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID" | [ADEMPIERE.C_ORDERLINE.USER2_ID](../../../source/tables/adempiere.c_orderline.md) | `bronze."user2_id"` |
| `AD_ORGTRX_ID` | `bigint` |  | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | [ADEMPIERE.C_ORDERLINE.AD_ORGTRX_ID](../../../source/tables/adempiere.c_orderline.md) | `bronze."ad_orgtrx_id"` |
| `LINK_ORDERLINE_ID` | `bigint` |  | relationships → ADEMPIERE__C_ORDERLINE."C_ORDERLINE_ID" | [ADEMPIERE.C_ORDERLINE.LINK_ORDERLINE_ID](../../../source/tables/adempiere.c_orderline.md) | `bronze."link_orderline_id"` |
| `PP_COST_COLLECTOR_ID` | `bigint` |  | relationships → ADEMPIERE__PP_COST_COLLECTOR."PP_COST_COLLECTOR_ID" | [ADEMPIERE.C_ORDERLINE.PP_COST_COLLECTOR_ID](../../../source/tables/adempiere.c_orderline.md) | `bronze."pp_cost_collector_id"` |
| `M_PROMOTION_ID` | `bigint` |  | relationships → ADEMPIERE__M_PROMOTION."M_PROMOTION_ID" | [ADEMPIERE.C_ORDERLINE.M_PROMOTION_ID](../../../source/tables/adempiere.c_orderline.md) | `bronze."m_promotion_id"` |
| `C_ORDERLINE_UU` | `varchar` |  |  | [ADEMPIERE.C_ORDERLINE.C_ORDERLINE_UU](../../../source/tables/adempiere.c_orderline.md) | `bronze."c_orderline_uu"` |
| `CREATESHIPMENT` | `varchar` |  |  | [ADEMPIERE.C_ORDERLINE.CREATESHIPMENT](../../../source/tables/adempiere.c_orderline.md) | `bronze."createshipment"` |
| `CREATEPRODUCTION` | `varchar` |  |  | [ADEMPIERE.C_ORDERLINE.CREATEPRODUCTION](../../../source/tables/adempiere.c_orderline.md) | `bronze."createproduction"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `C_ORDERLINE_ID` | unique | primary-key | the source's primary key | — |
| `C_ORDERLINE_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | foreign-key | foreign key ADORG_CORDERLINE | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `C_ORDER_ID` | not_null | not-null | the source column is NOT NULL | — |
| `C_ORDER_ID` | relationships → ADEMPIERE__C_ORDER."C_ORDER_ID" | foreign-key | foreign key CORDER_CORDERLINE | — |
| `LINE` | not_null | not-null | the source column is NOT NULL | — |
| `C_BPARTNER_ID` | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | foreign-key | foreign key CBPARTNER_SOLINE | — |
| `C_BPARTNER_LOCATION_ID` | relationships → ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID" | foreign-key | foreign key CBPARTNERLOCATION_SOLINE | — |
| `DATEORDERED` | not_null | not-null | the source column is NOT NULL | — |
| `M_PRODUCT_ID` | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | foreign-key | foreign key MPRODUCT_CORDERLINE | — |
| `M_WAREHOUSE_ID` | not_null | not-null | the source column is NOT NULL | — |
| `M_WAREHOUSE_ID` | relationships → ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID" | foreign-key | foreign key MWAREHOUSE_CORDERLINE | — |
| `C_UOM_ID` | not_null | not-null | the source column is NOT NULL | — |
| `C_UOM_ID` | relationships → ADEMPIERE__C_UOM."C_UOM_ID" | foreign-key | foreign key CUOM_CORDERLINE | — |
| `QTYORDERED` | not_null | not-null | the source column is NOT NULL | — |
| `QTYRESERVED` | not_null | not-null | the source column is NOT NULL | — |
| `QTYDELIVERED` | not_null | not-null | the source column is NOT NULL | — |
| `QTYINVOICED` | not_null | not-null | the source column is NOT NULL | — |
| `M_SHIPPER_ID` | relationships → ADEMPIERE__M_SHIPPER."M_SHIPPER_ID" | foreign-key | foreign key MSHIPPER_CORDERLINE | — |
| `C_CURRENCY_ID` | not_null | not-null | the source column is NOT NULL | — |
| `C_CURRENCY_ID` | relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID" | foreign-key | foreign key CCURRENCY_CORDERLINE | — |
| `PRICELIST` | not_null | not-null | the source column is NOT NULL | — |
| `PRICEACTUAL` | not_null | not-null | the source column is NOT NULL | — |
| `PRICELIMIT` | not_null | not-null | the source column is NOT NULL | — |
| `LINENETAMT` | not_null | not-null | the source column is NOT NULL | — |
| `FREIGHTAMT` | not_null | not-null | the source column is NOT NULL | — |
| `C_CHARGE_ID` | relationships → ADEMPIERE__C_CHARGE."C_CHARGE_ID" | foreign-key | foreign key CCHARGE_CORDERLINE | — |
| `C_TAX_ID` | not_null | not-null | the source column is NOT NULL | — |
| `C_TAX_ID` | relationships → ADEMPIERE__C_TAX."C_TAX_ID" | foreign-key | foreign key CTAX_CORDERLINE | — |
| `S_RESOURCEASSIGNMENT_ID` | relationships → ADEMPIERE__S_RESOURCEASSIGNMENT."S_RESOURCEASSIGNMENT_ID" | foreign-key | foreign key SRESOURCEASSIGN_CORDERLINE | — |
| `REF_ORDERLINE_ID` | relationships → ADEMPIERE__C_ORDERLINE."C_ORDERLINE_ID" | foreign-key | foreign key CORDERLINE_REF | — |
| `M_ATTRIBUTESETINSTANCE_ID` | relationships → ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID" | foreign-key | foreign key MATTRSETINST_CORDERLINE | — |
| `ISDESCRIPTION` | not_null | not-null | the source column is NOT NULL | — |
| `PROCESSED` | not_null | not-null | the source column is NOT NULL | — |
| `QTYENTERED` | not_null | not-null | the source column is NOT NULL | — |
| `PRICEENTERED` | not_null | not-null | the source column is NOT NULL | — |
| `C_PROJECT_ID` | relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID" | foreign-key | foreign key CPROJECT_CORDERLINE | — |
| `QTYLOSTSALES` | not_null | not-null | the source column is NOT NULL | — |
| `C_PROJECTPHASE_ID` | relationships → ADEMPIERE__C_PROJECTPHASE."C_PROJECTPHASE_ID" | foreign-key | foreign key CPROJECTPHASE_CORDERLINE | — |
| `C_PROJECTTASK_ID` | relationships → ADEMPIERE__C_PROJECTTASK."C_PROJECTTASK_ID" | foreign-key | foreign key CPROJECTTASK_CORDERLINE | — |
| `C_CAMPAIGN_ID` | relationships → ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID" | foreign-key | foreign key CCAMPAIGN_CORDERLINE | — |
| `C_ACTIVITY_ID` | relationships → ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID" | foreign-key | foreign key CACTIVITY_CORDERLINE | — |
| `USER1_ID` | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID" | foreign-key | foreign key CELEMENRVALUEUSER1_CORDERLINE | — |
| `USER2_ID` | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID" | foreign-key | foreign key CELEMENRVALUEUSER2_CORDERLINE | — |
| `AD_ORGTRX_ID` | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | foreign-key | foreign key ADORGTRX_CORDERLINE | — |
| `LINK_ORDERLINE_ID` | relationships → ADEMPIERE__C_ORDERLINE."C_ORDERLINE_ID" | foreign-key | foreign key LINKORDERLINE_CORDERLINE | — |
| `PP_COST_COLLECTOR_ID` | relationships → ADEMPIERE__PP_COST_COLLECTOR."PP_COST_COLLECTOR_ID" | foreign-key | foreign key PPCOSTCOLLECTOR_CORDERLINE | — |
| `M_PROMOTION_ID` | relationships → ADEMPIERE__M_PROMOTION."M_PROMOTION_ID" | foreign-key | foreign key MPROMOTION_CORDERLINE | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='C_ORDERLINE') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'C_ORDERLINE') }}
)

select
    "C_ORDERLINE_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "C_ORDER_ID",
    "LINE",
    "C_BPARTNER_ID",
    "C_BPARTNER_LOCATION_ID",
    "DATEORDERED",
    "DATEPROMISED",
    "DATEDELIVERED",
    "DATEINVOICED",
    "DESCRIPTION",
    "M_PRODUCT_ID",
    "M_WAREHOUSE_ID",
    "C_UOM_ID",
    "QTYORDERED",
    "QTYRESERVED",
    "QTYDELIVERED",
    "QTYINVOICED",
    "M_SHIPPER_ID",
    "C_CURRENCY_ID",
    "PRICELIST",
    "PRICEACTUAL",
    "PRICELIMIT",
    "LINENETAMT",
    "DISCOUNT",
    "FREIGHTAMT",
    "C_CHARGE_ID",
    "C_TAX_ID",
    "S_RESOURCEASSIGNMENT_ID",
    "REF_ORDERLINE_ID",
    "M_ATTRIBUTESETINSTANCE_ID",
    case "ISDESCRIPTION" when 'Y' then true when 'N' then false end as "ISDESCRIPTION",
    case "PROCESSED" when 'Y' then true when 'N' then false end as "PROCESSED",
    "QTYENTERED",
    "PRICEENTERED",
    "C_PROJECT_ID",
    "PRICECOST",
    "QTYLOSTSALES",
    "C_PROJECTPHASE_ID",
    "C_PROJECTTASK_ID",
    "RRSTARTDATE",
    "RRAMT",
    "C_CAMPAIGN_ID",
    "C_ACTIVITY_ID",
    "USER1_ID",
    "USER2_ID",
    "AD_ORGTRX_ID",
    "LINK_ORDERLINE_ID",
    "PP_COST_COLLECTOR_ID",
    "M_PROMOTION_ID",
    "C_ORDERLINE_UU",
    "CREATESHIPMENT",
    "CREATEPRODUCTION",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from bronze
```
