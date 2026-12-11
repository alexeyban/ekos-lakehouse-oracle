---
title: "ADEMPIERE__PA_MEASURE"
order: 942
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.866f43
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__PA_MEASURE

|  |  |
|---|---|
| Source | [ADEMPIERE.PA_MEASURE](../../../source/tables/adempiere.pa_measure.md) |
| Bronze | `bronze_idem_ADEMPIERE.PA_MEASURE` |
| Relation | `silver_ADEMPIERE.PA_MEASURE` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__PA_MEASURE.sql` |
| Materialized | table |
| Key | PA_MEASURE_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `PA_MEASURE_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.PA_MEASURE.PA_MEASURE_ID](../../../source/tables/adempiere.pa_measure.md) | `latest."pa_measure_id"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.PA_MEASURE.AD_CLIENT_ID](../../../source/tables/adempiere.pa_measure.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.PA_MEASURE.AD_ORG_ID](../../../source/tables/adempiere.pa_measure.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.PA_MEASURE.ISACTIVE](../../../source/tables/adempiere.pa_measure.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.PA_MEASURE.CREATED](../../../source/tables/adempiere.pa_measure.md) | `latest."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.PA_MEASURE.CREATEDBY](../../../source/tables/adempiere.pa_measure.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.PA_MEASURE.UPDATED](../../../source/tables/adempiere.pa_measure.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.PA_MEASURE.UPDATEDBY](../../../source/tables/adempiere.pa_measure.md) | `latest."updatedby"` |
| `NAME` | `varchar` |  | not_null | [ADEMPIERE.PA_MEASURE.NAME](../../../source/tables/adempiere.pa_measure.md) | `latest."name"` |
| `DESCRIPTION` | `varchar` |  |  | [ADEMPIERE.PA_MEASURE.DESCRIPTION](../../../source/tables/adempiere.pa_measure.md) | `latest."description"` |
| `MEASURETYPE` | `varchar` |  | not_null, accepted_values ['A', 'C', 'M', 'P', 'Q', 'R', 'U'] | [ADEMPIERE.PA_MEASURE.MEASURETYPE](../../../source/tables/adempiere.pa_measure.md) | `latest."measuretype"` |
| `MANUALACTUAL` | `decimal(38,0)` |  |  | [ADEMPIERE.PA_MEASURE.MANUALACTUAL](../../../source/tables/adempiere.pa_measure.md) | `latest."manualactual"` |
| `MANUALNOTE` | `varchar` |  |  | [ADEMPIERE.PA_MEASURE.MANUALNOTE](../../../source/tables/adempiere.pa_measure.md) | `latest."manualnote"` |
| `CALCULATIONCLASS` | `varchar` |  |  | [ADEMPIERE.PA_MEASURE.CALCULATIONCLASS](../../../source/tables/adempiere.pa_measure.md) | `latest."calculationclass"` |
| `PA_MEASURECALC_ID` | `bigint` |  | relationships → ADEMPIERE__PA_MEASURECALC."PA_MEASURECALC_ID" | [ADEMPIERE.PA_MEASURE.PA_MEASURECALC_ID](../../../source/tables/adempiere.pa_measure.md) | `latest."pa_measurecalc_id"` |
| `PA_BENCHMARK_ID` | `bigint` |  | relationships → ADEMPIERE__PA_BENCHMARK."PA_BENCHMARK_ID" | [ADEMPIERE.PA_MEASURE.PA_BENCHMARK_ID](../../../source/tables/adempiere.pa_measure.md) | `latest."pa_benchmark_id"` |
| `PA_RATIO_ID` | `bigint` |  | relationships → ADEMPIERE__PA_RATIO."PA_RATIO_ID" | [ADEMPIERE.PA_MEASURE.PA_RATIO_ID](../../../source/tables/adempiere.pa_measure.md) | `latest."pa_ratio_id"` |
| `PA_HIERARCHY_ID` | `bigint` |  | relationships → ADEMPIERE__PA_HIERARCHY."PA_HIERARCHY_ID" | [ADEMPIERE.PA_MEASURE.PA_HIERARCHY_ID](../../../source/tables/adempiere.pa_measure.md) | `latest."pa_hierarchy_id"` |
| `MEASUREDATATYPE` | `varchar` |  | not_null, accepted_values ['S', 'T'] | [ADEMPIERE.PA_MEASURE.MEASUREDATATYPE](../../../source/tables/adempiere.pa_measure.md) | `latest."measuredatatype"` |
| `R_REQUESTTYPE_ID` | `bigint` |  | relationships → ADEMPIERE__R_REQUESTTYPE."R_REQUESTTYPE_ID" | [ADEMPIERE.PA_MEASURE.R_REQUESTTYPE_ID](../../../source/tables/adempiere.pa_measure.md) | `latest."r_requesttype_id"` |
| `C_PROJECTTYPE_ID` | `bigint` |  | relationships → ADEMPIERE__C_PROJECTTYPE."C_PROJECTTYPE_ID" | [ADEMPIERE.PA_MEASURE.C_PROJECTTYPE_ID](../../../source/tables/adempiere.pa_measure.md) | `latest."c_projecttype_id"` |
| `PA_MEASURE_UU` | `varchar` |  |  | [ADEMPIERE.PA_MEASURE.PA_MEASURE_UU](../../../source/tables/adempiere.pa_measure.md) | `latest."pa_measure_uu"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `PA_MEASURE_ID` | unique | primary-key | the source's primary key | — |
| `PA_MEASURE_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `NAME` | not_null | not-null | the source column is NOT NULL | — |
| `MEASURETYPE` | not_null | not-null | the source column is NOT NULL | — |
| `MEASURETYPE` | accepted_values ['A', 'C', 'M', 'P', 'Q', 'R', 'U'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `PA_MEASURECALC_ID` | relationships → ADEMPIERE__PA_MEASURECALC."PA_MEASURECALC_ID" | foreign-key | foreign key PAMEASURECALC_PAMEASURE | — |
| `PA_BENCHMARK_ID` | relationships → ADEMPIERE__PA_BENCHMARK."PA_BENCHMARK_ID" | foreign-key | foreign key PABENCHMARK_PAMEASURE | — |
| `PA_RATIO_ID` | relationships → ADEMPIERE__PA_RATIO."PA_RATIO_ID" | foreign-key | foreign key PARATIO_PAMEASURE | — |
| `PA_HIERARCHY_ID` | relationships → ADEMPIERE__PA_HIERARCHY."PA_HIERARCHY_ID" | foreign-key | foreign key PAHIERARCHY_PAMEASURE | — |
| `MEASUREDATATYPE` | not_null | not-null | the source column is NOT NULL | — |
| `MEASUREDATATYPE` | accepted_values ['S', 'T'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `R_REQUESTTYPE_ID` | relationships → ADEMPIERE__R_REQUESTTYPE."R_REQUESTTYPE_ID" | foreign-key | foreign key RREQUESTTYPE_PAMEASURE | — |
| `C_PROJECTTYPE_ID` | relationships → ADEMPIERE__C_PROJECTTYPE."C_PROJECTTYPE_ID" | foreign-key | foreign key CPROJECTTYPE_PAMEASURE | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='PA_MEASURE') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'PA_MEASURE') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "PA_MEASURE_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "PA_MEASURE_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "NAME",
    "DESCRIPTION",
    "MEASURETYPE",
    "MANUALACTUAL",
    "MANUALNOTE",
    "CALCULATIONCLASS",
    "PA_MEASURECALC_ID",
    "PA_BENCHMARK_ID",
    "PA_RATIO_ID",
    "PA_HIERARCHY_ID",
    "MEASUREDATATYPE",
    "R_REQUESTTYPE_ID",
    "C_PROJECTTYPE_ID",
    "PA_MEASURE_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
