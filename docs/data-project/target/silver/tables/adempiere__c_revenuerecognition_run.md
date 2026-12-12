---
title: "ADEMPIERE__C_REVENUERECOGNITION_RUN"
order: 695
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.b35baa
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__C_REVENUERECOGNITION_RUN

The silver table `silver_ADEMPIERE.C_REVENUERECOGNITION_RUN` holds the source table `ADEMPIERE.C_REVENUERECOGNITION_RUN` cleaned and typed for use: 14 column(s) checked by 14 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.C_REVENUERECOGNITION_RUN](../../../source/data-model/c/c_revenuerecognition_run.md) |
| Bronze | `bronze_idem_ADEMPIERE.C_REVENUERECOGNITION_RUN` |
| Relation | `silver_ADEMPIERE.C_REVENUERECOGNITION_RUN` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__C_REVENUERECOGNITION_RUN.sql` |
| Materialized | table |
| Key | C_REVENUERECOGNITION_RUN_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `C_REVENUERECOGNITION_RUN_ID` | `bigint` | unique, not_null | [ADEMPIERE.C_REVENUERECOGNITION_RUN.C_REVENUERECOGNITION_RUN_ID](../../../source/data-model/c/c_revenuerecognition_run.md) | `latest."c_revenuerecognition_run_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.C_REVENUERECOGNITION_RUN.AD_CLIENT_ID](../../../source/data-model/c/c_revenuerecognition_run.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.C_REVENUERECOGNITION_RUN.AD_ORG_ID](../../../source/data-model/c/c_revenuerecognition_run.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.C_REVENUERECOGNITION_RUN.ISACTIVE](../../../source/data-model/c/c_revenuerecognition_run.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.C_REVENUERECOGNITION_RUN.CREATED](../../../source/data-model/c/c_revenuerecognition_run.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.C_REVENUERECOGNITION_RUN.CREATEDBY](../../../source/data-model/c/c_revenuerecognition_run.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.C_REVENUERECOGNITION_RUN.UPDATED](../../../source/data-model/c/c_revenuerecognition_run.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.C_REVENUERECOGNITION_RUN.UPDATEDBY](../../../source/data-model/c/c_revenuerecognition_run.md) | `latest."updatedby"` |
| `C_REVENUERECOGNITION_PLAN_ID` | `bigint` | not_null, relationships → ADEMPIERE__C_REVENUERECOGNITION_PLAN."C_REVENUERECOGNITION_PLAN_ID" | [ADEMPIERE.C_REVENUERECOGNITION_RUN.C_REVENUERECOGNITION_PLAN_ID](../../../source/data-model/c/c_revenuerecognition_run.md) | `latest."c_revenuerecognition_plan_id"` |
| `GL_JOURNAL_ID` | `bigint` | relationships → ADEMPIERE__GL_JOURNAL."GL_JOURNAL_ID" | [ADEMPIERE.C_REVENUERECOGNITION_RUN.GL_JOURNAL_ID](../../../source/data-model/c/c_revenuerecognition_run.md) | `latest."gl_journal_id"` |
| `RECOGNIZEDAMT` | `decimal(38,10)` | not_null | [ADEMPIERE.C_REVENUERECOGNITION_RUN.RECOGNIZEDAMT](../../../source/data-model/c/c_revenuerecognition_run.md) | `latest."recognizedamt"` |
| `C_REVENUERECOGNITION_RUN_UU` | `varchar` |  | [ADEMPIERE.C_REVENUERECOGNITION_RUN.C_REVENUERECOGNITION_RUN_UU](../../../source/data-model/c/c_revenuerecognition_run.md) | `latest."c_revenuerecognition_run_uu"` |
| `DATERECOGNIZED` | `timestamp(6)` |  | [ADEMPIERE.C_REVENUERECOGNITION_RUN.DATERECOGNIZED](../../../source/data-model/c/c_revenuerecognition_run.md) | `latest."daterecognized"` |
| `C_REVENUERECOG_SERVICE_ID` | `bigint` | relationships → ADEMPIERE__C_REVENUERECOG_SERVICE."C_REVENUERECOG_SERVICE_ID" | [ADEMPIERE.C_REVENUERECOGNITION_RUN.C_REVENUERECOG_SERVICE_ID](../../../source/data-model/c/c_revenuerecognition_run.md) | `latest."c_revenuerecog_service_id"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `C_REVENUERECOGNITION_RUN_ID` | unique | primary-key | the source's primary key |
| `C_REVENUERECOGNITION_RUN_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `C_REVENUERECOGNITION_PLAN_ID` | not_null | not-null | the source column is NOT NULL |
| `C_REVENUERECOGNITION_PLAN_ID` | relationships → ADEMPIERE__C_REVENUERECOGNITION_PLAN."C_REVENUERECOGNITION_PLAN_ID" | foreign-key | foreign key CREVRECPLAN_CREFRECRUN |
| `GL_JOURNAL_ID` | relationships → ADEMPIERE__GL_JOURNAL."GL_JOURNAL_ID" | foreign-key | foreign key GLJOURNAL_CREVENUERECRUN |
| `RECOGNIZEDAMT` | not_null | not-null | the source column is NOT NULL |
| `C_REVENUERECOG_SERVICE_ID` | relationships → ADEMPIERE__C_REVENUERECOG_SERVICE."C_REVENUERECOG_SERVICE_ID" | foreign-key | foreign key CREVENUERECOGSERVICE_CREVENUER |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='C_REVENUERECOGNITION_RUN') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'C_REVENUERECOGNITION_RUN') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "C_REVENUERECOGNITION_RUN_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "C_REVENUERECOGNITION_RUN_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "C_REVENUERECOGNITION_PLAN_ID",
    "GL_JOURNAL_ID",
    "RECOGNIZEDAMT",
    "C_REVENUERECOGNITION_RUN_UU",
    "DATERECOGNIZED",
    "C_REVENUERECOG_SERVICE_ID",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
