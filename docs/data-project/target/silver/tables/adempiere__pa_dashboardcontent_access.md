---
title: "ADEMPIERE__PA_DASHBOARDCONTENT_ACCESS"
order: 933
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.cd8f08
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__PA_DASHBOARDCONTENT_ACCESS

The silver table `silver_ADEMPIERE.PA_DASHBOARDCONTENT_ACCESS` holds the source table `ADEMPIERE.PA_DASHBOARDCONTENT_ACCESS` cleaned and typed for use: 12 column(s) checked by 11 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.PA_DASHBOARDCONTENT_ACCESS](../../../source/data-model/pa/pa_dashboardcontent_access.md) |
| Bronze | `bronze_idem_ADEMPIERE.PA_DASHBOARDCONTENT_ACCESS` |
| Relation | `silver_ADEMPIERE.PA_DASHBOARDCONTENT_ACCESS` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__PA_DASHBOARDCONTENT_ACCESS.sql` |
| Materialized | table |
| Key | PA_DASHBOARDCONTENT_ACCESS_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `AD_CLIENT_ID` | `bigint` | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" | [ADEMPIERE.PA_DASHBOARDCONTENT_ACCESS.AD_CLIENT_ID](../../../source/data-model/pa/pa_dashboardcontent_access.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | [ADEMPIERE.PA_DASHBOARDCONTENT_ACCESS.AD_ORG_ID](../../../source/data-model/pa/pa_dashboardcontent_access.md) | `latest."ad_org_id"` |
| `AD_ROLE_ID` | `bigint` | relationships → ADEMPIERE__AD_ROLE."AD_ROLE_ID" | [ADEMPIERE.PA_DASHBOARDCONTENT_ACCESS.AD_ROLE_ID](../../../source/data-model/pa/pa_dashboardcontent_access.md) | `latest."ad_role_id"` |
| `AD_USER_ID` | `bigint` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | [ADEMPIERE.PA_DASHBOARDCONTENT_ACCESS.AD_USER_ID](../../../source/data-model/pa/pa_dashboardcontent_access.md) | `latest."ad_user_id"` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.PA_DASHBOARDCONTENT_ACCESS.CREATED](../../../source/data-model/pa/pa_dashboardcontent_access.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | [ADEMPIERE.PA_DASHBOARDCONTENT_ACCESS.CREATEDBY](../../../source/data-model/pa/pa_dashboardcontent_access.md) | `latest."createdby"` |
| `ISACTIVE` | `boolean` |  | [ADEMPIERE.PA_DASHBOARDCONTENT_ACCESS.ISACTIVE](../../../source/data-model/pa/pa_dashboardcontent_access.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `PA_DASHBOARDCONTENT_ACCESS_ID` | `bigint` | unique, not_null | [ADEMPIERE.PA_DASHBOARDCONTENT_ACCESS.PA_DASHBOARDCONTENT_ACCESS_ID](../../../source/data-model/pa/pa_dashboardcontent_access.md) | `latest."pa_dashboardcontent_access_id"` |
| `PA_DASHBOARDCONTENT_ACCESS_UU` | `varchar` |  | [ADEMPIERE.PA_DASHBOARDCONTENT_ACCESS.PA_DASHBOARDCONTENT_ACCESS_UU](../../../source/data-model/pa/pa_dashboardcontent_access.md) | `latest."pa_dashboardcontent_access_uu"` |
| `PA_DASHBOARDCONTENT_ID` | `bigint` | relationships → ADEMPIERE__PA_DASHBOARDCONTENT."PA_DASHBOARDCONTENT_ID" | [ADEMPIERE.PA_DASHBOARDCONTENT_ACCESS.PA_DASHBOARDCONTENT_ID](../../../source/data-model/pa/pa_dashboardcontent_access.md) | `latest."pa_dashboardcontent_id"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.PA_DASHBOARDCONTENT_ACCESS.UPDATED](../../../source/data-model/pa/pa_dashboardcontent_access.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | [ADEMPIERE.PA_DASHBOARDCONTENT_ACCESS.UPDATEDBY](../../../source/data-model/pa/pa_dashboardcontent_access.md) | `latest."updatedby"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `AD_CLIENT_ID` | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" | foreign-key | foreign key ADCLIENT_PADASHBOARDCONTENTACC |
| `AD_ORG_ID` | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | foreign-key | foreign key ADORG_PADASHBOARDCONTENTACCESS |
| `AD_ROLE_ID` | relationships → ADEMPIERE__AD_ROLE."AD_ROLE_ID" | foreign-key | foreign key ADROLE_PADASHBOARDCONTENTACCES |
| `AD_USER_ID` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | foreign-key | foreign key ADUSER_PADASHBOARDCONTENTACCES |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | foreign-key | foreign key CREATEDBY_PADASHBOARDCONTENTAC |
| `PA_DASHBOARDCONTENT_ACCESS_ID` | unique | primary-key | the source's primary key |
| `PA_DASHBOARDCONTENT_ACCESS_ID` | not_null | not-null | the source column is NOT NULL |
| `PA_DASHBOARDCONTENT_ID` | relationships → ADEMPIERE__PA_DASHBOARDCONTENT."PA_DASHBOARDCONTENT_ID" | foreign-key | foreign key PADASHBOARDCONTACC_PADASHBOARD |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | foreign-key | foreign key UPDATEDBY_PADASHBOARDCONTENTAC |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='PA_DASHBOARDCONTENT_ACCESS') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'PA_DASHBOARDCONTENT_ACCESS') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "PA_DASHBOARDCONTENT_ACCESS_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    "AD_ROLE_ID",
    "AD_USER_ID",
    "CREATED",
    "CREATEDBY",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "PA_DASHBOARDCONTENT_ACCESS_ID",
    "PA_DASHBOARDCONTENT_ACCESS_UU",
    "PA_DASHBOARDCONTENT_ID",
    "UPDATED",
    "UPDATEDBY",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
