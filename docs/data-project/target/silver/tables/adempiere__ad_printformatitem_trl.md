---
title: "ADEMPIERE__AD_PRINTFORMATITEM_TRL"
order: 307
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.b1faf3
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__AD_PRINTFORMATITEM_TRL

The silver table `silver_ADEMPIERE.AD_PRINTFORMATITEM_TRL` holds the source table `ADEMPIERE.AD_PRINTFORMATITEM_TRL` cleaned and typed for use: 14 column(s) checked by 14 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.AD_PRINTFORMATITEM_TRL](../../../source/data-model/ad/ad_printformatitem_trl.md) |
| Bronze | `bronze_idem_ADEMPIERE.AD_PRINTFORMATITEM_TRL` |
| Relation | `silver_ADEMPIERE.AD_PRINTFORMATITEM_TRL` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__AD_PRINTFORMATITEM_TRL.sql` |
| Materialized | table |
| Key | AD_PRINTFORMATITEM_ID, AD_LANGUAGE |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `AD_PRINTFORMATITEM_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_PRINTFORMATITEM."AD_PRINTFORMATITEM_ID" | [ADEMPIERE.AD_PRINTFORMATITEM_TRL.AD_PRINTFORMATITEM_ID](../../../source/data-model/ad/ad_printformatitem_trl.md) | `bronze."ad_printformatitem_id"` |
| `AD_LANGUAGE` | `varchar` | not_null, relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE" | [ADEMPIERE.AD_PRINTFORMATITEM_TRL.AD_LANGUAGE](../../../source/data-model/ad/ad_printformatitem_trl.md) | `bronze."ad_language"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.AD_PRINTFORMATITEM_TRL.AD_CLIENT_ID](../../../source/data-model/ad/ad_printformatitem_trl.md) | `bronze."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.AD_PRINTFORMATITEM_TRL.AD_ORG_ID](../../../source/data-model/ad/ad_printformatitem_trl.md) | `bronze."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.AD_PRINTFORMATITEM_TRL.ISACTIVE](../../../source/data-model/ad/ad_printformatitem_trl.md) | `CASE bronze."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_PRINTFORMATITEM_TRL.CREATED](../../../source/data-model/ad/ad_printformatitem_trl.md) | `bronze."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.AD_PRINTFORMATITEM_TRL.CREATEDBY](../../../source/data-model/ad/ad_printformatitem_trl.md) | `bronze."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_PRINTFORMATITEM_TRL.UPDATED](../../../source/data-model/ad/ad_printformatitem_trl.md) | `bronze."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.AD_PRINTFORMATITEM_TRL.UPDATEDBY](../../../source/data-model/ad/ad_printformatitem_trl.md) | `bronze."updatedby"` |
| `PRINTNAME` | `varchar` |  | [ADEMPIERE.AD_PRINTFORMATITEM_TRL.PRINTNAME](../../../source/data-model/ad/ad_printformatitem_trl.md) | `bronze."printname"` |
| `ISTRANSLATED` | `boolean` | not_null | [ADEMPIERE.AD_PRINTFORMATITEM_TRL.ISTRANSLATED](../../../source/data-model/ad/ad_printformatitem_trl.md) | `CASE bronze."istranslated" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `PRINTNAMESUFFIX` | `varchar` |  | [ADEMPIERE.AD_PRINTFORMATITEM_TRL.PRINTNAMESUFFIX](../../../source/data-model/ad/ad_printformatitem_trl.md) | `bronze."printnamesuffix"` |
| `AD_PRINTFORMATITEM_TRL_UU` | `varchar` |  | [ADEMPIERE.AD_PRINTFORMATITEM_TRL.AD_PRINTFORMATITEM_TRL_UU](../../../source/data-model/ad/ad_printformatitem_trl.md) | `bronze."ad_printformatitem_trl_uu"` |
| `NAME` | `varchar` | not_null | [ADEMPIERE.AD_PRINTFORMATITEM_TRL.NAME](../../../source/data-model/ad/ad_printformatitem_trl.md) | `bronze."name"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| _model_ | unique combination (AD_PRINTFORMATITEM_ID, AD_LANGUAGE) | primary-key | the source's primary key |
| `AD_PRINTFORMATITEM_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_PRINTFORMATITEM_ID` | relationships → ADEMPIERE__AD_PRINTFORMATITEM."AD_PRINTFORMATITEM_ID" | foreign-key | foreign key ADPRINTFORMATITEM_TRL |
| `AD_LANGUAGE` | not_null | not-null | the source column is NOT NULL |
| `AD_LANGUAGE` | relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE" | foreign-key | foreign key ADLANGUAGE_ADPRINTFORMITEMTRL |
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
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='AD_PRINTFORMATITEM_TRL') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'AD_PRINTFORMATITEM_TRL') }}
)

select
    "AD_PRINTFORMATITEM_ID",
    "AD_LANGUAGE",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "PRINTNAME",
    case "ISTRANSLATED" when 'Y' then true when 'N' then false end as "ISTRANSLATED",
    "PRINTNAMESUFFIX",
    "AD_PRINTFORMATITEM_TRL_UU",
    "NAME",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from bronze
```
