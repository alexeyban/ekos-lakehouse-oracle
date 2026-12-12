---
title: "ADEMPIERE__CM_CSTAGE_TRL"
order: 533
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.d7a39f
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__CM_CSTAGE_TRL

The silver table `silver_ADEMPIERE.CM_CSTAGE_TRL` holds the source table `ADEMPIERE.CM_CSTAGE_TRL` cleaned and typed for use: 17 column(s) checked by 14 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.CM_CSTAGE_TRL](../../../source/data-model/cm/cm_cstage_trl.md) |
| Bronze | `bronze_idem_ADEMPIERE.CM_CSTAGE_TRL` |
| Relation | `silver_ADEMPIERE.CM_CSTAGE_TRL` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__CM_CSTAGE_TRL.sql` |
| Materialized | table |
| Key | CM_CSTAGE_ID, AD_LANGUAGE |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `CM_CSTAGE_ID` | `bigint` | not_null, relationships → ADEMPIERE__CM_CSTAGE."CM_CSTAGE_ID" | [ADEMPIERE.CM_CSTAGE_TRL.CM_CSTAGE_ID](../../../source/data-model/cm/cm_cstage_trl.md) | `latest."cm_cstage_id"` |
| `AD_LANGUAGE` | `varchar` | not_null, relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE" | [ADEMPIERE.CM_CSTAGE_TRL.AD_LANGUAGE](../../../source/data-model/cm/cm_cstage_trl.md) | `latest."ad_language"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.CM_CSTAGE_TRL.AD_CLIENT_ID](../../../source/data-model/cm/cm_cstage_trl.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.CM_CSTAGE_TRL.AD_ORG_ID](../../../source/data-model/cm/cm_cstage_trl.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.CM_CSTAGE_TRL.ISACTIVE](../../../source/data-model/cm/cm_cstage_trl.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.CM_CSTAGE_TRL.CREATED](../../../source/data-model/cm/cm_cstage_trl.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.CM_CSTAGE_TRL.CREATEDBY](../../../source/data-model/cm/cm_cstage_trl.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.CM_CSTAGE_TRL.UPDATED](../../../source/data-model/cm/cm_cstage_trl.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.CM_CSTAGE_TRL.UPDATEDBY](../../../source/data-model/cm/cm_cstage_trl.md) | `latest."updatedby"` |
| `ISTRANSLATED` | `boolean` | not_null | [ADEMPIERE.CM_CSTAGE_TRL.ISTRANSLATED](../../../source/data-model/cm/cm_cstage_trl.md) | `CASE latest."istranslated" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `NAME` | `varchar` | not_null | [ADEMPIERE.CM_CSTAGE_TRL.NAME](../../../source/data-model/cm/cm_cstage_trl.md) | `latest."name"` |
| `TITLE` | `varchar` |  | [ADEMPIERE.CM_CSTAGE_TRL.TITLE](../../../source/data-model/cm/cm_cstage_trl.md) | `latest."title"` |
| `META_DESCRIPTION` | `varchar` |  | [ADEMPIERE.CM_CSTAGE_TRL.META_DESCRIPTION](../../../source/data-model/cm/cm_cstage_trl.md) | `latest."meta_description"` |
| `META_KEYWORDS` | `varchar` |  | [ADEMPIERE.CM_CSTAGE_TRL.META_KEYWORDS](../../../source/data-model/cm/cm_cstage_trl.md) | `latest."meta_keywords"` |
| `STRUCTUREXML` | `varchar` |  | [ADEMPIERE.CM_CSTAGE_TRL.STRUCTUREXML](../../../source/data-model/cm/cm_cstage_trl.md) | `latest."structurexml"` |
| `CONTAINERXML` | `varchar` |  | [ADEMPIERE.CM_CSTAGE_TRL.CONTAINERXML](../../../source/data-model/cm/cm_cstage_trl.md) | `latest."containerxml"` |
| `CM_CSTAGE_TRL_UU` | `varchar` |  | [ADEMPIERE.CM_CSTAGE_TRL.CM_CSTAGE_TRL_UU](../../../source/data-model/cm/cm_cstage_trl.md) | `latest."cm_cstage_trl_uu"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| _model_ | unique combination (CM_CSTAGE_ID, AD_LANGUAGE) | primary-key | the source's primary key |
| `CM_CSTAGE_ID` | not_null | not-null | the source column is NOT NULL |
| `CM_CSTAGE_ID` | relationships → ADEMPIERE__CM_CSTAGE."CM_CSTAGE_ID" | foreign-key | foreign key CMCSTAGE_CMCSTAGETRL |
| `AD_LANGUAGE` | not_null | not-null | the source column is NOT NULL |
| `AD_LANGUAGE` | relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE" | foreign-key | foreign key ADLANGUAGE_CMCSTAGETRL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `ISTRANSLATED` | not_null | not-null | the source column is NOT NULL |
| `NAME` | not_null | not-null | the source column is NOT NULL |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='CM_CSTAGE_TRL') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'CM_CSTAGE_TRL') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "CM_CSTAGE_ID", "AD_LANGUAGE"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "CM_CSTAGE_ID",
    "AD_LANGUAGE",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    case "ISTRANSLATED" when 'Y' then true when 'N' then false end as "ISTRANSLATED",
    "NAME",
    "TITLE",
    "META_DESCRIPTION",
    "META_KEYWORDS",
    "STRUCTUREXML",
    "CONTAINERXML",
    "CM_CSTAGE_TRL_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
