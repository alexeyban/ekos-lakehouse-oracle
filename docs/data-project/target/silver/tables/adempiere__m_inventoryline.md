---
title: "ADEMPIERE__M_INVENTORYLINE"
order: 849
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.e487f0
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__M_INVENTORYLINE

The silver table `silver_ADEMPIERE.M_INVENTORYLINE` holds the source table `ADEMPIERE.M_INVENTORYLINE` cleaned and typed for use: 25 column(s) checked by 23 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.M_INVENTORYLINE](../../../source/data-model/m/m_inventoryline.md) |
| Bronze | `bronze_idem_ADEMPIERE.M_INVENTORYLINE` |
| Relation | `silver_ADEMPIERE.M_INVENTORYLINE` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__M_INVENTORYLINE.sql` |
| Materialized | table |
| Key | M_INVENTORYLINE_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `M_INVENTORYLINE_ID` | `bigint` | unique, not_null | [ADEMPIERE.M_INVENTORYLINE.M_INVENTORYLINE_ID](../../../source/data-model/m/m_inventoryline.md) | `bronze."m_inventoryline_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.M_INVENTORYLINE.AD_CLIENT_ID](../../../source/data-model/m/m_inventoryline.md) | `bronze."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.M_INVENTORYLINE.AD_ORG_ID](../../../source/data-model/m/m_inventoryline.md) | `bronze."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.M_INVENTORYLINE.ISACTIVE](../../../source/data-model/m/m_inventoryline.md) | `CASE bronze."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.M_INVENTORYLINE.CREATED](../../../source/data-model/m/m_inventoryline.md) | `bronze."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.M_INVENTORYLINE.CREATEDBY](../../../source/data-model/m/m_inventoryline.md) | `bronze."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.M_INVENTORYLINE.UPDATED](../../../source/data-model/m/m_inventoryline.md) | `bronze."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.M_INVENTORYLINE.UPDATEDBY](../../../source/data-model/m/m_inventoryline.md) | `bronze."updatedby"` |
| `M_INVENTORY_ID` | `bigint` | not_null, relationships → ADEMPIERE__M_INVENTORY."M_INVENTORY_ID" | [ADEMPIERE.M_INVENTORYLINE.M_INVENTORY_ID](../../../source/data-model/m/m_inventoryline.md) | `bronze."m_inventory_id"` |
| `M_LOCATOR_ID` | `bigint` | relationships → ADEMPIERE__M_LOCATOR."M_LOCATOR_ID" | [ADEMPIERE.M_INVENTORYLINE.M_LOCATOR_ID](../../../source/data-model/m/m_inventoryline.md) | `bronze."m_locator_id"` |
| `M_PRODUCT_ID` | `bigint` | not_null, relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | [ADEMPIERE.M_INVENTORYLINE.M_PRODUCT_ID](../../../source/data-model/m/m_inventoryline.md) | `bronze."m_product_id"` |
| `LINE` | `bigint` |  | [ADEMPIERE.M_INVENTORYLINE.LINE](../../../source/data-model/m/m_inventoryline.md) | `bronze."line"` |
| `QTYBOOK` | `decimal(38,0)` | not_null | [ADEMPIERE.M_INVENTORYLINE.QTYBOOK](../../../source/data-model/m/m_inventoryline.md) | `bronze."qtybook"` |
| `QTYCOUNT` | `decimal(38,0)` | not_null | [ADEMPIERE.M_INVENTORYLINE.QTYCOUNT](../../../source/data-model/m/m_inventoryline.md) | `bronze."qtycount"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.M_INVENTORYLINE.DESCRIPTION](../../../source/data-model/m/m_inventoryline.md) | `bronze."description"` |
| `M_ATTRIBUTESETINSTANCE_ID` | `bigint` | relationships → ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID" | [ADEMPIERE.M_INVENTORYLINE.M_ATTRIBUTESETINSTANCE_ID](../../../source/data-model/m/m_inventoryline.md) | `bronze."m_attributesetinstance_id"` |
| `C_CHARGE_ID` | `bigint` | relationships → ADEMPIERE__C_CHARGE."C_CHARGE_ID" | [ADEMPIERE.M_INVENTORYLINE.C_CHARGE_ID](../../../source/data-model/m/m_inventoryline.md) | `bronze."c_charge_id"` |
| `INVENTORYTYPE` | `varchar` | not_null, accepted values `C` Charge Account, `D` Inventory Difference | [ADEMPIERE.M_INVENTORYLINE.INVENTORYTYPE](../../../source/data-model/m/m_inventoryline.md) | `bronze."inventorytype"` |
| `PROCESSED` | `boolean` | not_null | [ADEMPIERE.M_INVENTORYLINE.PROCESSED](../../../source/data-model/m/m_inventoryline.md) | `CASE bronze."processed" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `QTYINTERNALUSE` | `decimal(38,10)` |  | [ADEMPIERE.M_INVENTORYLINE.QTYINTERNALUSE](../../../source/data-model/m/m_inventoryline.md) | `bronze."qtyinternaluse"` |
| `REVERSALLINE_ID` | `bigint` | relationships → ADEMPIERE__M_INVENTORYLINE."M_INVENTORYLINE_ID" | [ADEMPIERE.M_INVENTORYLINE.REVERSALLINE_ID](../../../source/data-model/m/m_inventoryline.md) | `bronze."reversalline_id"` |
| `QTYCSV` | `bigint` | not_null | [ADEMPIERE.M_INVENTORYLINE.QTYCSV](../../../source/data-model/m/m_inventoryline.md) | `bronze."qtycsv"` |
| `M_INVENTORYLINE_UU` | `varchar` |  | [ADEMPIERE.M_INVENTORYLINE.M_INVENTORYLINE_UU](../../../source/data-model/m/m_inventoryline.md) | `bronze."m_inventoryline_uu"` |
| `CURRENTCOSTPRICE` | `decimal(38,0)` |  | [ADEMPIERE.M_INVENTORYLINE.CURRENTCOSTPRICE](../../../source/data-model/m/m_inventoryline.md) | `bronze."currentcostprice"` |
| `NEWCOSTPRICE` | `decimal(38,0)` |  | [ADEMPIERE.M_INVENTORYLINE.NEWCOSTPRICE](../../../source/data-model/m/m_inventoryline.md) | `bronze."newcostprice"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `M_INVENTORYLINE_ID` | unique | primary-key | the source's primary key |
| `M_INVENTORYLINE_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `M_INVENTORY_ID` | not_null | not-null | the source column is NOT NULL |
| `M_INVENTORY_ID` | relationships → ADEMPIERE__M_INVENTORY."M_INVENTORY_ID" | foreign-key | foreign key MINVENTORY_MINVENTORYLINE |
| `M_LOCATOR_ID` | relationships → ADEMPIERE__M_LOCATOR."M_LOCATOR_ID" | foreign-key | foreign key MLOCATOR_MINVENTORYLINE |
| `M_PRODUCT_ID` | not_null | not-null | the source column is NOT NULL |
| `M_PRODUCT_ID` | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | foreign-key | foreign key MPRODUCT_MINVENTORYLINE |
| `QTYBOOK` | not_null | not-null | the source column is NOT NULL |
| `QTYCOUNT` | not_null | not-null | the source column is NOT NULL |
| `M_ATTRIBUTESETINSTANCE_ID` | relationships → ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID" | foreign-key | foreign key MATTRSETINST_MINVENTORYLINE |
| `C_CHARGE_ID` | relationships → ADEMPIERE__C_CHARGE."C_CHARGE_ID" | foreign-key | foreign key CCHARGE_MINVENTORYLINE |
| `INVENTORYTYPE` | not_null | not-null | the source column is NOT NULL |
| `INVENTORYTYPE` | accepted values `C` Charge Account, `D` Inventory Difference | code-list | the application model's list (code-declared; the dictionary can add values) |
| `PROCESSED` | not_null | not-null | the source column is NOT NULL |
| `REVERSALLINE_ID` | relationships → ADEMPIERE__M_INVENTORYLINE."M_INVENTORYLINE_ID" | foreign-key | foreign key REVERSALLINE_MINVENTORYLINE |
| `QTYCSV` | not_null | not-null | the source column is NOT NULL |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='M_INVENTORYLINE') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'M_INVENTORYLINE') }}
)

select
    "M_INVENTORYLINE_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "M_INVENTORY_ID",
    "M_LOCATOR_ID",
    "M_PRODUCT_ID",
    "LINE",
    "QTYBOOK",
    "QTYCOUNT",
    "DESCRIPTION",
    "M_ATTRIBUTESETINSTANCE_ID",
    "C_CHARGE_ID",
    "INVENTORYTYPE",
    case "PROCESSED" when 'Y' then true when 'N' then false end as "PROCESSED",
    "QTYINTERNALUSE",
    "REVERSALLINE_ID",
    "QTYCSV",
    "M_INVENTORYLINE_UU",
    "CURRENTCOSTPRICE",
    "NEWCOSTPRICE",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from bronze
```
