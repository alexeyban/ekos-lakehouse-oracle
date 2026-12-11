---
title: "ADEMPIERE__PA_DASHBOARDCONTENT"
order: 932
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.20e52f
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__PA_DASHBOARDCONTENT

|  |  |
|---|---|
| Source | [ADEMPIERE.PA_DASHBOARDCONTENT](../../../source/tables/adempiere.pa_dashboardcontent.md) |
| Bronze | `bronze_idem_ADEMPIERE.PA_DASHBOARDCONTENT` |
| Relation | `silver_ADEMPIERE.PA_DASHBOARDCONTENT` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__PA_DASHBOARDCONTENT.sql` |
| Materialized | table |
| Key | PA_DASHBOARDCONTENT_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `PA_DASHBOARDCONTENT_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.PA_DASHBOARDCONTENT.PA_DASHBOARDCONTENT_ID](../../../source/tables/adempiere.pa_dashboardcontent.md) | `latest."pa_dashboardcontent_id"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.PA_DASHBOARDCONTENT.AD_CLIENT_ID](../../../source/tables/adempiere.pa_dashboardcontent.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.PA_DASHBOARDCONTENT.AD_ORG_ID](../../../source/tables/adempiere.pa_dashboardcontent.md) | `latest."ad_org_id"` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.PA_DASHBOARDCONTENT.CREATED](../../../source/tables/adempiere.pa_dashboardcontent.md) | `latest."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.PA_DASHBOARDCONTENT.CREATEDBY](../../../source/tables/adempiere.pa_dashboardcontent.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.PA_DASHBOARDCONTENT.UPDATED](../../../source/tables/adempiere.pa_dashboardcontent.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.PA_DASHBOARDCONTENT.UPDATEDBY](../../../source/tables/adempiere.pa_dashboardcontent.md) | `latest."updatedby"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.PA_DASHBOARDCONTENT.ISACTIVE](../../../source/tables/adempiere.pa_dashboardcontent.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `NAME` | `varchar` |  | not_null | [ADEMPIERE.PA_DASHBOARDCONTENT.NAME](../../../source/tables/adempiere.pa_dashboardcontent.md) | `latest."name"` |
| `AD_WINDOW_ID` | `bigint` |  | relationships → ADEMPIERE__AD_WINDOW."AD_WINDOW_ID" | [ADEMPIERE.PA_DASHBOARDCONTENT.AD_WINDOW_ID](../../../source/tables/adempiere.pa_dashboardcontent.md) | `latest."ad_window_id"` |
| `DESCRIPTION` | `varchar` |  |  | [ADEMPIERE.PA_DASHBOARDCONTENT.DESCRIPTION](../../../source/tables/adempiere.pa_dashboardcontent.md) | `latest."description"` |
| `HTML` | `varchar` |  |  | [ADEMPIERE.PA_DASHBOARDCONTENT.HTML](../../../source/tables/adempiere.pa_dashboardcontent.md) | `latest."html"` |
| `LINE` | `decimal(38,0)` |  |  | [ADEMPIERE.PA_DASHBOARDCONTENT.LINE](../../../source/tables/adempiere.pa_dashboardcontent.md) | `latest."line"` |
| `PA_GOAL_ID` | `bigint` |  | relationships → ADEMPIERE__PA_GOAL."PA_GOAL_ID" | [ADEMPIERE.PA_DASHBOARDCONTENT.PA_GOAL_ID](../../../source/tables/adempiere.pa_dashboardcontent.md) | `latest."pa_goal_id"` |
| `COLUMNNO` | `bigint` |  |  | [ADEMPIERE.PA_DASHBOARDCONTENT.COLUMNNO](../../../source/tables/adempiere.pa_dashboardcontent.md) | `latest."columnno"` |
| `ZULFILEPATH` | `varchar` |  |  | [ADEMPIERE.PA_DASHBOARDCONTENT.ZULFILEPATH](../../../source/tables/adempiere.pa_dashboardcontent.md) | `latest."zulfilepath"` |
| `ISCOLLAPSIBLE` | `boolean` |  | not_null | [ADEMPIERE.PA_DASHBOARDCONTENT.ISCOLLAPSIBLE](../../../source/tables/adempiere.pa_dashboardcontent.md) | `CASE latest."iscollapsible" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `GOALDISPLAY` | `varchar` |  | accepted_values ['C', 'G', 'T'] | [ADEMPIERE.PA_DASHBOARDCONTENT.GOALDISPLAY](../../../source/tables/adempiere.pa_dashboardcontent.md) | `latest."goaldisplay"` |
| `PA_DASHBOARDCONTENT_UU` | `varchar` |  |  | [ADEMPIERE.PA_DASHBOARDCONTENT.PA_DASHBOARDCONTENT_UU](../../../source/tables/adempiere.pa_dashboardcontent.md) | `latest."pa_dashboardcontent_uu"` |
| `ISSHOWINDASHBOARD` | `boolean` |  | not_null | [ADEMPIERE.PA_DASHBOARDCONTENT.ISSHOWINDASHBOARD](../../../source/tables/adempiere.pa_dashboardcontent.md) | `CASE latest."isshowindashboard" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `AD_PROCESS_ID` | `bigint` |  | relationships → ADEMPIERE__AD_PROCESS."AD_PROCESS_ID" | [ADEMPIERE.PA_DASHBOARDCONTENT.AD_PROCESS_ID](../../../source/tables/adempiere.pa_dashboardcontent.md) | `latest."ad_process_id"` |
| `ISEMBEDREPORTCONTENT` | `boolean` |  | not_null | [ADEMPIERE.PA_DASHBOARDCONTENT.ISEMBEDREPORTCONTENT](../../../source/tables/adempiere.pa_dashboardcontent.md) | `CASE latest."isembedreportcontent" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `PROCESSPARAMETERS` | `varchar` |  |  | [ADEMPIERE.PA_DASHBOARDCONTENT.PROCESSPARAMETERS](../../../source/tables/adempiere.pa_dashboardcontent.md) | `latest."processparameters"` |
| `ISCOLLAPSEDBYDEFAULT` | `boolean` |  | not_null | [ADEMPIERE.PA_DASHBOARDCONTENT.ISCOLLAPSEDBYDEFAULT](../../../source/tables/adempiere.pa_dashboardcontent.md) | `CASE latest."iscollapsedbydefault" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `AD_USER_ID` | `bigint` |  | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | [ADEMPIERE.PA_DASHBOARDCONTENT.AD_USER_ID](../../../source/tables/adempiere.pa_dashboardcontent.md) | `latest."ad_user_id"` |
| `AD_ROLE_ID` | `bigint` |  | relationships → ADEMPIERE__AD_ROLE."AD_ROLE_ID" | [ADEMPIERE.PA_DASHBOARDCONTENT.AD_ROLE_ID](../../../source/tables/adempiere.pa_dashboardcontent.md) | `latest."ad_role_id"` |
| `ISSHOWINLOGIN` | `boolean` |  |  | [ADEMPIERE.PA_DASHBOARDCONTENT.ISSHOWINLOGIN](../../../source/tables/adempiere.pa_dashboardcontent.md) | `CASE latest."isshowinlogin" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `AD_CHART_ID` | `bigint` |  | relationships → ADEMPIERE__AD_CHART."AD_CHART_ID" | [ADEMPIERE.PA_DASHBOARDCONTENT.AD_CHART_ID](../../../source/tables/adempiere.pa_dashboardcontent.md) | `latest."ad_chart_id"` |
| `ISSHOWTITLE` | `boolean` |  | not_null | [ADEMPIERE.PA_DASHBOARDCONTENT.ISSHOWTITLE](../../../source/tables/adempiere.pa_dashboardcontent.md) | `CASE latest."isshowtitle" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `AD_STATUSLINE_ID` | `bigint` |  | relationships → ADEMPIERE__AD_STATUSLINE."AD_STATUSLINE_ID" | [ADEMPIERE.PA_DASHBOARDCONTENT.AD_STATUSLINE_ID](../../../source/tables/adempiere.pa_dashboardcontent.md) | `latest."ad_statusline_id"` |
| `ISMAXIMIZABLE` | `boolean` |  | not_null | [ADEMPIERE.PA_DASHBOARDCONTENT.ISMAXIMIZABLE](../../../source/tables/adempiere.pa_dashboardcontent.md) | `CASE latest."ismaximizable" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `AD_PRINTFORMAT_ID` | `bigint` |  | relationships → ADEMPIERE__AD_PRINTFORMAT."AD_PRINTFORMAT_ID" | [ADEMPIERE.PA_DASHBOARDCONTENT.AD_PRINTFORMAT_ID](../../../source/tables/adempiere.pa_dashboardcontent.md) | `latest."ad_printformat_id"` |
| `HELP` | `varchar` |  |  | [ADEMPIERE.PA_DASHBOARDCONTENT.HELP](../../../source/tables/adempiere.pa_dashboardcontent.md) | `latest."help"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `PA_DASHBOARDCONTENT_ID` | unique | primary-key | the source's primary key | — |
| `PA_DASHBOARDCONTENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `NAME` | not_null | not-null | the source column is NOT NULL | — |
| `AD_WINDOW_ID` | relationships → ADEMPIERE__AD_WINDOW."AD_WINDOW_ID" | foreign-key | foreign key ADWINDOW_PADASHBOARDCONTENT | — |
| `PA_GOAL_ID` | relationships → ADEMPIERE__PA_GOAL."PA_GOAL_ID" | foreign-key | foreign key PAGOAL_PADASHBOARDCONTENT | — |
| `ISCOLLAPSIBLE` | not_null | not-null | the source column is NOT NULL | — |
| `GOALDISPLAY` | accepted_values ['C', 'G', 'T'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `ISSHOWINDASHBOARD` | not_null | not-null | the source column is NOT NULL | — |
| `AD_PROCESS_ID` | relationships → ADEMPIERE__AD_PROCESS."AD_PROCESS_ID" | foreign-key | foreign key ADPROCESS_PADASHBOARDCONTENT | — |
| `ISEMBEDREPORTCONTENT` | not_null | not-null | the source column is NOT NULL | — |
| `ISCOLLAPSEDBYDEFAULT` | not_null | not-null | the source column is NOT NULL | — |
| `AD_USER_ID` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | foreign-key | foreign key ADUSER_PADASHBOARDCONTENT | — |
| `AD_ROLE_ID` | relationships → ADEMPIERE__AD_ROLE."AD_ROLE_ID" | foreign-key | foreign key ADROLE_PADASHBOARDCONTENT | — |
| `AD_CHART_ID` | relationships → ADEMPIERE__AD_CHART."AD_CHART_ID" | foreign-key | foreign key ADCHART_PADASHBOARDCONTENT | — |
| `ISSHOWTITLE` | not_null | not-null | the source column is NOT NULL | — |
| `AD_STATUSLINE_ID` | relationships → ADEMPIERE__AD_STATUSLINE."AD_STATUSLINE_ID" | foreign-key | foreign key ADSTATUSLINE_PADASHBOARDCONTEN | — |
| `ISMAXIMIZABLE` | not_null | not-null | the source column is NOT NULL | — |
| `AD_PRINTFORMAT_ID` | relationships → ADEMPIERE__AD_PRINTFORMAT."AD_PRINTFORMAT_ID" | foreign-key | foreign key ADPRINTFORMAT_PADASHBOARDCONTE | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='PA_DASHBOARDCONTENT') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'PA_DASHBOARDCONTENT') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "PA_DASHBOARDCONTENT_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "PA_DASHBOARDCONTENT_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "NAME",
    "AD_WINDOW_ID",
    "DESCRIPTION",
    "HTML",
    "LINE",
    "PA_GOAL_ID",
    "COLUMNNO",
    "ZULFILEPATH",
    case "ISCOLLAPSIBLE" when 'Y' then true when 'N' then false end as "ISCOLLAPSIBLE",
    "GOALDISPLAY",
    "PA_DASHBOARDCONTENT_UU",
    case "ISSHOWINDASHBOARD" when 'Y' then true when 'N' then false end as "ISSHOWINDASHBOARD",
    "AD_PROCESS_ID",
    case "ISEMBEDREPORTCONTENT" when 'Y' then true when 'N' then false end as "ISEMBEDREPORTCONTENT",
    "PROCESSPARAMETERS",
    case "ISCOLLAPSEDBYDEFAULT" when 'Y' then true when 'N' then false end as "ISCOLLAPSEDBYDEFAULT",
    "AD_USER_ID",
    "AD_ROLE_ID",
    case "ISSHOWINLOGIN" when 'Y' then true when 'N' then false end as "ISSHOWINLOGIN",
    "AD_CHART_ID",
    case "ISSHOWTITLE" when 'Y' then true when 'N' then false end as "ISSHOWTITLE",
    "AD_STATUSLINE_ID",
    case "ISMAXIMIZABLE" when 'Y' then true when 'N' then false end as "ISMAXIMIZABLE",
    "AD_PRINTFORMAT_ID",
    "HELP",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
