---
title: "ADEMPIERE__MFA_REGISTRATION"
order: 803
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.bd3bd0
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__MFA_REGISTRATION

The silver table `silver_ADEMPIERE.MFA_REGISTRATION` holds the source table `ADEMPIERE.MFA_REGISTRATION` cleaned and typed for use: 24 column(s) checked by 15 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.MFA_REGISTRATION](../../../source/data-model/mfa/mfa_registration.md) |
| Bronze | `bronze_idem_ADEMPIERE.MFA_REGISTRATION` |
| Relation | `silver_ADEMPIERE.MFA_REGISTRATION` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__MFA_REGISTRATION.sql` |
| Materialized | table |
| Key | MFA_REGISTRATION_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `MFA_REGISTRATION_ID` | `bigint` | unique, not_null | [ADEMPIERE.MFA_REGISTRATION.MFA_REGISTRATION_ID](../../../source/data-model/mfa/mfa_registration.md) | `bronze."mfa_registration_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.MFA_REGISTRATION.AD_CLIENT_ID](../../../source/data-model/mfa/mfa_registration.md) | `bronze."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.MFA_REGISTRATION.AD_ORG_ID](../../../source/data-model/mfa/mfa_registration.md) | `bronze."ad_org_id"` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.MFA_REGISTRATION.CREATED](../../../source/data-model/mfa/mfa_registration.md) | `bronze."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.MFA_REGISTRATION.CREATEDBY](../../../source/data-model/mfa/mfa_registration.md) | `bronze."createdby"` |
| `NAME` | `varchar` |  | [ADEMPIERE.MFA_REGISTRATION.NAME](../../../source/data-model/mfa/mfa_registration.md) | `bronze."name"` |
| `HELP` | `varchar` |  | [ADEMPIERE.MFA_REGISTRATION.HELP](../../../source/data-model/mfa/mfa_registration.md) | `bronze."help"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.MFA_REGISTRATION.ISACTIVE](../../../source/data-model/mfa/mfa_registration.md) | `CASE bronze."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `MFA_REGISTRATION_UU` | `varchar` |  | [ADEMPIERE.MFA_REGISTRATION.MFA_REGISTRATION_UU](../../../source/data-model/mfa/mfa_registration.md) | `bronze."mfa_registration_uu"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.MFA_REGISTRATION.UPDATED](../../../source/data-model/mfa/mfa_registration.md) | `bronze."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.MFA_REGISTRATION.UPDATEDBY](../../../source/data-model/mfa/mfa_registration.md) | `bronze."updatedby"` |
| `MFA_METHOD_ID` | `bigint` | not_null, relationships → ADEMPIERE__MFA_METHOD."MFA_METHOD_ID" | [ADEMPIERE.MFA_REGISTRATION.MFA_METHOD_ID](../../../source/data-model/mfa/mfa_registration.md) | `bronze."mfa_method_id"` |
| `AD_USER_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_USER."AD_USER_ID" | [ADEMPIERE.MFA_REGISTRATION.AD_USER_ID](../../../source/data-model/mfa/mfa_registration.md) | `bronze."ad_user_id"` |
| `MFASECRET` | `varchar` |  | [ADEMPIERE.MFA_REGISTRATION.MFASECRET](../../../source/data-model/mfa/mfa_registration.md) | `bronze."mfasecret"` |
| `ISVALID` | `boolean` | not_null | [ADEMPIERE.MFA_REGISTRATION.ISVALID](../../../source/data-model/mfa/mfa_registration.md) | `CASE bronze."isvalid" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `MFAVALIDATEDAT` | `timestamp(6)` |  | [ADEMPIERE.MFA_REGISTRATION.MFAVALIDATEDAT](../../../source/data-model/mfa/mfa_registration.md) | `bronze."mfavalidatedat"` |
| `MFAUNREGISTEREDAT` | `timestamp(6)` |  | [ADEMPIERE.MFA_REGISTRATION.MFAUNREGISTEREDAT](../../../source/data-model/mfa/mfa_registration.md) | `bronze."mfaunregisteredat"` |
| `ISUSERMFAPREFERRED` | `boolean` | not_null | [ADEMPIERE.MFA_REGISTRATION.ISUSERMFAPREFERRED](../../../source/data-model/mfa/mfa_registration.md) | `CASE bronze."isusermfapreferred" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `EXPIRATION` | `timestamp(6)` |  | [ADEMPIERE.MFA_REGISTRATION.EXPIRATION](../../../source/data-model/mfa/mfa_registration.md) | `bronze."expiration"` |
| `PARAMETERVALUE` | `varchar` |  | [ADEMPIERE.MFA_REGISTRATION.PARAMETERVALUE](../../../source/data-model/mfa/mfa_registration.md) | `bronze."parametervalue"` |
| `MFALASTSECRET` | `varchar` |  | [ADEMPIERE.MFA_REGISTRATION.MFALASTSECRET](../../../source/data-model/mfa/mfa_registration.md) | `bronze."mfalastsecret"` |
| `LASTSUCCESS` | `timestamp(6)` |  | [ADEMPIERE.MFA_REGISTRATION.LASTSUCCESS](../../../source/data-model/mfa/mfa_registration.md) | `bronze."lastsuccess"` |
| `LASTFAILURE` | `timestamp(6)` |  | [ADEMPIERE.MFA_REGISTRATION.LASTFAILURE](../../../source/data-model/mfa/mfa_registration.md) | `bronze."lastfailure"` |
| `FAILEDLOGINCOUNT` | `bigint` |  | [ADEMPIERE.MFA_REGISTRATION.FAILEDLOGINCOUNT](../../../source/data-model/mfa/mfa_registration.md) | `bronze."failedlogincount"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `MFA_REGISTRATION_ID` | unique | primary-key | the source's primary key |
| `MFA_REGISTRATION_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `MFA_METHOD_ID` | not_null | not-null | the source column is NOT NULL |
| `MFA_METHOD_ID` | relationships → ADEMPIERE__MFA_METHOD."MFA_METHOD_ID" | foreign-key | foreign key MFAMETHOD_MFAREGISTRATION |
| `AD_USER_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_USER_ID` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | foreign-key | foreign key ADUSER_MFAREGISTRATION |
| `ISVALID` | not_null | not-null | the source column is NOT NULL |
| `ISUSERMFAPREFERRED` | not_null | not-null | the source column is NOT NULL |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='MFA_REGISTRATION') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'MFA_REGISTRATION') }}
)

select
    "MFA_REGISTRATION_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    "CREATED",
    "CREATEDBY",
    "NAME",
    "HELP",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "MFA_REGISTRATION_UU",
    "UPDATED",
    "UPDATEDBY",
    "MFA_METHOD_ID",
    "AD_USER_ID",
    "MFASECRET",
    case "ISVALID" when 'Y' then true when 'N' then false end as "ISVALID",
    "MFAVALIDATEDAT",
    "MFAUNREGISTEREDAT",
    case "ISUSERMFAPREFERRED" when 'Y' then true when 'N' then false end as "ISUSERMFAPREFERRED",
    "EXPIRATION",
    "PARAMETERVALUE",
    "MFALASTSECRET",
    "LASTSUCCESS",
    "LASTFAILURE",
    "FAILEDLOGINCOUNT",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from bronze
```
