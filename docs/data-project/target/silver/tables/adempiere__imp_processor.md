---
title: "ADEMPIERE__IMP_PROCESSOR"
order: 785
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.949d3f
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__IMP_PROCESSOR

|  |  |
|---|---|
| Source | [ADEMPIERE.IMP_PROCESSOR](../../../source/tables/adempiere.imp_processor.md) |
| Bronze | `bronze_idem_ADEMPIERE.IMP_PROCESSOR` |
| Relation | `silver_ADEMPIERE.IMP_PROCESSOR` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__IMP_PROCESSOR.sql` |
| Materialized | table |
| Key | IMP_PROCESSOR_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `IMP_PROCESSOR_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.IMP_PROCESSOR.IMP_PROCESSOR_ID](../../../source/tables/adempiere.imp_processor.md) | `latest."imp_processor_id"` |
| `IMP_PROCESSOR_TYPE_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__IMP_PROCESSOR_TYPE."IMP_PROCESSOR_TYPE_ID" | [ADEMPIERE.IMP_PROCESSOR.IMP_PROCESSOR_TYPE_ID](../../../source/tables/adempiere.imp_processor.md) | `latest."imp_processor_type_id"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.IMP_PROCESSOR.AD_CLIENT_ID](../../../source/tables/adempiere.imp_processor.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.IMP_PROCESSOR.AD_ORG_ID](../../../source/tables/adempiere.imp_processor.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.IMP_PROCESSOR.ISACTIVE](../../../source/tables/adempiere.imp_processor.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.IMP_PROCESSOR.CREATED](../../../source/tables/adempiere.imp_processor.md) | `latest."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.IMP_PROCESSOR.CREATEDBY](../../../source/tables/adempiere.imp_processor.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.IMP_PROCESSOR.UPDATED](../../../source/tables/adempiere.imp_processor.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.IMP_PROCESSOR.UPDATEDBY](../../../source/tables/adempiere.imp_processor.md) | `latest."updatedby"` |
| `VALUE` | `varchar` |  | not_null | [ADEMPIERE.IMP_PROCESSOR.VALUE](../../../source/tables/adempiere.imp_processor.md) | `latest."value"` |
| `NAME` | `varchar` |  | not_null | [ADEMPIERE.IMP_PROCESSOR.NAME](../../../source/tables/adempiere.imp_processor.md) | `latest."name"` |
| `DESCRIPTION` | `varchar` |  |  | [ADEMPIERE.IMP_PROCESSOR.DESCRIPTION](../../../source/tables/adempiere.imp_processor.md) | `latest."description"` |
| `HELP` | `varchar` |  |  | [ADEMPIERE.IMP_PROCESSOR.HELP](../../../source/tables/adempiere.imp_processor.md) | `latest."help"` |
| `FREQUENCYTYPE` | `varchar` |  | not_null, accepted_values ['D', 'H', 'M'] | [ADEMPIERE.IMP_PROCESSOR.FREQUENCYTYPE](../../../source/tables/adempiere.imp_processor.md) | `latest."frequencytype"` |
| `FREQUENCY` | `bigint` |  | not_null | [ADEMPIERE.IMP_PROCESSOR.FREQUENCY](../../../source/tables/adempiere.imp_processor.md) | `latest."frequency"` |
| `DATELASTRUN` | `timestamp(6)` |  |  | [ADEMPIERE.IMP_PROCESSOR.DATELASTRUN](../../../source/tables/adempiere.imp_processor.md) | `latest."datelastrun"` |
| `DATENEXTRUN` | `timestamp(6)` |  |  | [ADEMPIERE.IMP_PROCESSOR.DATENEXTRUN](../../../source/tables/adempiere.imp_processor.md) | `latest."datenextrun"` |
| `KEEPLOGDAYS` | `bigint` |  | not_null | [ADEMPIERE.IMP_PROCESSOR.KEEPLOGDAYS](../../../source/tables/adempiere.imp_processor.md) | `latest."keeplogdays"` |
| `PROCESSING` | `boolean` |  |  | [ADEMPIERE.IMP_PROCESSOR.PROCESSING](../../../source/tables/adempiere.imp_processor.md) | `CASE latest."processing" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `HOST` | `varchar` |  |  | [ADEMPIERE.IMP_PROCESSOR.HOST](../../../source/tables/adempiere.imp_processor.md) | `latest."host"` |
| `PORT` | `bigint` |  |  | [ADEMPIERE.IMP_PROCESSOR.PORT](../../../source/tables/adempiere.imp_processor.md) | `latest."port"` |
| `ACCOUNT` | `varchar` |  |  | [ADEMPIERE.IMP_PROCESSOR.ACCOUNT](../../../source/tables/adempiere.imp_processor.md) | `latest."account"` |
| `PASSWORDINFO` | `varchar` |  |  | [ADEMPIERE.IMP_PROCESSOR.PASSWORDINFO](../../../source/tables/adempiere.imp_processor.md) | `latest."passwordinfo"` |
| `IMP_PROCESSOR_UU` | `varchar` |  |  | [ADEMPIERE.IMP_PROCESSOR.IMP_PROCESSOR_UU](../../../source/tables/adempiere.imp_processor.md) | `latest."imp_processor_uu"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `IMP_PROCESSOR_ID` | unique | primary-key | the source's primary key | — |
| `IMP_PROCESSOR_ID` | not_null | not-null | the source column is NOT NULL | — |
| `IMP_PROCESSOR_TYPE_ID` | not_null | not-null | the source column is NOT NULL | — |
| `IMP_PROCESSOR_TYPE_ID` | relationships → ADEMPIERE__IMP_PROCESSOR_TYPE."IMP_PROCESSOR_TYPE_ID" | foreign-key | foreign key IMPPROCESSORTYPE_IMPPROCESSOR | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `VALUE` | not_null | not-null | the source column is NOT NULL | — |
| `NAME` | not_null | not-null | the source column is NOT NULL | — |
| `FREQUENCYTYPE` | not_null | not-null | the source column is NOT NULL | — |
| `FREQUENCYTYPE` | accepted_values ['D', 'H', 'M'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `FREQUENCY` | not_null | not-null | the source column is NOT NULL | — |
| `KEEPLOGDAYS` | not_null | not-null | the source column is NOT NULL | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='IMP_PROCESSOR') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'IMP_PROCESSOR') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "IMP_PROCESSOR_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "IMP_PROCESSOR_ID",
    "IMP_PROCESSOR_TYPE_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "VALUE",
    "NAME",
    "DESCRIPTION",
    "HELP",
    "FREQUENCYTYPE",
    "FREQUENCY",
    "DATELASTRUN",
    "DATENEXTRUN",
    "KEEPLOGDAYS",
    case "PROCESSING" when 'Y' then true when 'N' then false end as "PROCESSING",
    "HOST",
    "PORT",
    "ACCOUNT",
    "PASSWORDINFO",
    "IMP_PROCESSOR_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
