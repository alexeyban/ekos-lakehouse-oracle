---
title: "ADEMPIERE__M_PRODUCTPRICEVENDORBREAK"
order: 881
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.c02989
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__M_PRODUCTPRICEVENDORBREAK

The silver table `silver_ADEMPIERE.M_PRODUCTPRICEVENDORBREAK` holds the source table `ADEMPIERE.M_PRODUCTPRICEVENDORBREAK` cleaned and typed for use: 16 column(s) checked by 18 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.M_PRODUCTPRICEVENDORBREAK](../../../source/data-model/m/m_productpricevendorbreak.md) |
| Bronze | `bronze_idem_ADEMPIERE.M_PRODUCTPRICEVENDORBREAK` |
| Relation | `silver_ADEMPIERE.M_PRODUCTPRICEVENDORBREAK` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__M_PRODUCTPRICEVENDORBREAK.sql` |
| Materialized | table |
| Key | M_PRODUCTPRICEVENDORBREAK_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.M_PRODUCTPRICEVENDORBREAK.AD_CLIENT_ID](../../../source/data-model/m/m_productpricevendorbreak.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.M_PRODUCTPRICEVENDORBREAK.AD_ORG_ID](../../../source/data-model/m/m_productpricevendorbreak.md) | `latest."ad_org_id"` |
| `BREAKVALUE` | `decimal(38,10)` | not_null | [ADEMPIERE.M_PRODUCTPRICEVENDORBREAK.BREAKVALUE](../../../source/data-model/m/m_productpricevendorbreak.md) | `latest."breakvalue"` |
| `C_BPARTNER_ID` | `bigint` | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | [ADEMPIERE.M_PRODUCTPRICEVENDORBREAK.C_BPARTNER_ID](../../../source/data-model/m/m_productpricevendorbreak.md) | `latest."c_bpartner_id"` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.M_PRODUCTPRICEVENDORBREAK.CREATED](../../../source/data-model/m/m_productpricevendorbreak.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.M_PRODUCTPRICEVENDORBREAK.CREATEDBY](../../../source/data-model/m/m_productpricevendorbreak.md) | `latest."createdby"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.M_PRODUCTPRICEVENDORBREAK.ISACTIVE](../../../source/data-model/m/m_productpricevendorbreak.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `M_PRICELIST_VERSION_ID` | `bigint` | not_null, relationships → ADEMPIERE__M_PRICELIST_VERSION."M_PRICELIST_VERSION_ID" | [ADEMPIERE.M_PRODUCTPRICEVENDORBREAK.M_PRICELIST_VERSION_ID](../../../source/data-model/m/m_productpricevendorbreak.md) | `latest."m_pricelist_version_id"` |
| `M_PRODUCT_ID` | `bigint` | not_null, relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | [ADEMPIERE.M_PRODUCTPRICEVENDORBREAK.M_PRODUCT_ID](../../../source/data-model/m/m_productpricevendorbreak.md) | `latest."m_product_id"` |
| `PRICELIMIT` | `decimal(38,10)` | not_null | [ADEMPIERE.M_PRODUCTPRICEVENDORBREAK.PRICELIMIT](../../../source/data-model/m/m_productpricevendorbreak.md) | `latest."pricelimit"` |
| `PRICELIST` | `decimal(38,10)` | not_null | [ADEMPIERE.M_PRODUCTPRICEVENDORBREAK.PRICELIST](../../../source/data-model/m/m_productpricevendorbreak.md) | `latest."pricelist"` |
| `PRICESTD` | `decimal(38,10)` | not_null | [ADEMPIERE.M_PRODUCTPRICEVENDORBREAK.PRICESTD](../../../source/data-model/m/m_productpricevendorbreak.md) | `latest."pricestd"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.M_PRODUCTPRICEVENDORBREAK.UPDATED](../../../source/data-model/m/m_productpricevendorbreak.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.M_PRODUCTPRICEVENDORBREAK.UPDATEDBY](../../../source/data-model/m/m_productpricevendorbreak.md) | `latest."updatedby"` |
| `M_PRODUCTPRICEVENDORBREAK_ID` | `bigint` | unique, not_null | [ADEMPIERE.M_PRODUCTPRICEVENDORBREAK.M_PRODUCTPRICEVENDORBREAK_ID](../../../source/data-model/m/m_productpricevendorbreak.md) | `latest."m_productpricevendorbreak_id"` |
| `M_PRODUCTPRICEVENDORBREAK_UU` | `varchar` |  | [ADEMPIERE.M_PRODUCTPRICEVENDORBREAK.M_PRODUCTPRICEVENDORBREAK_UU](../../../source/data-model/m/m_productpricevendorbreak.md) | `latest."m_productpricevendorbreak_uu"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `BREAKVALUE` | not_null | not-null | the source column is NOT NULL |
| `C_BPARTNER_ID` | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | foreign-key | foreign key CBPARTNER_MPRODUCTPRICEVENDORB |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `M_PRICELIST_VERSION_ID` | not_null | not-null | the source column is NOT NULL |
| `M_PRICELIST_VERSION_ID` | relationships → ADEMPIERE__M_PRICELIST_VERSION."M_PRICELIST_VERSION_ID" | foreign-key | foreign key MPRICELISTVERSION_MPRODUCTPRIC |
| `M_PRODUCT_ID` | not_null | not-null | the source column is NOT NULL |
| `M_PRODUCT_ID` | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | foreign-key | foreign key MPRODUCT_MPRODUCTPRICEVENDORBR |
| `PRICELIMIT` | not_null | not-null | the source column is NOT NULL |
| `PRICELIST` | not_null | not-null | the source column is NOT NULL |
| `PRICESTD` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `M_PRODUCTPRICEVENDORBREAK_ID` | unique | primary-key | the source's primary key |
| `M_PRODUCTPRICEVENDORBREAK_ID` | not_null | not-null | the source column is NOT NULL |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='M_PRODUCTPRICEVENDORBREAK') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'M_PRODUCTPRICEVENDORBREAK') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "M_PRODUCTPRICEVENDORBREAK_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    "BREAKVALUE",
    "C_BPARTNER_ID",
    "CREATED",
    "CREATEDBY",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "M_PRICELIST_VERSION_ID",
    "M_PRODUCT_ID",
    "PRICELIMIT",
    "PRICELIST",
    "PRICESTD",
    "UPDATED",
    "UPDATEDBY",
    "M_PRODUCTPRICEVENDORBREAK_ID",
    "M_PRODUCTPRICEVENDORBREAK_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
