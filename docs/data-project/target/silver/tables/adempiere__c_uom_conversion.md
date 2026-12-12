---
title: "ADEMPIERE__C_UOM_CONVERSION"
order: 733
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.b54303
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__C_UOM_CONVERSION

The silver table `silver_ADEMPIERE.C_UOM_CONVERSION` holds the source table `ADEMPIERE.C_UOM_CONVERSION` cleaned and typed for use: 14 column(s) checked by 18 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.C_UOM_CONVERSION](../../../source/data-model/c/c_uom_conversion.md) |
| Bronze | `bronze_idem_ADEMPIERE.C_UOM_CONVERSION` |
| Relation | `silver_ADEMPIERE.C_UOM_CONVERSION` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__C_UOM_CONVERSION.sql` |
| Materialized | table |
| Key | C_UOM_CONVERSION_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `C_UOM_CONVERSION_ID` | `bigint` | unique, not_null | [ADEMPIERE.C_UOM_CONVERSION.C_UOM_CONVERSION_ID](../../../source/data-model/c/c_uom_conversion.md) | `latest."c_uom_conversion_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" | [ADEMPIERE.C_UOM_CONVERSION.AD_CLIENT_ID](../../../source/data-model/c/c_uom_conversion.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | [ADEMPIERE.C_UOM_CONVERSION.AD_ORG_ID](../../../source/data-model/c/c_uom_conversion.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.C_UOM_CONVERSION.ISACTIVE](../../../source/data-model/c/c_uom_conversion.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.C_UOM_CONVERSION.CREATED](../../../source/data-model/c/c_uom_conversion.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.C_UOM_CONVERSION.CREATEDBY](../../../source/data-model/c/c_uom_conversion.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.C_UOM_CONVERSION.UPDATED](../../../source/data-model/c/c_uom_conversion.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.C_UOM_CONVERSION.UPDATEDBY](../../../source/data-model/c/c_uom_conversion.md) | `latest."updatedby"` |
| `C_UOM_ID` | `bigint` | not_null, relationships → ADEMPIERE__C_UOM."C_UOM_ID" | [ADEMPIERE.C_UOM_CONVERSION.C_UOM_ID](../../../source/data-model/c/c_uom_conversion.md) | `latest."c_uom_id"` |
| `C_UOM_TO_ID` | `bigint` | not_null, relationships → ADEMPIERE__C_UOM."C_UOM_ID" | [ADEMPIERE.C_UOM_CONVERSION.C_UOM_TO_ID](../../../source/data-model/c/c_uom_conversion.md) | `latest."c_uom_to_id"` |
| `MULTIPLYRATE` | `decimal(38,12)` | not_null | [ADEMPIERE.C_UOM_CONVERSION.MULTIPLYRATE](../../../source/data-model/c/c_uom_conversion.md) | `latest."multiplyrate"` |
| `DIVIDERATE` | `decimal(38,0)` | not_null | [ADEMPIERE.C_UOM_CONVERSION.DIVIDERATE](../../../source/data-model/c/c_uom_conversion.md) | `latest."dividerate"` |
| `M_PRODUCT_ID` | `bigint` | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | [ADEMPIERE.C_UOM_CONVERSION.M_PRODUCT_ID](../../../source/data-model/c/c_uom_conversion.md) | `latest."m_product_id"` |
| `C_UOM_CONVERSION_UU` | `varchar` |  | [ADEMPIERE.C_UOM_CONVERSION.C_UOM_CONVERSION_UU](../../../source/data-model/c/c_uom_conversion.md) | `latest."c_uom_conversion_uu"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `C_UOM_CONVERSION_ID` | unique | primary-key | the source's primary key |
| `C_UOM_CONVERSION_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" | foreign-key | foreign key C_UOM_CONVERSIONCLIENT |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | foreign-key | foreign key C_UOM_CONVERSIONORG |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `C_UOM_ID` | not_null | not-null | the source column is NOT NULL |
| `C_UOM_ID` | relationships → ADEMPIERE__C_UOM."C_UOM_ID" | foreign-key | foreign key CUOM_CUOMCONVERSION |
| `C_UOM_TO_ID` | not_null | not-null | the source column is NOT NULL |
| `C_UOM_TO_ID` | relationships → ADEMPIERE__C_UOM."C_UOM_ID" | foreign-key | foreign key C_UOMCONVERSIONTO |
| `MULTIPLYRATE` | not_null | not-null | the source column is NOT NULL |
| `DIVIDERATE` | not_null | not-null | the source column is NOT NULL |
| `M_PRODUCT_ID` | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | foreign-key | foreign key MPRODUCT_CUOMCONVERSION |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='C_UOM_CONVERSION') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'C_UOM_CONVERSION') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "C_UOM_CONVERSION_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "C_UOM_CONVERSION_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "C_UOM_ID",
    "C_UOM_TO_ID",
    "MULTIPLYRATE",
    "DIVIDERATE",
    "M_PRODUCT_ID",
    "C_UOM_CONVERSION_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
