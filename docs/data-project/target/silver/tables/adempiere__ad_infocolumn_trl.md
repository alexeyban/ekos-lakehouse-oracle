---
title: "ADEMPIERE__AD_INFOCOLUMN_TRL"
order: 256
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.dfc038
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__AD_INFOCOLUMN_TRL

The silver table `silver_ADEMPIERE.AD_INFOCOLUMN_TRL` holds the source table `ADEMPIERE.AD_INFOCOLUMN_TRL` cleaned and typed for use: 16 column(s) checked by 14 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.AD_INFOCOLUMN_TRL](../../../source/data-model/ad/ad_infocolumn_trl.md) |
| Bronze | `bronze_idem_ADEMPIERE.AD_INFOCOLUMN_TRL` |
| Relation | `silver_ADEMPIERE.AD_INFOCOLUMN_TRL` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__AD_INFOCOLUMN_TRL.sql` |
| Materialized | table |
| Key | AD_INFOCOLUMN_ID, AD_LANGUAGE |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `AD_INFOCOLUMN_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_INFOCOLUMN."AD_INFOCOLUMN_ID" | [ADEMPIERE.AD_INFOCOLUMN_TRL.AD_INFOCOLUMN_ID](../../../source/data-model/ad/ad_infocolumn_trl.md) | `latest."ad_infocolumn_id"` |
| `AD_LANGUAGE` | `varchar` | not_null, relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE" | [ADEMPIERE.AD_INFOCOLUMN_TRL.AD_LANGUAGE](../../../source/data-model/ad/ad_infocolumn_trl.md) | `latest."ad_language"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.AD_INFOCOLUMN_TRL.AD_CLIENT_ID](../../../source/data-model/ad/ad_infocolumn_trl.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.AD_INFOCOLUMN_TRL.AD_ORG_ID](../../../source/data-model/ad/ad_infocolumn_trl.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.AD_INFOCOLUMN_TRL.ISACTIVE](../../../source/data-model/ad/ad_infocolumn_trl.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_INFOCOLUMN_TRL.CREATED](../../../source/data-model/ad/ad_infocolumn_trl.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.AD_INFOCOLUMN_TRL.CREATEDBY](../../../source/data-model/ad/ad_infocolumn_trl.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_INFOCOLUMN_TRL.UPDATED](../../../source/data-model/ad/ad_infocolumn_trl.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.AD_INFOCOLUMN_TRL.UPDATEDBY](../../../source/data-model/ad/ad_infocolumn_trl.md) | `latest."updatedby"` |
| `ISTRANSLATED` | `boolean` | not_null | [ADEMPIERE.AD_INFOCOLUMN_TRL.ISTRANSLATED](../../../source/data-model/ad/ad_infocolumn_trl.md) | `CASE latest."istranslated" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `NAME` | `varchar` | not_null | [ADEMPIERE.AD_INFOCOLUMN_TRL.NAME](../../../source/data-model/ad/ad_infocolumn_trl.md) | `latest."name"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.AD_INFOCOLUMN_TRL.DESCRIPTION](../../../source/data-model/ad/ad_infocolumn_trl.md) | `latest."description"` |
| `HELP` | `varchar` |  | [ADEMPIERE.AD_INFOCOLUMN_TRL.HELP](../../../source/data-model/ad/ad_infocolumn_trl.md) | `latest."help"` |
| `AD_INFOCOLUMN_TRL_UU` | `varchar` |  | [ADEMPIERE.AD_INFOCOLUMN_TRL.AD_INFOCOLUMN_TRL_UU](../../../source/data-model/ad/ad_infocolumn_trl.md) | `latest."ad_infocolumn_trl_uu"` |
| `PLACEHOLDER` | `varchar` |  | [ADEMPIERE.AD_INFOCOLUMN_TRL.PLACEHOLDER](../../../source/data-model/ad/ad_infocolumn_trl.md) | `latest."placeholder"` |
| `PLACEHOLDER2` | `varchar` |  | [ADEMPIERE.AD_INFOCOLUMN_TRL.PLACEHOLDER2](../../../source/data-model/ad/ad_infocolumn_trl.md) | `latest."placeholder2"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| _model_ | unique combination (AD_INFOCOLUMN_ID, AD_LANGUAGE) | primary-key | the source's primary key |
| `AD_INFOCOLUMN_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_INFOCOLUMN_ID` | relationships → ADEMPIERE__AD_INFOCOLUMN."AD_INFOCOLUMN_ID" | foreign-key | foreign key ADINFOCOLUMN_ADINFOCOLUMNTRL |
| `AD_LANGUAGE` | not_null | not-null | the source column is NOT NULL |
| `AD_LANGUAGE` | relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE" | foreign-key | foreign key ADLANGUAGE_ADINFOCOLUMNTRL |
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
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='AD_INFOCOLUMN_TRL') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'AD_INFOCOLUMN_TRL') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "AD_INFOCOLUMN_ID", "AD_LANGUAGE"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "AD_INFOCOLUMN_ID",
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
    "DESCRIPTION",
    "HELP",
    "AD_INFOCOLUMN_TRL_UU",
    "PLACEHOLDER",
    "PLACEHOLDER2",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
