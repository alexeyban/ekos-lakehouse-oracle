---
title: "ADEMPIERE__M_COSTDETAIL"
order: 822
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.503f25
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__M_COSTDETAIL

|  |  |
|---|---|
| Source | [ADEMPIERE.M_COSTDETAIL](../../../source/tables/adempiere.m_costdetail.md) |
| Bronze | `bronze_idem_ADEMPIERE.M_COSTDETAIL` |
| Relation | `silver_ADEMPIERE.M_COSTDETAIL` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__M_COSTDETAIL.sql` |
| Materialized | table |
| Key | M_COSTDETAIL_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `M_COSTDETAIL_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.M_COSTDETAIL.M_COSTDETAIL_ID](../../../source/tables/adempiere.m_costdetail.md) | `latest."m_costdetail_id"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" | [ADEMPIERE.M_COSTDETAIL.AD_CLIENT_ID](../../../source/tables/adempiere.m_costdetail.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | [ADEMPIERE.M_COSTDETAIL.AD_ORG_ID](../../../source/tables/adempiere.m_costdetail.md) | `latest."ad_org_id"` |
| `C_ACCTSCHEMA_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID" | [ADEMPIERE.M_COSTDETAIL.C_ACCTSCHEMA_ID](../../../source/tables/adempiere.m_costdetail.md) | `latest."c_acctschema_id"` |
| `M_PRODUCT_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | [ADEMPIERE.M_COSTDETAIL.M_PRODUCT_ID](../../../source/tables/adempiere.m_costdetail.md) | `latest."m_product_id"` |
| `M_ATTRIBUTESETINSTANCE_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID" | [ADEMPIERE.M_COSTDETAIL.M_ATTRIBUTESETINSTANCE_ID](../../../source/tables/adempiere.m_costdetail.md) | `latest."m_attributesetinstance_id"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.M_COSTDETAIL.ISACTIVE](../../../source/tables/adempiere.m_costdetail.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.M_COSTDETAIL.CREATED](../../../source/tables/adempiere.m_costdetail.md) | `latest."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.M_COSTDETAIL.CREATEDBY](../../../source/tables/adempiere.m_costdetail.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.M_COSTDETAIL.UPDATED](../../../source/tables/adempiere.m_costdetail.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.M_COSTDETAIL.UPDATEDBY](../../../source/tables/adempiere.m_costdetail.md) | `latest."updatedby"` |
| `M_COSTELEMENT_ID` | `bigint` |  | relationships → ADEMPIERE__M_COSTELEMENT."M_COSTELEMENT_ID" | [ADEMPIERE.M_COSTDETAIL.M_COSTELEMENT_ID](../../../source/tables/adempiere.m_costdetail.md) | `latest."m_costelement_id"` |
| `C_ORDERLINE_ID` | `bigint` |  | relationships → ADEMPIERE__C_ORDERLINE."C_ORDERLINE_ID" | [ADEMPIERE.M_COSTDETAIL.C_ORDERLINE_ID](../../../source/tables/adempiere.m_costdetail.md) | `latest."c_orderline_id"` |
| `M_INOUTLINE_ID` | `bigint` |  | relationships → ADEMPIERE__M_INOUTLINE."M_INOUTLINE_ID" | [ADEMPIERE.M_COSTDETAIL.M_INOUTLINE_ID](../../../source/tables/adempiere.m_costdetail.md) | `latest."m_inoutline_id"` |
| `C_INVOICELINE_ID` | `bigint` |  | relationships → ADEMPIERE__C_INVOICELINE."C_INVOICELINE_ID" | [ADEMPIERE.M_COSTDETAIL.C_INVOICELINE_ID](../../../source/tables/adempiere.m_costdetail.md) | `latest."c_invoiceline_id"` |
| `M_MOVEMENTLINE_ID` | `bigint` |  | relationships → ADEMPIERE__M_MOVEMENTLINE."M_MOVEMENTLINE_ID" | [ADEMPIERE.M_COSTDETAIL.M_MOVEMENTLINE_ID](../../../source/tables/adempiere.m_costdetail.md) | `latest."m_movementline_id"` |
| `M_INVENTORYLINE_ID` | `bigint` |  | relationships → ADEMPIERE__M_INVENTORYLINE."M_INVENTORYLINE_ID" | [ADEMPIERE.M_COSTDETAIL.M_INVENTORYLINE_ID](../../../source/tables/adempiere.m_costdetail.md) | `latest."m_inventoryline_id"` |
| `M_PRODUCTIONLINE_ID` | `bigint` |  | relationships → ADEMPIERE__M_PRODUCTIONLINE."M_PRODUCTIONLINE_ID" | [ADEMPIERE.M_COSTDETAIL.M_PRODUCTIONLINE_ID](../../../source/tables/adempiere.m_costdetail.md) | `latest."m_productionline_id"` |
| `C_PROJECTISSUE_ID` | `bigint` |  | relationships → ADEMPIERE__C_PROJECTISSUE."C_PROJECTISSUE_ID" | [ADEMPIERE.M_COSTDETAIL.C_PROJECTISSUE_ID](../../../source/tables/adempiere.m_costdetail.md) | `latest."c_projectissue_id"` |
| `ISSOTRX` | `boolean` |  | not_null | [ADEMPIERE.M_COSTDETAIL.ISSOTRX](../../../source/tables/adempiere.m_costdetail.md) | `CASE latest."issotrx" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `AMT` | `decimal(38,10)` |  | not_null | [ADEMPIERE.M_COSTDETAIL.AMT](../../../source/tables/adempiere.m_costdetail.md) | `latest."amt"` |
| `QTY` | `decimal(38,10)` |  | not_null | [ADEMPIERE.M_COSTDETAIL.QTY](../../../source/tables/adempiere.m_costdetail.md) | `latest."qty"` |
| `DELTAAMT` | `decimal(38,10)` |  |  | [ADEMPIERE.M_COSTDETAIL.DELTAAMT](../../../source/tables/adempiere.m_costdetail.md) | `latest."deltaamt"` |
| `DELTAQTY` | `decimal(38,10)` |  |  | [ADEMPIERE.M_COSTDETAIL.DELTAQTY](../../../source/tables/adempiere.m_costdetail.md) | `latest."deltaqty"` |
| `DESCRIPTION` | `varchar` |  |  | [ADEMPIERE.M_COSTDETAIL.DESCRIPTION](../../../source/tables/adempiere.m_costdetail.md) | `latest."description"` |
| `PROCESSED` | `boolean` |  | not_null | [ADEMPIERE.M_COSTDETAIL.PROCESSED](../../../source/tables/adempiere.m_costdetail.md) | `CASE latest."processed" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `PP_COST_COLLECTOR_ID` | `bigint` |  | relationships → ADEMPIERE__PP_COST_COLLECTOR."PP_COST_COLLECTOR_ID" | [ADEMPIERE.M_COSTDETAIL.PP_COST_COLLECTOR_ID](../../../source/tables/adempiere.m_costdetail.md) | `latest."pp_cost_collector_id"` |
| `CURRENTCOSTPRICE` | `decimal(38,10)` |  |  | [ADEMPIERE.M_COSTDETAIL.CURRENTCOSTPRICE](../../../source/tables/adempiere.m_costdetail.md) | `latest."currentcostprice"` |
| `CURRENTQTY` | `decimal(38,10)` |  |  | [ADEMPIERE.M_COSTDETAIL.CURRENTQTY](../../../source/tables/adempiere.m_costdetail.md) | `latest."currentqty"` |
| `CUMULATEDAMT` | `decimal(38,10)` |  |  | [ADEMPIERE.M_COSTDETAIL.CUMULATEDAMT](../../../source/tables/adempiere.m_costdetail.md) | `latest."cumulatedamt"` |
| `CUMULATEDQTY` | `decimal(38,10)` |  |  | [ADEMPIERE.M_COSTDETAIL.CUMULATEDQTY](../../../source/tables/adempiere.m_costdetail.md) | `latest."cumulatedqty"` |
| `M_COSTDETAIL_UU` | `varchar` |  |  | [ADEMPIERE.M_COSTDETAIL.M_COSTDETAIL_UU](../../../source/tables/adempiere.m_costdetail.md) | `latest."m_costdetail_uu"` |
| `M_MATCHINV_ID` | `bigint` |  | relationships → ADEMPIERE__M_MATCHINV."M_MATCHINV_ID" | [ADEMPIERE.M_COSTDETAIL.M_MATCHINV_ID](../../../source/tables/adempiere.m_costdetail.md) | `latest."m_matchinv_id"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `M_COSTDETAIL_ID` | unique | primary-key | the source's primary key | — |
| `M_COSTDETAIL_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" | foreign-key | foreign key ADCLIENT_MCOSTDETAIL | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | foreign-key | foreign key ADORG_MCOSTDETAIL | — |
| `C_ACCTSCHEMA_ID` | not_null | not-null | the source column is NOT NULL | — |
| `C_ACCTSCHEMA_ID` | relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID" | foreign-key | foreign key CACCTSCHEMA_MCOSTDETAIL | — |
| `M_PRODUCT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `M_PRODUCT_ID` | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | foreign-key | foreign key MPRODUCT_MCOSTDETAIL | — |
| `M_ATTRIBUTESETINSTANCE_ID` | not_null | not-null | the source column is NOT NULL | — |
| `M_ATTRIBUTESETINSTANCE_ID` | relationships → ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID" | foreign-key | foreign key MASI_MCOSTDETAIL | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `M_COSTELEMENT_ID` | relationships → ADEMPIERE__M_COSTELEMENT."M_COSTELEMENT_ID" | foreign-key | foreign key MCOSTELEMENT_MCOSTDETAIL | — |
| `C_ORDERLINE_ID` | relationships → ADEMPIERE__C_ORDERLINE."C_ORDERLINE_ID" | foreign-key | foreign key CORDERLINE_MCOSTDETAIL | — |
| `M_INOUTLINE_ID` | relationships → ADEMPIERE__M_INOUTLINE."M_INOUTLINE_ID" | foreign-key | foreign key MINOUTLINE_MCOSTDETAIL | — |
| `C_INVOICELINE_ID` | relationships → ADEMPIERE__C_INVOICELINE."C_INVOICELINE_ID" | foreign-key | foreign key MINVOICELINE_MCOSTDETAIL | — |
| `M_MOVEMENTLINE_ID` | relationships → ADEMPIERE__M_MOVEMENTLINE."M_MOVEMENTLINE_ID" | foreign-key | foreign key MMOVEMENTLINE_MCOSTDETAIL | — |
| `M_INVENTORYLINE_ID` | relationships → ADEMPIERE__M_INVENTORYLINE."M_INVENTORYLINE_ID" | foreign-key | foreign key MINVENTORYLINE_MCOSTDETAIL | — |
| `M_PRODUCTIONLINE_ID` | relationships → ADEMPIERE__M_PRODUCTIONLINE."M_PRODUCTIONLINE_ID" | foreign-key | foreign key MPRODUCTIONLINE_MCOSTDETAIL | — |
| `C_PROJECTISSUE_ID` | relationships → ADEMPIERE__C_PROJECTISSUE."C_PROJECTISSUE_ID" | foreign-key | foreign key CPROJECTISSUE_MCOSTDETAIL | — |
| `ISSOTRX` | not_null | not-null | the source column is NOT NULL | — |
| `AMT` | not_null | not-null | the source column is NOT NULL | — |
| `QTY` | not_null | not-null | the source column is NOT NULL | — |
| `PROCESSED` | not_null | not-null | the source column is NOT NULL | — |
| `PP_COST_COLLECTOR_ID` | relationships → ADEMPIERE__PP_COST_COLLECTOR."PP_COST_COLLECTOR_ID" | foreign-key | foreign key PPCOSTCOLLECTOR_MCOSTDETAIL | — |
| `M_MATCHINV_ID` | relationships → ADEMPIERE__M_MATCHINV."M_MATCHINV_ID" | foreign-key | foreign key MCOSTDETAIL_MATCHINV | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='M_COSTDETAIL') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'M_COSTDETAIL') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "M_COSTDETAIL_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "M_COSTDETAIL_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    "C_ACCTSCHEMA_ID",
    "M_PRODUCT_ID",
    "M_ATTRIBUTESETINSTANCE_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "M_COSTELEMENT_ID",
    "C_ORDERLINE_ID",
    "M_INOUTLINE_ID",
    "C_INVOICELINE_ID",
    "M_MOVEMENTLINE_ID",
    "M_INVENTORYLINE_ID",
    "M_PRODUCTIONLINE_ID",
    "C_PROJECTISSUE_ID",
    case "ISSOTRX" when 'Y' then true when 'N' then false end as "ISSOTRX",
    "AMT",
    "QTY",
    "DELTAAMT",
    "DELTAQTY",
    "DESCRIPTION",
    case "PROCESSED" when 'Y' then true when 'N' then false end as "PROCESSED",
    "PP_COST_COLLECTOR_ID",
    "CURRENTCOSTPRICE",
    "CURRENTQTY",
    "CUMULATEDAMT",
    "CUMULATEDQTY",
    "M_COSTDETAIL_UU",
    "M_MATCHINV_ID",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
