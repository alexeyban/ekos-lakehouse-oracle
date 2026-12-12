---
title: "ADEMPIERE__K_INDEX"
order: 795
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.d54541
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__K_INDEX

The silver table `silver_ADEMPIERE.K_INDEX` holds the source table `ADEMPIERE.K_INDEX` cleaned and typed for use: 17 column(s) checked by 17 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.K_INDEX](../../../source/data-model/k/k_index.md) |
| Bronze | `bronze_idem_ADEMPIERE.K_INDEX` |
| Relation | `silver_ADEMPIERE.K_INDEX` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__K_INDEX.sql` |
| Materialized | table |
| Key | K_INDEX_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `K_INDEX_ID` | `bigint` | unique, not_null | [ADEMPIERE.K_INDEX.K_INDEX_ID](../../../source/data-model/k/k_index.md) | `latest."k_index_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.K_INDEX.AD_CLIENT_ID](../../../source/data-model/k/k_index.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.K_INDEX.AD_ORG_ID](../../../source/data-model/k/k_index.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.K_INDEX.ISACTIVE](../../../source/data-model/k/k_index.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.K_INDEX.CREATED](../../../source/data-model/k/k_index.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.K_INDEX.CREATEDBY](../../../source/data-model/k/k_index.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.K_INDEX.UPDATED](../../../source/data-model/k/k_index.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.K_INDEX.UPDATEDBY](../../../source/data-model/k/k_index.md) | `latest."updatedby"` |
| `KEYWORD` | `varchar` | not_null | [ADEMPIERE.K_INDEX.KEYWORD](../../../source/data-model/k/k_index.md) | `latest."keyword"` |
| `EXCERPT` | `varchar` |  | [ADEMPIERE.K_INDEX.EXCERPT](../../../source/data-model/k/k_index.md) | `latest."excerpt"` |
| `AD_TABLE_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID" | [ADEMPIERE.K_INDEX.AD_TABLE_ID](../../../source/data-model/k/k_index.md) | `latest."ad_table_id"` |
| `RECORD_ID` | `bigint` | not_null | [ADEMPIERE.K_INDEX.RECORD_ID](../../../source/data-model/k/k_index.md) | `latest."record_id"` |
| `SOURCEUPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.K_INDEX.SOURCEUPDATED](../../../source/data-model/k/k_index.md) | `latest."sourceupdated"` |
| `CM_WEBPROJECT_ID` | `bigint` | relationships → ADEMPIERE__CM_WEBPROJECT."CM_WEBPROJECT_ID" | [ADEMPIERE.K_INDEX.CM_WEBPROJECT_ID](../../../source/data-model/k/k_index.md) | `latest."cm_webproject_id"` |
| `R_REQUESTTYPE_ID` | `bigint` | relationships → ADEMPIERE__R_REQUESTTYPE."R_REQUESTTYPE_ID" | [ADEMPIERE.K_INDEX.R_REQUESTTYPE_ID](../../../source/data-model/k/k_index.md) | `latest."r_requesttype_id"` |
| `C_DOCTYPE_ID` | `bigint` | relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID" | [ADEMPIERE.K_INDEX.C_DOCTYPE_ID](../../../source/data-model/k/k_index.md) | `latest."c_doctype_id"` |
| `K_INDEX_UU` | `varchar` |  | [ADEMPIERE.K_INDEX.K_INDEX_UU](../../../source/data-model/k/k_index.md) | `latest."k_index_uu"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `K_INDEX_ID` | unique | primary-key | the source's primary key |
| `K_INDEX_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `KEYWORD` | not_null | not-null | the source column is NOT NULL |
| `AD_TABLE_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_TABLE_ID` | relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID" | foreign-key | foreign key ADTABLE_KINDEX |
| `RECORD_ID` | not_null | not-null | the source column is NOT NULL |
| `SOURCEUPDATED` | not_null | not-null | the source column is NOT NULL |
| `CM_WEBPROJECT_ID` | relationships → ADEMPIERE__CM_WEBPROJECT."CM_WEBPROJECT_ID" | foreign-key | foreign key CMWEBPROJECT_KINDEX |
| `R_REQUESTTYPE_ID` | relationships → ADEMPIERE__R_REQUESTTYPE."R_REQUESTTYPE_ID" | foreign-key | foreign key RREQUESTTYPE_KINDEX |
| `C_DOCTYPE_ID` | relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID" | foreign-key | foreign key CDOCTYPE_KINDEX |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='K_INDEX') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'K_INDEX') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "K_INDEX_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "K_INDEX_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "KEYWORD",
    "EXCERPT",
    "AD_TABLE_ID",
    "RECORD_ID",
    "SOURCEUPDATED",
    "CM_WEBPROJECT_ID",
    "R_REQUESTTYPE_ID",
    "C_DOCTYPE_ID",
    "K_INDEX_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
