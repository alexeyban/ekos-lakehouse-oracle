---
title: "ADEMPIERE__SSO_PRINCIPALCONFIG"
order: 1010
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.5c1e64
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__SSO_PRINCIPALCONFIG

|  |  |
|---|---|
| Source | [ADEMPIERE.SSO_PRINCIPALCONFIG](../../../source/tables/adempiere.sso_principalconfig.md) |
| Bronze | `bronze_idem_ADEMPIERE.SSO_PRINCIPALCONFIG` |
| Relation | `silver_ADEMPIERE.SSO_PRINCIPALCONFIG` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__SSO_PRINCIPALCONFIG.sql` |
| Materialized | table |
| Key | SSO_PRINCIPALCONFIG_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `AD_CLIENT_ID` | `bigint` |  |  | [ADEMPIERE.SSO_PRINCIPALCONFIG.AD_CLIENT_ID](../../../source/tables/adempiere.sso_principalconfig.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  |  | [ADEMPIERE.SSO_PRINCIPALCONFIG.AD_ORG_ID](../../../source/tables/adempiere.sso_principalconfig.md) | `latest."ad_org_id"` |
| `CREATED` | `timestamp(6)` |  |  | [ADEMPIERE.SSO_PRINCIPALCONFIG.CREATED](../../../source/tables/adempiere.sso_principalconfig.md) | `latest."created"` |
| `CREATEDBY` | `bigint` |  |  | [ADEMPIERE.SSO_PRINCIPALCONFIG.CREATEDBY](../../../source/tables/adempiere.sso_principalconfig.md) | `latest."createdby"` |
| `ISACTIVE` | `boolean` |  |  | [ADEMPIERE.SSO_PRINCIPALCONFIG.ISACTIVE](../../../source/tables/adempiere.sso_principalconfig.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `NAME` | `varchar` |  |  | [ADEMPIERE.SSO_PRINCIPALCONFIG.NAME](../../../source/tables/adempiere.sso_principalconfig.md) | `latest."name"` |
| `SSO_APPLICATIONCLIENTID` | `varchar` |  |  | [ADEMPIERE.SSO_PRINCIPALCONFIG.SSO_APPLICATIONCLIENTID](../../../source/tables/adempiere.sso_principalconfig.md) | `latest."sso_applicationclientid"` |
| `SSO_APPLICATIONLOGOUTURL` | `varchar` |  |  | [ADEMPIERE.SSO_PRINCIPALCONFIG.SSO_APPLICATIONLOGOUTURL](../../../source/tables/adempiere.sso_principalconfig.md) | `latest."sso_applicationlogouturl"` |
| `SSO_APPLICATIONREDIRECTURIS` | `varchar` |  |  | [ADEMPIERE.SSO_PRINCIPALCONFIG.SSO_APPLICATIONREDIRECTURIS](../../../source/tables/adempiere.sso_principalconfig.md) | `latest."sso_applicationredirecturis"` |
| `SSO_APPLICATIONSECRETKEY` | `varchar` |  |  | [ADEMPIERE.SSO_PRINCIPALCONFIG.SSO_APPLICATIONSECRETKEY](../../../source/tables/adempiere.sso_principalconfig.md) | `latest."sso_applicationsecretkey"` |
| `SSO_AUTHORIZATIONTENANTID` | `varchar` |  |  | [ADEMPIERE.SSO_PRINCIPALCONFIG.SSO_AUTHORIZATIONTENANTID](../../../source/tables/adempiere.sso_principalconfig.md) | `latest."sso_authorizationtenantid"` |
| `SSO_PRINCIPALCONFIG_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.SSO_PRINCIPALCONFIG.SSO_PRINCIPALCONFIG_ID](../../../source/tables/adempiere.sso_principalconfig.md) | `latest."sso_principalconfig_id"` |
| `SSO_PRINCIPALCONFIG_UU` | `varchar` |  |  | [ADEMPIERE.SSO_PRINCIPALCONFIG.SSO_PRINCIPALCONFIG_UU](../../../source/tables/adempiere.sso_principalconfig.md) | `latest."sso_principalconfig_uu"` |
| `UPDATED` | `timestamp(6)` |  |  | [ADEMPIERE.SSO_PRINCIPALCONFIG.UPDATED](../../../source/tables/adempiere.sso_principalconfig.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` |  |  | [ADEMPIERE.SSO_PRINCIPALCONFIG.UPDATEDBY](../../../source/tables/adempiere.sso_principalconfig.md) | `latest."updatedby"` |
| `ISDEFAULT` | `boolean` |  |  | [ADEMPIERE.SSO_PRINCIPALCONFIG.ISDEFAULT](../../../source/tables/adempiere.sso_principalconfig.md) | `CASE latest."isdefault" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `SSO_PROVIDER` | `varchar` |  | not_null, accepted_values ['OIDC'] | [ADEMPIERE.SSO_PRINCIPALCONFIG.SSO_PROVIDER](../../../source/tables/adempiere.sso_principalconfig.md) | `latest."sso_provider"` |
| `SSO_APPLICATIONDISCOVERYURI` | `varchar` |  |  | [ADEMPIERE.SSO_PRINCIPALCONFIG.SSO_APPLICATIONDISCOVERYURI](../../../source/tables/adempiere.sso_principalconfig.md) | `latest."sso_applicationdiscoveryuri"` |
| `SSO_IDEMPMONITORREDIRECTURIS` | `varchar` |  |  | [ADEMPIERE.SSO_PRINCIPALCONFIG.SSO_IDEMPMONITORREDIRECTURIS](../../../source/tables/adempiere.sso_principalconfig.md) | `latest."sso_idempmonitorredirecturis"` |
| `SSO_OSGIREDIRECTURIS` | `varchar` |  |  | [ADEMPIERE.SSO_PRINCIPALCONFIG.SSO_OSGIREDIRECTURIS](../../../source/tables/adempiere.sso_principalconfig.md) | `latest."sso_osgiredirecturis"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `SSO_PRINCIPALCONFIG_ID` | unique | primary-key | the source's primary key | — |
| `SSO_PRINCIPALCONFIG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `SSO_PROVIDER` | not_null | not-null | the source column is NOT NULL | — |
| `SSO_PROVIDER` | accepted_values ['OIDC'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |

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
