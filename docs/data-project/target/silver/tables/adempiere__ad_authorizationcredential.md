---
title: "ADEMPIERE__AD_AUTHORIZATIONCREDENTIAL"
order: 210
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.c31300
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__AD_AUTHORIZATIONCREDENTIAL

The silver table `silver_ADEMPIERE.AD_AUTHORIZATIONCREDENTIAL` holds the source table `ADEMPIERE.AD_AUTHORIZATIONCREDENTIAL` cleaned and typed for use: 16 column(s) checked by 17 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.AD_AUTHORIZATIONCREDENTIAL](../../../source/data-model/ad/ad_authorizationcredential.md) |
| Bronze | `bronze_idem_ADEMPIERE.AD_AUTHORIZATIONCREDENTIAL` |
| Relation | `silver_ADEMPIERE.AD_AUTHORIZATIONCREDENTIAL` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__AD_AUTHORIZATIONCREDENTIAL.sql` |
| Materialized | table |
| Key | AD_AUTHORIZATIONCREDENTIAL_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `AD_AUTHORIZATIONCREDENTIAL_ID` | `bigint` | unique, not_null | [ADEMPIERE.AD_AUTHORIZATIONCREDENTIAL.AD_AUTHORIZATIONCREDENTIAL_ID](../../../source/data-model/ad/ad_authorizationcredential.md) | `latest."ad_authorizationcredential_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.AD_AUTHORIZATIONCREDENTIAL.AD_CLIENT_ID](../../../source/data-model/ad/ad_authorizationcredential.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.AD_AUTHORIZATIONCREDENTIAL.AD_ORG_ID](../../../source/data-model/ad/ad_authorizationcredential.md) | `latest."ad_org_id"` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_AUTHORIZATIONCREDENTIAL.CREATED](../../../source/data-model/ad/ad_authorizationcredential.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.AD_AUTHORIZATIONCREDENTIAL.CREATEDBY](../../../source/data-model/ad/ad_authorizationcredential.md) | `latest."createdby"` |
| `HELP` | `varchar` |  | [ADEMPIERE.AD_AUTHORIZATIONCREDENTIAL.HELP](../../../source/data-model/ad/ad_authorizationcredential.md) | `latest."help"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.AD_AUTHORIZATIONCREDENTIAL.ISACTIVE](../../../source/data-model/ad/ad_authorizationcredential.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `AD_AUTHORIZATIONCREDENTIAL_UU` | `varchar` |  | [ADEMPIERE.AD_AUTHORIZATIONCREDENTIAL.AD_AUTHORIZATIONCREDENTIAL_UU](../../../source/data-model/ad/ad_authorizationcredential.md) | `latest."ad_authorizationcredential_uu"` |
| `NAME` | `varchar` | not_null | [ADEMPIERE.AD_AUTHORIZATIONCREDENTIAL.NAME](../../../source/data-model/ad/ad_authorizationcredential.md) | `latest."name"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_AUTHORIZATIONCREDENTIAL.UPDATED](../../../source/data-model/ad/ad_authorizationcredential.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.AD_AUTHORIZATIONCREDENTIAL.UPDATEDBY](../../../source/data-model/ad/ad_authorizationcredential.md) | `latest."updatedby"` |
| `AUTHORIZATIONCLIENTID` | `varchar` | not_null | [ADEMPIERE.AD_AUTHORIZATIONCREDENTIAL.AUTHORIZATIONCLIENTID](../../../source/data-model/ad/ad_authorizationcredential.md) | `latest."authorizationclientid"` |
| `AUTHORIZATIONCLIENTSECRET` | `varchar` | not_null | [ADEMPIERE.AD_AUTHORIZATIONCREDENTIAL.AUTHORIZATIONCLIENTSECRET](../../../source/data-model/ad/ad_authorizationcredential.md) | `latest."authorizationclientsecret"` |
| `AUTHORIZATIONREDIRECTURL` | `varchar` | not_null | [ADEMPIERE.AD_AUTHORIZATIONCREDENTIAL.AUTHORIZATIONREDIRECTURL](../../../source/data-model/ad/ad_authorizationcredential.md) | `latest."authorizationredirecturl"` |
| `AD_AUTHORIZATIONPROVIDER_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_AUTHORIZATIONPROVIDER."AD_AUTHORIZATIONPROVIDER_ID" | [ADEMPIERE.AD_AUTHORIZATIONCREDENTIAL.AD_AUTHORIZATIONPROVIDER_ID](../../../source/data-model/ad/ad_authorizationcredential.md) | `latest."ad_authorizationprovider_id"` |
| `AD_AUTHORIZATIONSCOPELIST` | `varchar` | not_null, accepted values `Calendar` Calendar, `Document` Document, `EMail` EMail, `Profile` Profile, `Storage` Storage | [ADEMPIERE.AD_AUTHORIZATIONCREDENTIAL.AD_AUTHORIZATIONSCOPELIST](../../../source/data-model/ad/ad_authorizationcredential.md) | `latest."ad_authorizationscopelist"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `AD_AUTHORIZATIONCREDENTIAL_ID` | unique | primary-key | the source's primary key |
| `AD_AUTHORIZATIONCREDENTIAL_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `NAME` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `AUTHORIZATIONCLIENTID` | not_null | not-null | the source column is NOT NULL |
| `AUTHORIZATIONCLIENTSECRET` | not_null | not-null | the source column is NOT NULL |
| `AUTHORIZATIONREDIRECTURL` | not_null | not-null | the source column is NOT NULL |
| `AD_AUTHORIZATIONPROVIDER_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_AUTHORIZATIONPROVIDER_ID` | relationships → ADEMPIERE__AD_AUTHORIZATIONPROVIDER."AD_AUTHORIZATIONPROVIDER_ID" | foreign-key | foreign key ADAUTHORIZATIONPROVIDER_ADAUTH |
| `AD_AUTHORIZATIONSCOPELIST` | not_null | not-null | the source column is NOT NULL |
| `AD_AUTHORIZATIONSCOPELIST` | accepted values `Calendar` Calendar, `Document` Document, `EMail` EMail, `Profile` Profile, `Storage` Storage | code-list | the application model's list (code-declared; the dictionary can add values) |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='AD_AUTHORIZATIONCREDENTIAL') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'AD_AUTHORIZATIONCREDENTIAL') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "AD_AUTHORIZATIONCREDENTIAL_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "AD_AUTHORIZATIONCREDENTIAL_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    "CREATED",
    "CREATEDBY",
    "HELP",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "AD_AUTHORIZATIONCREDENTIAL_UU",
    "NAME",
    "UPDATED",
    "UPDATEDBY",
    "AUTHORIZATIONCLIENTID",
    "AUTHORIZATIONCLIENTSECRET",
    "AUTHORIZATIONREDIRECTURL",
    "AD_AUTHORIZATIONPROVIDER_ID",
    "AD_AUTHORIZATIONSCOPELIST",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
