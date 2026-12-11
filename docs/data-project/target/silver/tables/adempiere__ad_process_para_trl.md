---
title: "ADEMPIERE__AD_PROCESS_PARA_TRL"
order: 323
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.95e97e
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__AD_PROCESS_PARA_TRL

|  |  |
|---|---|
| Source | [ADEMPIERE.AD_PROCESS_PARA_TRL](../../../source/tables/adempiere.ad_process_para_trl.md) |
| Bronze | `bronze_idem_ADEMPIERE.AD_PROCESS_PARA_TRL` |
| Relation | `silver_ADEMPIERE.AD_PROCESS_PARA_TRL` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__AD_PROCESS_PARA_TRL.sql` |
| Materialized | table |
| Key | AD_PROCESS_PARA_ID, AD_LANGUAGE |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `AD_PROCESS_PARA_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__AD_PROCESS_PARA."AD_PROCESS_PARA_ID" | [ADEMPIERE.AD_PROCESS_PARA_TRL.AD_PROCESS_PARA_ID](../../../source/tables/adempiere.ad_process_para_trl.md) | `bronze."ad_process_para_id"` |
| `AD_LANGUAGE` | `varchar` |  | not_null, relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE" | [ADEMPIERE.AD_PROCESS_PARA_TRL.AD_LANGUAGE](../../../source/tables/adempiere.ad_process_para_trl.md) | `bronze."ad_language"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.AD_PROCESS_PARA_TRL.AD_CLIENT_ID](../../../source/tables/adempiere.ad_process_para_trl.md) | `bronze."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.AD_PROCESS_PARA_TRL.AD_ORG_ID](../../../source/tables/adempiere.ad_process_para_trl.md) | `bronze."ad_org_id"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.AD_PROCESS_PARA_TRL.ISACTIVE](../../../source/tables/adempiere.ad_process_para_trl.md) | `CASE bronze."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.AD_PROCESS_PARA_TRL.CREATED](../../../source/tables/adempiere.ad_process_para_trl.md) | `bronze."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.AD_PROCESS_PARA_TRL.CREATEDBY](../../../source/tables/adempiere.ad_process_para_trl.md) | `bronze."createdby"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.AD_PROCESS_PARA_TRL.UPDATED](../../../source/tables/adempiere.ad_process_para_trl.md) | `bronze."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.AD_PROCESS_PARA_TRL.UPDATEDBY](../../../source/tables/adempiere.ad_process_para_trl.md) | `bronze."updatedby"` |
| `NAME` | `varchar` |  | not_null | [ADEMPIERE.AD_PROCESS_PARA_TRL.NAME](../../../source/tables/adempiere.ad_process_para_trl.md) | `bronze."name"` |
| `DESCRIPTION` | `varchar` |  |  | [ADEMPIERE.AD_PROCESS_PARA_TRL.DESCRIPTION](../../../source/tables/adempiere.ad_process_para_trl.md) | `bronze."description"` |
| `HELP` | `varchar` |  |  | [ADEMPIERE.AD_PROCESS_PARA_TRL.HELP](../../../source/tables/adempiere.ad_process_para_trl.md) | `bronze."help"` |
| `ISTRANSLATED` | `boolean` |  | not_null | [ADEMPIERE.AD_PROCESS_PARA_TRL.ISTRANSLATED](../../../source/tables/adempiere.ad_process_para_trl.md) | `CASE bronze."istranslated" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `AD_PROCESS_PARA_TRL_UU` | `varchar` |  |  | [ADEMPIERE.AD_PROCESS_PARA_TRL.AD_PROCESS_PARA_TRL_UU](../../../source/tables/adempiere.ad_process_para_trl.md) | `bronze."ad_process_para_trl_uu"` |
| `PLACEHOLDER` | `varchar` |  |  | [ADEMPIERE.AD_PROCESS_PARA_TRL.PLACEHOLDER](../../../source/tables/adempiere.ad_process_para_trl.md) | `bronze."placeholder"` |
| `PLACEHOLDER2` | `varchar` |  |  | [ADEMPIERE.AD_PROCESS_PARA_TRL.PLACEHOLDER2](../../../source/tables/adempiere.ad_process_para_trl.md) | `bronze."placeholder2"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| _model_ | unique combination (AD_PROCESS_PARA_ID, AD_LANGUAGE) | primary-key | the source's primary key | — |
| `AD_PROCESS_PARA_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_PROCESS_PARA_ID` | relationships → ADEMPIERE__AD_PROCESS_PARA."AD_PROCESS_PARA_ID" | foreign-key | foreign key ADPROCPARA_ADPROCPARATRL | — |
| `AD_LANGUAGE` | not_null | not-null | the source column is NOT NULL | — |
| `AD_LANGUAGE` | relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE" | foreign-key | foreign key ADLANGUAGE_ADPROCESSPARATRL | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `NAME` | not_null | not-null | the source column is NOT NULL | — |
| `ISTRANSLATED` | not_null | not-null | the source column is NOT NULL | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='AD_PROCESS_PARA_TRL') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'AD_PROCESS_PARA_TRL') }}
)

select
    "AD_PROCESS_PARA_ID",
    "AD_LANGUAGE",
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
    case "ISTRANSLATED" when 'Y' then true when 'N' then false end as "ISTRANSLATED",
    "AD_PROCESS_PARA_TRL_UU",
    "PLACEHOLDER",
    "PLACEHOLDER2",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from bronze
```
