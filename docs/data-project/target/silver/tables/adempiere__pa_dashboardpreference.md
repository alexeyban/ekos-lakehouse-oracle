---
title: "ADEMPIERE__PA_DASHBOARDPREFERENCE"
order: 935
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.f2cfd6
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__PA_DASHBOARDPREFERENCE

The silver table `silver_ADEMPIERE.PA_DASHBOARDPREFERENCE` holds the source table `ADEMPIERE.PA_DASHBOARDPREFERENCE` cleaned and typed for use: 17 column(s) checked by 18 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.PA_DASHBOARDPREFERENCE](../../../source/data-model/pa/pa_dashboardpreference.md) |
| Bronze | `bronze_idem_ADEMPIERE.PA_DASHBOARDPREFERENCE` |
| Relation | `silver_ADEMPIERE.PA_DASHBOARDPREFERENCE` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__PA_DASHBOARDPREFERENCE.sql` |
| Materialized | table |
| Key | PA_DASHBOARDPREFERENCE_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.PA_DASHBOARDPREFERENCE.AD_CLIENT_ID](../../../source/data-model/pa/pa_dashboardpreference.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.PA_DASHBOARDPREFERENCE.AD_ORG_ID](../../../source/data-model/pa/pa_dashboardpreference.md) | `latest."ad_org_id"` |
| `AD_ROLE_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_ROLE."AD_ROLE_ID" | [ADEMPIERE.PA_DASHBOARDPREFERENCE.AD_ROLE_ID](../../../source/data-model/pa/pa_dashboardpreference.md) | `latest."ad_role_id"` |
| `AD_USER_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_USER."AD_USER_ID" | [ADEMPIERE.PA_DASHBOARDPREFERENCE.AD_USER_ID](../../../source/data-model/pa/pa_dashboardpreference.md) | `latest."ad_user_id"` |
| `COLUMNNO` | `bigint` |  | [ADEMPIERE.PA_DASHBOARDPREFERENCE.COLUMNNO](../../../source/data-model/pa/pa_dashboardpreference.md) | `latest."columnno"` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.PA_DASHBOARDPREFERENCE.CREATED](../../../source/data-model/pa/pa_dashboardpreference.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.PA_DASHBOARDPREFERENCE.CREATEDBY](../../../source/data-model/pa/pa_dashboardpreference.md) | `latest."createdby"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.PA_DASHBOARDPREFERENCE.ISACTIVE](../../../source/data-model/pa/pa_dashboardpreference.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISCOLLAPSEDBYDEFAULT` | `boolean` | not_null | [ADEMPIERE.PA_DASHBOARDPREFERENCE.ISCOLLAPSEDBYDEFAULT](../../../source/data-model/pa/pa_dashboardpreference.md) | `CASE latest."iscollapsedbydefault" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISSHOWINDASHBOARD` | `boolean` | not_null | [ADEMPIERE.PA_DASHBOARDPREFERENCE.ISSHOWINDASHBOARD](../../../source/data-model/pa/pa_dashboardpreference.md) | `CASE latest."isshowindashboard" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `LINE` | `decimal(38,10)` |  | [ADEMPIERE.PA_DASHBOARDPREFERENCE.LINE](../../../source/data-model/pa/pa_dashboardpreference.md) | `latest."line"` |
| `PA_DASHBOARDCONTENT_ID` | `bigint` | not_null, relationships → ADEMPIERE__PA_DASHBOARDCONTENT."PA_DASHBOARDCONTENT_ID" | [ADEMPIERE.PA_DASHBOARDPREFERENCE.PA_DASHBOARDCONTENT_ID](../../../source/data-model/pa/pa_dashboardpreference.md) | `latest."pa_dashboardcontent_id"` |
| `PA_DASHBOARDPREFERENCE_ID` | `bigint` | unique, not_null | [ADEMPIERE.PA_DASHBOARDPREFERENCE.PA_DASHBOARDPREFERENCE_ID](../../../source/data-model/pa/pa_dashboardpreference.md) | `latest."pa_dashboardpreference_id"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.PA_DASHBOARDPREFERENCE.UPDATED](../../../source/data-model/pa/pa_dashboardpreference.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.PA_DASHBOARDPREFERENCE.UPDATEDBY](../../../source/data-model/pa/pa_dashboardpreference.md) | `latest."updatedby"` |
| `PA_DASHBOARDPREFERENCE_UU` | `varchar` |  | [ADEMPIERE.PA_DASHBOARDPREFERENCE.PA_DASHBOARDPREFERENCE_UU](../../../source/data-model/pa/pa_dashboardpreference.md) | `latest."pa_dashboardpreference_uu"` |
| `FLEXGROW` | `bigint` | not_null | [ADEMPIERE.PA_DASHBOARDPREFERENCE.FLEXGROW](../../../source/data-model/pa/pa_dashboardpreference.md) | `latest."flexgrow"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ROLE_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ROLE_ID` | relationships → ADEMPIERE__AD_ROLE."AD_ROLE_ID" | foreign-key | foreign key ADROLE_PADASHBOARDPREFERENCE |
| `AD_USER_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_USER_ID` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | foreign-key | foreign key ADUSER_PADASHBOARDPREFERENCE |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `ISCOLLAPSEDBYDEFAULT` | not_null | not-null | the source column is NOT NULL |
| `ISSHOWINDASHBOARD` | not_null | not-null | the source column is NOT NULL |
| `PA_DASHBOARDCONTENT_ID` | not_null | not-null | the source column is NOT NULL |
| `PA_DASHBOARDCONTENT_ID` | relationships → ADEMPIERE__PA_DASHBOARDCONTENT."PA_DASHBOARDCONTENT_ID" | foreign-key | foreign key PADASHBOARDCONTENT_PADASHPREF |
| `PA_DASHBOARDPREFERENCE_ID` | unique | primary-key | the source's primary key |
| `PA_DASHBOARDPREFERENCE_ID` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `FLEXGROW` | not_null | not-null | the source column is NOT NULL |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='PA_DASHBOARDPREFERENCE') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'PA_DASHBOARDPREFERENCE') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "PA_DASHBOARDPREFERENCE_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    "AD_ROLE_ID",
    "AD_USER_ID",
    "COLUMNNO",
    "CREATED",
    "CREATEDBY",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    case "ISCOLLAPSEDBYDEFAULT" when 'Y' then true when 'N' then false end as "ISCOLLAPSEDBYDEFAULT",
    case "ISSHOWINDASHBOARD" when 'Y' then true when 'N' then false end as "ISSHOWINDASHBOARD",
    "LINE",
    "PA_DASHBOARDCONTENT_ID",
    "PA_DASHBOARDPREFERENCE_ID",
    "UPDATED",
    "UPDATEDBY",
    "PA_DASHBOARDPREFERENCE_UU",
    "FLEXGROW",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
