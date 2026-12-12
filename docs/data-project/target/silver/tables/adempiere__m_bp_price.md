---
title: "ADEMPIERE__M_BP_PRICE"
order: 817
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.1f9645
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__M_BP_PRICE

The silver table `silver_ADEMPIERE.M_BP_PRICE` holds the source table `ADEMPIERE.M_BP_PRICE` cleaned and typed for use: 22 column(s) checked by 20 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.M_BP_PRICE](../../../source/data-model/m/m_bp_price.md) |
| Bronze | `bronze_idem_ADEMPIERE.M_BP_PRICE` |
| Relation | `silver_ADEMPIERE.M_BP_PRICE` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__M_BP_PRICE.sql` |
| Materialized | table |
| Key | M_BP_PRICE_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `M_BP_PRICE_ID` | `bigint` | unique, not_null | [ADEMPIERE.M_BP_PRICE.M_BP_PRICE_ID](../../../source/data-model/m/m_bp_price.md) | `latest."m_bp_price_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.M_BP_PRICE.AD_CLIENT_ID](../../../source/data-model/m/m_bp_price.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.M_BP_PRICE.AD_ORG_ID](../../../source/data-model/m/m_bp_price.md) | `latest."ad_org_id"` |
| `BREAKVALUE` | `decimal(38,10)` | not_null | [ADEMPIERE.M_BP_PRICE.BREAKVALUE](../../../source/data-model/m/m_bp_price.md) | `latest."breakvalue"` |
| `C_BPARTNER_ID` | `bigint` | not_null, relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | [ADEMPIERE.M_BP_PRICE.C_BPARTNER_ID](../../../source/data-model/m/m_bp_price.md) | `latest."c_bpartner_id"` |
| `COMMENTS` | `varchar` |  | [ADEMPIERE.M_BP_PRICE.COMMENTS](../../../source/data-model/m/m_bp_price.md) | `latest."comments"` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.M_BP_PRICE.CREATED](../../../source/data-model/m/m_bp_price.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.M_BP_PRICE.CREATEDBY](../../../source/data-model/m/m_bp_price.md) | `latest."createdby"` |
| `DISCOUNT` | `decimal(38,10)` |  | [ADEMPIERE.M_BP_PRICE.DISCOUNT](../../../source/data-model/m/m_bp_price.md) | `latest."discount"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.M_BP_PRICE.ISACTIVE](../../../source/data-model/m/m_bp_price.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `M_PRODUCT_ID` | `bigint` | not_null, relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | [ADEMPIERE.M_BP_PRICE.M_PRODUCT_ID](../../../source/data-model/m/m_bp_price.md) | `latest."m_product_id"` |
| `PRICELIMIT` | `decimal(38,10)` | not_null | [ADEMPIERE.M_BP_PRICE.PRICELIMIT](../../../source/data-model/m/m_bp_price.md) | `latest."pricelimit"` |
| `PRICELIST` | `decimal(38,10)` | not_null | [ADEMPIERE.M_BP_PRICE.PRICELIST](../../../source/data-model/m/m_bp_price.md) | `latest."pricelist"` |
| `PRICESTD` | `decimal(38,10)` | not_null | [ADEMPIERE.M_BP_PRICE.PRICESTD](../../../source/data-model/m/m_bp_price.md) | `latest."pricestd"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.M_BP_PRICE.UPDATED](../../../source/data-model/m/m_bp_price.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.M_BP_PRICE.UPDATEDBY](../../../source/data-model/m/m_bp_price.md) | `latest."updatedby"` |
| `VALIDFROM` | `timestamp(6)` |  | [ADEMPIERE.M_BP_PRICE.VALIDFROM](../../../source/data-model/m/m_bp_price.md) | `latest."validfrom"` |
| `VALIDTO` | `timestamp(6)` |  | [ADEMPIERE.M_BP_PRICE.VALIDTO](../../../source/data-model/m/m_bp_price.md) | `latest."validto"` |
| `PRICEOVERRIDETYPE` | `varchar` | accepted values `D` Discount, `P` Fixed Price | [ADEMPIERE.M_BP_PRICE.PRICEOVERRIDETYPE](../../../source/data-model/m/m_bp_price.md) | `latest."priceoverridetype"` |
| `ISNETPRICE` | `boolean` |  | [ADEMPIERE.M_BP_PRICE.ISNETPRICE](../../../source/data-model/m/m_bp_price.md) | `CASE latest."isnetprice" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `C_CURRENCY_ID` | `bigint` | not_null, relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID" | [ADEMPIERE.M_BP_PRICE.C_CURRENCY_ID](../../../source/data-model/m/m_bp_price.md) | `latest."c_currency_id"` |
| `M_BP_PRICE_UU` | `varchar` |  | [ADEMPIERE.M_BP_PRICE.M_BP_PRICE_UU](../../../source/data-model/m/m_bp_price.md) | `latest."m_bp_price_uu"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `M_BP_PRICE_ID` | unique | primary-key | the source's primary key |
| `M_BP_PRICE_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `BREAKVALUE` | not_null | not-null | the source column is NOT NULL |
| `C_BPARTNER_ID` | not_null | not-null | the source column is NOT NULL |
| `C_BPARTNER_ID` | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | foreign-key | foreign key CBPARTNER_MBPPRICE |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `M_PRODUCT_ID` | not_null | not-null | the source column is NOT NULL |
| `M_PRODUCT_ID` | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | foreign-key | foreign key MPRODUCT_MBPPRICE |
| `PRICELIMIT` | not_null | not-null | the source column is NOT NULL |
| `PRICELIST` | not_null | not-null | the source column is NOT NULL |
| `PRICESTD` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `PRICEOVERRIDETYPE` | accepted values `D` Discount, `P` Fixed Price | code-list | the application model's list (code-declared; the dictionary can add values) |
| `C_CURRENCY_ID` | not_null | not-null | the source column is NOT NULL |
| `C_CURRENCY_ID` | relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID" | foreign-key | foreign key CCURRENCY_MBPPRICE |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='M_BP_PRICE') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'M_BP_PRICE') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "M_BP_PRICE_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "M_BP_PRICE_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    "BREAKVALUE",
    "C_BPARTNER_ID",
    "COMMENTS",
    "CREATED",
    "CREATEDBY",
    "DISCOUNT",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "M_PRODUCT_ID",
    "PRICELIMIT",
    "PRICELIST",
    "PRICESTD",
    "UPDATED",
    "UPDATEDBY",
    "VALIDFROM",
    "VALIDTO",
    "PRICEOVERRIDETYPE",
    case "ISNETPRICE" when 'Y' then true when 'N' then false end as "ISNETPRICE",
    "C_CURRENCY_ID",
    "M_BP_PRICE_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
