---
title: "ADEMPIERE__M_PRODUCT_PO"
order: 887
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.9c4bb8
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__M_PRODUCT_PO

|  |  |
|---|---|
| Source | [ADEMPIERE.M_PRODUCT_PO](../../../source/tables/adempiere.m_product_po.md) |
| Bronze | `bronze_idem_ADEMPIERE.M_PRODUCT_PO` |
| Relation | `silver_ADEMPIERE.M_PRODUCT_PO` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__M_PRODUCT_PO.sql` |
| Materialized | table |
| Key | M_PRODUCT_ID, C_BPARTNER_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `M_PRODUCT_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | [ADEMPIERE.M_PRODUCT_PO.M_PRODUCT_ID](../../../source/tables/adempiere.m_product_po.md) | `bronze."m_product_id"` |
| `C_BPARTNER_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | [ADEMPIERE.M_PRODUCT_PO.C_BPARTNER_ID](../../../source/tables/adempiere.m_product_po.md) | `bronze."c_bpartner_id"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" | [ADEMPIERE.M_PRODUCT_PO.AD_CLIENT_ID](../../../source/tables/adempiere.m_product_po.md) | `bronze."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | [ADEMPIERE.M_PRODUCT_PO.AD_ORG_ID](../../../source/tables/adempiere.m_product_po.md) | `bronze."ad_org_id"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.M_PRODUCT_PO.ISACTIVE](../../../source/tables/adempiere.m_product_po.md) | `CASE bronze."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.M_PRODUCT_PO.CREATED](../../../source/tables/adempiere.m_product_po.md) | `bronze."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.M_PRODUCT_PO.CREATEDBY](../../../source/tables/adempiere.m_product_po.md) | `bronze."createdby"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.M_PRODUCT_PO.UPDATED](../../../source/tables/adempiere.m_product_po.md) | `bronze."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.M_PRODUCT_PO.UPDATEDBY](../../../source/tables/adempiere.m_product_po.md) | `bronze."updatedby"` |
| `ISCURRENTVENDOR` | `boolean` |  | not_null | [ADEMPIERE.M_PRODUCT_PO.ISCURRENTVENDOR](../../../source/tables/adempiere.m_product_po.md) | `CASE bronze."iscurrentvendor" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `C_UOM_ID` | `bigint` |  | relationships → ADEMPIERE__C_UOM."C_UOM_ID" | [ADEMPIERE.M_PRODUCT_PO.C_UOM_ID](../../../source/tables/adempiere.m_product_po.md) | `bronze."c_uom_id"` |
| `C_CURRENCY_ID` | `bigint` |  | relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID" | [ADEMPIERE.M_PRODUCT_PO.C_CURRENCY_ID](../../../source/tables/adempiere.m_product_po.md) | `bronze."c_currency_id"` |
| `PRICELIST` | `decimal(38,2)` |  |  | [ADEMPIERE.M_PRODUCT_PO.PRICELIST](../../../source/tables/adempiere.m_product_po.md) | `bronze."pricelist"` |
| `PRICEPO` | `decimal(38,3)` |  |  | [ADEMPIERE.M_PRODUCT_PO.PRICEPO](../../../source/tables/adempiere.m_product_po.md) | `bronze."pricepo"` |
| `PRICEEFFECTIVE` | `timestamp(6)` |  |  | [ADEMPIERE.M_PRODUCT_PO.PRICEEFFECTIVE](../../../source/tables/adempiere.m_product_po.md) | `bronze."priceeffective"` |
| `PRICELASTPO` | `decimal(38,3)` |  |  | [ADEMPIERE.M_PRODUCT_PO.PRICELASTPO](../../../source/tables/adempiere.m_product_po.md) | `bronze."pricelastpo"` |
| `PRICELASTINV` | `decimal(38,3)` |  |  | [ADEMPIERE.M_PRODUCT_PO.PRICELASTINV](../../../source/tables/adempiere.m_product_po.md) | `bronze."pricelastinv"` |
| `VENDORPRODUCTNO` | `varchar` |  | not_null | [ADEMPIERE.M_PRODUCT_PO.VENDORPRODUCTNO](../../../source/tables/adempiere.m_product_po.md) | `bronze."vendorproductno"` |
| `UPC` | `varchar` |  |  | [ADEMPIERE.M_PRODUCT_PO.UPC](../../../source/tables/adempiere.m_product_po.md) | `bronze."upc"` |
| `VENDORCATEGORY` | `varchar` |  |  | [ADEMPIERE.M_PRODUCT_PO.VENDORCATEGORY](../../../source/tables/adempiere.m_product_po.md) | `bronze."vendorcategory"` |
| `DISCONTINUED` | `boolean` |  |  | [ADEMPIERE.M_PRODUCT_PO.DISCONTINUED](../../../source/tables/adempiere.m_product_po.md) | `CASE bronze."discontinued" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `DISCONTINUEDBY` | `timestamp(6)` |  |  | [ADEMPIERE.M_PRODUCT_PO.DISCONTINUEDBY](../../../source/tables/adempiere.m_product_po.md) | `bronze."discontinuedby"` |
| `ORDER_MIN` | `decimal(38,0)` |  |  | [ADEMPIERE.M_PRODUCT_PO.ORDER_MIN](../../../source/tables/adempiere.m_product_po.md) | `bronze."order_min"` |
| `ORDER_PACK` | `decimal(38,0)` |  |  | [ADEMPIERE.M_PRODUCT_PO.ORDER_PACK](../../../source/tables/adempiere.m_product_po.md) | `bronze."order_pack"` |
| `COSTPERORDER` | `decimal(38,0)` |  |  | [ADEMPIERE.M_PRODUCT_PO.COSTPERORDER](../../../source/tables/adempiere.m_product_po.md) | `bronze."costperorder"` |
| `DELIVERYTIME_PROMISED` | `bigint` |  |  | [ADEMPIERE.M_PRODUCT_PO.DELIVERYTIME_PROMISED](../../../source/tables/adempiere.m_product_po.md) | `bronze."deliverytime_promised"` |
| `DELIVERYTIME_ACTUAL` | `bigint` |  |  | [ADEMPIERE.M_PRODUCT_PO.DELIVERYTIME_ACTUAL](../../../source/tables/adempiere.m_product_po.md) | `bronze."deliverytime_actual"` |
| `QUALITYRATING` | `decimal(38,0)` |  |  | [ADEMPIERE.M_PRODUCT_PO.QUALITYRATING](../../../source/tables/adempiere.m_product_po.md) | `bronze."qualityrating"` |
| `ROYALTYAMT` | `decimal(38,0)` |  |  | [ADEMPIERE.M_PRODUCT_PO.ROYALTYAMT](../../../source/tables/adempiere.m_product_po.md) | `bronze."royaltyamt"` |
| `MANUFACTURER` | `varchar` |  |  | [ADEMPIERE.M_PRODUCT_PO.MANUFACTURER](../../../source/tables/adempiere.m_product_po.md) | `bronze."manufacturer"` |
| `DISCONTINUEDAT` | `timestamp(6)` |  |  | [ADEMPIERE.M_PRODUCT_PO.DISCONTINUEDAT](../../../source/tables/adempiere.m_product_po.md) | `bronze."discontinuedat"` |
| `M_PRODUCT_PO_UU` | `varchar` |  |  | [ADEMPIERE.M_PRODUCT_PO.M_PRODUCT_PO_UU](../../../source/tables/adempiere.m_product_po.md) | `bronze."m_product_po_uu"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| _model_ | unique combination (M_PRODUCT_ID, C_BPARTNER_ID) | primary-key | the source's primary key | — |
| `M_PRODUCT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `M_PRODUCT_ID` | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | foreign-key | foreign key M_PRODUCT_PRODUCTPO | — |
| `C_BPARTNER_ID` | not_null | not-null | the source column is NOT NULL | — |
| `C_BPARTNER_ID` | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | foreign-key | foreign key C_BUSPARTNER_M_PRODUCT_PO | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" | foreign-key | foreign key M_PRODUCTPO_CLIENT | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | foreign-key | foreign key M_PRODUCTPO_ORG | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `ISCURRENTVENDOR` | not_null | not-null | the source column is NOT NULL | — |
| `C_UOM_ID` | relationships → ADEMPIERE__C_UOM."C_UOM_ID" | foreign-key | foreign key C_UOM_M_PRODUCT_PO | — |
| `C_CURRENCY_ID` | relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID" | foreign-key | foreign key CCURRENCY_MPRODUCTPO | — |
| `VENDORPRODUCTNO` | not_null | not-null | the source column is NOT NULL | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='M_PRODUCT_PO') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'M_PRODUCT_PO') }}
)

select
    "M_PRODUCT_ID",
    "C_BPARTNER_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    case "ISCURRENTVENDOR" when 'Y' then true when 'N' then false end as "ISCURRENTVENDOR",
    "C_UOM_ID",
    "C_CURRENCY_ID",
    "PRICELIST",
    "PRICEPO",
    "PRICEEFFECTIVE",
    "PRICELASTPO",
    "PRICELASTINV",
    "VENDORPRODUCTNO",
    "UPC",
    "VENDORCATEGORY",
    case "DISCONTINUED" when 'Y' then true when 'N' then false end as "DISCONTINUED",
    "DISCONTINUEDBY",
    "ORDER_MIN",
    "ORDER_PACK",
    "COSTPERORDER",
    "DELIVERYTIME_PROMISED",
    "DELIVERYTIME_ACTUAL",
    "QUALITYRATING",
    "ROYALTYAMT",
    "MANUFACTURER",
    "DISCONTINUEDAT",
    "M_PRODUCT_PO_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from bronze
```
