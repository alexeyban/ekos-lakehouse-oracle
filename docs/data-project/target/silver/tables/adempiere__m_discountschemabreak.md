---
title: "ADEMPIERE__M_DISCOUNTSCHEMABREAK"
order: 831
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.097aba
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__M_DISCOUNTSCHEMABREAK

The silver table `silver_ADEMPIERE.M_DISCOUNTSCHEMABREAK` holds the source table `ADEMPIERE.M_DISCOUNTSCHEMABREAK` cleaned and typed for use: 17 column(s) checked by 17 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.M_DISCOUNTSCHEMABREAK](../../../source/data-model/m/m_discountschemabreak.md) |
| Bronze | `bronze_idem_ADEMPIERE.M_DISCOUNTSCHEMABREAK` |
| Relation | `silver_ADEMPIERE.M_DISCOUNTSCHEMABREAK` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__M_DISCOUNTSCHEMABREAK.sql` |
| Materialized | table |
| Key | M_DISCOUNTSCHEMABREAK_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `M_DISCOUNTSCHEMABREAK_ID` | `bigint` | unique, not_null | [ADEMPIERE.M_DISCOUNTSCHEMABREAK.M_DISCOUNTSCHEMABREAK_ID](../../../source/data-model/m/m_discountschemabreak.md) | `latest."m_discountschemabreak_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.M_DISCOUNTSCHEMABREAK.AD_CLIENT_ID](../../../source/data-model/m/m_discountschemabreak.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.M_DISCOUNTSCHEMABREAK.AD_ORG_ID](../../../source/data-model/m/m_discountschemabreak.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.M_DISCOUNTSCHEMABREAK.ISACTIVE](../../../source/data-model/m/m_discountschemabreak.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.M_DISCOUNTSCHEMABREAK.CREATED](../../../source/data-model/m/m_discountschemabreak.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.M_DISCOUNTSCHEMABREAK.CREATEDBY](../../../source/data-model/m/m_discountschemabreak.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.M_DISCOUNTSCHEMABREAK.UPDATED](../../../source/data-model/m/m_discountschemabreak.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.M_DISCOUNTSCHEMABREAK.UPDATEDBY](../../../source/data-model/m/m_discountschemabreak.md) | `latest."updatedby"` |
| `M_DISCOUNTSCHEMA_ID` | `bigint` | not_null, relationships → ADEMPIERE__M_DISCOUNTSCHEMA."M_DISCOUNTSCHEMA_ID" | [ADEMPIERE.M_DISCOUNTSCHEMABREAK.M_DISCOUNTSCHEMA_ID](../../../source/data-model/m/m_discountschemabreak.md) | `latest."m_discountschema_id"` |
| `SEQNO` | `bigint` | not_null | [ADEMPIERE.M_DISCOUNTSCHEMABREAK.SEQNO](../../../source/data-model/m/m_discountschemabreak.md) | `latest."seqno"` |
| `BREAKVALUE` | `decimal(38,0)` | not_null | [ADEMPIERE.M_DISCOUNTSCHEMABREAK.BREAKVALUE](../../../source/data-model/m/m_discountschemabreak.md) | `latest."breakvalue"` |
| `BREAKDISCOUNT` | `decimal(38,0)` | not_null | [ADEMPIERE.M_DISCOUNTSCHEMABREAK.BREAKDISCOUNT](../../../source/data-model/m/m_discountschemabreak.md) | `latest."breakdiscount"` |
| `M_PRODUCT_CATEGORY_ID` | `bigint` | relationships → ADEMPIERE__M_PRODUCT_CATEGORY."M_PRODUCT_CATEGORY_ID" | [ADEMPIERE.M_DISCOUNTSCHEMABREAK.M_PRODUCT_CATEGORY_ID](../../../source/data-model/m/m_discountschemabreak.md) | `latest."m_product_category_id"` |
| `M_PRODUCT_ID` | `bigint` | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | [ADEMPIERE.M_DISCOUNTSCHEMABREAK.M_PRODUCT_ID](../../../source/data-model/m/m_discountschemabreak.md) | `latest."m_product_id"` |
| `ISBPARTNERFLATDISCOUNT` | `boolean` | not_null | [ADEMPIERE.M_DISCOUNTSCHEMABREAK.ISBPARTNERFLATDISCOUNT](../../../source/data-model/m/m_discountschemabreak.md) | `CASE latest."isbpartnerflatdiscount" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `M_DISCOUNTSCHEMABREAK_UU` | `varchar` |  | [ADEMPIERE.M_DISCOUNTSCHEMABREAK.M_DISCOUNTSCHEMABREAK_UU](../../../source/data-model/m/m_discountschemabreak.md) | `latest."m_discountschemabreak_uu"` |
| `FIXEDPRICE` | `decimal(38,0)` |  | [ADEMPIERE.M_DISCOUNTSCHEMABREAK.FIXEDPRICE](../../../source/data-model/m/m_discountschemabreak.md) | `latest."fixedprice"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `M_DISCOUNTSCHEMABREAK_ID` | unique | primary-key | the source's primary key |
| `M_DISCOUNTSCHEMABREAK_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `M_DISCOUNTSCHEMA_ID` | not_null | not-null | the source column is NOT NULL |
| `M_DISCOUNTSCHEMA_ID` | relationships → ADEMPIERE__M_DISCOUNTSCHEMA."M_DISCOUNTSCHEMA_ID" | foreign-key | foreign key MDISCOUNTS_MDSBREAK |
| `SEQNO` | not_null | not-null | the source column is NOT NULL |
| `BREAKVALUE` | not_null | not-null | the source column is NOT NULL |
| `BREAKDISCOUNT` | not_null | not-null | the source column is NOT NULL |
| `M_PRODUCT_CATEGORY_ID` | relationships → ADEMPIERE__M_PRODUCT_CATEGORY."M_PRODUCT_CATEGORY_ID" | foreign-key | foreign key MPRODCATEGORY_MDISCOUNTSBREAK |
| `M_PRODUCT_ID` | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | foreign-key | foreign key MPRODUCT_MDISCOUNTSBREAK |
| `ISBPARTNERFLATDISCOUNT` | not_null | not-null | the source column is NOT NULL |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='M_DISCOUNTSCHEMABREAK') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'M_DISCOUNTSCHEMABREAK') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "M_DISCOUNTSCHEMABREAK_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "M_DISCOUNTSCHEMABREAK_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "M_DISCOUNTSCHEMA_ID",
    "SEQNO",
    "BREAKVALUE",
    "BREAKDISCOUNT",
    "M_PRODUCT_CATEGORY_ID",
    "M_PRODUCT_ID",
    case "ISBPARTNERFLATDISCOUNT" when 'Y' then true when 'N' then false end as "ISBPARTNERFLATDISCOUNT",
    "M_DISCOUNTSCHEMABREAK_UU",
    "FIXEDPRICE",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
