---
title: "ADEMPIERE__M_PRODUCT_CATEGORY"
order: 884
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.690fd8
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__M_PRODUCT_CATEGORY

The silver table `silver_ADEMPIERE.M_PRODUCT_CATEGORY` holds the source table `ADEMPIERE.M_PRODUCT_CATEGORY` cleaned and typed for use: 19 column(s) checked by 19 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.M_PRODUCT_CATEGORY](../../../source/data-model/m/m_product_category.md) |
| Bronze | `bronze_idem_ADEMPIERE.M_PRODUCT_CATEGORY` |
| Relation | `silver_ADEMPIERE.M_PRODUCT_CATEGORY` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__M_PRODUCT_CATEGORY.sql` |
| Materialized | table |
| Key | M_PRODUCT_CATEGORY_ID |
| Read by | [gold__category_region_sales](../../../target/gold/marts/category_region_sales.md) |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `M_PRODUCT_CATEGORY_ID` | `bigint` | unique, not_null | [ADEMPIERE.M_PRODUCT_CATEGORY.M_PRODUCT_CATEGORY_ID](../../../source/data-model/m/m_product_category.md) | `latest."m_product_category_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.M_PRODUCT_CATEGORY.AD_CLIENT_ID](../../../source/data-model/m/m_product_category.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.M_PRODUCT_CATEGORY.AD_ORG_ID](../../../source/data-model/m/m_product_category.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.M_PRODUCT_CATEGORY.ISACTIVE](../../../source/data-model/m/m_product_category.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.M_PRODUCT_CATEGORY.CREATED](../../../source/data-model/m/m_product_category.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.M_PRODUCT_CATEGORY.CREATEDBY](../../../source/data-model/m/m_product_category.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.M_PRODUCT_CATEGORY.UPDATED](../../../source/data-model/m/m_product_category.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.M_PRODUCT_CATEGORY.UPDATEDBY](../../../source/data-model/m/m_product_category.md) | `latest."updatedby"` |
| `VALUE` | `varchar` | not_null | [ADEMPIERE.M_PRODUCT_CATEGORY.VALUE](../../../source/data-model/m/m_product_category.md) | `latest."value"` |
| `NAME` | `varchar` | not_null | [ADEMPIERE.M_PRODUCT_CATEGORY.NAME](../../../source/data-model/m/m_product_category.md) | `latest."name"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.M_PRODUCT_CATEGORY.DESCRIPTION](../../../source/data-model/m/m_product_category.md) | `latest."description"` |
| `ISDEFAULT` | `boolean` | not_null | [ADEMPIERE.M_PRODUCT_CATEGORY.ISDEFAULT](../../../source/data-model/m/m_product_category.md) | `CASE latest."isdefault" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `PLANNEDMARGIN` | `decimal(38,0)` | not_null | [ADEMPIERE.M_PRODUCT_CATEGORY.PLANNEDMARGIN](../../../source/data-model/m/m_product_category.md) | `latest."plannedmargin"` |
| `A_ASSET_GROUP_ID` | `bigint` | relationships → ADEMPIERE__A_ASSET_GROUP."A_ASSET_GROUP_ID" | [ADEMPIERE.M_PRODUCT_CATEGORY.A_ASSET_GROUP_ID](../../../source/data-model/m/m_product_category.md) | `latest."a_asset_group_id"` |
| `ISSELFSERVICE` | `boolean` | not_null | [ADEMPIERE.M_PRODUCT_CATEGORY.ISSELFSERVICE](../../../source/data-model/m/m_product_category.md) | `CASE latest."isselfservice" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `AD_PRINTCOLOR_ID` | `bigint` | relationships → ADEMPIERE__AD_PRINTCOLOR."AD_PRINTCOLOR_ID" | [ADEMPIERE.M_PRODUCT_CATEGORY.AD_PRINTCOLOR_ID](../../../source/data-model/m/m_product_category.md) | `latest."ad_printcolor_id"` |
| `MMPOLICY` | `varchar` | not_null, accepted values `F` FiFo, `L` LiFo | [ADEMPIERE.M_PRODUCT_CATEGORY.MMPOLICY](../../../source/data-model/m/m_product_category.md) | `latest."mmpolicy"` |
| `M_PRODUCT_CATEGORY_PARENT_ID` | `bigint` | relationships → ADEMPIERE__M_PRODUCT_CATEGORY."M_PRODUCT_CATEGORY_ID" | [ADEMPIERE.M_PRODUCT_CATEGORY.M_PRODUCT_CATEGORY_PARENT_ID](../../../source/data-model/m/m_product_category.md) | `latest."m_product_category_parent_id"` |
| `M_PRODUCT_CATEGORY_UU` | `varchar` |  | [ADEMPIERE.M_PRODUCT_CATEGORY.M_PRODUCT_CATEGORY_UU](../../../source/data-model/m/m_product_category.md) | `latest."m_product_category_uu"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `M_PRODUCT_CATEGORY_ID` | unique | primary-key | the source's primary key |
| `M_PRODUCT_CATEGORY_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `VALUE` | not_null | not-null | the source column is NOT NULL |
| `NAME` | not_null | not-null | the source column is NOT NULL |
| `ISDEFAULT` | not_null | not-null | the source column is NOT NULL |
| `PLANNEDMARGIN` | not_null | not-null | the source column is NOT NULL |
| `A_ASSET_GROUP_ID` | relationships → ADEMPIERE__A_ASSET_GROUP."A_ASSET_GROUP_ID" | foreign-key | foreign key AASSETGROUP_MPRODUCTCATEGORY |
| `ISSELFSERVICE` | not_null | not-null | the source column is NOT NULL |
| `AD_PRINTCOLOR_ID` | relationships → ADEMPIERE__AD_PRINTCOLOR."AD_PRINTCOLOR_ID" | foreign-key | foreign key ADPRINTCOLOR_MPRODUCTCATEGORY |
| `MMPOLICY` | not_null | not-null | the source column is NOT NULL |
| `MMPOLICY` | accepted values `F` FiFo, `L` LiFo | code-list | the application model's list (code-declared; the dictionary can add values) |
| `M_PRODUCT_CATEGORY_PARENT_ID` | relationships → ADEMPIERE__M_PRODUCT_CATEGORY."M_PRODUCT_CATEGORY_ID" | foreign-key | foreign key MPRODUCTCAT_PARENTCAT |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='M_PRODUCT_CATEGORY') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'M_PRODUCT_CATEGORY') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "M_PRODUCT_CATEGORY_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "M_PRODUCT_CATEGORY_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "VALUE",
    "NAME",
    "DESCRIPTION",
    case "ISDEFAULT" when 'Y' then true when 'N' then false end as "ISDEFAULT",
    "PLANNEDMARGIN",
    "A_ASSET_GROUP_ID",
    case "ISSELFSERVICE" when 'Y' then true when 'N' then false end as "ISSELFSERVICE",
    "AD_PRINTCOLOR_ID",
    "MMPOLICY",
    "M_PRODUCT_CATEGORY_PARENT_ID",
    "M_PRODUCT_CATEGORY_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
