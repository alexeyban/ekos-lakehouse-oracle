---
title: "ADEMPIERE__M_PRODUCT_ACCT"
order: 882
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.6cdc29
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__M_PRODUCT_ACCT

|  |  |
|---|---|
| Source | [ADEMPIERE.M_PRODUCT_ACCT](../../../source/tables/adempiere.m_product_acct.md) |
| Bronze | `bronze_idem_ADEMPIERE.M_PRODUCT_ACCT` |
| Relation | `silver_ADEMPIERE.M_PRODUCT_ACCT` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__M_PRODUCT_ACCT.sql` |
| Materialized | table |
| Key | M_PRODUCT_ID, C_ACCTSCHEMA_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `M_PRODUCT_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | [ADEMPIERE.M_PRODUCT_ACCT.M_PRODUCT_ID](../../../source/tables/adempiere.m_product_acct.md) | `bronze."m_product_id"` |
| `C_ACCTSCHEMA_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID" | [ADEMPIERE.M_PRODUCT_ACCT.C_ACCTSCHEMA_ID](../../../source/tables/adempiere.m_product_acct.md) | `bronze."c_acctschema_id"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.M_PRODUCT_ACCT.AD_CLIENT_ID](../../../source/tables/adempiere.m_product_acct.md) | `bronze."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.M_PRODUCT_ACCT.AD_ORG_ID](../../../source/tables/adempiere.m_product_acct.md) | `bronze."ad_org_id"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.M_PRODUCT_ACCT.ISACTIVE](../../../source/tables/adempiere.m_product_acct.md) | `CASE bronze."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.M_PRODUCT_ACCT.CREATED](../../../source/tables/adempiere.m_product_acct.md) | `bronze."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.M_PRODUCT_ACCT.CREATEDBY](../../../source/tables/adempiere.m_product_acct.md) | `bronze."createdby"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.M_PRODUCT_ACCT.UPDATED](../../../source/tables/adempiere.m_product_acct.md) | `bronze."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.M_PRODUCT_ACCT.UPDATEDBY](../../../source/tables/adempiere.m_product_acct.md) | `bronze."updatedby"` |
| `P_REVENUE_ACCT` | `bigint` |  | not_null, relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.M_PRODUCT_ACCT.P_REVENUE_ACCT](../../../source/tables/adempiere.m_product_acct.md) | `bronze."p_revenue_acct"` |
| `P_EXPENSE_ACCT` | `bigint` |  | not_null, relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.M_PRODUCT_ACCT.P_EXPENSE_ACCT](../../../source/tables/adempiere.m_product_acct.md) | `bronze."p_expense_acct"` |
| `P_ASSET_ACCT` | `bigint` |  | not_null, relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.M_PRODUCT_ACCT.P_ASSET_ACCT](../../../source/tables/adempiere.m_product_acct.md) | `bronze."p_asset_acct"` |
| `P_PURCHASEPRICEVARIANCE_ACCT` | `bigint` |  | not_null, relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.M_PRODUCT_ACCT.P_PURCHASEPRICEVARIANCE_ACCT](../../../source/tables/adempiere.m_product_acct.md) | `bronze."p_purchasepricevariance_acct"` |
| `P_INVOICEPRICEVARIANCE_ACCT` | `bigint` |  | not_null, relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.M_PRODUCT_ACCT.P_INVOICEPRICEVARIANCE_ACCT](../../../source/tables/adempiere.m_product_acct.md) | `bronze."p_invoicepricevariance_acct"` |
| `P_COGS_ACCT` | `bigint` |  | not_null, relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.M_PRODUCT_ACCT.P_COGS_ACCT](../../../source/tables/adempiere.m_product_acct.md) | `bronze."p_cogs_acct"` |
| `P_TRADEDISCOUNTREC_ACCT` | `bigint` |  | not_null, relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.M_PRODUCT_ACCT.P_TRADEDISCOUNTREC_ACCT](../../../source/tables/adempiere.m_product_acct.md) | `bronze."p_tradediscountrec_acct"` |
| `P_TRADEDISCOUNTGRANT_ACCT` | `bigint` |  | not_null, relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.M_PRODUCT_ACCT.P_TRADEDISCOUNTGRANT_ACCT](../../../source/tables/adempiere.m_product_acct.md) | `bronze."p_tradediscountgrant_acct"` |
| `P_INVENTORYCLEARING_ACCT` | `bigint` |  | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.M_PRODUCT_ACCT.P_INVENTORYCLEARING_ACCT](../../../source/tables/adempiere.m_product_acct.md) | `bronze."p_inventoryclearing_acct"` |
| `P_COSTADJUSTMENT_ACCT` | `bigint` |  | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.M_PRODUCT_ACCT.P_COSTADJUSTMENT_ACCT](../../../source/tables/adempiere.m_product_acct.md) | `bronze."p_costadjustment_acct"` |
| `P_WIP_ACCT` | `bigint` |  | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.M_PRODUCT_ACCT.P_WIP_ACCT](../../../source/tables/adempiere.m_product_acct.md) | `bronze."p_wip_acct"` |
| `P_METHODCHANGEVARIANCE_ACCT` | `bigint` |  | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.M_PRODUCT_ACCT.P_METHODCHANGEVARIANCE_ACCT](../../../source/tables/adempiere.m_product_acct.md) | `bronze."p_methodchangevariance_acct"` |
| `P_USAGEVARIANCE_ACCT` | `bigint` |  | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.M_PRODUCT_ACCT.P_USAGEVARIANCE_ACCT](../../../source/tables/adempiere.m_product_acct.md) | `bronze."p_usagevariance_acct"` |
| `P_RATEVARIANCE_ACCT` | `bigint` |  | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.M_PRODUCT_ACCT.P_RATEVARIANCE_ACCT](../../../source/tables/adempiere.m_product_acct.md) | `bronze."p_ratevariance_acct"` |
| `P_MIXVARIANCE_ACCT` | `bigint` |  | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.M_PRODUCT_ACCT.P_MIXVARIANCE_ACCT](../../../source/tables/adempiere.m_product_acct.md) | `bronze."p_mixvariance_acct"` |
| `P_FLOORSTOCK_ACCT` | `bigint` |  | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.M_PRODUCT_ACCT.P_FLOORSTOCK_ACCT](../../../source/tables/adempiere.m_product_acct.md) | `bronze."p_floorstock_acct"` |
| `P_COSTOFPRODUCTION_ACCT` | `bigint` |  | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.M_PRODUCT_ACCT.P_COSTOFPRODUCTION_ACCT](../../../source/tables/adempiere.m_product_acct.md) | `bronze."p_costofproduction_acct"` |
| `P_LABOR_ACCT` | `bigint` |  | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.M_PRODUCT_ACCT.P_LABOR_ACCT](../../../source/tables/adempiere.m_product_acct.md) | `bronze."p_labor_acct"` |
| `P_BURDEN_ACCT` | `bigint` |  | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.M_PRODUCT_ACCT.P_BURDEN_ACCT](../../../source/tables/adempiere.m_product_acct.md) | `bronze."p_burden_acct"` |
| `P_OUTSIDEPROCESSING_ACCT` | `bigint` |  | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.M_PRODUCT_ACCT.P_OUTSIDEPROCESSING_ACCT](../../../source/tables/adempiere.m_product_acct.md) | `bronze."p_outsideprocessing_acct"` |
| `P_OVERHEAD_ACCT` | `bigint` |  | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.M_PRODUCT_ACCT.P_OVERHEAD_ACCT](../../../source/tables/adempiere.m_product_acct.md) | `bronze."p_overhead_acct"` |
| `P_SCRAP_ACCT` | `bigint` |  | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.M_PRODUCT_ACCT.P_SCRAP_ACCT](../../../source/tables/adempiere.m_product_acct.md) | `bronze."p_scrap_acct"` |
| `P_AVERAGECOSTVARIANCE_ACCT` | `bigint` |  | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.M_PRODUCT_ACCT.P_AVERAGECOSTVARIANCE_ACCT](../../../source/tables/adempiere.m_product_acct.md) | `bronze."p_averagecostvariance_acct"` |
| `M_PRODUCT_ACCT_UU` | `varchar` |  |  | [ADEMPIERE.M_PRODUCT_ACCT.M_PRODUCT_ACCT_UU](../../../source/tables/adempiere.m_product_acct.md) | `bronze."m_product_acct_uu"` |
| `P_LANDEDCOSTCLEARING_ACCT` | `bigint` |  | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.M_PRODUCT_ACCT.P_LANDEDCOSTCLEARING_ACCT](../../../source/tables/adempiere.m_product_acct.md) | `bronze."p_landedcostclearing_acct"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| _model_ | unique combination (M_PRODUCT_ID, C_ACCTSCHEMA_ID) | primary-key | the source's primary key | — |
| `M_PRODUCT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `M_PRODUCT_ID` | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | foreign-key | foreign key M_PRODUCT_M_PRODUCT_ACCT | — |
| `C_ACCTSCHEMA_ID` | not_null | not-null | the source column is NOT NULL | — |
| `C_ACCTSCHEMA_ID` | relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID" | foreign-key | foreign key CACCTSCHEMA_MPRODUCTACCT | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `P_REVENUE_ACCT` | not_null | not-null | the source column is NOT NULL | — |
| `P_REVENUE_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key VC_PREVENUE_MPRODUCT | — |
| `P_EXPENSE_ACCT` | not_null | not-null | the source column is NOT NULL | — |
| `P_EXPENSE_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key VC_PEXPENSE_MPRODUCT | — |
| `P_ASSET_ACCT` | not_null | not-null | the source column is NOT NULL | — |
| `P_ASSET_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key VC_PASSET_MPRODUCT | — |
| `P_PURCHASEPRICEVARIANCE_ACCT` | not_null | not-null | the source column is NOT NULL | — |
| `P_PURCHASEPRICEVARIANCE_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key VC_PPURCHASEPV_MPRODUCT | — |
| `P_INVOICEPRICEVARIANCE_ACCT` | not_null | not-null | the source column is NOT NULL | — |
| `P_INVOICEPRICEVARIANCE_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key VC_PINVOICEPV_MPRODUCT | — |
| `P_COGS_ACCT` | not_null | not-null | the source column is NOT NULL | — |
| `P_COGS_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key VC_PCOGS_MPRODUCT | — |
| `P_TRADEDISCOUNTREC_ACCT` | not_null | not-null | the source column is NOT NULL | — |
| `P_TRADEDISCOUNTREC_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key VC_PTDISCOUNTREC_MPRODUCT | — |
| `P_TRADEDISCOUNTGRANT_ACCT` | not_null | not-null | the source column is NOT NULL | — |
| `P_TRADEDISCOUNTGRANT_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key VC_PTDISCOUNTGRANT_MPRODUCT | — |
| `P_INVENTORYCLEARING_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key PINVENTORYCLEARING_MPRODUCTACC | — |
| `P_COSTADJUSTMENT_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key PCOSTADJUSTMENT_MPRODUCTACCT | — |
| `P_WIP_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key PWIP_MPRODUCTACCT | — |
| `P_METHODCHANGEVARIANCE_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key PMETHODCHANGEVARIANCE_MPRODUCT | — |
| `P_USAGEVARIANCE_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key PUSAGEVARIANCE_MPRODUCTACCT | — |
| `P_RATEVARIANCE_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key PRATEVARIANCE_MPRODUCTACCT | — |
| `P_MIXVARIANCE_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key PMIXVARIANCE_MPRODUCTACCT | — |
| `P_FLOORSTOCK_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key PFLOORSTOCK_MPRODUCTACCT | — |
| `P_COSTOFPRODUCTION_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key PCOSTOFPRODUCTION_MPRODUCTACCT | — |
| `P_LABOR_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key PLABOR_MPRODUCTACCT | — |
| `P_BURDEN_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key PBURDEN_MPRODUCTACCT | — |
| `P_OUTSIDEPROCESSING_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key POUTSIDEPROCESSING_MPRODUCTACC | — |
| `P_OVERHEAD_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key POVERHEAD_MPRODUCTACCT | — |
| `P_SCRAP_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key PSCRAP_MPRODUCTACCT | — |
| `P_AVERAGECOSTVARIANCE_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key PAVERAGECOSTVARIANCE_MPRODUCTA | — |
| `P_LANDEDCOSTCLEARING_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key PLANDEDCOSTCLEARINGVC_MPRODACC | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='M_PRODUCT_ACCT') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'M_PRODUCT_ACCT') }}
)

select
    "M_PRODUCT_ID",
    "C_ACCTSCHEMA_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "P_REVENUE_ACCT",
    "P_EXPENSE_ACCT",
    "P_ASSET_ACCT",
    "P_PURCHASEPRICEVARIANCE_ACCT",
    "P_INVOICEPRICEVARIANCE_ACCT",
    "P_COGS_ACCT",
    "P_TRADEDISCOUNTREC_ACCT",
    "P_TRADEDISCOUNTGRANT_ACCT",
    "P_INVENTORYCLEARING_ACCT",
    "P_COSTADJUSTMENT_ACCT",
    "P_WIP_ACCT",
    "P_METHODCHANGEVARIANCE_ACCT",
    "P_USAGEVARIANCE_ACCT",
    "P_RATEVARIANCE_ACCT",
    "P_MIXVARIANCE_ACCT",
    "P_FLOORSTOCK_ACCT",
    "P_COSTOFPRODUCTION_ACCT",
    "P_LABOR_ACCT",
    "P_BURDEN_ACCT",
    "P_OUTSIDEPROCESSING_ACCT",
    "P_OVERHEAD_ACCT",
    "P_SCRAP_ACCT",
    "P_AVERAGECOSTVARIANCE_ACCT",
    "M_PRODUCT_ACCT_UU",
    "P_LANDEDCOSTCLEARING_ACCT",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from bronze
```
