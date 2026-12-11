---
title: "ADEMPIERE__C_ACCTPROCESSOR"
order: 547
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.6c7207
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__C_ACCTPROCESSOR

|  |  |
|---|---|
| Source | [ADEMPIERE.C_ACCTPROCESSOR](../../../source/tables/adempiere.c_acctprocessor.md) |
| Bronze | `bronze_idem_ADEMPIERE.C_ACCTPROCESSOR` |
| Relation | `silver_ADEMPIERE.C_ACCTPROCESSOR` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__C_ACCTPROCESSOR.sql` |
| Materialized | table |
| Key | C_ACCTPROCESSOR_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `C_ACCTPROCESSOR_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.C_ACCTPROCESSOR.C_ACCTPROCESSOR_ID](../../../source/tables/adempiere.c_acctprocessor.md) | `latest."c_acctprocessor_id"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.C_ACCTPROCESSOR.AD_CLIENT_ID](../../../source/tables/adempiere.c_acctprocessor.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.C_ACCTPROCESSOR.AD_ORG_ID](../../../source/tables/adempiere.c_acctprocessor.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.C_ACCTPROCESSOR.ISACTIVE](../../../source/tables/adempiere.c_acctprocessor.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.C_ACCTPROCESSOR.CREATED](../../../source/tables/adempiere.c_acctprocessor.md) | `latest."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.C_ACCTPROCESSOR.CREATEDBY](../../../source/tables/adempiere.c_acctprocessor.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.C_ACCTPROCESSOR.UPDATED](../../../source/tables/adempiere.c_acctprocessor.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.C_ACCTPROCESSOR.UPDATEDBY](../../../source/tables/adempiere.c_acctprocessor.md) | `latest."updatedby"` |
| `NAME` | `varchar` |  | not_null | [ADEMPIERE.C_ACCTPROCESSOR.NAME](../../../source/tables/adempiere.c_acctprocessor.md) | `latest."name"` |
| `DESCRIPTION` | `varchar` |  |  | [ADEMPIERE.C_ACCTPROCESSOR.DESCRIPTION](../../../source/tables/adempiere.c_acctprocessor.md) | `latest."description"` |
| `FREQUENCYTYPE` | `varchar` |  |  | [ADEMPIERE.C_ACCTPROCESSOR.FREQUENCYTYPE](../../../source/tables/adempiere.c_acctprocessor.md) | `latest."frequencytype"` |
| `FREQUENCY` | `bigint` |  |  | [ADEMPIERE.C_ACCTPROCESSOR.FREQUENCY](../../../source/tables/adempiere.c_acctprocessor.md) | `latest."frequency"` |
| `DATELASTRUN` | `timestamp(6)` |  |  | [ADEMPIERE.C_ACCTPROCESSOR.DATELASTRUN](../../../source/tables/adempiere.c_acctprocessor.md) | `latest."datelastrun"` |
| `DATENEXTRUN` | `timestamp(6)` |  |  | [ADEMPIERE.C_ACCTPROCESSOR.DATENEXTRUN](../../../source/tables/adempiere.c_acctprocessor.md) | `latest."datenextrun"` |
| `SUPERVISOR_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__AD_USER."AD_USER_ID" | [ADEMPIERE.C_ACCTPROCESSOR.SUPERVISOR_ID](../../../source/tables/adempiere.c_acctprocessor.md) | `latest."supervisor_id"` |
| `KEEPLOGDAYS` | `bigint` |  | not_null | [ADEMPIERE.C_ACCTPROCESSOR.KEEPLOGDAYS](../../../source/tables/adempiere.c_acctprocessor.md) | `latest."keeplogdays"` |
| `PROCESSING` | `boolean` |  |  | [ADEMPIERE.C_ACCTPROCESSOR.PROCESSING](../../../source/tables/adempiere.c_acctprocessor.md) | `CASE latest."processing" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `C_ACCTSCHEMA_ID` | `bigint` |  | relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID" | [ADEMPIERE.C_ACCTPROCESSOR.C_ACCTSCHEMA_ID](../../../source/tables/adempiere.c_acctprocessor.md) | `latest."c_acctschema_id"` |
| `AD_TABLE_ID` | `bigint` |  | relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID" | [ADEMPIERE.C_ACCTPROCESSOR.AD_TABLE_ID](../../../source/tables/adempiere.c_acctprocessor.md) | `latest."ad_table_id"` |
| `C_ACCTPROCESSOR_UU` | `varchar` |  |  | [ADEMPIERE.C_ACCTPROCESSOR.C_ACCTPROCESSOR_UU](../../../source/tables/adempiere.c_acctprocessor.md) | `latest."c_acctprocessor_uu"` |
| `AD_SCHEDULE_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__AD_SCHEDULE."AD_SCHEDULE_ID" | [ADEMPIERE.C_ACCTPROCESSOR.AD_SCHEDULE_ID](../../../source/tables/adempiere.c_acctprocessor.md) | `latest."ad_schedule_id"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `C_ACCTPROCESSOR_ID` | unique | primary-key | the source's primary key | — |
| `C_ACCTPROCESSOR_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `NAME` | not_null | not-null | the source column is NOT NULL | — |
| `SUPERVISOR_ID` | not_null | not-null | the source column is NOT NULL | — |
| `SUPERVISOR_ID` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | foreign-key | foreign key ADUSER_CACCTPROCESSOR | — |
| `KEEPLOGDAYS` | not_null | not-null | the source column is NOT NULL | — |
| `C_ACCTSCHEMA_ID` | relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID" | foreign-key | foreign key CACCTSCHEMA_CACCTPROCESSOR | — |
| `AD_TABLE_ID` | relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID" | foreign-key | foreign key ADTABLE_CACCTPROCESSOR | — |
| `AD_SCHEDULE_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_SCHEDULE_ID` | relationships → ADEMPIERE__AD_SCHEDULE."AD_SCHEDULE_ID" | foreign-key | foreign key ADSCHEDULE_CACCTPROCESSOR | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='C_ACCTPROCESSOR') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'C_ACCTPROCESSOR') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "C_ACCTPROCESSOR_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "C_ACCTPROCESSOR_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "NAME",
    "DESCRIPTION",
    "FREQUENCYTYPE",
    "FREQUENCY",
    "DATELASTRUN",
    "DATENEXTRUN",
    "SUPERVISOR_ID",
    "KEEPLOGDAYS",
    case "PROCESSING" when 'Y' then true when 'N' then false end as "PROCESSING",
    "C_ACCTSCHEMA_ID",
    "AD_TABLE_ID",
    "C_ACCTPROCESSOR_UU",
    "AD_SCHEDULE_ID",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
