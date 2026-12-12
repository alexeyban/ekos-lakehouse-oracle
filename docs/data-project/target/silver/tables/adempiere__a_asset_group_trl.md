---
title: "ADEMPIERE__A_ASSET_GROUP_TRL"
order: 466
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.d1a2db
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__A_ASSET_GROUP_TRL

The silver table `silver_ADEMPIERE.A_ASSET_GROUP_TRL` holds the source table `ADEMPIERE.A_ASSET_GROUP_TRL` cleaned and typed for use: 14 column(s) checked by 18 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.A_ASSET_GROUP_TRL](../../../source/data-model/a/a_asset_group_trl.md) |
| Bronze | `bronze_idem_ADEMPIERE.A_ASSET_GROUP_TRL` |
| Relation | `silver_ADEMPIERE.A_ASSET_GROUP_TRL` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__A_ASSET_GROUP_TRL.sql` |
| Materialized | table |
| Key | A_ASSET_GROUP_ID, AD_LANGUAGE |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `A_ASSET_GROUP_ID` | `bigint` | not_null, relationships → ADEMPIERE__A_ASSET_GROUP."A_ASSET_GROUP_ID" | [ADEMPIERE.A_ASSET_GROUP_TRL.A_ASSET_GROUP_ID](../../../source/data-model/a/a_asset_group_trl.md) | `latest."a_asset_group_id"` |
| `A_ASSET_GROUP_TRL_UU` | `varchar` |  | [ADEMPIERE.A_ASSET_GROUP_TRL.A_ASSET_GROUP_TRL_UU](../../../source/data-model/a/a_asset_group_trl.md) | `latest."a_asset_group_trl_uu"` |
| `AD_CLIENT_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" | [ADEMPIERE.A_ASSET_GROUP_TRL.AD_CLIENT_ID](../../../source/data-model/a/a_asset_group_trl.md) | `latest."ad_client_id"` |
| `AD_LANGUAGE` | `varchar` | not_null, relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE" | [ADEMPIERE.A_ASSET_GROUP_TRL.AD_LANGUAGE](../../../source/data-model/a/a_asset_group_trl.md) | `latest."ad_language"` |
| `AD_ORG_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | [ADEMPIERE.A_ASSET_GROUP_TRL.AD_ORG_ID](../../../source/data-model/a/a_asset_group_trl.md) | `latest."ad_org_id"` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.A_ASSET_GROUP_TRL.CREATED](../../../source/data-model/a/a_asset_group_trl.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null, relationships → ADEMPIERE__AD_USER."AD_USER_ID" | [ADEMPIERE.A_ASSET_GROUP_TRL.CREATEDBY](../../../source/data-model/a/a_asset_group_trl.md) | `latest."createdby"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.A_ASSET_GROUP_TRL.DESCRIPTION](../../../source/data-model/a/a_asset_group_trl.md) | `latest."description"` |
| `HELP` | `varchar` |  | [ADEMPIERE.A_ASSET_GROUP_TRL.HELP](../../../source/data-model/a/a_asset_group_trl.md) | `latest."help"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.A_ASSET_GROUP_TRL.ISACTIVE](../../../source/data-model/a/a_asset_group_trl.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISTRANSLATED` | `boolean` | not_null | [ADEMPIERE.A_ASSET_GROUP_TRL.ISTRANSLATED](../../../source/data-model/a/a_asset_group_trl.md) | `CASE latest."istranslated" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `NAME` | `varchar` | not_null | [ADEMPIERE.A_ASSET_GROUP_TRL.NAME](../../../source/data-model/a/a_asset_group_trl.md) | `latest."name"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.A_ASSET_GROUP_TRL.UPDATED](../../../source/data-model/a/a_asset_group_trl.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null, relationships → ADEMPIERE__AD_USER."AD_USER_ID" | [ADEMPIERE.A_ASSET_GROUP_TRL.UPDATEDBY](../../../source/data-model/a/a_asset_group_trl.md) | `latest."updatedby"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| _model_ | unique combination (A_ASSET_GROUP_ID, AD_LANGUAGE) | primary-key | the source's primary key |
| `A_ASSET_GROUP_ID` | not_null | not-null | the source column is NOT NULL |
| `A_ASSET_GROUP_ID` | relationships → ADEMPIERE__A_ASSET_GROUP."A_ASSET_GROUP_ID" | foreign-key | foreign key AASSETGROUP_AASSETGROUPTRL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" | foreign-key | foreign key ADCLIENT_AASSETGROUPTRL |
| `AD_LANGUAGE` | not_null | not-null | the source column is NOT NULL |
| `AD_LANGUAGE` | relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE" | foreign-key | foreign key ADLANGUAGE_AASSETGROUPTRL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | foreign-key | foreign key ADORG_AASSETGROUPTRL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | foreign-key | foreign key CREATEDBY_AASSETGROUPTRL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `ISTRANSLATED` | not_null | not-null | the source column is NOT NULL |
| `NAME` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | foreign-key | foreign key UPDATEDBY_AASSETGROUPTRL |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='A_ASSET_GROUP_TRL') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'A_ASSET_GROUP_TRL') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "A_ASSET_GROUP_ID", "AD_LANGUAGE"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "A_ASSET_GROUP_ID",
    "A_ASSET_GROUP_TRL_UU",
    "AD_CLIENT_ID",
    "AD_LANGUAGE",
    "AD_ORG_ID",
    "CREATED",
    "CREATEDBY",
    "DESCRIPTION",
    "HELP",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    case "ISTRANSLATED" when 'Y' then true when 'N' then false end as "ISTRANSLATED",
    "NAME",
    "UPDATED",
    "UPDATEDBY",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
