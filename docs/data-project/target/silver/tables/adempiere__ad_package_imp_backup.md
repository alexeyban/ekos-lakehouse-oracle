---
title: "ADEMPIERE__AD_PACKAGE_IMP_BACKUP"
order: 290
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.74069f
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__AD_PACKAGE_IMP_BACKUP

The silver table `silver_ADEMPIERE.AD_PACKAGE_IMP_BACKUP` holds the source table `ADEMPIERE.AD_PACKAGE_IMP_BACKUP` cleaned and typed for use: 18 column(s) checked by 13 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.AD_PACKAGE_IMP_BACKUP](../../../source/data-model/ad/ad_package_imp_backup.md) |
| Bronze | `bronze_idem_ADEMPIERE.AD_PACKAGE_IMP_BACKUP` |
| Relation | `silver_ADEMPIERE.AD_PACKAGE_IMP_BACKUP` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__AD_PACKAGE_IMP_BACKUP.sql` |
| Materialized | table |
| Key | AD_PACKAGE_IMP_BACKUP_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `AD_PACKAGE_IMP_BACKUP_ID` | `bigint` | unique, not_null | [ADEMPIERE.AD_PACKAGE_IMP_BACKUP.AD_PACKAGE_IMP_BACKUP_ID](../../../source/data-model/ad/ad_package_imp_backup.md) | `latest."ad_package_imp_backup_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.AD_PACKAGE_IMP_BACKUP.AD_CLIENT_ID](../../../source/data-model/ad/ad_package_imp_backup.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.AD_PACKAGE_IMP_BACKUP.AD_ORG_ID](../../../source/data-model/ad/ad_package_imp_backup.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.AD_PACKAGE_IMP_BACKUP.ISACTIVE](../../../source/data-model/ad/ad_package_imp_backup.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_PACKAGE_IMP_BACKUP.CREATED](../../../source/data-model/ad/ad_package_imp_backup.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.AD_PACKAGE_IMP_BACKUP.CREATEDBY](../../../source/data-model/ad/ad_package_imp_backup.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_PACKAGE_IMP_BACKUP.UPDATED](../../../source/data-model/ad/ad_package_imp_backup.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.AD_PACKAGE_IMP_BACKUP.UPDATEDBY](../../../source/data-model/ad/ad_package_imp_backup.md) | `latest."updatedby"` |
| `AD_PACKAGE_IMP_ID` | `bigint` | not_null | [ADEMPIERE.AD_PACKAGE_IMP_BACKUP.AD_PACKAGE_IMP_ID](../../../source/data-model/ad/ad_package_imp_backup.md) | `latest."ad_package_imp_id"` |
| `AD_PACKAGE_IMP_DETAIL_ID` | `bigint` | not_null | [ADEMPIERE.AD_PACKAGE_IMP_BACKUP.AD_PACKAGE_IMP_DETAIL_ID](../../../source/data-model/ad/ad_package_imp_backup.md) | `latest."ad_package_imp_detail_id"` |
| `AD_TABLE_ID` | `bigint` |  | [ADEMPIERE.AD_PACKAGE_IMP_BACKUP.AD_TABLE_ID](../../../source/data-model/ad/ad_package_imp_backup.md) | `latest."ad_table_id"` |
| `AD_COLUMN_ID` | `bigint` | relationships → ADEMPIERE__AD_COLUMN."AD_COLUMN_ID" | [ADEMPIERE.AD_PACKAGE_IMP_BACKUP.AD_COLUMN_ID](../../../source/data-model/ad/ad_package_imp_backup.md) | `latest."ad_column_id"` |
| `AD_REFERENCE_ID` | `bigint` | relationships → ADEMPIERE__AD_REFERENCE."AD_REFERENCE_ID" | [ADEMPIERE.AD_PACKAGE_IMP_BACKUP.AD_REFERENCE_ID](../../../source/data-model/ad/ad_package_imp_backup.md) | `latest."ad_reference_id"` |
| `AD_PACKAGE_IMP_BCK_DIR` | `varchar` |  | [ADEMPIERE.AD_PACKAGE_IMP_BACKUP.AD_PACKAGE_IMP_BCK_DIR](../../../source/data-model/ad/ad_package_imp_backup.md) | `latest."ad_package_imp_bck_dir"` |
| `AD_PACKAGE_IMP_ORG_DIR` | `varchar` |  | [ADEMPIERE.AD_PACKAGE_IMP_BACKUP.AD_PACKAGE_IMP_ORG_DIR](../../../source/data-model/ad/ad_package_imp_backup.md) | `latest."ad_package_imp_org_dir"` |
| `COLVALUE` | `varchar` |  | [ADEMPIERE.AD_PACKAGE_IMP_BACKUP.COLVALUE](../../../source/data-model/ad/ad_package_imp_backup.md) | `latest."colvalue"` |
| `UNINSTALL` | `boolean` |  | [ADEMPIERE.AD_PACKAGE_IMP_BACKUP.UNINSTALL](../../../source/data-model/ad/ad_package_imp_backup.md) | `CASE latest."uninstall" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `AD_PACKAGE_IMP_BACKUP_UU` | `varchar` |  | [ADEMPIERE.AD_PACKAGE_IMP_BACKUP.AD_PACKAGE_IMP_BACKUP_UU](../../../source/data-model/ad/ad_package_imp_backup.md) | `latest."ad_package_imp_backup_uu"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `AD_PACKAGE_IMP_BACKUP_ID` | unique | primary-key | the source's primary key |
| `AD_PACKAGE_IMP_BACKUP_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `AD_PACKAGE_IMP_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_PACKAGE_IMP_DETAIL_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_COLUMN_ID` | relationships → ADEMPIERE__AD_COLUMN."AD_COLUMN_ID" | foreign-key | foreign key ADCOLUMN_ADPACKAGEIMPBACKUP |
| `AD_REFERENCE_ID` | relationships → ADEMPIERE__AD_REFERENCE."AD_REFERENCE_ID" | foreign-key | foreign key ADREFERENCE_ADPACKAGEIMPBACKUP |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='AD_PACKAGE_IMP_BACKUP') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'AD_PACKAGE_IMP_BACKUP') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "AD_PACKAGE_IMP_BACKUP_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "AD_PACKAGE_IMP_BACKUP_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "AD_PACKAGE_IMP_ID",
    "AD_PACKAGE_IMP_DETAIL_ID",
    "AD_TABLE_ID",
    "AD_COLUMN_ID",
    "AD_REFERENCE_ID",
    "AD_PACKAGE_IMP_BCK_DIR",
    "AD_PACKAGE_IMP_ORG_DIR",
    "COLVALUE",
    case "UNINSTALL" when 'Y' then true when 'N' then false end as "UNINSTALL",
    "AD_PACKAGE_IMP_BACKUP_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
