---
title: "ADEMPIERE__AD_HOUSEKEEPING"
order: 248
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.5d4d5f
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__AD_HOUSEKEEPING

The silver table `silver_ADEMPIERE.AD_HOUSEKEEPING` holds the source table `ADEMPIERE.AD_HOUSEKEEPING` cleaned and typed for use: 22 column(s) checked by 12 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.AD_HOUSEKEEPING](../../../source/data-model/ad/ad_housekeeping.md) |
| Bronze | `bronze_idem_ADEMPIERE.AD_HOUSEKEEPING` |
| Relation | `silver_ADEMPIERE.AD_HOUSEKEEPING` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__AD_HOUSEKEEPING.sql` |
| Materialized | table |
| Key | AD_HOUSEKEEPING_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.AD_HOUSEKEEPING.AD_CLIENT_ID](../../../source/data-model/ad/ad_housekeeping.md) | `latest."ad_client_id"` |
| `AD_HOUSEKEEPING_ID` | `bigint` | unique, not_null | [ADEMPIERE.AD_HOUSEKEEPING.AD_HOUSEKEEPING_ID](../../../source/data-model/ad/ad_housekeeping.md) | `latest."ad_housekeeping_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.AD_HOUSEKEEPING.AD_ORG_ID](../../../source/data-model/ad/ad_housekeeping.md) | `latest."ad_org_id"` |
| `AD_TABLE_ID` | `bigint` | relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID" | [ADEMPIERE.AD_HOUSEKEEPING.AD_TABLE_ID](../../../source/data-model/ad/ad_housekeeping.md) | `latest."ad_table_id"` |
| `BACKUPFOLDER` | `varchar` |  | [ADEMPIERE.AD_HOUSEKEEPING.BACKUPFOLDER](../../../source/data-model/ad/ad_housekeeping.md) | `latest."backupfolder"` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_HOUSEKEEPING.CREATED](../../../source/data-model/ad/ad_housekeeping.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.AD_HOUSEKEEPING.CREATEDBY](../../../source/data-model/ad/ad_housekeeping.md) | `latest."createdby"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.AD_HOUSEKEEPING.DESCRIPTION](../../../source/data-model/ad/ad_housekeeping.md) | `latest."description"` |
| `HELP` | `varchar` |  | [ADEMPIERE.AD_HOUSEKEEPING.HELP](../../../source/data-model/ad/ad_housekeeping.md) | `latest."help"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.AD_HOUSEKEEPING.ISACTIVE](../../../source/data-model/ad/ad_housekeeping.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISEXPORTXMLBACKUP` | `boolean` |  | [ADEMPIERE.AD_HOUSEKEEPING.ISEXPORTXMLBACKUP](../../../source/data-model/ad/ad_housekeeping.md) | `CASE latest."isexportxmlbackup" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISSAVEINHISTORIC` | `boolean` |  | [ADEMPIERE.AD_HOUSEKEEPING.ISSAVEINHISTORIC](../../../source/data-model/ad/ad_housekeeping.md) | `CASE latest."issaveinhistoric" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `LASTDELETED` | `bigint` |  | [ADEMPIERE.AD_HOUSEKEEPING.LASTDELETED](../../../source/data-model/ad/ad_housekeeping.md) | `latest."lastdeleted"` |
| `LASTRUN` | `timestamp(6)` |  | [ADEMPIERE.AD_HOUSEKEEPING.LASTRUN](../../../source/data-model/ad/ad_housekeeping.md) | `latest."lastrun"` |
| `NAME` | `varchar` | not_null | [ADEMPIERE.AD_HOUSEKEEPING.NAME](../../../source/data-model/ad/ad_housekeeping.md) | `latest."name"` |
| `PROCESSING` | `boolean` |  | [ADEMPIERE.AD_HOUSEKEEPING.PROCESSING](../../../source/data-model/ad/ad_housekeeping.md) | `CASE latest."processing" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_HOUSEKEEPING.UPDATED](../../../source/data-model/ad/ad_housekeeping.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.AD_HOUSEKEEPING.UPDATEDBY](../../../source/data-model/ad/ad_housekeeping.md) | `latest."updatedby"` |
| `VALUE` | `varchar` | not_null | [ADEMPIERE.AD_HOUSEKEEPING.VALUE](../../../source/data-model/ad/ad_housekeeping.md) | `latest."value"` |
| `WHERECLAUSE` | `varchar` |  | [ADEMPIERE.AD_HOUSEKEEPING.WHERECLAUSE](../../../source/data-model/ad/ad_housekeeping.md) | `latest."whereclause"` |
| `AD_HOUSEKEEPING_UU` | `varchar` |  | [ADEMPIERE.AD_HOUSEKEEPING.AD_HOUSEKEEPING_UU](../../../source/data-model/ad/ad_housekeeping.md) | `latest."ad_housekeeping_uu"` |
| `TABLENAME` | `varchar` |  | [ADEMPIERE.AD_HOUSEKEEPING.TABLENAME](../../../source/data-model/ad/ad_housekeeping.md) | `latest."tablename"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_HOUSEKEEPING_ID` | unique | primary-key | the source's primary key |
| `AD_HOUSEKEEPING_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_TABLE_ID` | relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID" | foreign-key | foreign key ADTABLE_ADHOUSEKEEPING |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `NAME` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `VALUE` | not_null | not-null | the source column is NOT NULL |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='AD_HOUSEKEEPING') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'AD_HOUSEKEEPING') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "AD_HOUSEKEEPING_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "AD_CLIENT_ID",
    "AD_HOUSEKEEPING_ID",
    "AD_ORG_ID",
    "AD_TABLE_ID",
    "BACKUPFOLDER",
    "CREATED",
    "CREATEDBY",
    "DESCRIPTION",
    "HELP",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    case "ISEXPORTXMLBACKUP" when 'Y' then true when 'N' then false end as "ISEXPORTXMLBACKUP",
    case "ISSAVEINHISTORIC" when 'Y' then true when 'N' then false end as "ISSAVEINHISTORIC",
    "LASTDELETED",
    "LASTRUN",
    "NAME",
    case "PROCESSING" when 'Y' then true when 'N' then false end as "PROCESSING",
    "UPDATED",
    "UPDATEDBY",
    "VALUE",
    "WHERECLAUSE",
    "AD_HOUSEKEEPING_UU",
    "TABLENAME",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
