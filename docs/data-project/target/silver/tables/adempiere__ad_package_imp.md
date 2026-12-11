---
title: "ADEMPIERE__AD_PACKAGE_IMP"
order: 289
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.608989
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__AD_PACKAGE_IMP

|  |  |
|---|---|
| Source | [ADEMPIERE.AD_PACKAGE_IMP](../../../source/tables/adempiere.ad_package_imp.md) |
| Bronze | `bronze_idem_ADEMPIERE.AD_PACKAGE_IMP` |
| Relation | `silver_ADEMPIERE.AD_PACKAGE_IMP` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__AD_PACKAGE_IMP.sql` |
| Materialized | table |
| Key | AD_PACKAGE_IMP_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `AD_PACKAGE_IMP_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.AD_PACKAGE_IMP.AD_PACKAGE_IMP_ID](../../../source/tables/adempiere.ad_package_imp.md) | `bronze."ad_package_imp_id"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.AD_PACKAGE_IMP.AD_CLIENT_ID](../../../source/tables/adempiere.ad_package_imp.md) | `bronze."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.AD_PACKAGE_IMP.AD_ORG_ID](../../../source/tables/adempiere.ad_package_imp.md) | `bronze."ad_org_id"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.AD_PACKAGE_IMP.ISACTIVE](../../../source/tables/adempiere.ad_package_imp.md) | `CASE bronze."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.AD_PACKAGE_IMP.CREATED](../../../source/tables/adempiere.ad_package_imp.md) | `bronze."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.AD_PACKAGE_IMP.CREATEDBY](../../../source/tables/adempiere.ad_package_imp.md) | `bronze."createdby"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.AD_PACKAGE_IMP.UPDATED](../../../source/tables/adempiere.ad_package_imp.md) | `bronze."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.AD_PACKAGE_IMP.UPDATEDBY](../../../source/tables/adempiere.ad_package_imp.md) | `bronze."updatedby"` |
| `NAME` | `varchar` |  | not_null | [ADEMPIERE.AD_PACKAGE_IMP.NAME](../../../source/tables/adempiere.ad_package_imp.md) | `bronze."name"` |
| `PK_STATUS` | `varchar` |  |  | [ADEMPIERE.AD_PACKAGE_IMP.PK_STATUS](../../../source/tables/adempiere.ad_package_imp.md) | `bronze."pk_status"` |
| `RELEASENO` | `varchar` |  |  | [ADEMPIERE.AD_PACKAGE_IMP.RELEASENO](../../../source/tables/adempiere.ad_package_imp.md) | `bronze."releaseno"` |
| `PK_VERSION` | `varchar` |  |  | [ADEMPIERE.AD_PACKAGE_IMP.PK_VERSION](../../../source/tables/adempiere.ad_package_imp.md) | `bronze."pk_version"` |
| `VERSION` | `varchar` |  |  | [ADEMPIERE.AD_PACKAGE_IMP.VERSION](../../../source/tables/adempiere.ad_package_imp.md) | `bronze."version"` |
| `DESCRIPTION` | `varchar` |  |  | [ADEMPIERE.AD_PACKAGE_IMP.DESCRIPTION](../../../source/tables/adempiere.ad_package_imp.md) | `bronze."description"` |
| `EMAIL` | `varchar` |  |  | [ADEMPIERE.AD_PACKAGE_IMP.EMAIL](../../../source/tables/adempiere.ad_package_imp.md) | `bronze."email"` |
| `PROCESSED` | `boolean` |  |  | [ADEMPIERE.AD_PACKAGE_IMP.PROCESSED](../../../source/tables/adempiere.ad_package_imp.md) | `CASE bronze."processed" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `PROCESSING` | `boolean` |  | not_null | [ADEMPIERE.AD_PACKAGE_IMP.PROCESSING](../../../source/tables/adempiere.ad_package_imp.md) | `CASE bronze."processing" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATOR` | `varchar` |  |  | [ADEMPIERE.AD_PACKAGE_IMP.CREATOR](../../../source/tables/adempiere.ad_package_imp.md) | `bronze."creator"` |
| `CREATORCONTACT` | `varchar` |  |  | [ADEMPIERE.AD_PACKAGE_IMP.CREATORCONTACT](../../../source/tables/adempiere.ad_package_imp.md) | `bronze."creatorcontact"` |
| `CREATEDDATE` | `varchar` |  |  | [ADEMPIERE.AD_PACKAGE_IMP.CREATEDDATE](../../../source/tables/adempiere.ad_package_imp.md) | `bronze."createddate"` |
| `UPDATEDDATE` | `varchar` |  |  | [ADEMPIERE.AD_PACKAGE_IMP.UPDATEDDATE](../../../source/tables/adempiere.ad_package_imp.md) | `bronze."updateddate"` |
| `UNINSTALL` | `boolean` |  |  | [ADEMPIERE.AD_PACKAGE_IMP.UNINSTALL](../../../source/tables/adempiere.ad_package_imp.md) | `CASE bronze."uninstall" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `AD_PACKAGE_IMP_UU` | `varchar` |  |  | [ADEMPIERE.AD_PACKAGE_IMP.AD_PACKAGE_IMP_UU](../../../source/tables/adempiere.ad_package_imp.md) | `bronze."ad_package_imp_uu"` |
| `AD_PACKAGE_IMP_PROC_ID` | `bigint` |  | relationships → ADEMPIERE__AD_PACKAGE_IMP_PROC."AD_PACKAGE_IMP_PROC_ID" | [ADEMPIERE.AD_PACKAGE_IMP.AD_PACKAGE_IMP_PROC_ID](../../../source/tables/adempiere.ad_package_imp.md) | `bronze."ad_package_imp_proc_id"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `AD_PACKAGE_IMP_ID` | unique | primary-key | the source's primary key | — |
| `AD_PACKAGE_IMP_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `NAME` | not_null | not-null | the source column is NOT NULL | — |
| `PROCESSING` | not_null | not-null | the source column is NOT NULL | — |
| `AD_PACKAGE_IMP_PROC_ID` | relationships → ADEMPIERE__AD_PACKAGE_IMP_PROC."AD_PACKAGE_IMP_PROC_ID" | foreign-key | foreign key ADPACKAGEIMPPROC_ADPACKAGEIMP | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='AD_PACKAGE_IMP') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'AD_PACKAGE_IMP') }}
)

select
    "AD_PACKAGE_IMP_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "NAME",
    "PK_STATUS",
    "RELEASENO",
    "PK_VERSION",
    "VERSION",
    "DESCRIPTION",
    "EMAIL",
    case "PROCESSED" when 'Y' then true when 'N' then false end as "PROCESSED",
    case "PROCESSING" when 'Y' then true when 'N' then false end as "PROCESSING",
    "CREATOR",
    "CREATORCONTACT",
    "CREATEDDATE",
    "UPDATEDDATE",
    case "UNINSTALL" when 'Y' then true when 'N' then false end as "UNINSTALL",
    "AD_PACKAGE_IMP_UU",
    "AD_PACKAGE_IMP_PROC_ID",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from bronze
```
