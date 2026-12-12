---
title: "ADEMPIERE__C_COMMISSIONAMT"
order: 599
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.157ac8
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__C_COMMISSIONAMT

The silver table `silver_ADEMPIERE.C_COMMISSIONAMT` holds the source table `ADEMPIERE.C_COMMISSIONAMT` cleaned and typed for use: 14 column(s) checked by 16 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.C_COMMISSIONAMT](../../../source/data-model/c/c_commissionamt.md) |
| Bronze | `bronze_idem_ADEMPIERE.C_COMMISSIONAMT` |
| Relation | `silver_ADEMPIERE.C_COMMISSIONAMT` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__C_COMMISSIONAMT.sql` |
| Materialized | table |
| Key | C_COMMISSIONAMT_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `C_COMMISSIONAMT_ID` | `bigint` | unique, not_null | [ADEMPIERE.C_COMMISSIONAMT.C_COMMISSIONAMT_ID](../../../source/data-model/c/c_commissionamt.md) | `latest."c_commissionamt_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.C_COMMISSIONAMT.AD_CLIENT_ID](../../../source/data-model/c/c_commissionamt.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.C_COMMISSIONAMT.AD_ORG_ID](../../../source/data-model/c/c_commissionamt.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.C_COMMISSIONAMT.ISACTIVE](../../../source/data-model/c/c_commissionamt.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.C_COMMISSIONAMT.CREATED](../../../source/data-model/c/c_commissionamt.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.C_COMMISSIONAMT.CREATEDBY](../../../source/data-model/c/c_commissionamt.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.C_COMMISSIONAMT.UPDATED](../../../source/data-model/c/c_commissionamt.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.C_COMMISSIONAMT.UPDATEDBY](../../../source/data-model/c/c_commissionamt.md) | `latest."updatedby"` |
| `C_COMMISSIONRUN_ID` | `bigint` | not_null, relationships → ADEMPIERE__C_COMMISSIONRUN."C_COMMISSIONRUN_ID" | [ADEMPIERE.C_COMMISSIONAMT.C_COMMISSIONRUN_ID](../../../source/data-model/c/c_commissionamt.md) | `latest."c_commissionrun_id"` |
| `C_COMMISSIONLINE_ID` | `bigint` | not_null, relationships → ADEMPIERE__C_COMMISSIONLINE."C_COMMISSIONLINE_ID" | [ADEMPIERE.C_COMMISSIONAMT.C_COMMISSIONLINE_ID](../../../source/data-model/c/c_commissionamt.md) | `latest."c_commissionline_id"` |
| `CONVERTEDAMT` | `decimal(38,10)` | not_null | [ADEMPIERE.C_COMMISSIONAMT.CONVERTEDAMT](../../../source/data-model/c/c_commissionamt.md) | `latest."convertedamt"` |
| `ACTUALQTY` | `decimal(38,10)` | not_null | [ADEMPIERE.C_COMMISSIONAMT.ACTUALQTY](../../../source/data-model/c/c_commissionamt.md) | `latest."actualqty"` |
| `COMMISSIONAMT` | `decimal(38,10)` | not_null | [ADEMPIERE.C_COMMISSIONAMT.COMMISSIONAMT](../../../source/data-model/c/c_commissionamt.md) | `latest."commissionamt"` |
| `C_COMMISSIONAMT_UU` | `varchar` |  | [ADEMPIERE.C_COMMISSIONAMT.C_COMMISSIONAMT_UU](../../../source/data-model/c/c_commissionamt.md) | `latest."c_commissionamt_uu"` |

Description is given for 1 of 14 rows only: `CONVERTEDAMT` (Converted Actual Amt for Commission).

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `C_COMMISSIONAMT_ID` | unique | primary-key | the source's primary key |
| `C_COMMISSIONAMT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `C_COMMISSIONRUN_ID` | not_null | not-null | the source column is NOT NULL |
| `C_COMMISSIONRUN_ID` | relationships → ADEMPIERE__C_COMMISSIONRUN."C_COMMISSIONRUN_ID" | foreign-key | foreign key CCOMMENTRUN_CCOMMISSIONAMT |
| `C_COMMISSIONLINE_ID` | not_null | not-null | the source column is NOT NULL |
| `C_COMMISSIONLINE_ID` | relationships → ADEMPIERE__C_COMMISSIONLINE."C_COMMISSIONLINE_ID" | foreign-key | foreign key CCOMLINE_CCOMAMT |
| `CONVERTEDAMT` | not_null | not-null | the source column is NOT NULL |
| `ACTUALQTY` | not_null | not-null | the source column is NOT NULL |
| `COMMISSIONAMT` | not_null | not-null | the source column is NOT NULL |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='C_COMMISSIONAMT') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'C_COMMISSIONAMT') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "C_COMMISSIONAMT_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "C_COMMISSIONAMT_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "C_COMMISSIONRUN_ID",
    "C_COMMISSIONLINE_ID",
    "CONVERTEDAMT",
    "ACTUALQTY",
    "COMMISSIONAMT",
    "C_COMMISSIONAMT_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
