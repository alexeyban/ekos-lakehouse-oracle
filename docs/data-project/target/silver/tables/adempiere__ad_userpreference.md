---
title: "ADEMPIERE__AD_USERPREFERENCE"
order: 408
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.f17b72
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__AD_USERPREFERENCE

The silver table `silver_ADEMPIERE.AD_USERPREFERENCE` holds the source table `ADEMPIERE.AD_USERPREFERENCE` cleaned and typed for use: 21 column(s) checked by 19 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.AD_USERPREFERENCE](../../../source/data-model/ad/ad_userpreference.md) |
| Bronze | `bronze_idem_ADEMPIERE.AD_USERPREFERENCE` |
| Relation | `silver_ADEMPIERE.AD_USERPREFERENCE` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__AD_USERPREFERENCE.sql` |
| Materialized | table |
| Key | AD_USERPREFERENCE_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `AD_CLIENT_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" | [ADEMPIERE.AD_USERPREFERENCE.AD_CLIENT_ID](../../../source/data-model/ad/ad_userpreference.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | [ADEMPIERE.AD_USERPREFERENCE.AD_ORG_ID](../../../source/data-model/ad/ad_userpreference.md) | `latest."ad_org_id"` |
| `AD_USER_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_USER."AD_USER_ID" | [ADEMPIERE.AD_USERPREFERENCE.AD_USER_ID](../../../source/data-model/ad/ad_userpreference.md) | `latest."ad_user_id"` |
| `AD_USERPREFERENCE_ID` | `bigint` | unique, not_null | [ADEMPIERE.AD_USERPREFERENCE.AD_USERPREFERENCE_ID](../../../source/data-model/ad/ad_userpreference.md) | `latest."ad_userpreference_id"` |
| `AD_USERPREFERENCE_UU` | `varchar` |  | [ADEMPIERE.AD_USERPREFERENCE.AD_USERPREFERENCE_UU](../../../source/data-model/ad/ad_userpreference.md) | `latest."ad_userpreference_uu"` |
| `AUTOCOMMIT` | `boolean` |  | [ADEMPIERE.AD_USERPREFERENCE.AUTOCOMMIT](../../../source/data-model/ad/ad_userpreference.md) | `CASE latest."autocommit" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `AUTONEW` | `boolean` |  | [ADEMPIERE.AD_USERPREFERENCE.AUTONEW](../../../source/data-model/ad/ad_userpreference.md) | `CASE latest."autonew" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_USERPREFERENCE.CREATED](../../../source/data-model/ad/ad_userpreference.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null, relationships → ADEMPIERE__AD_USER."AD_USER_ID" | [ADEMPIERE.AD_USERPREFERENCE.CREATEDBY](../../../source/data-model/ad/ad_userpreference.md) | `latest."createdby"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.AD_USERPREFERENCE.ISACTIVE](../../../source/data-model/ad/ad_userpreference.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_USERPREFERENCE.UPDATED](../../../source/data-model/ad/ad_userpreference.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null, relationships → ADEMPIERE__AD_USER."AD_USER_ID" | [ADEMPIERE.AD_USERPREFERENCE.UPDATEDBY](../../../source/data-model/ad/ad_userpreference.md) | `latest."updatedby"` |
| `AUTOMATICDECIMALPLACESFORAMOUN` | `bigint` |  | [ADEMPIERE.AD_USERPREFERENCE.AUTOMATICDECIMALPLACESFORAMOUN](../../../source/data-model/ad/ad_userpreference.md) | `latest."automaticdecimalplacesforamoun"` |
| `TOGGLEONDOUBLECLICK` | `boolean` |  | [ADEMPIERE.AD_USERPREFERENCE.TOGGLEONDOUBLECLICK](../../../source/data-model/ad/ad_userpreference.md) | `CASE latest."toggleondoubleclick" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISDETAILEDZOOMACROSS` | `boolean` |  | [ADEMPIERE.AD_USERPREFERENCE.ISDETAILEDZOOMACROSS](../../../source/data-model/ad/ad_userpreference.md) | `CASE latest."isdetailedzoomacross" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISUSESIMILARTO` | `boolean` |  | [ADEMPIERE.AD_USERPREFERENCE.ISUSESIMILARTO](../../../source/data-model/ad/ad_userpreference.md) | `CASE latest."isusesimilarto" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `VIEWFINDRESULT` | `varchar` | not_null, accepted values `0` Default, `1` Always in Grid View, `2` According to threshold | [ADEMPIERE.AD_USERPREFERENCE.VIEWFINDRESULT](../../../source/data-model/ad/ad_userpreference.md) | `latest."viewfindresult"` |
| `GRIDAFTERFINDTHRESHOLD` | `bigint` |  | [ADEMPIERE.AD_USERPREFERENCE.GRIDAFTERFINDTHRESHOLD](../../../source/data-model/ad/ad_userpreference.md) | `latest."gridafterfindthreshold"` |
| `MIGRATIONSCRIPTCOMMENT` | `varchar` |  | [ADEMPIERE.AD_USERPREFERENCE.MIGRATIONSCRIPTCOMMENT](../../../source/data-model/ad/ad_userpreference.md) | `latest."migrationscriptcomment"` |
| `ISREADONLYSESSION` | `boolean` | not_null | [ADEMPIERE.AD_USERPREFERENCE.ISREADONLYSESSION](../../../source/data-model/ad/ad_userpreference.md) | `CASE latest."isreadonlysession" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISSHOWTECHNICALINFONHELP` | `boolean` | not_null | [ADEMPIERE.AD_USERPREFERENCE.ISSHOWTECHNICALINFONHELP](../../../source/data-model/ad/ad_userpreference.md) | `CASE latest."isshowtechnicalinfonhelp" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" | foreign-key | foreign key ADCLIENT_ADUSERPREFERENCE |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | foreign-key | foreign key ADORG_ADUSERPREFERENCE |
| `AD_USER_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_USER_ID` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | foreign-key | foreign key ADUSER_ADUSERPREFERENCE |
| `AD_USERPREFERENCE_ID` | unique | primary-key | the source's primary key |
| `AD_USERPREFERENCE_ID` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | foreign-key | foreign key CREATEDBY_ADUSERPREFERENCE |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | foreign-key | foreign key UPDATEDBY_ADUSERPREFERENCE |
| `VIEWFINDRESULT` | not_null | not-null | the source column is NOT NULL |
| `VIEWFINDRESULT` | accepted values `0` Default, `1` Always in Grid View, `2` According to threshold | code-list | the application model's list (code-declared; the dictionary can add values) |
| `ISREADONLYSESSION` | not_null | not-null | the source column is NOT NULL |
| `ISSHOWTECHNICALINFONHELP` | not_null | not-null | the source column is NOT NULL |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='AD_USERPREFERENCE') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'AD_USERPREFERENCE') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "AD_USERPREFERENCE_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    "AD_USER_ID",
    "AD_USERPREFERENCE_ID",
    "AD_USERPREFERENCE_UU",
    case "AUTOCOMMIT" when 'Y' then true when 'N' then false end as "AUTOCOMMIT",
    case "AUTONEW" when 'Y' then true when 'N' then false end as "AUTONEW",
    "CREATED",
    "CREATEDBY",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "UPDATED",
    "UPDATEDBY",
    "AUTOMATICDECIMALPLACESFORAMOUN",
    case "TOGGLEONDOUBLECLICK" when 'Y' then true when 'N' then false end as "TOGGLEONDOUBLECLICK",
    case "ISDETAILEDZOOMACROSS" when 'Y' then true when 'N' then false end as "ISDETAILEDZOOMACROSS",
    case "ISUSESIMILARTO" when 'Y' then true when 'N' then false end as "ISUSESIMILARTO",
    "VIEWFINDRESULT",
    "GRIDAFTERFINDTHRESHOLD",
    "MIGRATIONSCRIPTCOMMENT",
    case "ISREADONLYSESSION" when 'Y' then true when 'N' then false end as "ISREADONLYSESSION",
    case "ISSHOWTECHNICALINFONHELP" when 'Y' then true when 'N' then false end as "ISSHOWTECHNICALINFONHELP",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
