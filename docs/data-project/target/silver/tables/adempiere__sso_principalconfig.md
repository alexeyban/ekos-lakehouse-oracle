---
title: "ADEMPIERE__SSO_PRINCIPALCONFIG"
order: 1010
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.022897
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__SSO_PRINCIPALCONFIG

The silver table `silver_ADEMPIERE.SSO_PRINCIPALCONFIG` holds the source table `ADEMPIERE.SSO_PRINCIPALCONFIG` cleaned and typed for use: 20 column(s) checked by 4 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.SSO_PRINCIPALCONFIG](../../../source/data-model/sso/sso_principalconfig.md) |
| Bronze | `bronze_idem_ADEMPIERE.SSO_PRINCIPALCONFIG` |
| Relation | `silver_ADEMPIERE.SSO_PRINCIPALCONFIG` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__SSO_PRINCIPALCONFIG.sql` |
| Materialized | table |
| Key | SSO_PRINCIPALCONFIG_ID |

## Columns

| Column | Type | From source | Transform |
|---|---|---|---|
| `AD_CLIENT_ID` | `bigint` | [ADEMPIERE.SSO_PRINCIPALCONFIG.AD_CLIENT_ID](../../../source/data-model/sso/sso_principalconfig.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | [ADEMPIERE.SSO_PRINCIPALCONFIG.AD_ORG_ID](../../../source/data-model/sso/sso_principalconfig.md) | `latest."ad_org_id"` |
| `CREATED` | `timestamp(6)` | [ADEMPIERE.SSO_PRINCIPALCONFIG.CREATED](../../../source/data-model/sso/sso_principalconfig.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | [ADEMPIERE.SSO_PRINCIPALCONFIG.CREATEDBY](../../../source/data-model/sso/sso_principalconfig.md) | `latest."createdby"` |
| `ISACTIVE` | `boolean` | [ADEMPIERE.SSO_PRINCIPALCONFIG.ISACTIVE](../../../source/data-model/sso/sso_principalconfig.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `NAME` | `varchar` | [ADEMPIERE.SSO_PRINCIPALCONFIG.NAME](../../../source/data-model/sso/sso_principalconfig.md) | `latest."name"` |
| `SSO_APPLICATIONCLIENTID` | `varchar` | [ADEMPIERE.SSO_PRINCIPALCONFIG.SSO_APPLICATIONCLIENTID](../../../source/data-model/sso/sso_principalconfig.md) | `latest."sso_applicationclientid"` |
| `SSO_APPLICATIONLOGOUTURL` | `varchar` | [ADEMPIERE.SSO_PRINCIPALCONFIG.SSO_APPLICATIONLOGOUTURL](../../../source/data-model/sso/sso_principalconfig.md) | `latest."sso_applicationlogouturl"` |
| `SSO_APPLICATIONREDIRECTURIS` | `varchar` | [ADEMPIERE.SSO_PRINCIPALCONFIG.SSO_APPLICATIONREDIRECTURIS](../../../source/data-model/sso/sso_principalconfig.md) | `latest."sso_applicationredirecturis"` |
| `SSO_APPLICATIONSECRETKEY` | `varchar` | [ADEMPIERE.SSO_PRINCIPALCONFIG.SSO_APPLICATIONSECRETKEY](../../../source/data-model/sso/sso_principalconfig.md) | `latest."sso_applicationsecretkey"` |
| `SSO_AUTHORIZATIONTENANTID` | `varchar` | [ADEMPIERE.SSO_PRINCIPALCONFIG.SSO_AUTHORIZATIONTENANTID](../../../source/data-model/sso/sso_principalconfig.md) | `latest."sso_authorizationtenantid"` |
| `SSO_PRINCIPALCONFIG_ID` | `bigint` | [ADEMPIERE.SSO_PRINCIPALCONFIG.SSO_PRINCIPALCONFIG_ID](../../../source/data-model/sso/sso_principalconfig.md) | `latest."sso_principalconfig_id"` |
| `SSO_PRINCIPALCONFIG_UU` | `varchar` | [ADEMPIERE.SSO_PRINCIPALCONFIG.SSO_PRINCIPALCONFIG_UU](../../../source/data-model/sso/sso_principalconfig.md) | `latest."sso_principalconfig_uu"` |
| `UPDATED` | `timestamp(6)` | [ADEMPIERE.SSO_PRINCIPALCONFIG.UPDATED](../../../source/data-model/sso/sso_principalconfig.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | [ADEMPIERE.SSO_PRINCIPALCONFIG.UPDATEDBY](../../../source/data-model/sso/sso_principalconfig.md) | `latest."updatedby"` |
| `ISDEFAULT` | `boolean` | [ADEMPIERE.SSO_PRINCIPALCONFIG.ISDEFAULT](../../../source/data-model/sso/sso_principalconfig.md) | `CASE latest."isdefault" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `SSO_PROVIDER` | `varchar` | [ADEMPIERE.SSO_PRINCIPALCONFIG.SSO_PROVIDER](../../../source/data-model/sso/sso_principalconfig.md) | `latest."sso_provider"` |
| `SSO_APPLICATIONDISCOVERYURI` | `varchar` | [ADEMPIERE.SSO_PRINCIPALCONFIG.SSO_APPLICATIONDISCOVERYURI](../../../source/data-model/sso/sso_principalconfig.md) | `latest."sso_applicationdiscoveryuri"` |
| `SSO_IDEMPMONITORREDIRECTURIS` | `varchar` | [ADEMPIERE.SSO_PRINCIPALCONFIG.SSO_IDEMPMONITORREDIRECTURIS](../../../source/data-model/sso/sso_principalconfig.md) | `latest."sso_idempmonitorredirecturis"` |
| `SSO_OSGIREDIRECTURIS` | `varchar` | [ADEMPIERE.SSO_PRINCIPALCONFIG.SSO_OSGIREDIRECTURIS](../../../source/data-model/sso/sso_principalconfig.md) | `latest."sso_osgiredirecturis"` |

Tests is given for 2 of 20 rows only: `SSO_PRINCIPALCONFIG_ID` (unique, not_null); `SSO_PROVIDER` (not_null, accepted values `OIDC` OpenID Connect).

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `SSO_PRINCIPALCONFIG_ID` | unique | primary-key | the source's primary key |
| `SSO_PRINCIPALCONFIG_ID` | not_null | not-null | the source column is NOT NULL |
| `SSO_PROVIDER` | not_null | not-null | the source column is NOT NULL |
| `SSO_PROVIDER` | accepted values `OIDC` OpenID Connect | code-list | the application model's list (code-declared; the dictionary can add values) |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='SSO_PRINCIPALCONFIG') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'SSO_PRINCIPALCONFIG') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "SSO_PRINCIPALCONFIG_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    "CREATED",
    "CREATEDBY",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "NAME",
    "SSO_APPLICATIONCLIENTID",
    "SSO_APPLICATIONLOGOUTURL",
    "SSO_APPLICATIONREDIRECTURIS",
    "SSO_APPLICATIONSECRETKEY",
    "SSO_AUTHORIZATIONTENANTID",
    "SSO_PRINCIPALCONFIG_ID",
    "SSO_PRINCIPALCONFIG_UU",
    "UPDATED",
    "UPDATEDBY",
    case "ISDEFAULT" when 'Y' then true when 'N' then false end as "ISDEFAULT",
    "SSO_PROVIDER",
    "SSO_APPLICATIONDISCOVERYURI",
    "SSO_IDEMPMONITORREDIRECTURIS",
    "SSO_OSGIREDIRECTURIS",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
