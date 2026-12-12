---
title: "ADEMPIERE__PA_SLA_GOAL"
order: 956
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.2130f8
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__PA_SLA_GOAL

The silver table `silver_ADEMPIERE.PA_SLA_GOAL` holds the source table `ADEMPIERE.PA_SLA_GOAL` cleaned and typed for use: 21 column(s) checked by 17 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.PA_SLA_GOAL](../../../source/data-model/pa/pa_sla_goal.md) |
| Bronze | `bronze_idem_ADEMPIERE.PA_SLA_GOAL` |
| Relation | `silver_ADEMPIERE.PA_SLA_GOAL` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__PA_SLA_GOAL.sql` |
| Materialized | table |
| Key | PA_SLA_GOAL_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `PA_SLA_GOAL_ID` | `bigint` | unique, not_null | [ADEMPIERE.PA_SLA_GOAL.PA_SLA_GOAL_ID](../../../source/data-model/pa/pa_sla_goal.md) | `latest."pa_sla_goal_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.PA_SLA_GOAL.AD_CLIENT_ID](../../../source/data-model/pa/pa_sla_goal.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.PA_SLA_GOAL.AD_ORG_ID](../../../source/data-model/pa/pa_sla_goal.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.PA_SLA_GOAL.ISACTIVE](../../../source/data-model/pa/pa_sla_goal.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.PA_SLA_GOAL.CREATED](../../../source/data-model/pa/pa_sla_goal.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.PA_SLA_GOAL.CREATEDBY](../../../source/data-model/pa/pa_sla_goal.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.PA_SLA_GOAL.UPDATED](../../../source/data-model/pa/pa_sla_goal.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.PA_SLA_GOAL.UPDATEDBY](../../../source/data-model/pa/pa_sla_goal.md) | `latest."updatedby"` |
| `NAME` | `varchar` | not_null | [ADEMPIERE.PA_SLA_GOAL.NAME](../../../source/data-model/pa/pa_sla_goal.md) | `latest."name"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.PA_SLA_GOAL.DESCRIPTION](../../../source/data-model/pa/pa_sla_goal.md) | `latest."description"` |
| `HELP` | `varchar` |  | [ADEMPIERE.PA_SLA_GOAL.HELP](../../../source/data-model/pa/pa_sla_goal.md) | `latest."help"` |
| `PA_SLA_CRITERIA_ID` | `bigint` | not_null, relationships → ADEMPIERE__PA_SLA_CRITERIA."PA_SLA_CRITERIA_ID" | [ADEMPIERE.PA_SLA_GOAL.PA_SLA_CRITERIA_ID](../../../source/data-model/pa/pa_sla_goal.md) | `latest."pa_sla_criteria_id"` |
| `C_BPARTNER_ID` | `bigint` | not_null, relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | [ADEMPIERE.PA_SLA_GOAL.C_BPARTNER_ID](../../../source/data-model/pa/pa_sla_goal.md) | `latest."c_bpartner_id"` |
| `VALIDFROM` | `timestamp(6)` |  | [ADEMPIERE.PA_SLA_GOAL.VALIDFROM](../../../source/data-model/pa/pa_sla_goal.md) | `latest."validfrom"` |
| `VALIDTO` | `timestamp(6)` |  | [ADEMPIERE.PA_SLA_GOAL.VALIDTO](../../../source/data-model/pa/pa_sla_goal.md) | `latest."validto"` |
| `MEASURETARGET` | `decimal(38,0)` | not_null | [ADEMPIERE.PA_SLA_GOAL.MEASURETARGET](../../../source/data-model/pa/pa_sla_goal.md) | `latest."measuretarget"` |
| `MEASUREACTUAL` | `decimal(38,0)` | not_null | [ADEMPIERE.PA_SLA_GOAL.MEASUREACTUAL](../../../source/data-model/pa/pa_sla_goal.md) | `latest."measureactual"` |
| `DATELASTRUN` | `timestamp(6)` |  | [ADEMPIERE.PA_SLA_GOAL.DATELASTRUN](../../../source/data-model/pa/pa_sla_goal.md) | `latest."datelastrun"` |
| `PROCESSING` | `boolean` |  | [ADEMPIERE.PA_SLA_GOAL.PROCESSING](../../../source/data-model/pa/pa_sla_goal.md) | `CASE latest."processing" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `PROCESSED` | `boolean` | not_null | [ADEMPIERE.PA_SLA_GOAL.PROCESSED](../../../source/data-model/pa/pa_sla_goal.md) | `CASE latest."processed" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `PA_SLA_GOAL_UU` | `varchar` |  | [ADEMPIERE.PA_SLA_GOAL.PA_SLA_GOAL_UU](../../../source/data-model/pa/pa_sla_goal.md) | `latest."pa_sla_goal_uu"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `PA_SLA_GOAL_ID` | unique | primary-key | the source's primary key |
| `PA_SLA_GOAL_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `NAME` | not_null | not-null | the source column is NOT NULL |
| `PA_SLA_CRITERIA_ID` | not_null | not-null | the source column is NOT NULL |
| `PA_SLA_CRITERIA_ID` | relationships → ADEMPIERE__PA_SLA_CRITERIA."PA_SLA_CRITERIA_ID" | foreign-key | foreign key PASLACRITERIA_PASLAGOAL |
| `C_BPARTNER_ID` | not_null | not-null | the source column is NOT NULL |
| `C_BPARTNER_ID` | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | foreign-key | foreign key CBPARTNER_PASLAGOAL |
| `MEASURETARGET` | not_null | not-null | the source column is NOT NULL |
| `MEASUREACTUAL` | not_null | not-null | the source column is NOT NULL |
| `PROCESSED` | not_null | not-null | the source column is NOT NULL |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='PA_SLA_GOAL') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'PA_SLA_GOAL') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "PA_SLA_GOAL_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "PA_SLA_GOAL_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "NAME",
    "DESCRIPTION",
    "HELP",
    "PA_SLA_CRITERIA_ID",
    "C_BPARTNER_ID",
    "VALIDFROM",
    "VALIDTO",
    "MEASURETARGET",
    "MEASUREACTUAL",
    "DATELASTRUN",
    case "PROCESSING" when 'Y' then true when 'N' then false end as "PROCESSING",
    case "PROCESSED" when 'Y' then true when 'N' then false end as "PROCESSED",
    "PA_SLA_GOAL_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
