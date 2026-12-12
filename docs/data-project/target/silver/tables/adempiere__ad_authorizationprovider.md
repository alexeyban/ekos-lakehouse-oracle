---
title: "ADEMPIERE__AD_AUTHORIZATIONPROVIDER"
order: 211
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.ada4f4
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__AD_AUTHORIZATIONPROVIDER

The silver table `silver_ADEMPIERE.AD_AUTHORIZATIONPROVIDER` holds the source table `ADEMPIERE.AD_AUTHORIZATIONPROVIDER` cleaned and typed for use: 16 column(s) checked by 14 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.AD_AUTHORIZATIONPROVIDER](../../../source/data-model/ad/ad_authorizationprovider.md) |
| Bronze | `bronze_idem_ADEMPIERE.AD_AUTHORIZATIONPROVIDER` |
| Relation | `silver_ADEMPIERE.AD_AUTHORIZATIONPROVIDER` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__AD_AUTHORIZATIONPROVIDER.sql` |
| Materialized | table |
| Key | AD_AUTHORIZATIONPROVIDER_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `AD_AUTHORIZATIONPROVIDER_ID` | `bigint` | unique, not_null | [ADEMPIERE.AD_AUTHORIZATIONPROVIDER.AD_AUTHORIZATIONPROVIDER_ID](../../../source/data-model/ad/ad_authorizationprovider.md) | `latest."ad_authorizationprovider_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.AD_AUTHORIZATIONPROVIDER.AD_CLIENT_ID](../../../source/data-model/ad/ad_authorizationprovider.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.AD_AUTHORIZATIONPROVIDER.AD_ORG_ID](../../../source/data-model/ad/ad_authorizationprovider.md) | `latest."ad_org_id"` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_AUTHORIZATIONPROVIDER.CREATED](../../../source/data-model/ad/ad_authorizationprovider.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.AD_AUTHORIZATIONPROVIDER.CREATEDBY](../../../source/data-model/ad/ad_authorizationprovider.md) | `latest."createdby"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.AD_AUTHORIZATIONPROVIDER.DESCRIPTION](../../../source/data-model/ad/ad_authorizationprovider.md) | `latest."description"` |
| `HELP` | `varchar` |  | [ADEMPIERE.AD_AUTHORIZATIONPROVIDER.HELP](../../../source/data-model/ad/ad_authorizationprovider.md) | `latest."help"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.AD_AUTHORIZATIONPROVIDER.ISACTIVE](../../../source/data-model/ad/ad_authorizationprovider.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `AD_AUTHORIZATIONPROVIDER_UU` | `varchar` |  | [ADEMPIERE.AD_AUTHORIZATIONPROVIDER.AD_AUTHORIZATIONPROVIDER_UU](../../../source/data-model/ad/ad_authorizationprovider.md) | `latest."ad_authorizationprovider_uu"` |
| `NAME` | `varchar` | not_null | [ADEMPIERE.AD_AUTHORIZATIONPROVIDER.NAME](../../../source/data-model/ad/ad_authorizationprovider.md) | `latest."name"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_AUTHORIZATIONPROVIDER.UPDATED](../../../source/data-model/ad/ad_authorizationprovider.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.AD_AUTHORIZATIONPROVIDER.UPDATEDBY](../../../source/data-model/ad/ad_authorizationprovider.md) | `latest."updatedby"` |
| `AUTHORIZATIONENDPOINT` | `varchar` | not_null | [ADEMPIERE.AD_AUTHORIZATIONPROVIDER.AUTHORIZATIONENDPOINT](../../../source/data-model/ad/ad_authorizationprovider.md) | `latest."authorizationendpoint"` |
| `TOKENENDPOINT` | `varchar` | not_null | [ADEMPIERE.AD_AUTHORIZATIONPROVIDER.TOKENENDPOINT](../../../source/data-model/ad/ad_authorizationprovider.md) | `latest."tokenendpoint"` |
| `REVOKEENDPOINT` | `varchar` |  | [ADEMPIERE.AD_AUTHORIZATIONPROVIDER.REVOKEENDPOINT](../../../source/data-model/ad/ad_authorizationprovider.md) | `latest."revokeendpoint"` |
| `AD_AUTHORIZATIONTYPE` | `varchar` | not_null, accepted values `OAuth2` OAuth2, `SAML` SAML (not implemented yet) | [ADEMPIERE.AD_AUTHORIZATIONPROVIDER.AD_AUTHORIZATIONTYPE](../../../source/data-model/ad/ad_authorizationprovider.md) | `latest."ad_authorizationtype"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `AD_AUTHORIZATIONPROVIDER_ID` | unique | primary-key | the source's primary key |
| `AD_AUTHORIZATIONPROVIDER_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `NAME` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `AUTHORIZATIONENDPOINT` | not_null | not-null | the source column is NOT NULL |
| `TOKENENDPOINT` | not_null | not-null | the source column is NOT NULL |
| `AD_AUTHORIZATIONTYPE` | not_null | not-null | the source column is NOT NULL |
| `AD_AUTHORIZATIONTYPE` | accepted values `OAuth2` OAuth2, `SAML` SAML (not implemented yet) | code-list | the application model's list (code-declared; the dictionary can add values) |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='AD_AUTHORIZATIONPROVIDER') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'AD_AUTHORIZATIONPROVIDER') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "AD_AUTHORIZATIONPROVIDER_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "AD_AUTHORIZATIONPROVIDER_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    "CREATED",
    "CREATEDBY",
    "DESCRIPTION",
    "HELP",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "AD_AUTHORIZATIONPROVIDER_UU",
    "NAME",
    "UPDATED",
    "UPDATEDBY",
    "AUTHORIZATIONENDPOINT",
    "TOKENENDPOINT",
    "REVOKEENDPOINT",
    "AD_AUTHORIZATIONTYPE",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
