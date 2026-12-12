---
title: "ADEMPIERE__AD_TABLE_ACCESS"
order: 368
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.da8a83
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__AD_TABLE_ACCESS

The silver table `silver_ADEMPIERE.AD_TABLE_ACCESS` holds the source table `ADEMPIERE.AD_TABLE_ACCESS` cleaned and typed for use: 15 column(s) checked by 20 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.AD_TABLE_ACCESS](../../../source/data-model/ad/ad_table_access.md) |
| Bronze | `bronze_idem_ADEMPIERE.AD_TABLE_ACCESS` |
| Relation | `silver_ADEMPIERE.AD_TABLE_ACCESS` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__AD_TABLE_ACCESS.sql` |
| Materialized | table |
| Key | AD_ROLE_ID, AD_TABLE_ID, ACCESSTYPERULE |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `AD_ROLE_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_ROLE."AD_ROLE_ID" | [ADEMPIERE.AD_TABLE_ACCESS.AD_ROLE_ID](../../../source/data-model/ad/ad_table_access.md) | `latest."ad_role_id"` |
| `AD_TABLE_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID" | [ADEMPIERE.AD_TABLE_ACCESS.AD_TABLE_ID](../../../source/data-model/ad/ad_table_access.md) | `latest."ad_table_id"` |
| `ACCESSTYPERULE` | `varchar` | not_null, accepted values `A` Accessing, `E` Exporting, `R` Reporting | [ADEMPIERE.AD_TABLE_ACCESS.ACCESSTYPERULE](../../../source/data-model/ad/ad_table_access.md) | `latest."accesstyperule"` |
| `AD_CLIENT_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" | [ADEMPIERE.AD_TABLE_ACCESS.AD_CLIENT_ID](../../../source/data-model/ad/ad_table_access.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | [ADEMPIERE.AD_TABLE_ACCESS.AD_ORG_ID](../../../source/data-model/ad/ad_table_access.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.AD_TABLE_ACCESS.ISACTIVE](../../../source/data-model/ad/ad_table_access.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_TABLE_ACCESS.CREATED](../../../source/data-model/ad/ad_table_access.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.AD_TABLE_ACCESS.CREATEDBY](../../../source/data-model/ad/ad_table_access.md) | `latest."createdby"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.AD_TABLE_ACCESS.UPDATEDBY](../../../source/data-model/ad/ad_table_access.md) | `latest."updatedby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_TABLE_ACCESS.UPDATED](../../../source/data-model/ad/ad_table_access.md) | `latest."updated"` |
| `ISREADONLY` | `boolean` | not_null | [ADEMPIERE.AD_TABLE_ACCESS.ISREADONLY](../../../source/data-model/ad/ad_table_access.md) | `CASE latest."isreadonly" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISCANREPORT` | `boolean` | not_null | [ADEMPIERE.AD_TABLE_ACCESS.ISCANREPORT](../../../source/data-model/ad/ad_table_access.md) | `CASE latest."iscanreport" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISCANEXPORT` | `boolean` | not_null | [ADEMPIERE.AD_TABLE_ACCESS.ISCANEXPORT](../../../source/data-model/ad/ad_table_access.md) | `CASE latest."iscanexport" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISEXCLUDE` | `boolean` | not_null | [ADEMPIERE.AD_TABLE_ACCESS.ISEXCLUDE](../../../source/data-model/ad/ad_table_access.md) | `CASE latest."isexclude" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `AD_TABLE_ACCESS_UU` | `varchar` |  | [ADEMPIERE.AD_TABLE_ACCESS.AD_TABLE_ACCESS_UU](../../../source/data-model/ad/ad_table_access.md) | `latest."ad_table_access_uu"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| _model_ | unique combination (AD_ROLE_ID, AD_TABLE_ID, ACCESSTYPERULE) | primary-key | the source's primary key |
| `AD_ROLE_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ROLE_ID` | relationships → ADEMPIERE__AD_ROLE."AD_ROLE_ID" | foreign-key | foreign key ADROLE_ADTABLEACCESS |
| `AD_TABLE_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_TABLE_ID` | relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID" | foreign-key | foreign key ADTABLE_ADTABLEACCESS |
| `ACCESSTYPERULE` | not_null | not-null | the source column is NOT NULL |
| `ACCESSTYPERULE` | accepted values `A` Accessing, `E` Exporting, `R` Reporting | code-list | the application model's list (code-declared; the dictionary can add values) |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" | foreign-key | foreign key AD_DATAACCESSCLIENT |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | foreign-key | foreign key AD_DATAACCESSORG |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `ISREADONLY` | not_null | not-null | the source column is NOT NULL |
| `ISCANREPORT` | not_null | not-null | the source column is NOT NULL |
| `ISCANEXPORT` | not_null | not-null | the source column is NOT NULL |
| `ISEXCLUDE` | not_null | not-null | the source column is NOT NULL |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='AD_TABLE_ACCESS') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'AD_TABLE_ACCESS') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "AD_ROLE_ID", "AD_TABLE_ID", "ACCESSTYPERULE"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "AD_ROLE_ID",
    "AD_TABLE_ID",
    "ACCESSTYPERULE",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATEDBY",
    "UPDATED",
    case "ISREADONLY" when 'Y' then true when 'N' then false end as "ISREADONLY",
    case "ISCANREPORT" when 'Y' then true when 'N' then false end as "ISCANREPORT",
    case "ISCANEXPORT" when 'Y' then true when 'N' then false end as "ISCANEXPORT",
    case "ISEXCLUDE" when 'Y' then true when 'N' then false end as "ISEXCLUDE",
    "AD_TABLE_ACCESS_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
