---
title: "ADEMPIERE__AD_MIGRATIONSCRIPT"
order: 278
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.c36552
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__AD_MIGRATIONSCRIPT

The silver table `silver_ADEMPIERE.AD_MIGRATIONSCRIPT` holds the source table `ADEMPIERE.AD_MIGRATIONSCRIPT` cleaned and typed for use: 21 column(s) checked by 16 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.AD_MIGRATIONSCRIPT](../../../source/data-model/ad/ad_migrationscript.md) |
| Bronze | `bronze_idem_ADEMPIERE.AD_MIGRATIONSCRIPT` |
| Relation | `silver_ADEMPIERE.AD_MIGRATIONSCRIPT` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__AD_MIGRATIONSCRIPT.sql` |
| Materialized | table |
| Key | AD_MIGRATIONSCRIPT_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.AD_MIGRATIONSCRIPT.AD_CLIENT_ID](../../../source/data-model/ad/ad_migrationscript.md) | `bronze."ad_client_id"` |
| `AD_MIGRATIONSCRIPT_ID` | `bigint` | unique, not_null | [ADEMPIERE.AD_MIGRATIONSCRIPT.AD_MIGRATIONSCRIPT_ID](../../../source/data-model/ad/ad_migrationscript.md) | `bronze."ad_migrationscript_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.AD_MIGRATIONSCRIPT.AD_ORG_ID](../../../source/data-model/ad/ad_migrationscript.md) | `bronze."ad_org_id"` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_MIGRATIONSCRIPT.CREATED](../../../source/data-model/ad/ad_migrationscript.md) | `bronze."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.AD_MIGRATIONSCRIPT.CREATEDBY](../../../source/data-model/ad/ad_migrationscript.md) | `bronze."createdby"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.AD_MIGRATIONSCRIPT.DESCRIPTION](../../../source/data-model/ad/ad_migrationscript.md) | `bronze."description"` |
| `DEVELOPERNAME` | `varchar` |  | [ADEMPIERE.AD_MIGRATIONSCRIPT.DEVELOPERNAME](../../../source/data-model/ad/ad_migrationscript.md) | `bronze."developername"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.AD_MIGRATIONSCRIPT.ISACTIVE](../../../source/data-model/ad/ad_migrationscript.md) | `CASE bronze."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `NAME` | `varchar` | not_null | [ADEMPIERE.AD_MIGRATIONSCRIPT.NAME](../../../source/data-model/ad/ad_migrationscript.md) | `bronze."name"` |
| `PROJECTNAME` | `varchar` | not_null | [ADEMPIERE.AD_MIGRATIONSCRIPT.PROJECTNAME](../../../source/data-model/ad/ad_migrationscript.md) | `bronze."projectname"` |
| `REFERENCE` | `varchar` |  | [ADEMPIERE.AD_MIGRATIONSCRIPT.REFERENCE](../../../source/data-model/ad/ad_migrationscript.md) | `bronze."reference"` |
| `RELEASENO` | `varchar` | not_null | [ADEMPIERE.AD_MIGRATIONSCRIPT.RELEASENO](../../../source/data-model/ad/ad_migrationscript.md) | `bronze."releaseno"` |
| `SCRIPTROLL` | `varchar` |  | [ADEMPIERE.AD_MIGRATIONSCRIPT.SCRIPTROLL](../../../source/data-model/ad/ad_migrationscript.md) | `bronze."scriptroll"` |
| `STATUS` | `varchar` | not_null, accepted values `CO` Completed, `ER` Error, `IP` In Progress | [ADEMPIERE.AD_MIGRATIONSCRIPT.STATUS](../../../source/data-model/ad/ad_migrationscript.md) | `bronze."status"` |
| `URL` | `varchar` |  | [ADEMPIERE.AD_MIGRATIONSCRIPT.URL](../../../source/data-model/ad/ad_migrationscript.md) | `bronze."url"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_MIGRATIONSCRIPT.UPDATED](../../../source/data-model/ad/ad_migrationscript.md) | `bronze."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.AD_MIGRATIONSCRIPT.UPDATEDBY](../../../source/data-model/ad/ad_migrationscript.md) | `bronze."updatedby"` |
| `ISAPPLY` | `boolean` | not_null | [ADEMPIERE.AD_MIGRATIONSCRIPT.ISAPPLY](../../../source/data-model/ad/ad_migrationscript.md) | `CASE bronze."isapply" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `FILENAME` | `varchar` | not_null | [ADEMPIERE.AD_MIGRATIONSCRIPT.FILENAME](../../../source/data-model/ad/ad_migrationscript.md) | `bronze."filename"` |
| `SCRIPT` | `varbinary` |  | [ADEMPIERE.AD_MIGRATIONSCRIPT.SCRIPT](../../../source/data-model/ad/ad_migrationscript.md) | `bronze."script"` |
| `AD_MIGRATIONSCRIPT_UU` | `varchar` |  | [ADEMPIERE.AD_MIGRATIONSCRIPT.AD_MIGRATIONSCRIPT_UU](../../../source/data-model/ad/ad_migrationscript.md) | `bronze."ad_migrationscript_uu"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_MIGRATIONSCRIPT_ID` | unique | primary-key | the source's primary key |
| `AD_MIGRATIONSCRIPT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `NAME` | not_null | not-null | the source column is NOT NULL |
| `PROJECTNAME` | not_null | not-null | the source column is NOT NULL |
| `RELEASENO` | not_null | not-null | the source column is NOT NULL |
| `STATUS` | not_null | not-null | the source column is NOT NULL |
| `STATUS` | accepted values `CO` Completed, `ER` Error, `IP` In Progress | code-list | the application model's list (code-declared; the dictionary can add values) |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `ISAPPLY` | not_null | not-null | the source column is NOT NULL |
| `FILENAME` | not_null | not-null | the source column is NOT NULL |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='AD_MIGRATIONSCRIPT') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'AD_MIGRATIONSCRIPT') }}
)

select
    "AD_CLIENT_ID",
    "AD_MIGRATIONSCRIPT_ID",
    "AD_ORG_ID",
    "CREATED",
    "CREATEDBY",
    "DESCRIPTION",
    "DEVELOPERNAME",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "NAME",
    "PROJECTNAME",
    "REFERENCE",
    "RELEASENO",
    "SCRIPTROLL",
    "STATUS",
    "URL",
    "UPDATED",
    "UPDATEDBY",
    case "ISAPPLY" when 'Y' then true when 'N' then false end as "ISAPPLY",
    "FILENAME",
    "SCRIPT",
    "AD_MIGRATIONSCRIPT_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from bronze
```
