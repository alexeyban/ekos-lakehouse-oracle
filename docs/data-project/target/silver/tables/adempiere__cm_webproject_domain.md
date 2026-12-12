---
title: "ADEMPIERE__CM_WEBPROJECT_DOMAIN"
order: 543
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.0554f9
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__CM_WEBPROJECT_DOMAIN

The silver table `silver_ADEMPIERE.CM_WEBPROJECT_DOMAIN` holds the source table `ADEMPIERE.CM_WEBPROJECT_DOMAIN` cleaned and typed for use: 15 column(s) checked by 14 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.CM_WEBPROJECT_DOMAIN](../../../source/data-model/cm/cm_webproject_domain.md) |
| Bronze | `bronze_idem_ADEMPIERE.CM_WEBPROJECT_DOMAIN` |
| Relation | `silver_ADEMPIERE.CM_WEBPROJECT_DOMAIN` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__CM_WEBPROJECT_DOMAIN.sql` |
| Materialized | table |
| Key | CM_WEBPROJECT_DOMAIN_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `CM_WEBPROJECT_DOMAIN_ID` | `bigint` | unique, not_null | [ADEMPIERE.CM_WEBPROJECT_DOMAIN.CM_WEBPROJECT_DOMAIN_ID](../../../source/data-model/cm/cm_webproject_domain.md) | `latest."cm_webproject_domain_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.CM_WEBPROJECT_DOMAIN.AD_CLIENT_ID](../../../source/data-model/cm/cm_webproject_domain.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.CM_WEBPROJECT_DOMAIN.AD_ORG_ID](../../../source/data-model/cm/cm_webproject_domain.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.CM_WEBPROJECT_DOMAIN.ISACTIVE](../../../source/data-model/cm/cm_webproject_domain.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.CM_WEBPROJECT_DOMAIN.CREATED](../../../source/data-model/cm/cm_webproject_domain.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.CM_WEBPROJECT_DOMAIN.CREATEDBY](../../../source/data-model/cm/cm_webproject_domain.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.CM_WEBPROJECT_DOMAIN.UPDATED](../../../source/data-model/cm/cm_webproject_domain.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.CM_WEBPROJECT_DOMAIN.UPDATEDBY](../../../source/data-model/cm/cm_webproject_domain.md) | `latest."updatedby"` |
| `NAME` | `varchar` | not_null | [ADEMPIERE.CM_WEBPROJECT_DOMAIN.NAME](../../../source/data-model/cm/cm_webproject_domain.md) | `latest."name"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.CM_WEBPROJECT_DOMAIN.DESCRIPTION](../../../source/data-model/cm/cm_webproject_domain.md) | `latest."description"` |
| `HELP` | `varchar` |  | [ADEMPIERE.CM_WEBPROJECT_DOMAIN.HELP](../../../source/data-model/cm/cm_webproject_domain.md) | `latest."help"` |
| `CM_WEBPROJECT_ID` | `bigint` | not_null, relationships → ADEMPIERE__CM_WEBPROJECT."CM_WEBPROJECT_ID" | [ADEMPIERE.CM_WEBPROJECT_DOMAIN.CM_WEBPROJECT_ID](../../../source/data-model/cm/cm_webproject_domain.md) | `latest."cm_webproject_id"` |
| `CM_CONTAINER_ID` | `bigint` | relationships → ADEMPIERE__CM_CONTAINER."CM_CONTAINER_ID" | [ADEMPIERE.CM_WEBPROJECT_DOMAIN.CM_CONTAINER_ID](../../../source/data-model/cm/cm_webproject_domain.md) | `latest."cm_container_id"` |
| `FQDN` | `varchar` | not_null | [ADEMPIERE.CM_WEBPROJECT_DOMAIN.FQDN](../../../source/data-model/cm/cm_webproject_domain.md) | `latest."fqdn"` |
| `CM_WEBPROJECT_DOMAIN_UU` | `varchar` |  | [ADEMPIERE.CM_WEBPROJECT_DOMAIN.CM_WEBPROJECT_DOMAIN_UU](../../../source/data-model/cm/cm_webproject_domain.md) | `latest."cm_webproject_domain_uu"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `CM_WEBPROJECT_DOMAIN_ID` | unique | primary-key | the source's primary key |
| `CM_WEBPROJECT_DOMAIN_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `NAME` | not_null | not-null | the source column is NOT NULL |
| `CM_WEBPROJECT_ID` | not_null | not-null | the source column is NOT NULL |
| `CM_WEBPROJECT_ID` | relationships → ADEMPIERE__CM_WEBPROJECT."CM_WEBPROJECT_ID" | foreign-key | foreign key CMWEBPROJECT_CMWPDOMAIN |
| `CM_CONTAINER_ID` | relationships → ADEMPIERE__CM_CONTAINER."CM_CONTAINER_ID" | foreign-key | foreign key CMCONTAINER_CMWEBPROJECTDOMAIN |
| `FQDN` | not_null | not-null | the source column is NOT NULL |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='CM_WEBPROJECT_DOMAIN') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'CM_WEBPROJECT_DOMAIN') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "CM_WEBPROJECT_DOMAIN_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "CM_WEBPROJECT_DOMAIN_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "NAME",
    "DESCRIPTION",
    "HELP",
    "CM_WEBPROJECT_ID",
    "CM_CONTAINER_ID",
    "FQDN",
    "CM_WEBPROJECT_DOMAIN_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
