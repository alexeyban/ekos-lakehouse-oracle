---
title: "ADEMPIERE__AD_REPLICATIONTABLE"
order: 337
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.e55175
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__AD_REPLICATIONTABLE

The silver table `silver_ADEMPIERE.AD_REPLICATIONTABLE` holds the source table `ADEMPIERE.AD_REPLICATIONTABLE` cleaned and typed for use: 14 column(s) checked by 17 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.AD_REPLICATIONTABLE](../../../source/data-model/ad/ad_replicationtable.md) |
| Bronze | `bronze_idem_ADEMPIERE.AD_REPLICATIONTABLE` |
| Relation | `silver_ADEMPIERE.AD_REPLICATIONTABLE` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__AD_REPLICATIONTABLE.sql` |
| Materialized | table |
| Key | AD_REPLICATIONTABLE_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `AD_REPLICATIONTABLE_ID` | `bigint` | unique, not_null | [ADEMPIERE.AD_REPLICATIONTABLE.AD_REPLICATIONTABLE_ID](../../../source/data-model/ad/ad_replicationtable.md) | `latest."ad_replicationtable_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.AD_REPLICATIONTABLE.AD_CLIENT_ID](../../../source/data-model/ad/ad_replicationtable.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.AD_REPLICATIONTABLE.AD_ORG_ID](../../../source/data-model/ad/ad_replicationtable.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.AD_REPLICATIONTABLE.ISACTIVE](../../../source/data-model/ad/ad_replicationtable.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_REPLICATIONTABLE.CREATED](../../../source/data-model/ad/ad_replicationtable.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.AD_REPLICATIONTABLE.CREATEDBY](../../../source/data-model/ad/ad_replicationtable.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_REPLICATIONTABLE.UPDATED](../../../source/data-model/ad/ad_replicationtable.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.AD_REPLICATIONTABLE.UPDATEDBY](../../../source/data-model/ad/ad_replicationtable.md) | `latest."updatedby"` |
| `AD_REPLICATIONSTRATEGY_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_REPLICATIONSTRATEGY."AD_REPLICATIONSTRATEGY_ID" | [ADEMPIERE.AD_REPLICATIONTABLE.AD_REPLICATIONSTRATEGY_ID](../../../source/data-model/ad/ad_replicationtable.md) | `latest."ad_replicationstrategy_id"` |
| `AD_TABLE_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID" | [ADEMPIERE.AD_REPLICATIONTABLE.AD_TABLE_ID](../../../source/data-model/ad/ad_replicationtable.md) | `latest."ad_table_id"` |
| `REPLICATIONTYPE` | `varchar` | not_null, accepted values `B` Broadcast, `L` Local, `M` Merge, `R` Reference | [ADEMPIERE.AD_REPLICATIONTABLE.REPLICATIONTYPE](../../../source/data-model/ad/ad_replicationtable.md) | `latest."replicationtype"` |
| `ENTITYTYPE` | `varchar` | not_null, relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE" | [ADEMPIERE.AD_REPLICATIONTABLE.ENTITYTYPE](../../../source/data-model/ad/ad_replicationtable.md) | `latest."entitytype"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.AD_REPLICATIONTABLE.DESCRIPTION](../../../source/data-model/ad/ad_replicationtable.md) | `latest."description"` |
| `AD_REPLICATIONTABLE_UU` | `varchar` |  | [ADEMPIERE.AD_REPLICATIONTABLE.AD_REPLICATIONTABLE_UU](../../../source/data-model/ad/ad_replicationtable.md) | `latest."ad_replicationtable_uu"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `AD_REPLICATIONTABLE_ID` | unique | primary-key | the source's primary key |
| `AD_REPLICATIONTABLE_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `AD_REPLICATIONSTRATEGY_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_REPLICATIONSTRATEGY_ID` | relationships → ADEMPIERE__AD_REPLICATIONSTRATEGY."AD_REPLICATIONSTRATEGY_ID" | foreign-key | foreign key ADREPSTRATEGY_ADREPTABLE |
| `AD_TABLE_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_TABLE_ID` | relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID" | foreign-key | foreign key ADTABLE_ADREPLICATIONTABLE |
| `REPLICATIONTYPE` | not_null | not-null | the source column is NOT NULL |
| `REPLICATIONTYPE` | accepted values `B` Broadcast, `L` Local, `M` Merge, `R` Reference | code-list | the application model's list (code-declared; the dictionary can add values) |
| `ENTITYTYPE` | not_null | not-null | the source column is NOT NULL |
| `ENTITYTYPE` | relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE" | foreign-key | foreign key ENTITYT_ADREPLICATIONTABLE |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='AD_REPLICATIONTABLE') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'AD_REPLICATIONTABLE') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "AD_REPLICATIONTABLE_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "AD_REPLICATIONTABLE_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "AD_REPLICATIONSTRATEGY_ID",
    "AD_TABLE_ID",
    "REPLICATIONTYPE",
    "ENTITYTYPE",
    "DESCRIPTION",
    "AD_REPLICATIONTABLE_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
