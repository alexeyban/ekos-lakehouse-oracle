---
title: "ADEMPIERE__A_ASSET_PRODUCT"
order: 472
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.4e05d9
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__A_ASSET_PRODUCT

The silver table `silver_ADEMPIERE.A_ASSET_PRODUCT` holds the source table `ADEMPIERE.A_ASSET_PRODUCT` cleaned and typed for use: 15 column(s) checked by 17 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.A_ASSET_PRODUCT](../../../source/data-model/a/a_asset_product.md) |
| Bronze | `bronze_idem_ADEMPIERE.A_ASSET_PRODUCT` |
| Relation | `silver_ADEMPIERE.A_ASSET_PRODUCT` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__A_ASSET_PRODUCT.sql` |
| Materialized | table |
| Key | A_ASSET_PRODUCT_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `A_ASSET_PRODUCT_ID` | `bigint` | unique, not_null | [ADEMPIERE.A_ASSET_PRODUCT.A_ASSET_PRODUCT_ID](../../../source/data-model/a/a_asset_product.md) | `latest."a_asset_product_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.A_ASSET_PRODUCT.AD_CLIENT_ID](../../../source/data-model/a/a_asset_product.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.A_ASSET_PRODUCT.AD_ORG_ID](../../../source/data-model/a/a_asset_product.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.A_ASSET_PRODUCT.ISACTIVE](../../../source/data-model/a/a_asset_product.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.A_ASSET_PRODUCT.CREATED](../../../source/data-model/a/a_asset_product.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.A_ASSET_PRODUCT.CREATEDBY](../../../source/data-model/a/a_asset_product.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.A_ASSET_PRODUCT.UPDATED](../../../source/data-model/a/a_asset_product.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.A_ASSET_PRODUCT.UPDATEDBY](../../../source/data-model/a/a_asset_product.md) | `latest."updatedby"` |
| `A_ASSET_ID` | `bigint` | not_null, relationships → ADEMPIERE__A_ASSET."A_ASSET_ID" | [ADEMPIERE.A_ASSET_PRODUCT.A_ASSET_ID](../../../source/data-model/a/a_asset_product.md) | `latest."a_asset_id"` |
| `M_PRODUCT_ID` | `bigint` | not_null, relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | [ADEMPIERE.A_ASSET_PRODUCT.M_PRODUCT_ID](../../../source/data-model/a/a_asset_product.md) | `latest."m_product_id"` |
| `M_ATTRIBUTESETINSTANCE_ID` | `bigint` | not_null, relationships → ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID" | [ADEMPIERE.A_ASSET_PRODUCT.M_ATTRIBUTESETINSTANCE_ID](../../../source/data-model/a/a_asset_product.md) | `latest."m_attributesetinstance_id"` |
| `M_LOCATOR_ID` | `bigint` | relationships → ADEMPIERE__M_LOCATOR."M_LOCATOR_ID" | [ADEMPIERE.A_ASSET_PRODUCT.M_LOCATOR_ID](../../../source/data-model/a/a_asset_product.md) | `latest."m_locator_id"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.A_ASSET_PRODUCT.DESCRIPTION](../../../source/data-model/a/a_asset_product.md) | `latest."description"` |
| `A_QTY_CURRENT` | `decimal(38,10)` | not_null | [ADEMPIERE.A_ASSET_PRODUCT.A_QTY_CURRENT](../../../source/data-model/a/a_asset_product.md) | `latest."a_qty_current"` |
| `A_ASSET_PRODUCT_UU` | `varchar` |  | [ADEMPIERE.A_ASSET_PRODUCT.A_ASSET_PRODUCT_UU](../../../source/data-model/a/a_asset_product.md) | `latest."a_asset_product_uu"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `A_ASSET_PRODUCT_ID` | unique | primary-key | the source's primary key |
| `A_ASSET_PRODUCT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `A_ASSET_ID` | not_null | not-null | the source column is NOT NULL |
| `A_ASSET_ID` | relationships → ADEMPIERE__A_ASSET."A_ASSET_ID" | foreign-key | foreign key AASSET_AASSETPRODUCT |
| `M_PRODUCT_ID` | not_null | not-null | the source column is NOT NULL |
| `M_PRODUCT_ID` | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | foreign-key | foreign key MPRODUCT_AASSETPRODUCT |
| `M_ATTRIBUTESETINSTANCE_ID` | not_null | not-null | the source column is NOT NULL |
| `M_ATTRIBUTESETINSTANCE_ID` | relationships → ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID" | foreign-key | foreign key MATTRIBUTESETINSTANCE_AASSETPR |
| `M_LOCATOR_ID` | relationships → ADEMPIERE__M_LOCATOR."M_LOCATOR_ID" | foreign-key | foreign key MLOCATOR_AASSETPRODUCT |
| `A_QTY_CURRENT` | not_null | not-null | the source column is NOT NULL |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='A_ASSET_PRODUCT') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'A_ASSET_PRODUCT') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "A_ASSET_PRODUCT_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "A_ASSET_PRODUCT_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "A_ASSET_ID",
    "M_PRODUCT_ID",
    "M_ATTRIBUTESETINSTANCE_ID",
    "M_LOCATOR_ID",
    "DESCRIPTION",
    "A_QTY_CURRENT",
    "A_ASSET_PRODUCT_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
