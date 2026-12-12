---
title: "ADEMPIERE__C_PERIOD"
order: 671
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.814889
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__C_PERIOD

The silver table `silver_ADEMPIERE.C_PERIOD` holds the source table `ADEMPIERE.C_PERIOD` cleaned and typed for use: 16 column(s) checked by 18 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.C_PERIOD](../../../source/data-model/c/c_period.md) |
| Bronze | `bronze_idem_ADEMPIERE.C_PERIOD` |
| Relation | `silver_ADEMPIERE.C_PERIOD` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__C_PERIOD.sql` |
| Materialized | table |
| Key | C_PERIOD_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `C_PERIOD_ID` | `bigint` | unique, not_null | [ADEMPIERE.C_PERIOD.C_PERIOD_ID](../../../source/data-model/c/c_period.md) | `latest."c_period_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" | [ADEMPIERE.C_PERIOD.AD_CLIENT_ID](../../../source/data-model/c/c_period.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | [ADEMPIERE.C_PERIOD.AD_ORG_ID](../../../source/data-model/c/c_period.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.C_PERIOD.ISACTIVE](../../../source/data-model/c/c_period.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.C_PERIOD.CREATED](../../../source/data-model/c/c_period.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.C_PERIOD.CREATEDBY](../../../source/data-model/c/c_period.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.C_PERIOD.UPDATED](../../../source/data-model/c/c_period.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.C_PERIOD.UPDATEDBY](../../../source/data-model/c/c_period.md) | `latest."updatedby"` |
| `NAME` | `varchar` | not_null | [ADEMPIERE.C_PERIOD.NAME](../../../source/data-model/c/c_period.md) | `latest."name"` |
| `PERIODNO` | `bigint` | not_null | [ADEMPIERE.C_PERIOD.PERIODNO](../../../source/data-model/c/c_period.md) | `latest."periodno"` |
| `C_YEAR_ID` | `bigint` | not_null, relationships → ADEMPIERE__C_YEAR."C_YEAR_ID" | [ADEMPIERE.C_PERIOD.C_YEAR_ID](../../../source/data-model/c/c_period.md) | `latest."c_year_id"` |
| `STARTDATE` | `timestamp(6)` | not_null | [ADEMPIERE.C_PERIOD.STARTDATE](../../../source/data-model/c/c_period.md) | `latest."startdate"` |
| `ENDDATE` | `timestamp(6)` |  | [ADEMPIERE.C_PERIOD.ENDDATE](../../../source/data-model/c/c_period.md) | `latest."enddate"` |
| `PERIODTYPE` | `varchar` | not_null, accepted values `A` Adjustment Period, `S` Standard Calendar Period | [ADEMPIERE.C_PERIOD.PERIODTYPE](../../../source/data-model/c/c_period.md) | `latest."periodtype"` |
| `PROCESSING` | `boolean` |  | [ADEMPIERE.C_PERIOD.PROCESSING](../../../source/data-model/c/c_period.md) | `CASE latest."processing" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `C_PERIOD_UU` | `varchar` |  | [ADEMPIERE.C_PERIOD.C_PERIOD_UU](../../../source/data-model/c/c_period.md) | `latest."c_period_uu"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `C_PERIOD_ID` | unique | primary-key | the source's primary key |
| `C_PERIOD_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" | foreign-key | foreign key C_PERIODCLIENT |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | foreign-key | foreign key C_PERIODORG |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `NAME` | not_null | not-null | the source column is NOT NULL |
| `PERIODNO` | not_null | not-null | the source column is NOT NULL |
| `C_YEAR_ID` | not_null | not-null | the source column is NOT NULL |
| `C_YEAR_ID` | relationships → ADEMPIERE__C_YEAR."C_YEAR_ID" | foreign-key | foreign key C_YEAR_PERIOD |
| `STARTDATE` | not_null | not-null | the source column is NOT NULL |
| `PERIODTYPE` | not_null | not-null | the source column is NOT NULL |
| `PERIODTYPE` | accepted values `A` Adjustment Period, `S` Standard Calendar Period | code-list | the application model's list (code-declared; the dictionary can add values) |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='C_PERIOD') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'C_PERIOD') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "C_PERIOD_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "C_PERIOD_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "NAME",
    "PERIODNO",
    "C_YEAR_ID",
    "STARTDATE",
    "ENDDATE",
    "PERIODTYPE",
    case "PROCESSING" when 'Y' then true when 'N' then false end as "PROCESSING",
    "C_PERIOD_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
