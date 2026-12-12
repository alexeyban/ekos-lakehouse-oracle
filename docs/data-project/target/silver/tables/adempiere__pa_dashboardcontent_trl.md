---
title: "ADEMPIERE__PA_DASHBOARDCONTENT_TRL"
order: 934
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.29bedf
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__PA_DASHBOARDCONTENT_TRL

The silver table `silver_ADEMPIERE.PA_DASHBOARDCONTENT_TRL` holds the source table `ADEMPIERE.PA_DASHBOARDCONTENT_TRL` cleaned and typed for use: 15 column(s) checked by 14 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.PA_DASHBOARDCONTENT_TRL](../../../source/data-model/pa/pa_dashboardcontent_trl.md) |
| Bronze | `bronze_idem_ADEMPIERE.PA_DASHBOARDCONTENT_TRL` |
| Relation | `silver_ADEMPIERE.PA_DASHBOARDCONTENT_TRL` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__PA_DASHBOARDCONTENT_TRL.sql` |
| Materialized | table |
| Key | AD_LANGUAGE, PA_DASHBOARDCONTENT_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.PA_DASHBOARDCONTENT_TRL.AD_CLIENT_ID](../../../source/data-model/pa/pa_dashboardcontent_trl.md) | `latest."ad_client_id"` |
| `AD_LANGUAGE` | `varchar` | not_null, relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE" | [ADEMPIERE.PA_DASHBOARDCONTENT_TRL.AD_LANGUAGE](../../../source/data-model/pa/pa_dashboardcontent_trl.md) | `latest."ad_language"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.PA_DASHBOARDCONTENT_TRL.AD_ORG_ID](../../../source/data-model/pa/pa_dashboardcontent_trl.md) | `latest."ad_org_id"` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.PA_DASHBOARDCONTENT_TRL.CREATED](../../../source/data-model/pa/pa_dashboardcontent_trl.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.PA_DASHBOARDCONTENT_TRL.CREATEDBY](../../../source/data-model/pa/pa_dashboardcontent_trl.md) | `latest."createdby"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.PA_DASHBOARDCONTENT_TRL.DESCRIPTION](../../../source/data-model/pa/pa_dashboardcontent_trl.md) | `latest."description"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.PA_DASHBOARDCONTENT_TRL.ISACTIVE](../../../source/data-model/pa/pa_dashboardcontent_trl.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISTRANSLATED` | `boolean` | not_null | [ADEMPIERE.PA_DASHBOARDCONTENT_TRL.ISTRANSLATED](../../../source/data-model/pa/pa_dashboardcontent_trl.md) | `CASE latest."istranslated" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `NAME` | `varchar` | not_null | [ADEMPIERE.PA_DASHBOARDCONTENT_TRL.NAME](../../../source/data-model/pa/pa_dashboardcontent_trl.md) | `latest."name"` |
| `PA_DASHBOARDCONTENT_ID` | `bigint` | not_null, relationships → ADEMPIERE__PA_DASHBOARDCONTENT."PA_DASHBOARDCONTENT_ID" | [ADEMPIERE.PA_DASHBOARDCONTENT_TRL.PA_DASHBOARDCONTENT_ID](../../../source/data-model/pa/pa_dashboardcontent_trl.md) | `latest."pa_dashboardcontent_id"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.PA_DASHBOARDCONTENT_TRL.UPDATED](../../../source/data-model/pa/pa_dashboardcontent_trl.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.PA_DASHBOARDCONTENT_TRL.UPDATEDBY](../../../source/data-model/pa/pa_dashboardcontent_trl.md) | `latest."updatedby"` |
| `PA_DASHBOARDCONTENT_TRL_UU` | `varchar` |  | [ADEMPIERE.PA_DASHBOARDCONTENT_TRL.PA_DASHBOARDCONTENT_TRL_UU](../../../source/data-model/pa/pa_dashboardcontent_trl.md) | `latest."pa_dashboardcontent_trl_uu"` |
| `HTML` | `varchar` |  | [ADEMPIERE.PA_DASHBOARDCONTENT_TRL.HTML](../../../source/data-model/pa/pa_dashboardcontent_trl.md) | `latest."html"` |
| `HELP` | `varchar` |  | [ADEMPIERE.PA_DASHBOARDCONTENT_TRL.HELP](../../../source/data-model/pa/pa_dashboardcontent_trl.md) | `latest."help"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| _model_ | unique combination (AD_LANGUAGE, PA_DASHBOARDCONTENT_ID) | primary-key | the source's primary key |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_LANGUAGE` | not_null | not-null | the source column is NOT NULL |
| `AD_LANGUAGE` | relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE" | foreign-key | foreign key ADLANGU_PADASHBOARDCONTENTTRL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `ISTRANSLATED` | not_null | not-null | the source column is NOT NULL |
| `NAME` | not_null | not-null | the source column is NOT NULL |
| `PA_DASHBOARDCONTENT_ID` | not_null | not-null | the source column is NOT NULL |
| `PA_DASHBOARDCONTENT_ID` | relationships → ADEMPIERE__PA_DASHBOARDCONTENT."PA_DASHBOARDCONTENT_ID" | foreign-key | foreign key PADASHBOARDCONTENT_PADASHBOARD |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='PA_DASHBOARDCONTENT_TRL') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'PA_DASHBOARDCONTENT_TRL') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "AD_LANGUAGE", "PA_DASHBOARDCONTENT_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "AD_CLIENT_ID",
    "AD_LANGUAGE",
    "AD_ORG_ID",
    "CREATED",
    "CREATEDBY",
    "DESCRIPTION",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    case "ISTRANSLATED" when 'Y' then true when 'N' then false end as "ISTRANSLATED",
    "NAME",
    "PA_DASHBOARDCONTENT_ID",
    "UPDATED",
    "UPDATEDBY",
    "PA_DASHBOARDCONTENT_TRL_UU",
    "HTML",
    "HELP",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
