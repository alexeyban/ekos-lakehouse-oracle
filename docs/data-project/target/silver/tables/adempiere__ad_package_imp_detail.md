---
title: "ADEMPIERE__AD_PACKAGE_IMP_DETAIL"
order: 291
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.b00f43
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__AD_PACKAGE_IMP_DETAIL

The silver table `silver_ADEMPIERE.AD_PACKAGE_IMP_DETAIL` holds the source table `ADEMPIERE.AD_PACKAGE_IMP_DETAIL` cleaned and typed for use: 22 column(s) checked by 13 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.AD_PACKAGE_IMP_DETAIL](../../../source/data-model/ad/ad_package_imp_detail.md) |
| Bronze | `bronze_idem_ADEMPIERE.AD_PACKAGE_IMP_DETAIL` |
| Relation | `silver_ADEMPIERE.AD_PACKAGE_IMP_DETAIL` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__AD_PACKAGE_IMP_DETAIL.sql` |
| Materialized | table |
| Key | AD_PACKAGE_IMP_DETAIL_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `AD_PACKAGE_IMP_DETAIL_ID` | `bigint` | unique, not_null | [ADEMPIERE.AD_PACKAGE_IMP_DETAIL.AD_PACKAGE_IMP_DETAIL_ID](../../../source/data-model/ad/ad_package_imp_detail.md) | `latest."ad_package_imp_detail_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.AD_PACKAGE_IMP_DETAIL.AD_CLIENT_ID](../../../source/data-model/ad/ad_package_imp_detail.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.AD_PACKAGE_IMP_DETAIL.AD_ORG_ID](../../../source/data-model/ad/ad_package_imp_detail.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.AD_PACKAGE_IMP_DETAIL.ISACTIVE](../../../source/data-model/ad/ad_package_imp_detail.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_PACKAGE_IMP_DETAIL.CREATED](../../../source/data-model/ad/ad_package_imp_detail.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.AD_PACKAGE_IMP_DETAIL.CREATEDBY](../../../source/data-model/ad/ad_package_imp_detail.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_PACKAGE_IMP_DETAIL.UPDATED](../../../source/data-model/ad/ad_package_imp_detail.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.AD_PACKAGE_IMP_DETAIL.UPDATEDBY](../../../source/data-model/ad/ad_package_imp_detail.md) | `latest."updatedby"` |
| `NAME` | `varchar` |  | [ADEMPIERE.AD_PACKAGE_IMP_DETAIL.NAME](../../../source/data-model/ad/ad_package_imp_detail.md) | `latest."name"` |
| `AD_PACKAGE_IMP_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_PACKAGE_IMP."AD_PACKAGE_IMP_ID" | [ADEMPIERE.AD_PACKAGE_IMP_DETAIL.AD_PACKAGE_IMP_ID](../../../source/data-model/ad/ad_package_imp_detail.md) | `latest."ad_package_imp_id"` |
| `RECORD_ID` | `bigint` | not_null | [ADEMPIERE.AD_PACKAGE_IMP_DETAIL.RECORD_ID](../../../source/data-model/ad/ad_package_imp_detail.md) | `latest."record_id"` |
| `AD_BACKUP_ID` | `bigint` |  | [ADEMPIERE.AD_PACKAGE_IMP_DETAIL.AD_BACKUP_ID](../../../source/data-model/ad/ad_package_imp_detail.md) | `latest."ad_backup_id"` |
| `ACTION` | `varchar` |  | [ADEMPIERE.AD_PACKAGE_IMP_DETAIL.ACTION](../../../source/data-model/ad/ad_package_imp_detail.md) | `latest."action"` |
| `SUCCESS` | `varchar` |  | [ADEMPIERE.AD_PACKAGE_IMP_DETAIL.SUCCESS](../../../source/data-model/ad/ad_package_imp_detail.md) | `latest."success"` |
| `TYPE` | `varchar` |  | [ADEMPIERE.AD_PACKAGE_IMP_DETAIL.TYPE](../../../source/data-model/ad/ad_package_imp_detail.md) | `latest."type"` |
| `TABLENAME` | `varchar` |  | [ADEMPIERE.AD_PACKAGE_IMP_DETAIL.TABLENAME](../../../source/data-model/ad/ad_package_imp_detail.md) | `latest."tablename"` |
| `AD_TABLE_ID` | `bigint` | relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID" | [ADEMPIERE.AD_PACKAGE_IMP_DETAIL.AD_TABLE_ID](../../../source/data-model/ad/ad_package_imp_detail.md) | `latest."ad_table_id"` |
| `UNINSTALL` | `boolean` |  | [ADEMPIERE.AD_PACKAGE_IMP_DETAIL.UNINSTALL](../../../source/data-model/ad/ad_package_imp_detail.md) | `CASE latest."uninstall" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `AD_PACKAGE_IMP_DETAIL_UU` | `varchar` |  | [ADEMPIERE.AD_PACKAGE_IMP_DETAIL.AD_PACKAGE_IMP_DETAIL_UU](../../../source/data-model/ad/ad_package_imp_detail.md) | `latest."ad_package_imp_detail_uu"` |
| `EXECCODE` | `varchar` |  | [ADEMPIERE.AD_PACKAGE_IMP_DETAIL.EXECCODE](../../../source/data-model/ad/ad_package_imp_detail.md) | `latest."execcode"` |
| `RESULT` | `varchar` |  | [ADEMPIERE.AD_PACKAGE_IMP_DETAIL.RESULT](../../../source/data-model/ad/ad_package_imp_detail.md) | `latest."result"` |
| `RECORD_UU` | `varchar` |  | [ADEMPIERE.AD_PACKAGE_IMP_DETAIL.RECORD_UU](../../../source/data-model/ad/ad_package_imp_detail.md) | `latest."record_uu"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `AD_PACKAGE_IMP_DETAIL_ID` | unique | primary-key | the source's primary key |
| `AD_PACKAGE_IMP_DETAIL_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `AD_PACKAGE_IMP_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_PACKAGE_IMP_ID` | relationships → ADEMPIERE__AD_PACKAGE_IMP."AD_PACKAGE_IMP_ID" | foreign-key | foreign key ADPACKAGEIMP_ADPACKAGEIMPDETAI |
| `RECORD_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_TABLE_ID` | relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID" | foreign-key | foreign key ADTABLE_ADPACKAGEIMPDETAIL |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='AD_PACKAGE_IMP_DETAIL') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'AD_PACKAGE_IMP_DETAIL') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "AD_PACKAGE_IMP_DETAIL_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "AD_PACKAGE_IMP_DETAIL_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "NAME",
    "AD_PACKAGE_IMP_ID",
    "RECORD_ID",
    "AD_BACKUP_ID",
    "ACTION",
    "SUCCESS",
    "TYPE",
    "TABLENAME",
    "AD_TABLE_ID",
    case "UNINSTALL" when 'Y' then true when 'N' then false end as "UNINSTALL",
    "AD_PACKAGE_IMP_DETAIL_UU",
    "EXECCODE",
    "RESULT",
    "RECORD_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
