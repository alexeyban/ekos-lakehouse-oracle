---
title: "ADEMPIERE__PA_DASHBOARDCONTENT_TRL"
order: 934
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.7f7aad
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__PA_DASHBOARDCONTENT_TRL

|  |  |
|---|---|
| Source | [ADEMPIERE.PA_DASHBOARDCONTENT_TRL](../../../source/tables/adempiere.pa_dashboardcontent_trl.md) |
| Bronze | `bronze_idem_ADEMPIERE.PA_DASHBOARDCONTENT_TRL` |
| Relation | `silver_ADEMPIERE.PA_DASHBOARDCONTENT_TRL` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__PA_DASHBOARDCONTENT_TRL.sql` |
| Materialized | table |
| Key | AD_LANGUAGE, PA_DASHBOARDCONTENT_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.PA_DASHBOARDCONTENT_TRL.AD_CLIENT_ID](../../../source/tables/adempiere.pa_dashboardcontent_trl.md) | `latest."ad_client_id"` |
| `AD_LANGUAGE` | `varchar` |  | not_null, relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE" | [ADEMPIERE.PA_DASHBOARDCONTENT_TRL.AD_LANGUAGE](../../../source/tables/adempiere.pa_dashboardcontent_trl.md) | `latest."ad_language"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.PA_DASHBOARDCONTENT_TRL.AD_ORG_ID](../../../source/tables/adempiere.pa_dashboardcontent_trl.md) | `latest."ad_org_id"` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.PA_DASHBOARDCONTENT_TRL.CREATED](../../../source/tables/adempiere.pa_dashboardcontent_trl.md) | `latest."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.PA_DASHBOARDCONTENT_TRL.CREATEDBY](../../../source/tables/adempiere.pa_dashboardcontent_trl.md) | `latest."createdby"` |
| `DESCRIPTION` | `varchar` |  |  | [ADEMPIERE.PA_DASHBOARDCONTENT_TRL.DESCRIPTION](../../../source/tables/adempiere.pa_dashboardcontent_trl.md) | `latest."description"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.PA_DASHBOARDCONTENT_TRL.ISACTIVE](../../../source/tables/adempiere.pa_dashboardcontent_trl.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISTRANSLATED` | `boolean` |  | not_null | [ADEMPIERE.PA_DASHBOARDCONTENT_TRL.ISTRANSLATED](../../../source/tables/adempiere.pa_dashboardcontent_trl.md) | `CASE latest."istranslated" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `NAME` | `varchar` |  | not_null | [ADEMPIERE.PA_DASHBOARDCONTENT_TRL.NAME](../../../source/tables/adempiere.pa_dashboardcontent_trl.md) | `latest."name"` |
| `PA_DASHBOARDCONTENT_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__PA_DASHBOARDCONTENT."PA_DASHBOARDCONTENT_ID" | [ADEMPIERE.PA_DASHBOARDCONTENT_TRL.PA_DASHBOARDCONTENT_ID](../../../source/tables/adempiere.pa_dashboardcontent_trl.md) | `latest."pa_dashboardcontent_id"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.PA_DASHBOARDCONTENT_TRL.UPDATED](../../../source/tables/adempiere.pa_dashboardcontent_trl.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.PA_DASHBOARDCONTENT_TRL.UPDATEDBY](../../../source/tables/adempiere.pa_dashboardcontent_trl.md) | `latest."updatedby"` |
| `PA_DASHBOARDCONTENT_TRL_UU` | `varchar` |  |  | [ADEMPIERE.PA_DASHBOARDCONTENT_TRL.PA_DASHBOARDCONTENT_TRL_UU](../../../source/tables/adempiere.pa_dashboardcontent_trl.md) | `latest."pa_dashboardcontent_trl_uu"` |
| `HTML` | `varchar` |  |  | [ADEMPIERE.PA_DASHBOARDCONTENT_TRL.HTML](../../../source/tables/adempiere.pa_dashboardcontent_trl.md) | `latest."html"` |
| `HELP` | `varchar` |  |  | [ADEMPIERE.PA_DASHBOARDCONTENT_TRL.HELP](../../../source/tables/adempiere.pa_dashboardcontent_trl.md) | `latest."help"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| _model_ | unique combination (AD_LANGUAGE, PA_DASHBOARDCONTENT_ID) | primary-key | the source's primary key | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_LANGUAGE` | not_null | not-null | the source column is NOT NULL | — |
| `AD_LANGUAGE` | relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE" | foreign-key | foreign key ADLANGU_PADASHBOARDCONTENTTRL | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `ISTRANSLATED` | not_null | not-null | the source column is NOT NULL | — |
| `NAME` | not_null | not-null | the source column is NOT NULL | — |
| `PA_DASHBOARDCONTENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `PA_DASHBOARDCONTENT_ID` | relationships → ADEMPIERE__PA_DASHBOARDCONTENT."PA_DASHBOARDCONTENT_ID" | foreign-key | foreign key PADASHBOARDCONTENT_PADASHBOARD | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |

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
