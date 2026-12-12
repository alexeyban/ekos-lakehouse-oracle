---
title: "ADEMPIERE__PA_SLA_MEASURE"
order: 957
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.cb87c8
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__PA_SLA_MEASURE

The silver table `silver_ADEMPIERE.PA_SLA_MEASURE` holds the source table `ADEMPIERE.PA_SLA_MEASURE` cleaned and typed for use: 17 column(s) checked by 15 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.PA_SLA_MEASURE](../../../source/data-model/pa/pa_sla_measure.md) |
| Bronze | `bronze_idem_ADEMPIERE.PA_SLA_MEASURE` |
| Relation | `silver_ADEMPIERE.PA_SLA_MEASURE` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__PA_SLA_MEASURE.sql` |
| Materialized | table |
| Key | PA_SLA_MEASURE_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `PA_SLA_MEASURE_ID` | `bigint` | unique, not_null | [ADEMPIERE.PA_SLA_MEASURE.PA_SLA_MEASURE_ID](../../../source/data-model/pa/pa_sla_measure.md) | `latest."pa_sla_measure_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.PA_SLA_MEASURE.AD_CLIENT_ID](../../../source/data-model/pa/pa_sla_measure.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.PA_SLA_MEASURE.AD_ORG_ID](../../../source/data-model/pa/pa_sla_measure.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.PA_SLA_MEASURE.ISACTIVE](../../../source/data-model/pa/pa_sla_measure.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.PA_SLA_MEASURE.CREATED](../../../source/data-model/pa/pa_sla_measure.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.PA_SLA_MEASURE.CREATEDBY](../../../source/data-model/pa/pa_sla_measure.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.PA_SLA_MEASURE.UPDATED](../../../source/data-model/pa/pa_sla_measure.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.PA_SLA_MEASURE.UPDATEDBY](../../../source/data-model/pa/pa_sla_measure.md) | `latest."updatedby"` |
| `PA_SLA_GOAL_ID` | `bigint` | not_null, relationships → ADEMPIERE__PA_SLA_GOAL."PA_SLA_GOAL_ID" | [ADEMPIERE.PA_SLA_MEASURE.PA_SLA_GOAL_ID](../../../source/data-model/pa/pa_sla_measure.md) | `latest."pa_sla_goal_id"` |
| `DATETRX` | `timestamp(6)` | not_null | [ADEMPIERE.PA_SLA_MEASURE.DATETRX](../../../source/data-model/pa/pa_sla_measure.md) | `latest."datetrx"` |
| `MEASUREACTUAL` | `decimal(38,0)` | not_null | [ADEMPIERE.PA_SLA_MEASURE.MEASUREACTUAL](../../../source/data-model/pa/pa_sla_measure.md) | `latest."measureactual"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.PA_SLA_MEASURE.DESCRIPTION](../../../source/data-model/pa/pa_sla_measure.md) | `latest."description"` |
| `AD_TABLE_ID` | `bigint` | relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID" | [ADEMPIERE.PA_SLA_MEASURE.AD_TABLE_ID](../../../source/data-model/pa/pa_sla_measure.md) | `latest."ad_table_id"` |
| `RECORD_ID` | `bigint` |  | [ADEMPIERE.PA_SLA_MEASURE.RECORD_ID](../../../source/data-model/pa/pa_sla_measure.md) | `latest."record_id"` |
| `PROCESSED` | `boolean` | not_null | [ADEMPIERE.PA_SLA_MEASURE.PROCESSED](../../../source/data-model/pa/pa_sla_measure.md) | `CASE latest."processed" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `PROCESSING` | `boolean` |  | [ADEMPIERE.PA_SLA_MEASURE.PROCESSING](../../../source/data-model/pa/pa_sla_measure.md) | `CASE latest."processing" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `PA_SLA_MEASURE_UU` | `varchar` |  | [ADEMPIERE.PA_SLA_MEASURE.PA_SLA_MEASURE_UU](../../../source/data-model/pa/pa_sla_measure.md) | `latest."pa_sla_measure_uu"` |

Description is given for 1 of 17 rows only: `AD_TABLE_ID` (AD_Table_ID Definition).

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `PA_SLA_MEASURE_ID` | unique | primary-key | the source's primary key |
| `PA_SLA_MEASURE_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `PA_SLA_GOAL_ID` | not_null | not-null | the source column is NOT NULL |
| `PA_SLA_GOAL_ID` | relationships → ADEMPIERE__PA_SLA_GOAL."PA_SLA_GOAL_ID" | foreign-key | foreign key PASLAGOAL_PASLAMEASURE |
| `DATETRX` | not_null | not-null | the source column is NOT NULL |
| `MEASUREACTUAL` | not_null | not-null | the source column is NOT NULL |
| `AD_TABLE_ID` | relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID" | foreign-key | foreign key ADTABLE_PASLAMEASURE |
| `PROCESSED` | not_null | not-null | the source column is NOT NULL |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='PA_SLA_MEASURE') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'PA_SLA_MEASURE') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "PA_SLA_MEASURE_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "PA_SLA_MEASURE_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "PA_SLA_GOAL_ID",
    "DATETRX",
    "MEASUREACTUAL",
    "DESCRIPTION",
    "AD_TABLE_ID",
    "RECORD_ID",
    case "PROCESSED" when 'Y' then true when 'N' then false end as "PROCESSED",
    case "PROCESSING" when 'Y' then true when 'N' then false end as "PROCESSING",
    "PA_SLA_MEASURE_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
