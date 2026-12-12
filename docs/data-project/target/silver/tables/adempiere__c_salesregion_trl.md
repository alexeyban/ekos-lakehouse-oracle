---
title: "ADEMPIERE__C_SALESREGION_TRL"
order: 707
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.92a15b
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__C_SALESREGION_TRL

The silver table `silver_ADEMPIERE.C_SALESREGION_TRL` holds the source table `ADEMPIERE.C_SALESREGION_TRL` cleaned and typed for use: 13 column(s) checked by 18 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.C_SALESREGION_TRL](../../../source/data-model/c/c_salesregion_trl.md) |
| Bronze | `bronze_idem_ADEMPIERE.C_SALESREGION_TRL` |
| Relation | `silver_ADEMPIERE.C_SALESREGION_TRL` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__C_SALESREGION_TRL.sql` |
| Materialized | table |
| Key | AD_LANGUAGE, C_SALESREGION_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `AD_CLIENT_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" | [ADEMPIERE.C_SALESREGION_TRL.AD_CLIENT_ID](../../../source/data-model/c/c_salesregion_trl.md) | `latest."ad_client_id"` |
| `AD_LANGUAGE` | `varchar` | not_null, relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE" | [ADEMPIERE.C_SALESREGION_TRL.AD_LANGUAGE](../../../source/data-model/c/c_salesregion_trl.md) | `latest."ad_language"` |
| `AD_ORG_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | [ADEMPIERE.C_SALESREGION_TRL.AD_ORG_ID](../../../source/data-model/c/c_salesregion_trl.md) | `latest."ad_org_id"` |
| `C_SALESREGION_ID` | `bigint` | not_null, relationships → ADEMPIERE__C_SALESREGION."C_SALESREGION_ID" | [ADEMPIERE.C_SALESREGION_TRL.C_SALESREGION_ID](../../../source/data-model/c/c_salesregion_trl.md) | `latest."c_salesregion_id"` |
| `C_SALESREGION_TRL_UU` | `varchar` |  | [ADEMPIERE.C_SALESREGION_TRL.C_SALESREGION_TRL_UU](../../../source/data-model/c/c_salesregion_trl.md) | `latest."c_salesregion_trl_uu"` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.C_SALESREGION_TRL.CREATED](../../../source/data-model/c/c_salesregion_trl.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null, relationships → ADEMPIERE__AD_USER."AD_USER_ID" | [ADEMPIERE.C_SALESREGION_TRL.CREATEDBY](../../../source/data-model/c/c_salesregion_trl.md) | `latest."createdby"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.C_SALESREGION_TRL.DESCRIPTION](../../../source/data-model/c/c_salesregion_trl.md) | `latest."description"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.C_SALESREGION_TRL.ISACTIVE](../../../source/data-model/c/c_salesregion_trl.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISTRANSLATED` | `boolean` | not_null | [ADEMPIERE.C_SALESREGION_TRL.ISTRANSLATED](../../../source/data-model/c/c_salesregion_trl.md) | `CASE latest."istranslated" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `NAME` | `varchar` | not_null | [ADEMPIERE.C_SALESREGION_TRL.NAME](../../../source/data-model/c/c_salesregion_trl.md) | `latest."name"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.C_SALESREGION_TRL.UPDATED](../../../source/data-model/c/c_salesregion_trl.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null, relationships → ADEMPIERE__AD_USER."AD_USER_ID" | [ADEMPIERE.C_SALESREGION_TRL.UPDATEDBY](../../../source/data-model/c/c_salesregion_trl.md) | `latest."updatedby"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| _model_ | unique combination (AD_LANGUAGE, C_SALESREGION_ID) | primary-key | the source's primary key |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" | foreign-key | foreign key ADCLIENT_CSALESREGIONTRL |
| `AD_LANGUAGE` | not_null | not-null | the source column is NOT NULL |
| `AD_LANGUAGE` | relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE" | foreign-key | foreign key ADLANGUAGE_CSALESREGIONTRL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | foreign-key | foreign key ADORG_CSALESREGIONTRL |
| `C_SALESREGION_ID` | not_null | not-null | the source column is NOT NULL |
| `C_SALESREGION_ID` | relationships → ADEMPIERE__C_SALESREGION."C_SALESREGION_ID" | foreign-key | foreign key CSALESREGION_CSALESREGIONTRL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | foreign-key | foreign key CREATEDBY_CSALESREGIONTRL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `ISTRANSLATED` | not_null | not-null | the source column is NOT NULL |
| `NAME` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | foreign-key | foreign key UPDATEDBY_CSALESREGIONTRL |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='C_SALESREGION_TRL') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'C_SALESREGION_TRL') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "AD_LANGUAGE", "C_SALESREGION_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "AD_CLIENT_ID",
    "AD_LANGUAGE",
    "AD_ORG_ID",
    "C_SALESREGION_ID",
    "C_SALESREGION_TRL_UU",
    "CREATED",
    "CREATEDBY",
    "DESCRIPTION",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    case "ISTRANSLATED" when 'Y' then true when 'N' then false end as "ISTRANSLATED",
    "NAME",
    "UPDATED",
    "UPDATEDBY",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
