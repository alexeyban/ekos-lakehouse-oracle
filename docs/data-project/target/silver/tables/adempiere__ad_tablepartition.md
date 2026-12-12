---
title: "ADEMPIERE__AD_TABLEPARTITION"
order: 366
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.402ee9
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__AD_TABLEPARTITION

The silver table `silver_ADEMPIERE.AD_TABLEPARTITION` holds the source table `ADEMPIERE.AD_TABLEPARTITION` cleaned and typed for use: 16 column(s) checked by 10 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.AD_TABLEPARTITION](../../../source/data-model/ad/ad_tablepartition.md) |
| Bronze | `bronze_idem_ADEMPIERE.AD_TABLEPARTITION` |
| Relation | `silver_ADEMPIERE.AD_TABLEPARTITION` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__AD_TABLEPARTITION.sql` |
| Materialized | table |
| Key | AD_TABLEPARTITION_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `AD_CLIENT_ID` | `bigint` |  | [ADEMPIERE.AD_TABLEPARTITION.AD_CLIENT_ID](../../../source/data-model/ad/ad_tablepartition.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | [ADEMPIERE.AD_TABLEPARTITION.AD_ORG_ID](../../../source/data-model/ad/ad_tablepartition.md) | `latest."ad_org_id"` |
| `AD_TABLE_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID" | [ADEMPIERE.AD_TABLEPARTITION.AD_TABLE_ID](../../../source/data-model/ad/ad_tablepartition.md) | `latest."ad_table_id"` |
| `AD_TABLEPARTITION_ID` | `bigint` | unique, not_null | [ADEMPIERE.AD_TABLEPARTITION.AD_TABLEPARTITION_ID](../../../source/data-model/ad/ad_tablepartition.md) | `latest."ad_tablepartition_id"` |
| `AD_TABLEPARTITION_UU` | `varchar` |  | [ADEMPIERE.AD_TABLEPARTITION.AD_TABLEPARTITION_UU](../../../source/data-model/ad/ad_tablepartition.md) | `latest."ad_tablepartition_uu"` |
| `CREATED` | `timestamp(6)` |  | [ADEMPIERE.AD_TABLEPARTITION.CREATED](../../../source/data-model/ad/ad_tablepartition.md) | `latest."created"` |
| `CREATEDBY` | `bigint` |  | [ADEMPIERE.AD_TABLEPARTITION.CREATEDBY](../../../source/data-model/ad/ad_tablepartition.md) | `latest."createdby"` |
| `EXPRESSIONPARTITION` | `varchar` | not_null | [ADEMPIERE.AD_TABLEPARTITION.EXPRESSIONPARTITION](../../../source/data-model/ad/ad_tablepartition.md) | `latest."expressionpartition"` |
| `ISACTIVE` | `boolean` |  | [ADEMPIERE.AD_TABLEPARTITION.ISACTIVE](../../../source/data-model/ad/ad_tablepartition.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `NAME` | `varchar` | not_null | [ADEMPIERE.AD_TABLEPARTITION.NAME](../../../source/data-model/ad/ad_tablepartition.md) | `latest."name"` |
| `UPDATED` | `timestamp(6)` |  | [ADEMPIERE.AD_TABLEPARTITION.UPDATED](../../../source/data-model/ad/ad_tablepartition.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` |  | [ADEMPIERE.AD_TABLEPARTITION.UPDATEDBY](../../../source/data-model/ad/ad_tablepartition.md) | `latest."updatedby"` |
| `AD_COLUMN_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_COLUMN."AD_COLUMN_ID" | [ADEMPIERE.AD_TABLEPARTITION.AD_COLUMN_ID](../../../source/data-model/ad/ad_tablepartition.md) | `latest."ad_column_id"` |
| `ISPARTITIONATTACHED` | `boolean` | not_null | [ADEMPIERE.AD_TABLEPARTITION.ISPARTITIONATTACHED](../../../source/data-model/ad/ad_tablepartition.md) | `CASE latest."ispartitionattached" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `PROCESSING` | `boolean` |  | [ADEMPIERE.AD_TABLEPARTITION.PROCESSING](../../../source/data-model/ad/ad_tablepartition.md) | `CASE latest."processing" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `PARENT_TABLEPARTITION_ID` | `bigint` | relationships → ADEMPIERE__AD_TABLEPARTITION."AD_TABLEPARTITION_ID" | [ADEMPIERE.AD_TABLEPARTITION.PARENT_TABLEPARTITION_ID](../../../source/data-model/ad/ad_tablepartition.md) | `latest."parent_tablepartition_id"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `AD_TABLE_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_TABLE_ID` | relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID" | foreign-key | foreign key ADTABLE_ADTABLEPARTITION |
| `AD_TABLEPARTITION_ID` | unique | primary-key | the source's primary key |
| `AD_TABLEPARTITION_ID` | not_null | not-null | the source column is NOT NULL |
| `EXPRESSIONPARTITION` | not_null | not-null | the source column is NOT NULL |
| `NAME` | not_null | not-null | the source column is NOT NULL |
| `AD_COLUMN_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_COLUMN_ID` | relationships → ADEMPIERE__AD_COLUMN."AD_COLUMN_ID" | foreign-key | foreign key ADCOLUMN_ADTABLEPARTITION |
| `ISPARTITIONATTACHED` | not_null | not-null | the source column is NOT NULL |
| `PARENT_TABLEPARTITION_ID` | relationships → ADEMPIERE__AD_TABLEPARTITION."AD_TABLEPARTITION_ID" | foreign-key | foreign key PARENTTABLEPARTITION_ADTABLEPA |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='AD_TABLEPARTITION') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'AD_TABLEPARTITION') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "AD_TABLEPARTITION_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    "AD_TABLE_ID",
    "AD_TABLEPARTITION_ID",
    "AD_TABLEPARTITION_UU",
    "CREATED",
    "CREATEDBY",
    "EXPRESSIONPARTITION",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "NAME",
    "UPDATED",
    "UPDATEDBY",
    "AD_COLUMN_ID",
    case "ISPARTITIONATTACHED" when 'Y' then true when 'N' then false end as "ISPARTITIONATTACHED",
    case "PROCESSING" when 'Y' then true when 'N' then false end as "PROCESSING",
    "PARENT_TABLEPARTITION_ID",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
