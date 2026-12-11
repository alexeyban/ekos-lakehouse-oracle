---
title: "ADEMPIERE__AD_PACKAGE_IMP_PROC"
order: 293
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.af67fb
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__AD_PACKAGE_IMP_PROC

|  |  |
|---|---|
| Source | [ADEMPIERE.AD_PACKAGE_IMP_PROC](../../../source/tables/adempiere.ad_package_imp_proc.md) |
| Bronze | `bronze_idem_ADEMPIERE.AD_PACKAGE_IMP_PROC` |
| Relation | `silver_ADEMPIERE.AD_PACKAGE_IMP_PROC` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__AD_PACKAGE_IMP_PROC.sql` |
| Materialized | table |
| Key | AD_PACKAGE_IMP_PROC_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `AD_PACKAGE_IMP_PROC_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.AD_PACKAGE_IMP_PROC.AD_PACKAGE_IMP_PROC_ID](../../../source/tables/adempiere.ad_package_imp_proc.md) | `latest."ad_package_imp_proc_id"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.AD_PACKAGE_IMP_PROC.AD_CLIENT_ID](../../../source/tables/adempiere.ad_package_imp_proc.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.AD_PACKAGE_IMP_PROC.AD_ORG_ID](../../../source/tables/adempiere.ad_package_imp_proc.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.AD_PACKAGE_IMP_PROC.ISACTIVE](../../../source/tables/adempiere.ad_package_imp_proc.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.AD_PACKAGE_IMP_PROC.CREATED](../../../source/tables/adempiere.ad_package_imp_proc.md) | `latest."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.AD_PACKAGE_IMP_PROC.CREATEDBY](../../../source/tables/adempiere.ad_package_imp_proc.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.AD_PACKAGE_IMP_PROC.UPDATED](../../../source/tables/adempiere.ad_package_imp_proc.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.AD_PACKAGE_IMP_PROC.UPDATEDBY](../../../source/tables/adempiere.ad_package_imp_proc.md) | `latest."updatedby"` |
| `AD_OVERRIDE_DICT` | `boolean` |  |  | [ADEMPIERE.AD_PACKAGE_IMP_PROC.AD_OVERRIDE_DICT](../../../source/tables/adempiere.ad_package_imp_proc.md) | `CASE latest."ad_override_dict" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `AD_PACKAGE_DIR` | `varchar` |  |  | [ADEMPIERE.AD_PACKAGE_IMP_PROC.AD_PACKAGE_DIR](../../../source/tables/adempiere.ad_package_imp_proc.md) | `latest."ad_package_dir"` |
| `AD_PACKAGE_SOURCE` | `varchar` |  |  | [ADEMPIERE.AD_PACKAGE_IMP_PROC.AD_PACKAGE_SOURCE](../../../source/tables/adempiere.ad_package_imp_proc.md) | `latest."ad_package_source"` |
| `AD_PACKAGE_SOURCE_TYPE` | `varchar` |  | not_null, accepted_values ['File', 'WS'] | [ADEMPIERE.AD_PACKAGE_IMP_PROC.AD_PACKAGE_SOURCE_TYPE](../../../source/tables/adempiere.ad_package_imp_proc.md) | `latest."ad_package_source_type"` |
| `PROCESSING` | `boolean` |  |  | [ADEMPIERE.AD_PACKAGE_IMP_PROC.PROCESSING](../../../source/tables/adempiere.ad_package_imp_proc.md) | `CASE latest."processing" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `AD_PACKAGE_IMP_PROC_UU` | `varchar` |  |  | [ADEMPIERE.AD_PACKAGE_IMP_PROC.AD_PACKAGE_IMP_PROC_UU](../../../source/tables/adempiere.ad_package_imp_proc.md) | `latest."ad_package_imp_proc_uu"` |
| `DATEPROCESSED` | `timestamp(6)` |  |  | [ADEMPIERE.AD_PACKAGE_IMP_PROC.DATEPROCESSED](../../../source/tables/adempiere.ad_package_imp_proc.md) | `latest."dateprocessed"` |
| `P_MSG` | `varchar` |  |  | [ADEMPIERE.AD_PACKAGE_IMP_PROC.P_MSG](../../../source/tables/adempiere.ad_package_imp_proc.md) | `latest."p_msg"` |
| `NAME` | `varchar` |  | not_null | [ADEMPIERE.AD_PACKAGE_IMP_PROC.NAME](../../../source/tables/adempiere.ad_package_imp_proc.md) | `latest."name"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `AD_PACKAGE_IMP_PROC_ID` | unique | primary-key | the source's primary key | — |
| `AD_PACKAGE_IMP_PROC_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `AD_PACKAGE_SOURCE_TYPE` | not_null | not-null | the source column is NOT NULL | — |
| `AD_PACKAGE_SOURCE_TYPE` | accepted_values ['File', 'WS'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `NAME` | not_null | not-null | the source column is NOT NULL | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='AD_PACKAGE_IMP_PROC') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'AD_PACKAGE_IMP_PROC') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "AD_PACKAGE_IMP_PROC_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "AD_PACKAGE_IMP_PROC_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    case "AD_OVERRIDE_DICT" when 'Y' then true when 'N' then false end as "AD_OVERRIDE_DICT",
    "AD_PACKAGE_DIR",
    "AD_PACKAGE_SOURCE",
    "AD_PACKAGE_SOURCE_TYPE",
    case "PROCESSING" when 'Y' then true when 'N' then false end as "PROCESSING",
    "AD_PACKAGE_IMP_PROC_UU",
    "DATEPROCESSED",
    "P_MSG",
    "NAME",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
