---
title: "ADEMPIERE__AD_ARCHIVE"
order: 204
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.0d2e2e
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__AD_ARCHIVE

The silver table `silver_ADEMPIERE.AD_ARCHIVE` holds the source table `ADEMPIERE.AD_ARCHIVE` cleaned and typed for use: 20 column(s) checked by 15 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.AD_ARCHIVE](../../../source/data-model/ad/ad_archive.md) |
| Bronze | `bronze_idem_ADEMPIERE.AD_ARCHIVE` |
| Relation | `silver_ADEMPIERE.AD_ARCHIVE` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__AD_ARCHIVE.sql` |
| Materialized | table |
| Key | AD_ARCHIVE_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `AD_ARCHIVE_ID` | `bigint` | unique, not_null | [ADEMPIERE.AD_ARCHIVE.AD_ARCHIVE_ID](../../../source/data-model/ad/ad_archive.md) | `latest."ad_archive_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.AD_ARCHIVE.AD_CLIENT_ID](../../../source/data-model/ad/ad_archive.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.AD_ARCHIVE.AD_ORG_ID](../../../source/data-model/ad/ad_archive.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.AD_ARCHIVE.ISACTIVE](../../../source/data-model/ad/ad_archive.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_ARCHIVE.CREATED](../../../source/data-model/ad/ad_archive.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.AD_ARCHIVE.CREATEDBY](../../../source/data-model/ad/ad_archive.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_ARCHIVE.UPDATED](../../../source/data-model/ad/ad_archive.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.AD_ARCHIVE.UPDATEDBY](../../../source/data-model/ad/ad_archive.md) | `latest."updatedby"` |
| `NAME` | `varchar` | not_null | [ADEMPIERE.AD_ARCHIVE.NAME](../../../source/data-model/ad/ad_archive.md) | `latest."name"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.AD_ARCHIVE.DESCRIPTION](../../../source/data-model/ad/ad_archive.md) | `latest."description"` |
| `HELP` | `varchar` |  | [ADEMPIERE.AD_ARCHIVE.HELP](../../../source/data-model/ad/ad_archive.md) | `latest."help"` |
| `AD_TABLE_ID` | `bigint` | relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID" | [ADEMPIERE.AD_ARCHIVE.AD_TABLE_ID](../../../source/data-model/ad/ad_archive.md) | `latest."ad_table_id"` |
| `RECORD_ID` | `bigint` |  | [ADEMPIERE.AD_ARCHIVE.RECORD_ID](../../../source/data-model/ad/ad_archive.md) | `latest."record_id"` |
| `AD_PROCESS_ID` | `bigint` | relationships → ADEMPIERE__AD_PROCESS."AD_PROCESS_ID" | [ADEMPIERE.AD_ARCHIVE.AD_PROCESS_ID](../../../source/data-model/ad/ad_archive.md) | `latest."ad_process_id"` |
| `BINARYDATA` | `varbinary` |  | [ADEMPIERE.AD_ARCHIVE.BINARYDATA](../../../source/data-model/ad/ad_archive.md) | `latest."binarydata"` |
| `C_BPARTNER_ID` | `bigint` | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | [ADEMPIERE.AD_ARCHIVE.C_BPARTNER_ID](../../../source/data-model/ad/ad_archive.md) | `latest."c_bpartner_id"` |
| `ISREPORT` | `boolean` | not_null | [ADEMPIERE.AD_ARCHIVE.ISREPORT](../../../source/data-model/ad/ad_archive.md) | `CASE latest."isreport" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `AD_ARCHIVE_UU` | `varchar` |  | [ADEMPIERE.AD_ARCHIVE.AD_ARCHIVE_UU](../../../source/data-model/ad/ad_archive.md) | `latest."ad_archive_uu"` |
| `AD_STORAGEPROVIDER_ID` | `bigint` | relationships → ADEMPIERE__AD_STORAGEPROVIDER."AD_STORAGEPROVIDER_ID" | [ADEMPIERE.AD_ARCHIVE.AD_STORAGEPROVIDER_ID](../../../source/data-model/ad/ad_archive.md) | `latest."ad_storageprovider_id"` |
| `RECORD_UU` | `varchar` |  | [ADEMPIERE.AD_ARCHIVE.RECORD_UU](../../../source/data-model/ad/ad_archive.md) | `latest."record_uu"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `AD_ARCHIVE_ID` | unique | primary-key | the source's primary key |
| `AD_ARCHIVE_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `NAME` | not_null | not-null | the source column is NOT NULL |
| `AD_TABLE_ID` | relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID" | foreign-key | foreign key ADTABLE_ADARCHIVE |
| `AD_PROCESS_ID` | relationships → ADEMPIERE__AD_PROCESS."AD_PROCESS_ID" | foreign-key | foreign key ADPROCESS_ADARCHIVE |
| `C_BPARTNER_ID` | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | foreign-key | foreign key CBPARTNER_ADARCHIVE |
| `ISREPORT` | not_null | not-null | the source column is NOT NULL |
| `AD_STORAGEPROVIDER_ID` | relationships → ADEMPIERE__AD_STORAGEPROVIDER."AD_STORAGEPROVIDER_ID" | foreign-key | foreign key ADSTORAGEPROVIDER_ADARCHIVE |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='AD_ARCHIVE') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'AD_ARCHIVE') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "AD_ARCHIVE_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "AD_ARCHIVE_ID",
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
    "AD_TABLE_ID",
    "RECORD_ID",
    "AD_PROCESS_ID",
    "BINARYDATA",
    "C_BPARTNER_ID",
    case "ISREPORT" when 'Y' then true when 'N' then false end as "ISREPORT",
    "AD_ARCHIVE_UU",
    "AD_STORAGEPROVIDER_ID",
    "RECORD_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
