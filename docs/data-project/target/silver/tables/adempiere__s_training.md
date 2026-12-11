---
title: "ADEMPIERE__S_TRAINING"
order: 1019
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.905368
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__S_TRAINING

|  |  |
|---|---|
| Source | [ADEMPIERE.S_TRAINING](../../../source/tables/adempiere.s_training.md) |
| Bronze | `bronze_idem_ADEMPIERE.S_TRAINING` |
| Relation | `silver_ADEMPIERE.S_TRAINING` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__S_TRAINING.sql` |
| Materialized | table |
| Key | S_TRAINING_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `S_TRAINING_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.S_TRAINING.S_TRAINING_ID](../../../source/tables/adempiere.s_training.md) | `latest."s_training_id"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.S_TRAINING.AD_CLIENT_ID](../../../source/tables/adempiere.s_training.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.S_TRAINING.AD_ORG_ID](../../../source/tables/adempiere.s_training.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.S_TRAINING.ISACTIVE](../../../source/tables/adempiere.s_training.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.S_TRAINING.CREATED](../../../source/tables/adempiere.s_training.md) | `latest."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.S_TRAINING.CREATEDBY](../../../source/tables/adempiere.s_training.md) | `latest."createdby"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.S_TRAINING.UPDATEDBY](../../../source/tables/adempiere.s_training.md) | `latest."updatedby"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.S_TRAINING.UPDATED](../../../source/tables/adempiere.s_training.md) | `latest."updated"` |
| `NAME` | `varchar` |  | not_null | [ADEMPIERE.S_TRAINING.NAME](../../../source/tables/adempiere.s_training.md) | `latest."name"` |
| `DESCRIPTION` | `varchar` |  |  | [ADEMPIERE.S_TRAINING.DESCRIPTION](../../../source/tables/adempiere.s_training.md) | `latest."description"` |
| `HELP` | `varchar` |  |  | [ADEMPIERE.S_TRAINING.HELP](../../../source/tables/adempiere.s_training.md) | `latest."help"` |
| `DOCUMENTNOTE` | `varchar` | Order/Invoice/.. additional note |  | [ADEMPIERE.S_TRAINING.DOCUMENTNOTE](../../../source/tables/adempiere.s_training.md) | `latest."documentnote"` |
| `IMAGEURL` | `varchar` |  |  | [ADEMPIERE.S_TRAINING.IMAGEURL](../../../source/tables/adempiere.s_training.md) | `latest."imageurl"` |
| `DESCRIPTIONURL` | `varchar` |  |  | [ADEMPIERE.S_TRAINING.DESCRIPTIONURL](../../../source/tables/adempiere.s_training.md) | `latest."descriptionurl"` |
| `M_PRODUCT_CATEGORY_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__M_PRODUCT_CATEGORY."M_PRODUCT_CATEGORY_ID" | [ADEMPIERE.S_TRAINING.M_PRODUCT_CATEGORY_ID](../../../source/tables/adempiere.s_training.md) | `latest."m_product_category_id"` |
| `C_TAXCATEGORY_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__C_TAXCATEGORY."C_TAXCATEGORY_ID" | [ADEMPIERE.S_TRAINING.C_TAXCATEGORY_ID](../../../source/tables/adempiere.s_training.md) | `latest."c_taxcategory_id"` |
| `C_UOM_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__C_UOM."C_UOM_ID" | [ADEMPIERE.S_TRAINING.C_UOM_ID](../../../source/tables/adempiere.s_training.md) | `latest."c_uom_id"` |
| `PROCESSING` | `boolean` |  |  | [ADEMPIERE.S_TRAINING.PROCESSING](../../../source/tables/adempiere.s_training.md) | `CASE latest."processing" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `S_TRAINING_UU` | `varchar` |  |  | [ADEMPIERE.S_TRAINING.S_TRAINING_UU](../../../source/tables/adempiere.s_training.md) | `latest."s_training_uu"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `S_TRAINING_ID` | unique | primary-key | the source's primary key | — |
| `S_TRAINING_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `NAME` | not_null | not-null | the source column is NOT NULL | — |
| `M_PRODUCT_CATEGORY_ID` | not_null | not-null | the source column is NOT NULL | — |
| `M_PRODUCT_CATEGORY_ID` | relationships → ADEMPIERE__M_PRODUCT_CATEGORY."M_PRODUCT_CATEGORY_ID" | foreign-key | foreign key MPRODUCTCATEGORY_STRAINING | — |
| `C_TAXCATEGORY_ID` | not_null | not-null | the source column is NOT NULL | — |
| `C_TAXCATEGORY_ID` | relationships → ADEMPIERE__C_TAXCATEGORY."C_TAXCATEGORY_ID" | foreign-key | foreign key CTAXCATEGORY_STRAINING | — |
| `C_UOM_ID` | not_null | not-null | the source column is NOT NULL | — |
| `C_UOM_ID` | relationships → ADEMPIERE__C_UOM."C_UOM_ID" | foreign-key | foreign key CUOM_STRAINING | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='S_TRAINING') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'S_TRAINING') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "S_TRAINING_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "S_TRAINING_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATEDBY",
    "UPDATED",
    "NAME",
    "DESCRIPTION",
    "HELP",
    "DOCUMENTNOTE",
    "IMAGEURL",
    "DESCRIPTIONURL",
    "M_PRODUCT_CATEGORY_ID",
    "C_TAXCATEGORY_ID",
    "C_UOM_ID",
    case "PROCESSING" when 'Y' then true when 'N' then false end as "PROCESSING",
    "S_TRAINING_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
