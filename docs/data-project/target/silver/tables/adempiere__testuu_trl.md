---
title: "ADEMPIERE__TESTUU_TRL"
order: 1024
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.02bd71
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__TESTUU_TRL

The silver table `silver_ADEMPIERE.TESTUU_TRL` holds the source table `ADEMPIERE.TESTUU_TRL` cleaned and typed for use: 14 column(s) checked by 18 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.TESTUU_TRL](../../../source/data-model/testuu/testuu_trl.md) |
| Bronze | `bronze_idem_ADEMPIERE.TESTUU_TRL` |
| Relation | `silver_ADEMPIERE.TESTUU_TRL` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__TESTUU_TRL.sql` |
| Materialized | table |
| Key | AD_LANGUAGE, TESTUU_UU |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `AD_CLIENT_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" | [ADEMPIERE.TESTUU_TRL.AD_CLIENT_ID](../../../source/data-model/testuu/testuu_trl.md) | `latest."ad_client_id"` |
| `AD_LANGUAGE` | `varchar` | not_null, relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE" | [ADEMPIERE.TESTUU_TRL.AD_LANGUAGE](../../../source/data-model/testuu/testuu_trl.md) | `latest."ad_language"` |
| `AD_ORG_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | [ADEMPIERE.TESTUU_TRL.AD_ORG_ID](../../../source/data-model/testuu/testuu_trl.md) | `latest."ad_org_id"` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.TESTUU_TRL.CREATED](../../../source/data-model/testuu/testuu_trl.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null, relationships → ADEMPIERE__AD_USER."AD_USER_ID" | [ADEMPIERE.TESTUU_TRL.CREATEDBY](../../../source/data-model/testuu/testuu_trl.md) | `latest."createdby"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.TESTUU_TRL.DESCRIPTION](../../../source/data-model/testuu/testuu_trl.md) | `latest."description"` |
| `HELP` | `varchar` |  | [ADEMPIERE.TESTUU_TRL.HELP](../../../source/data-model/testuu/testuu_trl.md) | `latest."help"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.TESTUU_TRL.ISACTIVE](../../../source/data-model/testuu/testuu_trl.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISTRANSLATED` | `boolean` | not_null | [ADEMPIERE.TESTUU_TRL.ISTRANSLATED](../../../source/data-model/testuu/testuu_trl.md) | `CASE latest."istranslated" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `NAME` | `varchar` | not_null | [ADEMPIERE.TESTUU_TRL.NAME](../../../source/data-model/testuu/testuu_trl.md) | `latest."name"` |
| `TESTUU_TRL_UU` | `varchar` |  | [ADEMPIERE.TESTUU_TRL.TESTUU_TRL_UU](../../../source/data-model/testuu/testuu_trl.md) | `latest."testuu_trl_uu"` |
| `TESTUU_UU` | `varchar` | not_null, relationships → ADEMPIERE__TESTUU."TESTUU_UU" | [ADEMPIERE.TESTUU_TRL.TESTUU_UU](../../../source/data-model/testuu/testuu_trl.md) | `latest."testuu_uu"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.TESTUU_TRL.UPDATED](../../../source/data-model/testuu/testuu_trl.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null, relationships → ADEMPIERE__AD_USER."AD_USER_ID" | [ADEMPIERE.TESTUU_TRL.UPDATEDBY](../../../source/data-model/testuu/testuu_trl.md) | `latest."updatedby"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| _model_ | unique combination (AD_LANGUAGE, TESTUU_UU) | primary-key | the source's primary key |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" | foreign-key | foreign key ADCLIENT_TESTUUTRL |
| `AD_LANGUAGE` | not_null | not-null | the source column is NOT NULL |
| `AD_LANGUAGE` | relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE" | foreign-key | foreign key ADLANGUAGE_TESTUUTRL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | foreign-key | foreign key ADORG_TESTUUTRL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | foreign-key | foreign key CREATEDBY_TESTUUTRL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `ISTRANSLATED` | not_null | not-null | the source column is NOT NULL |
| `NAME` | not_null | not-null | the source column is NOT NULL |
| `TESTUU_UU` | not_null | not-null | the source column is NOT NULL |
| `TESTUU_UU` | relationships → ADEMPIERE__TESTUU."TESTUU_UU" | foreign-key | foreign key TESTUUUU_TESTUUTRL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | foreign-key | foreign key UPDATEDBY_TESTUUTRL |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='TESTUU_TRL') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'TESTUU_TRL') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "AD_LANGUAGE", "TESTUU_UU"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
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
    "TESTUU_TRL_UU",
    "TESTUU_UU",
    "UPDATED",
    "UPDATEDBY",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
