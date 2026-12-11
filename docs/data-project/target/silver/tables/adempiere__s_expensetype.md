---
title: "ADEMPIERE__S_EXPENSETYPE"
order: 1011
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.b969e7
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__S_EXPENSETYPE

|  |  |
|---|---|
| Source | [ADEMPIERE.S_EXPENSETYPE](../../../source/tables/adempiere.s_expensetype.md) |
| Bronze | `bronze_idem_ADEMPIERE.S_EXPENSETYPE` |
| Relation | `silver_ADEMPIERE.S_EXPENSETYPE` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__S_EXPENSETYPE.sql` |
| Materialized | table |
| Key | S_EXPENSETYPE_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `S_EXPENSETYPE_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.S_EXPENSETYPE.S_EXPENSETYPE_ID](../../../source/tables/adempiere.s_expensetype.md) | `latest."s_expensetype_id"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.S_EXPENSETYPE.AD_CLIENT_ID](../../../source/tables/adempiere.s_expensetype.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.S_EXPENSETYPE.AD_ORG_ID](../../../source/tables/adempiere.s_expensetype.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.S_EXPENSETYPE.ISACTIVE](../../../source/tables/adempiere.s_expensetype.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.S_EXPENSETYPE.CREATED](../../../source/tables/adempiere.s_expensetype.md) | `latest."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.S_EXPENSETYPE.CREATEDBY](../../../source/tables/adempiere.s_expensetype.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.S_EXPENSETYPE.UPDATED](../../../source/tables/adempiere.s_expensetype.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.S_EXPENSETYPE.UPDATEDBY](../../../source/tables/adempiere.s_expensetype.md) | `latest."updatedby"` |
| `VALUE` | `varchar` |  | not_null | [ADEMPIERE.S_EXPENSETYPE.VALUE](../../../source/tables/adempiere.s_expensetype.md) | `latest."value"` |
| `NAME` | `varchar` |  | not_null | [ADEMPIERE.S_EXPENSETYPE.NAME](../../../source/tables/adempiere.s_expensetype.md) | `latest."name"` |
| `DESCRIPTION` | `varchar` |  |  | [ADEMPIERE.S_EXPENSETYPE.DESCRIPTION](../../../source/tables/adempiere.s_expensetype.md) | `latest."description"` |
| `ISINVOICED` | `boolean` |  | not_null | [ADEMPIERE.S_EXPENSETYPE.ISINVOICED](../../../source/tables/adempiere.s_expensetype.md) | `CASE latest."isinvoiced" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `C_UOM_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__C_UOM."C_UOM_ID" | [ADEMPIERE.S_EXPENSETYPE.C_UOM_ID](../../../source/tables/adempiere.s_expensetype.md) | `latest."c_uom_id"` |
| `M_PRODUCT_CATEGORY_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__M_PRODUCT_CATEGORY."M_PRODUCT_CATEGORY_ID" | [ADEMPIERE.S_EXPENSETYPE.M_PRODUCT_CATEGORY_ID](../../../source/tables/adempiere.s_expensetype.md) | `latest."m_product_category_id"` |
| `C_TAXCATEGORY_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__C_TAXCATEGORY."C_TAXCATEGORY_ID" | [ADEMPIERE.S_EXPENSETYPE.C_TAXCATEGORY_ID](../../../source/tables/adempiere.s_expensetype.md) | `latest."c_taxcategory_id"` |
| `S_EXPENSETYPE_UU` | `varchar` |  |  | [ADEMPIERE.S_EXPENSETYPE.S_EXPENSETYPE_UU](../../../source/tables/adempiere.s_expensetype.md) | `latest."s_expensetype_uu"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `S_EXPENSETYPE_ID` | unique | primary-key | the source's primary key | — |
| `S_EXPENSETYPE_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `VALUE` | not_null | not-null | the source column is NOT NULL | — |
| `NAME` | not_null | not-null | the source column is NOT NULL | — |
| `ISINVOICED` | not_null | not-null | the source column is NOT NULL | — |
| `C_UOM_ID` | not_null | not-null | the source column is NOT NULL | — |
| `C_UOM_ID` | relationships → ADEMPIERE__C_UOM."C_UOM_ID" | foreign-key | foreign key CUOM_SEXPENSETYPE | — |
| `M_PRODUCT_CATEGORY_ID` | not_null | not-null | the source column is NOT NULL | — |
| `M_PRODUCT_CATEGORY_ID` | relationships → ADEMPIERE__M_PRODUCT_CATEGORY."M_PRODUCT_CATEGORY_ID" | foreign-key | foreign key MPRODUCTCATEGORY_SEXPENSETYPE | — |
| `C_TAXCATEGORY_ID` | not_null | not-null | the source column is NOT NULL | — |
| `C_TAXCATEGORY_ID` | relationships → ADEMPIERE__C_TAXCATEGORY."C_TAXCATEGORY_ID" | foreign-key | foreign key CTAXCATEGORY_SEXPENSETYPE | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='S_EXPENSETYPE') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'S_EXPENSETYPE') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "S_EXPENSETYPE_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "S_EXPENSETYPE_ID",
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
    case "ISINVOICED" when 'Y' then true when 'N' then false end as "ISINVOICED",
    "C_UOM_ID",
    "M_PRODUCT_CATEGORY_ID",
    "C_TAXCATEGORY_ID",
    "S_EXPENSETYPE_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
