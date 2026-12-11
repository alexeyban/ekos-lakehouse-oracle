---
title: "ADEMPIERE__C_PERIODCONTROL"
order: 672
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.f769ce
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__C_PERIODCONTROL

|  |  |
|---|---|
| Source | [ADEMPIERE.C_PERIODCONTROL](../../../source/tables/adempiere.c_periodcontrol.md) |
| Bronze | `bronze_idem_ADEMPIERE.C_PERIODCONTROL` |
| Relation | `silver_ADEMPIERE.C_PERIODCONTROL` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__C_PERIODCONTROL.sql` |
| Materialized | table |
| Key | C_PERIODCONTROL_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `C_PERIODCONTROL_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.C_PERIODCONTROL.C_PERIODCONTROL_ID](../../../source/tables/adempiere.c_periodcontrol.md) | `latest."c_periodcontrol_id"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.C_PERIODCONTROL.AD_CLIENT_ID](../../../source/tables/adempiere.c_periodcontrol.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.C_PERIODCONTROL.AD_ORG_ID](../../../source/tables/adempiere.c_periodcontrol.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.C_PERIODCONTROL.ISACTIVE](../../../source/tables/adempiere.c_periodcontrol.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.C_PERIODCONTROL.CREATED](../../../source/tables/adempiere.c_periodcontrol.md) | `latest."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.C_PERIODCONTROL.CREATEDBY](../../../source/tables/adempiere.c_periodcontrol.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.C_PERIODCONTROL.UPDATED](../../../source/tables/adempiere.c_periodcontrol.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.C_PERIODCONTROL.UPDATEDBY](../../../source/tables/adempiere.c_periodcontrol.md) | `latest."updatedby"` |
| `C_PERIOD_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__C_PERIOD."C_PERIOD_ID" | [ADEMPIERE.C_PERIODCONTROL.C_PERIOD_ID](../../../source/tables/adempiere.c_periodcontrol.md) | `latest."c_period_id"` |
| `DOCBASETYPE` | `varchar` | C_Reference_ID=183 | not_null, accepted_values ['APC', 'API', 'APP', 'ARC', 'ARF', 'ARI', 'ARR', 'CMA', 'CMB', 'CMC', 'DOO', 'FAA', 'FAD', 'FDP', 'GLD', 'GLJ', 'HRP', 'MCC', 'MMI', 'MMM', 'MMP', 'MMR', 'MMS', 'MOF', 'MOP', 'MQO', 'MXI', 'MXP', 'PJI', 'POO', 'POR', 'SOO'] | [ADEMPIERE.C_PERIODCONTROL.DOCBASETYPE](../../../source/tables/adempiere.c_periodcontrol.md) | `latest."docbasetype"` |
| `PERIODSTATUS` | `varchar` |  | accepted_values ['C', 'D', 'N', 'O', 'P'] | [ADEMPIERE.C_PERIODCONTROL.PERIODSTATUS](../../../source/tables/adempiere.c_periodcontrol.md) | `latest."periodstatus"` |
| `PERIODACTION` | `varchar` |  | not_null, accepted_values ['C', 'D', 'N', 'O', 'P'] | [ADEMPIERE.C_PERIODCONTROL.PERIODACTION](../../../source/tables/adempiere.c_periodcontrol.md) | `latest."periodaction"` |
| `PROCESSING` | `boolean` |  |  | [ADEMPIERE.C_PERIODCONTROL.PROCESSING](../../../source/tables/adempiere.c_periodcontrol.md) | `CASE latest."processing" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `C_PERIODCONTROL_UU` | `varchar` |  |  | [ADEMPIERE.C_PERIODCONTROL.C_PERIODCONTROL_UU](../../../source/tables/adempiere.c_periodcontrol.md) | `latest."c_periodcontrol_uu"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `C_PERIODCONTROL_ID` | unique | primary-key | the source's primary key | — |
| `C_PERIODCONTROL_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `C_PERIOD_ID` | not_null | not-null | the source column is NOT NULL | — |
| `C_PERIOD_ID` | relationships → ADEMPIERE__C_PERIOD."C_PERIOD_ID" | foreign-key | foreign key C_PERIOD_PERIODCONTROL | — |
| `DOCBASETYPE` | not_null | not-null | the source column is NOT NULL | — |
| `DOCBASETYPE` | accepted_values ['APC', 'API', 'APP', 'ARC', 'ARF', 'ARI', 'ARR', 'CMA', 'CMB', 'CMC', 'DOO', 'FAA', 'FAD', 'FDP', 'GLD', 'GLJ', 'HRP', 'MCC', 'MMI', 'MMM', 'MMP', 'MMR', 'MMS', 'MOF', 'MOP', 'MQO', 'MXI', 'MXP', 'PJI', 'POO', 'POR', 'SOO'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `PERIODSTATUS` | accepted_values ['C', 'D', 'N', 'O', 'P'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `PERIODACTION` | not_null | not-null | the source column is NOT NULL | — |
| `PERIODACTION` | accepted_values ['C', 'D', 'N', 'O', 'P'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='C_PERIODCONTROL') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'C_PERIODCONTROL') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "C_PERIODCONTROL_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "C_PERIODCONTROL_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "C_PERIOD_ID",
    "DOCBASETYPE",
    "PERIODSTATUS",
    "PERIODACTION",
    case "PROCESSING" when 'Y' then true when 'N' then false end as "PROCESSING",
    "C_PERIODCONTROL_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
