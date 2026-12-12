---
title: "ADEMPIERE__M_PRODUCT_CATEGORY_ACCT"
order: 885
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.81f533
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__M_PRODUCT_CATEGORY_ACCT

The silver table `silver_ADEMPIERE.M_PRODUCT_CATEGORY_ACCT` holds the source table `ADEMPIERE.M_PRODUCT_CATEGORY_ACCT` cleaned and typed for use: 37 column(s) checked by 46 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.M_PRODUCT_CATEGORY_ACCT](../../../source/data-model/m/m_product_category_acct.md) |
| Bronze | `bronze_idem_ADEMPIERE.M_PRODUCT_CATEGORY_ACCT` |
| Relation | `silver_ADEMPIERE.M_PRODUCT_CATEGORY_ACCT` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__M_PRODUCT_CATEGORY_ACCT.sql` |
| Materialized | table |
| Key | M_PRODUCT_CATEGORY_ID, C_ACCTSCHEMA_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `M_PRODUCT_CATEGORY_ID` | `bigint` | not_null, relationships → ADEMPIERE__M_PRODUCT_CATEGORY."M_PRODUCT_CATEGORY_ID" | [ADEMPIERE.M_PRODUCT_CATEGORY_ACCT.M_PRODUCT_CATEGORY_ID](../../../source/data-model/m/m_product_category_acct.md) | `bronze."m_product_category_id"` |
| `C_ACCTSCHEMA_ID` | `bigint` | not_null, relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID" | [ADEMPIERE.M_PRODUCT_CATEGORY_ACCT.C_ACCTSCHEMA_ID](../../../source/data-model/m/m_product_category_acct.md) | `bronze."c_acctschema_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.M_PRODUCT_CATEGORY_ACCT.AD_CLIENT_ID](../../../source/data-model/m/m_product_category_acct.md) | `bronze."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.M_PRODUCT_CATEGORY_ACCT.AD_ORG_ID](../../../source/data-model/m/m_product_category_acct.md) | `bronze."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.M_PRODUCT_CATEGORY_ACCT.ISACTIVE](../../../source/data-model/m/m_product_category_acct.md) | `CASE bronze."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.M_PRODUCT_CATEGORY_ACCT.CREATED](../../../source/data-model/m/m_product_category_acct.md) | `bronze."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.M_PRODUCT_CATEGORY_ACCT.CREATEDBY](../../../source/data-model/m/m_product_category_acct.md) | `bronze."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.M_PRODUCT_CATEGORY_ACCT.UPDATED](../../../source/data-model/m/m_product_category_acct.md) | `bronze."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.M_PRODUCT_CATEGORY_ACCT.UPDATEDBY](../../../source/data-model/m/m_product_category_acct.md) | `bronze."updatedby"` |
| `P_REVENUE_ACCT` | `bigint` | not_null, relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.M_PRODUCT_CATEGORY_ACCT.P_REVENUE_ACCT](../../../source/data-model/m/m_product_category_acct.md) | `bronze."p_revenue_acct"` |
| `P_EXPENSE_ACCT` | `bigint` | not_null, relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.M_PRODUCT_CATEGORY_ACCT.P_EXPENSE_ACCT](../../../source/data-model/m/m_product_category_acct.md) | `bronze."p_expense_acct"` |
| `P_ASSET_ACCT` | `bigint` | not_null, relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.M_PRODUCT_CATEGORY_ACCT.P_ASSET_ACCT](../../../source/data-model/m/m_product_category_acct.md) | `bronze."p_asset_acct"` |
| `P_COGS_ACCT` | `bigint` | not_null, relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.M_PRODUCT_CATEGORY_ACCT.P_COGS_ACCT](../../../source/data-model/m/m_product_category_acct.md) | `bronze."p_cogs_acct"` |
| `P_PURCHASEPRICEVARIANCE_ACCT` | `bigint` | not_null, relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.M_PRODUCT_CATEGORY_ACCT.P_PURCHASEPRICEVARIANCE_ACCT](../../../source/data-model/m/m_product_category_acct.md) | `bronze."p_purchasepricevariance_acct"` |
| `P_INVOICEPRICEVARIANCE_ACCT` | `bigint` | not_null, relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.M_PRODUCT_CATEGORY_ACCT.P_INVOICEPRICEVARIANCE_ACCT](../../../source/data-model/m/m_product_category_acct.md) | `bronze."p_invoicepricevariance_acct"` |
| `P_TRADEDISCOUNTREC_ACCT` | `bigint` | not_null, relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.M_PRODUCT_CATEGORY_ACCT.P_TRADEDISCOUNTREC_ACCT](../../../source/data-model/m/m_product_category_acct.md) | `bronze."p_tradediscountrec_acct"` |
| `P_TRADEDISCOUNTGRANT_ACCT` | `bigint` | not_null, relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.M_PRODUCT_CATEGORY_ACCT.P_TRADEDISCOUNTGRANT_ACCT](../../../source/data-model/m/m_product_category_acct.md) | `bronze."p_tradediscountgrant_acct"` |
| `PROCESSING` | `boolean` |  | [ADEMPIERE.M_PRODUCT_CATEGORY_ACCT.PROCESSING](../../../source/data-model/m/m_product_category_acct.md) | `CASE bronze."processing" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `COSTINGMETHOD` | `varchar` | accepted values `A` Average PO, `F` Fifo, `I` Average Invoice, `L` Lifo, `S` Standard Costing, `U` User Defined, `i` Last Invoice, `p` Last PO Price, `x` _ | [ADEMPIERE.M_PRODUCT_CATEGORY_ACCT.COSTINGMETHOD](../../../source/data-model/m/m_product_category_acct.md) | `bronze."costingmethod"` |
| `COSTINGLEVEL` | `varchar` | accepted values `B` Batch/Lot, `C` Client, `O` Organization | [ADEMPIERE.M_PRODUCT_CATEGORY_ACCT.COSTINGLEVEL](../../../source/data-model/m/m_product_category_acct.md) | `bronze."costinglevel"` |
| `P_INVENTORYCLEARING_ACCT` | `bigint` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.M_PRODUCT_CATEGORY_ACCT.P_INVENTORYCLEARING_ACCT](../../../source/data-model/m/m_product_category_acct.md) | `bronze."p_inventoryclearing_acct"` |
| `P_COSTADJUSTMENT_ACCT` | `bigint` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.M_PRODUCT_CATEGORY_ACCT.P_COSTADJUSTMENT_ACCT](../../../source/data-model/m/m_product_category_acct.md) | `bronze."p_costadjustment_acct"` |
| `P_FLOORSTOCK_ACCT` | `bigint` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.M_PRODUCT_CATEGORY_ACCT.P_FLOORSTOCK_ACCT](../../../source/data-model/m/m_product_category_acct.md) | `bronze."p_floorstock_acct"` |
| `P_WIP_ACCT` | `bigint` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.M_PRODUCT_CATEGORY_ACCT.P_WIP_ACCT](../../../source/data-model/m/m_product_category_acct.md) | `bronze."p_wip_acct"` |
| `P_METHODCHANGEVARIANCE_ACCT` | `bigint` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.M_PRODUCT_CATEGORY_ACCT.P_METHODCHANGEVARIANCE_ACCT](../../../source/data-model/m/m_product_category_acct.md) | `bronze."p_methodchangevariance_acct"` |
| `P_USAGEVARIANCE_ACCT` | `bigint` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.M_PRODUCT_CATEGORY_ACCT.P_USAGEVARIANCE_ACCT](../../../source/data-model/m/m_product_category_acct.md) | `bronze."p_usagevariance_acct"` |
| `P_RATEVARIANCE_ACCT` | `bigint` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.M_PRODUCT_CATEGORY_ACCT.P_RATEVARIANCE_ACCT](../../../source/data-model/m/m_product_category_acct.md) | `bronze."p_ratevariance_acct"` |
| `P_MIXVARIANCE_ACCT` | `bigint` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.M_PRODUCT_CATEGORY_ACCT.P_MIXVARIANCE_ACCT](../../../source/data-model/m/m_product_category_acct.md) | `bronze."p_mixvariance_acct"` |
| `P_COSTOFPRODUCTION_ACCT` | `bigint` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.M_PRODUCT_CATEGORY_ACCT.P_COSTOFPRODUCTION_ACCT](../../../source/data-model/m/m_product_category_acct.md) | `bronze."p_costofproduction_acct"` |
| `P_LABOR_ACCT` | `bigint` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.M_PRODUCT_CATEGORY_ACCT.P_LABOR_ACCT](../../../source/data-model/m/m_product_category_acct.md) | `bronze."p_labor_acct"` |
| `P_BURDEN_ACCT` | `bigint` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.M_PRODUCT_CATEGORY_ACCT.P_BURDEN_ACCT](../../../source/data-model/m/m_product_category_acct.md) | `bronze."p_burden_acct"` |
| `P_OUTSIDEPROCESSING_ACCT` | `bigint` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.M_PRODUCT_CATEGORY_ACCT.P_OUTSIDEPROCESSING_ACCT](../../../source/data-model/m/m_product_category_acct.md) | `bronze."p_outsideprocessing_acct"` |
| `P_OVERHEAD_ACCT` | `bigint` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.M_PRODUCT_CATEGORY_ACCT.P_OVERHEAD_ACCT](../../../source/data-model/m/m_product_category_acct.md) | `bronze."p_overhead_acct"` |
| `P_SCRAP_ACCT` | `bigint` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.M_PRODUCT_CATEGORY_ACCT.P_SCRAP_ACCT](../../../source/data-model/m/m_product_category_acct.md) | `bronze."p_scrap_acct"` |
| `P_AVERAGECOSTVARIANCE_ACCT` | `bigint` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.M_PRODUCT_CATEGORY_ACCT.P_AVERAGECOSTVARIANCE_ACCT](../../../source/data-model/m/m_product_category_acct.md) | `bronze."p_averagecostvariance_acct"` |
| `M_PRODUCT_CATEGORY_ACCT_UU` | `varchar` |  | [ADEMPIERE.M_PRODUCT_CATEGORY_ACCT.M_PRODUCT_CATEGORY_ACCT_UU](../../../source/data-model/m/m_product_category_acct.md) | `bronze."m_product_category_acct_uu"` |
| `P_LANDEDCOSTCLEARING_ACCT` | `bigint` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.M_PRODUCT_CATEGORY_ACCT.P_LANDEDCOSTCLEARING_ACCT](../../../source/data-model/m/m_product_category_acct.md) | `bronze."p_landedcostclearing_acct"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| _model_ | unique combination (M_PRODUCT_CATEGORY_ID, C_ACCTSCHEMA_ID) | primary-key | the source's primary key |
| `M_PRODUCT_CATEGORY_ID` | not_null | not-null | the source column is NOT NULL |
| `M_PRODUCT_CATEGORY_ID` | relationships → ADEMPIERE__M_PRODUCT_CATEGORY."M_PRODUCT_CATEGORY_ID" | foreign-key | foreign key MPRODCAT_MPRODCATACCT |
| `C_ACCTSCHEMA_ID` | not_null | not-null | the source column is NOT NULL |
| `C_ACCTSCHEMA_ID` | relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID" | foreign-key | foreign key CACCTSCHEMA_MPRODCATACCT |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `P_REVENUE_ACCT` | not_null | not-null | the source column is NOT NULL |
| `P_REVENUE_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key VC_PREVENUE_MPRODUCTCATEGORY |
| `P_EXPENSE_ACCT` | not_null | not-null | the source column is NOT NULL |
| `P_EXPENSE_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key VC_PEXPENSE_MPRODUCTCATEGORY |
| `P_ASSET_ACCT` | not_null | not-null | the source column is NOT NULL |
| `P_ASSET_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key VC_PASSET_MPRODUCTCATEGORY |
| `P_COGS_ACCT` | not_null | not-null | the source column is NOT NULL |
| `P_COGS_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key VC_PCOGS_MPRODUCTCATEGORY |
| `P_PURCHASEPRICEVARIANCE_ACCT` | not_null | not-null | the source column is NOT NULL |
| `P_PURCHASEPRICEVARIANCE_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key VC_PPURCHASEPV_MPRODUCTCATEGOR |
| `P_INVOICEPRICEVARIANCE_ACCT` | not_null | not-null | the source column is NOT NULL |
| `P_INVOICEPRICEVARIANCE_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key VC_PINVOICEPV_MPRODUCTCATEGORY |
| `P_TRADEDISCOUNTREC_ACCT` | not_null | not-null | the source column is NOT NULL |
| `P_TRADEDISCOUNTREC_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key VC_PTDISCOUNTREC_MPRODUCTCATEG |
| `P_TRADEDISCOUNTGRANT_ACCT` | not_null | not-null | the source column is NOT NULL |
| `P_TRADEDISCOUNTGRANT_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key VC_PTDISCOUNTGRANT_MPRODUCTCAT |
| `COSTINGMETHOD` | accepted values `A` Average PO, `F` Fifo, `I` Average Invoice, `L` Lifo, `S` Standard Costing, `U` User Defined, `i` Last Invoice, `p` Last PO Price, `x` _ | code-list | the application model's list (code-declared; the dictionary can add values) |
| `COSTINGLEVEL` | accepted values `B` Batch/Lot, `C` Client, `O` Organization | code-list | the application model's list (code-declared; the dictionary can add values) |
| `P_INVENTORYCLEARING_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key PINVENTORYCLEARING_MPRODUCTCAT |
| `P_COSTADJUSTMENT_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key PCOSTADJUSTMENT_MPRODUCTCATEGO |
| `P_FLOORSTOCK_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key PFLOORSTOCK_MPRODUCTCATEGORYAC |
| `P_WIP_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key PWIP_MPRODUCTCATEGORYACCT |
| `P_METHODCHANGEVARIANCE_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key PMETHODCHANGEVARIANCE_MPRODCAT |
| `P_USAGEVARIANCE_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key PUSAGEVARIANCE_MPRODUCTCATEGOR |
| `P_RATEVARIANCE_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key PRATEVARIANCE_MPRODUCTCATEGORY |
| `P_MIXVARIANCE_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key PMIXVARIANCE_MPRODUCTCATEGORYA |
| `P_COSTOFPRODUCTION_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key PCOSTOFPRODUCTION_MPRODUCTCATE |
| `P_LABOR_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key PLABOR_MPRODUCTCATEGORYACCT |
| `P_BURDEN_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key PBURDEN_MPRODUCTCATEGORYACCT |
| `P_OUTSIDEPROCESSING_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key POUTSIDEPROCESSING_MPRODUCTCAT |
| `P_OVERHEAD_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key POVERHEAD_MPRODUCTCATEGORYACCT |
| `P_SCRAP_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key PSCRAP_MPRODUCTCATEGORYACCT |
| `P_AVERAGECOSTVARIANCE_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key PAVERAGECOSTVARIANCE_MPRODUCTC |
| `P_LANDEDCOSTCLEARING_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key PLANDEDCOSTCLEARINGVC_MPRCATAC |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='M_PRODUCT_CATEGORY_ACCT') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'M_PRODUCT_CATEGORY_ACCT') }}
)

select
    "M_PRODUCT_CATEGORY_ID",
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
    "P_COGS_ACCT",
    "P_PURCHASEPRICEVARIANCE_ACCT",
    "P_INVOICEPRICEVARIANCE_ACCT",
    "P_TRADEDISCOUNTREC_ACCT",
    "P_TRADEDISCOUNTGRANT_ACCT",
    case "PROCESSING" when 'Y' then true when 'N' then false end as "PROCESSING",
    "COSTINGMETHOD",
    "COSTINGLEVEL",
    "P_INVENTORYCLEARING_ACCT",
    "P_COSTADJUSTMENT_ACCT",
    "P_FLOORSTOCK_ACCT",
    "P_WIP_ACCT",
    "P_METHODCHANGEVARIANCE_ACCT",
    "P_USAGEVARIANCE_ACCT",
    "P_RATEVARIANCE_ACCT",
    "P_MIXVARIANCE_ACCT",
    "P_COSTOFPRODUCTION_ACCT",
    "P_LABOR_ACCT",
    "P_BURDEN_ACCT",
    "P_OUTSIDEPROCESSING_ACCT",
    "P_OVERHEAD_ACCT",
    "P_SCRAP_ACCT",
    "P_AVERAGECOSTVARIANCE_ACCT",
    "M_PRODUCT_CATEGORY_ACCT_UU",
    "P_LANDEDCOSTCLEARING_ACCT",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from bronze
```
