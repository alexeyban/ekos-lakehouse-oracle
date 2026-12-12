---
title: "ADEMPIERE__PA_GOAL"
order: 939
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.780c6e
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__PA_GOAL

The silver table `silver_ADEMPIERE.PA_GOAL` holds the source table `ADEMPIERE.PA_GOAL` cleaned and typed for use: 29 column(s) checked by 24 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.PA_GOAL](../../../source/data-model/pa/pa_goal.md) |
| Bronze | `bronze_idem_ADEMPIERE.PA_GOAL` |
| Relation | `silver_ADEMPIERE.PA_GOAL` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__PA_GOAL.sql` |
| Materialized | table |
| Key | PA_GOAL_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `PA_GOAL_ID` | `bigint` | unique, not_null | [ADEMPIERE.PA_GOAL.PA_GOAL_ID](../../../source/data-model/pa/pa_goal.md) | `latest."pa_goal_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.PA_GOAL.AD_CLIENT_ID](../../../source/data-model/pa/pa_goal.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.PA_GOAL.AD_ORG_ID](../../../source/data-model/pa/pa_goal.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.PA_GOAL.ISACTIVE](../../../source/data-model/pa/pa_goal.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.PA_GOAL.CREATED](../../../source/data-model/pa/pa_goal.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.PA_GOAL.CREATEDBY](../../../source/data-model/pa/pa_goal.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.PA_GOAL.UPDATED](../../../source/data-model/pa/pa_goal.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.PA_GOAL.UPDATEDBY](../../../source/data-model/pa/pa_goal.md) | `latest."updatedby"` |
| `SEQNO` | `bigint` | not_null | [ADEMPIERE.PA_GOAL.SEQNO](../../../source/data-model/pa/pa_goal.md) | `latest."seqno"` |
| `NAME` | `varchar` | not_null | [ADEMPIERE.PA_GOAL.NAME](../../../source/data-model/pa/pa_goal.md) | `latest."name"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.PA_GOAL.DESCRIPTION](../../../source/data-model/pa/pa_goal.md) | `latest."description"` |
| `NOTE` | `varchar` |  | [ADEMPIERE.PA_GOAL.NOTE](../../../source/data-model/pa/pa_goal.md) | `latest."note"` |
| `AD_USER_ID` | `bigint` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | [ADEMPIERE.PA_GOAL.AD_USER_ID](../../../source/data-model/pa/pa_goal.md) | `latest."ad_user_id"` |
| `PA_COLORSCHEMA_ID` | `bigint` | not_null, relationships → ADEMPIERE__PA_COLORSCHEMA."PA_COLORSCHEMA_ID" | [ADEMPIERE.PA_GOAL.PA_COLORSCHEMA_ID](../../../source/data-model/pa/pa_goal.md) | `latest."pa_colorschema_id"` |
| `ISSUMMARY` | `boolean` | not_null | [ADEMPIERE.PA_GOAL.ISSUMMARY](../../../source/data-model/pa/pa_goal.md) | `CASE latest."issummary" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `PA_GOALPARENT_ID` | `bigint` | relationships → ADEMPIERE__PA_GOAL."PA_GOAL_ID" | [ADEMPIERE.PA_GOAL.PA_GOALPARENT_ID](../../../source/data-model/pa/pa_goal.md) | `latest."pa_goalparent_id"` |
| `PA_MEASURE_ID` | `bigint` | relationships → ADEMPIERE__PA_MEASURE."PA_MEASURE_ID" | [ADEMPIERE.PA_GOAL.PA_MEASURE_ID](../../../source/data-model/pa/pa_goal.md) | `latest."pa_measure_id"` |
| `RELATIVEWEIGHT` | `decimal(38,0)` |  | [ADEMPIERE.PA_GOAL.RELATIVEWEIGHT](../../../source/data-model/pa/pa_goal.md) | `latest."relativeweight"` |
| `MEASURETARGET` | `decimal(38,0)` | not_null | [ADEMPIERE.PA_GOAL.MEASURETARGET](../../../source/data-model/pa/pa_goal.md) | `latest."measuretarget"` |
| `MEASURESCOPE` | `varchar` | not_null, accepted values `0` Total, `1` Year, `3` Quarter, `5` Month, `7` Week, `8` Day | [ADEMPIERE.PA_GOAL.MEASURESCOPE](../../../source/data-model/pa/pa_goal.md) | `latest."measurescope"` |
| `MEASUREDISPLAY` | `varchar` | accepted values `0` Total, `1` Year, `3` Quarter, `5` Month, `7` Week, `8` Day | [ADEMPIERE.PA_GOAL.MEASUREDISPLAY](../../../source/data-model/pa/pa_goal.md) | `latest."measuredisplay"` |
| `DATEFROM` | `timestamp(6)` |  | [ADEMPIERE.PA_GOAL.DATEFROM](../../../source/data-model/pa/pa_goal.md) | `latest."datefrom"` |
| `DATETO` | `timestamp(6)` |  | [ADEMPIERE.PA_GOAL.DATETO](../../../source/data-model/pa/pa_goal.md) | `latest."dateto"` |
| `MEASUREACTUAL` | `decimal(38,2)` |  | [ADEMPIERE.PA_GOAL.MEASUREACTUAL](../../../source/data-model/pa/pa_goal.md) | `latest."measureactual"` |
| `GOALPERFORMANCE` | `decimal(38,5)` |  | [ADEMPIERE.PA_GOAL.GOALPERFORMANCE](../../../source/data-model/pa/pa_goal.md) | `latest."goalperformance"` |
| `DATELASTRUN` | `timestamp(6)` |  | [ADEMPIERE.PA_GOAL.DATELASTRUN](../../../source/data-model/pa/pa_goal.md) | `latest."datelastrun"` |
| `AD_ROLE_ID` | `bigint` | relationships → ADEMPIERE__AD_ROLE."AD_ROLE_ID" | [ADEMPIERE.PA_GOAL.AD_ROLE_ID](../../../source/data-model/pa/pa_goal.md) | `latest."ad_role_id"` |
| `CHARTTYPE` | `varchar` | not_null, accepted values `AC` Area Chart, `BC` Bar Chart, `LC` Line Chart, `PC` Pie Chart, `RC` Ring Chart, `WC` Waterfall Chart | [ADEMPIERE.PA_GOAL.CHARTTYPE](../../../source/data-model/pa/pa_goal.md) | `latest."charttype"` |
| `PA_GOAL_UU` | `varchar` |  | [ADEMPIERE.PA_GOAL.PA_GOAL_UU](../../../source/data-model/pa/pa_goal.md) | `latest."pa_goal_uu"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `PA_GOAL_ID` | unique | primary-key | the source's primary key |
| `PA_GOAL_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `SEQNO` | not_null | not-null | the source column is NOT NULL |
| `NAME` | not_null | not-null | the source column is NOT NULL |
| `AD_USER_ID` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | foreign-key | foreign key ADUSER_PAGOAL |
| `PA_COLORSCHEMA_ID` | not_null | not-null | the source column is NOT NULL |
| `PA_COLORSCHEMA_ID` | relationships → ADEMPIERE__PA_COLORSCHEMA."PA_COLORSCHEMA_ID" | foreign-key | foreign key PACOLORSCHEMA_PAGOAL |
| `ISSUMMARY` | not_null | not-null | the source column is NOT NULL |
| `PA_GOALPARENT_ID` | relationships → ADEMPIERE__PA_GOAL."PA_GOAL_ID" | foreign-key | foreign key PAGOALPARENT_PAGOAL |
| `PA_MEASURE_ID` | relationships → ADEMPIERE__PA_MEASURE."PA_MEASURE_ID" | foreign-key | foreign key PAMEASURE_PAGOAL |
| `MEASURETARGET` | not_null | not-null | the source column is NOT NULL |
| `MEASURESCOPE` | not_null | not-null | the source column is NOT NULL |
| `MEASURESCOPE` | accepted values `0` Total, `1` Year, `3` Quarter, `5` Month, `7` Week, `8` Day | code-list | the application model's list (code-declared; the dictionary can add values) |
| `MEASUREDISPLAY` | accepted values `0` Total, `1` Year, `3` Quarter, `5` Month, `7` Week, `8` Day | code-list | the application model's list (code-declared; the dictionary can add values) |
| `AD_ROLE_ID` | relationships → ADEMPIERE__AD_ROLE."AD_ROLE_ID" | foreign-key | foreign key ADROLE_PAGOAL |
| `CHARTTYPE` | not_null | not-null | the source column is NOT NULL |
| `CHARTTYPE` | accepted values `AC` Area Chart, `BC` Bar Chart, `LC` Line Chart, `PC` Pie Chart, `RC` Ring Chart, `WC` Waterfall Chart | code-list | the application model's list (code-declared; the dictionary can add values) |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='PA_GOAL') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'PA_GOAL') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "PA_GOAL_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "PA_GOAL_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "SEQNO",
    "NAME",
    "DESCRIPTION",
    "NOTE",
    "AD_USER_ID",
    "PA_COLORSCHEMA_ID",
    case "ISSUMMARY" when 'Y' then true when 'N' then false end as "ISSUMMARY",
    "PA_GOALPARENT_ID",
    "PA_MEASURE_ID",
    "RELATIVEWEIGHT",
    "MEASURETARGET",
    "MEASURESCOPE",
    "MEASUREDISPLAY",
    "DATEFROM",
    "DATETO",
    "MEASUREACTUAL",
    "GOALPERFORMANCE",
    "DATELASTRUN",
    "AD_ROLE_ID",
    "CHARTTYPE",
    "PA_GOAL_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
