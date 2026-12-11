---
title: "ADEMPIERE__AD_AUTHORIZATIONACCOUNT"
order: 209
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.c66cb1
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__AD_AUTHORIZATIONACCOUNT

|  |  |
|---|---|
| Source | [ADEMPIERE.AD_AUTHORIZATIONACCOUNT](../../../source/tables/adempiere.ad_authorizationaccount.md) |
| Bronze | `bronze_idem_ADEMPIERE.AD_AUTHORIZATIONACCOUNT` |
| Relation | `silver_ADEMPIERE.AD_AUTHORIZATIONACCOUNT` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__AD_AUTHORIZATIONACCOUNT.sql` |
| Materialized | table |
| Key | AD_AUTHORIZATIONACCOUNT_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `AD_AUTHORIZATIONACCOUNT_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.AD_AUTHORIZATIONACCOUNT.AD_AUTHORIZATIONACCOUNT_ID](../../../source/tables/adempiere.ad_authorizationaccount.md) | `bronze."ad_authorizationaccount_id"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.AD_AUTHORIZATIONACCOUNT.AD_CLIENT_ID](../../../source/tables/adempiere.ad_authorizationaccount.md) | `bronze."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.AD_AUTHORIZATIONACCOUNT.AD_ORG_ID](../../../source/tables/adempiere.ad_authorizationaccount.md) | `bronze."ad_org_id"` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.AD_AUTHORIZATIONACCOUNT.CREATED](../../../source/tables/adempiere.ad_authorizationaccount.md) | `bronze."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.AD_AUTHORIZATIONACCOUNT.CREATEDBY](../../../source/tables/adempiere.ad_authorizationaccount.md) | `bronze."createdby"` |
| `HELP` | `varchar` |  |  | [ADEMPIERE.AD_AUTHORIZATIONACCOUNT.HELP](../../../source/tables/adempiere.ad_authorizationaccount.md) | `bronze."help"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.AD_AUTHORIZATIONACCOUNT.ISACTIVE](../../../source/tables/adempiere.ad_authorizationaccount.md) | `CASE bronze."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `AD_AUTHORIZATIONACCOUNT_UU` | `varchar` |  |  | [ADEMPIERE.AD_AUTHORIZATIONACCOUNT.AD_AUTHORIZATIONACCOUNT_UU](../../../source/tables/adempiere.ad_authorizationaccount.md) | `bronze."ad_authorizationaccount_uu"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.AD_AUTHORIZATIONACCOUNT.UPDATED](../../../source/tables/adempiere.ad_authorizationaccount.md) | `bronze."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.AD_AUTHORIZATIONACCOUNT.UPDATEDBY](../../../source/tables/adempiere.ad_authorizationaccount.md) | `bronze."updatedby"` |
| `EMAIL` | `varchar` |  |  | [ADEMPIERE.AD_AUTHORIZATIONACCOUNT.EMAIL](../../../source/tables/adempiere.ad_authorizationaccount.md) | `bronze."email"` |
| `REFRESHTOKEN` | `varchar` |  |  | [ADEMPIERE.AD_AUTHORIZATIONACCOUNT.REFRESHTOKEN](../../../source/tables/adempiere.ad_authorizationaccount.md) | `bronze."refreshtoken"` |
| `EXPIREINSECONDS` | `decimal(38,10)` |  |  | [ADEMPIERE.AD_AUTHORIZATIONACCOUNT.EXPIREINSECONDS](../../../source/tables/adempiere.ad_authorizationaccount.md) | `bronze."expireinseconds"` |
| `AD_AUTHORIZATIONSCOPE` | `varchar` |  |  | [ADEMPIERE.AD_AUTHORIZATIONACCOUNT.AD_AUTHORIZATIONSCOPE](../../../source/tables/adempiere.ad_authorizationaccount.md) | `bronze."ad_authorizationscope"` |
| `ACCESSTOKENTIMESTAMP` | `timestamp(6)` |  |  | [ADEMPIERE.AD_AUTHORIZATIONACCOUNT.ACCESSTOKENTIMESTAMP](../../../source/tables/adempiere.ad_authorizationaccount.md) | `bronze."accesstokentimestamp"` |
| `ISAUTHORIZED` | `boolean` |  | not_null | [ADEMPIERE.AD_AUTHORIZATIONACCOUNT.ISAUTHORIZED](../../../source/tables/adempiere.ad_authorizationaccount.md) | `CASE bronze."isauthorized" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `AD_AUTHORIZATIONCREDENTIAL_ID` | `bigint` |  | relationships → ADEMPIERE__AD_AUTHORIZATIONCREDENTIAL."AD_AUTHORIZATIONCREDENTIAL_ID" | [ADEMPIERE.AD_AUTHORIZATIONACCOUNT.AD_AUTHORIZATIONCREDENTIAL_ID](../../../source/tables/adempiere.ad_authorizationaccount.md) | `bronze."ad_authorizationcredential_id"` |
| `ISACCESSREVOKED` | `boolean` |  | not_null | [ADEMPIERE.AD_AUTHORIZATIONACCOUNT.ISACCESSREVOKED](../../../source/tables/adempiere.ad_authorizationaccount.md) | `CASE bronze."isaccessrevoked" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `AD_USER_ID` | `bigint` |  | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | [ADEMPIERE.AD_AUTHORIZATIONACCOUNT.AD_USER_ID](../../../source/tables/adempiere.ad_authorizationaccount.md) | `bronze."ad_user_id"` |
| `AD_AUTHORIZATIONSCOPES` | `varchar` |  | accepted_values ['Calendar', 'Document', 'EMail', 'Profile', 'Storage'] | [ADEMPIERE.AD_AUTHORIZATIONACCOUNT.AD_AUTHORIZATIONSCOPES](../../../source/tables/adempiere.ad_authorizationaccount.md) | `bronze."ad_authorizationscopes"` |
| `ACCESSTOKEN` | `varchar` |  |  | [ADEMPIERE.AD_AUTHORIZATIONACCOUNT.ACCESSTOKEN](../../../source/tables/adempiere.ad_authorizationaccount.md) | `bronze."accesstoken"` |
| `PREFERRED_USERNAME` | `varchar` |  |  | [ADEMPIERE.AD_AUTHORIZATIONACCOUNT.PREFERRED_USERNAME](../../../source/tables/adempiere.ad_authorizationaccount.md) | `bronze."preferred_username"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `AD_AUTHORIZATIONACCOUNT_ID` | unique | primary-key | the source's primary key | — |
| `AD_AUTHORIZATIONACCOUNT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `ISAUTHORIZED` | not_null | not-null | the source column is NOT NULL | — |
| `AD_AUTHORIZATIONCREDENTIAL_ID` | relationships → ADEMPIERE__AD_AUTHORIZATIONCREDENTIAL."AD_AUTHORIZATIONCREDENTIAL_ID" | foreign-key | foreign key ADAUTHORIZATIONCREDENTIAL_ADAU | — |
| `ISACCESSREVOKED` | not_null | not-null | the source column is NOT NULL | — |
| `AD_USER_ID` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | foreign-key | foreign key ADUSER_ADAUTHORIZATIONACCOUNT | — |
| `AD_AUTHORIZATIONSCOPES` | accepted_values ['Calendar', 'Document', 'EMail', 'Profile', 'Storage'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='AD_AUTHORIZATIONACCOUNT') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'AD_AUTHORIZATIONACCOUNT') }}
)

select
    "AD_AUTHORIZATIONACCOUNT_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    "CREATED",
    "CREATEDBY",
    "HELP",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "AD_AUTHORIZATIONACCOUNT_UU",
    "UPDATED",
    "UPDATEDBY",
    "EMAIL",
    "REFRESHTOKEN",
    "EXPIREINSECONDS",
    "AD_AUTHORIZATIONSCOPE",
    "ACCESSTOKENTIMESTAMP",
    case "ISAUTHORIZED" when 'Y' then true when 'N' then false end as "ISAUTHORIZED",
    "AD_AUTHORIZATIONCREDENTIAL_ID",
    case "ISACCESSREVOKED" when 'Y' then true when 'N' then false end as "ISACCESSREVOKED",
    "AD_USER_ID",
    "AD_AUTHORIZATIONSCOPES",
    "ACCESSTOKEN",
    "PREFERRED_USERNAME",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from bronze
```
