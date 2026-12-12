---
title: "ADEMPIERE__C_BPARTNER_PRODUCT"
order: 571
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.04902b
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__C_BPARTNER_PRODUCT

The silver table `silver_ADEMPIERE.C_BPARTNER_PRODUCT` holds the source table `ADEMPIERE.C_BPARTNER_PRODUCT` cleaned and typed for use: 18 column(s) checked by 15 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.C_BPARTNER_PRODUCT](../../../source/data-model/c/c_bpartner_product.md) |
| Bronze | `bronze_idem_ADEMPIERE.C_BPARTNER_PRODUCT` |
| Relation | `silver_ADEMPIERE.C_BPARTNER_PRODUCT` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__C_BPARTNER_PRODUCT.sql` |
| Materialized | table |
| Key | C_BPARTNER_ID, M_PRODUCT_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `C_BPARTNER_ID` | `bigint` | not_null, relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | [ADEMPIERE.C_BPARTNER_PRODUCT.C_BPARTNER_ID](../../../source/data-model/c/c_bpartner_product.md) | `bronze."c_bpartner_id"` |
| `M_PRODUCT_ID` | `bigint` | not_null, relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | [ADEMPIERE.C_BPARTNER_PRODUCT.M_PRODUCT_ID](../../../source/data-model/c/c_bpartner_product.md) | `bronze."m_product_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.C_BPARTNER_PRODUCT.AD_CLIENT_ID](../../../source/data-model/c/c_bpartner_product.md) | `bronze."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.C_BPARTNER_PRODUCT.AD_ORG_ID](../../../source/data-model/c/c_bpartner_product.md) | `bronze."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.C_BPARTNER_PRODUCT.ISACTIVE](../../../source/data-model/c/c_bpartner_product.md) | `CASE bronze."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.C_BPARTNER_PRODUCT.CREATED](../../../source/data-model/c/c_bpartner_product.md) | `bronze."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.C_BPARTNER_PRODUCT.CREATEDBY](../../../source/data-model/c/c_bpartner_product.md) | `bronze."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.C_BPARTNER_PRODUCT.UPDATED](../../../source/data-model/c/c_bpartner_product.md) | `bronze."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.C_BPARTNER_PRODUCT.UPDATEDBY](../../../source/data-model/c/c_bpartner_product.md) | `bronze."updatedby"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.C_BPARTNER_PRODUCT.DESCRIPTION](../../../source/data-model/c/c_bpartner_product.md) | `bronze."description"` |
| `SHELFLIFEMINPCT` | `bigint` | not_null | [ADEMPIERE.C_BPARTNER_PRODUCT.SHELFLIFEMINPCT](../../../source/data-model/c/c_bpartner_product.md) | `bronze."shelflifeminpct"` |
| `SHELFLIFEMINDAYS` | `bigint` | not_null | [ADEMPIERE.C_BPARTNER_PRODUCT.SHELFLIFEMINDAYS](../../../source/data-model/c/c_bpartner_product.md) | `bronze."shelflifemindays"` |
| `QUALITYRATING` | `decimal(38,0)` |  | [ADEMPIERE.C_BPARTNER_PRODUCT.QUALITYRATING](../../../source/data-model/c/c_bpartner_product.md) | `bronze."qualityrating"` |
| `VENDORPRODUCTNO` | `varchar` |  | [ADEMPIERE.C_BPARTNER_PRODUCT.VENDORPRODUCTNO](../../../source/data-model/c/c_bpartner_product.md) | `bronze."vendorproductno"` |
| `VENDORCATEGORY` | `varchar` |  | [ADEMPIERE.C_BPARTNER_PRODUCT.VENDORCATEGORY](../../../source/data-model/c/c_bpartner_product.md) | `bronze."vendorcategory"` |
| `MANUFACTURER` | `varchar` |  | [ADEMPIERE.C_BPARTNER_PRODUCT.MANUFACTURER](../../../source/data-model/c/c_bpartner_product.md) | `bronze."manufacturer"` |
| `ISMANUFACTURER` | `boolean` | not_null | [ADEMPIERE.C_BPARTNER_PRODUCT.ISMANUFACTURER](../../../source/data-model/c/c_bpartner_product.md) | `CASE bronze."ismanufacturer" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `C_BPARTNER_PRODUCT_UU` | `varchar` |  | [ADEMPIERE.C_BPARTNER_PRODUCT.C_BPARTNER_PRODUCT_UU](../../../source/data-model/c/c_bpartner_product.md) | `bronze."c_bpartner_product_uu"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| _model_ | unique combination (C_BPARTNER_ID, M_PRODUCT_ID) | primary-key | the source's primary key |
| `C_BPARTNER_ID` | not_null | not-null | the source column is NOT NULL |
| `C_BPARTNER_ID` | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | foreign-key | foreign key CBPARTNER_CBPPRODUCT |
| `M_PRODUCT_ID` | not_null | not-null | the source column is NOT NULL |
| `M_PRODUCT_ID` | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | foreign-key | foreign key MPRODUCT_CBPPRODUCT |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `SHELFLIFEMINPCT` | not_null | not-null | the source column is NOT NULL |
| `SHELFLIFEMINDAYS` | not_null | not-null | the source column is NOT NULL |
| `ISMANUFACTURER` | not_null | not-null | the source column is NOT NULL |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='C_BPARTNER_PRODUCT') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'C_BPARTNER_PRODUCT') }}
)

select
    "C_BPARTNER_ID",
    "M_PRODUCT_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "DESCRIPTION",
    "SHELFLIFEMINPCT",
    "SHELFLIFEMINDAYS",
    "QUALITYRATING",
    "VENDORPRODUCTNO",
    "VENDORCATEGORY",
    "MANUFACTURER",
    case "ISMANUFACTURER" when 'Y' then true when 'N' then false end as "ISMANUFACTURER",
    "C_BPARTNER_PRODUCT_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from bronze
```
