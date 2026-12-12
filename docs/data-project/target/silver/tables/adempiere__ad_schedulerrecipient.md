---
title: "ADEMPIERE__AD_SCHEDULERRECIPIENT"
order: 348
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.313e48
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__AD_SCHEDULERRECIPIENT

The silver table `silver_ADEMPIERE.AD_SCHEDULERRECIPIENT` holds the source table `ADEMPIERE.AD_SCHEDULERRECIPIENT` cleaned and typed for use: 15 column(s) checked by 15 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.AD_SCHEDULERRECIPIENT](../../../source/data-model/ad/ad_schedulerrecipient.md) |
| Bronze | `bronze_idem_ADEMPIERE.AD_SCHEDULERRECIPIENT` |
| Relation | `silver_ADEMPIERE.AD_SCHEDULERRECIPIENT` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__AD_SCHEDULERRECIPIENT.sql` |
| Materialized | table |
| Key | AD_SCHEDULERRECIPIENT_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `AD_SCHEDULERRECIPIENT_ID` | `bigint` | unique, not_null | [ADEMPIERE.AD_SCHEDULERRECIPIENT.AD_SCHEDULERRECIPIENT_ID](../../../source/data-model/ad/ad_schedulerrecipient.md) | `latest."ad_schedulerrecipient_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.AD_SCHEDULERRECIPIENT.AD_CLIENT_ID](../../../source/data-model/ad/ad_schedulerrecipient.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.AD_SCHEDULERRECIPIENT.AD_ORG_ID](../../../source/data-model/ad/ad_schedulerrecipient.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.AD_SCHEDULERRECIPIENT.ISACTIVE](../../../source/data-model/ad/ad_schedulerrecipient.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_SCHEDULERRECIPIENT.CREATED](../../../source/data-model/ad/ad_schedulerrecipient.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.AD_SCHEDULERRECIPIENT.CREATEDBY](../../../source/data-model/ad/ad_schedulerrecipient.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_SCHEDULERRECIPIENT.UPDATED](../../../source/data-model/ad/ad_schedulerrecipient.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.AD_SCHEDULERRECIPIENT.UPDATEDBY](../../../source/data-model/ad/ad_schedulerrecipient.md) | `latest."updatedby"` |
| `AD_SCHEDULER_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_SCHEDULER."AD_SCHEDULER_ID" | [ADEMPIERE.AD_SCHEDULERRECIPIENT.AD_SCHEDULER_ID](../../../source/data-model/ad/ad_schedulerrecipient.md) | `latest."ad_scheduler_id"` |
| `AD_USER_ID` | `bigint` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | [ADEMPIERE.AD_SCHEDULERRECIPIENT.AD_USER_ID](../../../source/data-model/ad/ad_schedulerrecipient.md) | `latest."ad_user_id"` |
| `AD_ROLE_ID` | `bigint` | relationships → ADEMPIERE__AD_ROLE."AD_ROLE_ID" | [ADEMPIERE.AD_SCHEDULERRECIPIENT.AD_ROLE_ID](../../../source/data-model/ad/ad_schedulerrecipient.md) | `latest."ad_role_id"` |
| `AD_SCHEDULERRECIPIENT_UU` | `varchar` |  | [ADEMPIERE.AD_SCHEDULERRECIPIENT.AD_SCHEDULERRECIPIENT_UU](../../../source/data-model/ad/ad_schedulerrecipient.md) | `latest."ad_schedulerrecipient_uu"` |
| `ISUPLOAD` | `boolean` | not_null | [ADEMPIERE.AD_SCHEDULERRECIPIENT.ISUPLOAD](../../../source/data-model/ad/ad_schedulerrecipient.md) | `CASE latest."isupload" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `AD_AUTHORIZATIONACCOUNT_ID` | `bigint` | relationships → ADEMPIERE__AD_AUTHORIZATIONACCOUNT."AD_AUTHORIZATIONACCOUNT_ID" | [ADEMPIERE.AD_SCHEDULERRECIPIENT.AD_AUTHORIZATIONACCOUNT_ID](../../../source/data-model/ad/ad_schedulerrecipient.md) | `latest."ad_authorizationaccount_id"` |
| `FILENAME` | `varchar` |  | [ADEMPIERE.AD_SCHEDULERRECIPIENT.FILENAME](../../../source/data-model/ad/ad_schedulerrecipient.md) | `latest."filename"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `AD_SCHEDULERRECIPIENT_ID` | unique | primary-key | the source's primary key |
| `AD_SCHEDULERRECIPIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `AD_SCHEDULER_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_SCHEDULER_ID` | relationships → ADEMPIERE__AD_SCHEDULER."AD_SCHEDULER_ID" | foreign-key | foreign key ADSCHEDULER_RECIPIENT |
| `AD_USER_ID` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | foreign-key | foreign key ADUSER_ADSCHEDULERRECIPIENT |
| `AD_ROLE_ID` | relationships → ADEMPIERE__AD_ROLE."AD_ROLE_ID" | foreign-key | foreign key ADROLE_ADSCHEDULERRECIPIENT |
| `ISUPLOAD` | not_null | not-null | the source column is NOT NULL |
| `AD_AUTHORIZATIONACCOUNT_ID` | relationships → ADEMPIERE__AD_AUTHORIZATIONACCOUNT."AD_AUTHORIZATIONACCOUNT_ID" | foreign-key | foreign key ADAUTHORIZATIONACCOUNT_ADSCHED |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='AD_SCHEDULERRECIPIENT') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'AD_SCHEDULERRECIPIENT') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "AD_SCHEDULERRECIPIENT_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "AD_SCHEDULERRECIPIENT_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "AD_SCHEDULER_ID",
    "AD_USER_ID",
    "AD_ROLE_ID",
    "AD_SCHEDULERRECIPIENT_UU",
    case "ISUPLOAD" when 'Y' then true when 'N' then false end as "ISUPLOAD",
    "AD_AUTHORIZATIONACCOUNT_ID",
    "FILENAME",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
