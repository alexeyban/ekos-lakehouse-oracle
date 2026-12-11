---
title: "ADEMPIERE__AD_PACKAGE_IMP_INST"
order: 292
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.4e7977
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__AD_PACKAGE_IMP_INST

|  |  |
|---|---|
| Source | [ADEMPIERE.AD_PACKAGE_IMP_INST](../../../source/tables/adempiere.ad_package_imp_inst.md) |
| Bronze | `bronze_idem_ADEMPIERE.AD_PACKAGE_IMP_INST` |
| Relation | `silver_ADEMPIERE.AD_PACKAGE_IMP_INST` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__AD_PACKAGE_IMP_INST.sql` |
| Materialized | table |
| Key | AD_PACKAGE_IMP_INST_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `AD_PACKAGE_IMP_INST_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.AD_PACKAGE_IMP_INST.AD_PACKAGE_IMP_INST_ID](../../../source/tables/adempiere.ad_package_imp_inst.md) | `latest."ad_package_imp_inst_id"` |
| `AD_CLIENT_ID` | `bigint` |  |  | [ADEMPIERE.AD_PACKAGE_IMP_INST.AD_CLIENT_ID](../../../source/tables/adempiere.ad_package_imp_inst.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  |  | [ADEMPIERE.AD_PACKAGE_IMP_INST.AD_ORG_ID](../../../source/tables/adempiere.ad_package_imp_inst.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` |  |  | [ADEMPIERE.AD_PACKAGE_IMP_INST.ISACTIVE](../../../source/tables/adempiere.ad_package_imp_inst.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.AD_PACKAGE_IMP_INST.CREATED](../../../source/tables/adempiere.ad_package_imp_inst.md) | `latest."created"` |
| `CREATEDBY` | `bigint` |  |  | [ADEMPIERE.AD_PACKAGE_IMP_INST.CREATEDBY](../../../source/tables/adempiere.ad_package_imp_inst.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.AD_PACKAGE_IMP_INST.UPDATED](../../../source/tables/adempiere.ad_package_imp_inst.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` |  |  | [ADEMPIERE.AD_PACKAGE_IMP_INST.UPDATEDBY](../../../source/tables/adempiere.ad_package_imp_inst.md) | `latest."updatedby"` |
| `NAME` | `varchar` |  |  | [ADEMPIERE.AD_PACKAGE_IMP_INST.NAME](../../../source/tables/adempiere.ad_package_imp_inst.md) | `latest."name"` |
| `PK_STATUS` | `varchar` |  |  | [ADEMPIERE.AD_PACKAGE_IMP_INST.PK_STATUS](../../../source/tables/adempiere.ad_package_imp_inst.md) | `latest."pk_status"` |
| `RELEASENO` | `varchar` |  |  | [ADEMPIERE.AD_PACKAGE_IMP_INST.RELEASENO](../../../source/tables/adempiere.ad_package_imp_inst.md) | `latest."releaseno"` |
| `PK_VERSION` | `varchar` |  |  | [ADEMPIERE.AD_PACKAGE_IMP_INST.PK_VERSION](../../../source/tables/adempiere.ad_package_imp_inst.md) | `latest."pk_version"` |
| `VERSION` | `varchar` |  |  | [ADEMPIERE.AD_PACKAGE_IMP_INST.VERSION](../../../source/tables/adempiere.ad_package_imp_inst.md) | `latest."version"` |
| `DESCRIPTION` | `varchar` |  |  | [ADEMPIERE.AD_PACKAGE_IMP_INST.DESCRIPTION](../../../source/tables/adempiere.ad_package_imp_inst.md) | `latest."description"` |
| `EMAIL` | `varchar` |  |  | [ADEMPIERE.AD_PACKAGE_IMP_INST.EMAIL](../../../source/tables/adempiere.ad_package_imp_inst.md) | `latest."email"` |
| `PROCESSED` | `boolean` |  |  | [ADEMPIERE.AD_PACKAGE_IMP_INST.PROCESSED](../../../source/tables/adempiere.ad_package_imp_inst.md) | `CASE latest."processed" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `PROCESSING` | `boolean` |  |  | [ADEMPIERE.AD_PACKAGE_IMP_INST.PROCESSING](../../../source/tables/adempiere.ad_package_imp_inst.md) | `CASE latest."processing" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATOR` | `varchar` |  |  | [ADEMPIERE.AD_PACKAGE_IMP_INST.CREATOR](../../../source/tables/adempiere.ad_package_imp_inst.md) | `latest."creator"` |
| `CREATORCONTACT` | `varchar` |  |  | [ADEMPIERE.AD_PACKAGE_IMP_INST.CREATORCONTACT](../../../source/tables/adempiere.ad_package_imp_inst.md) | `latest."creatorcontact"` |
| `CREATEDDATE` | `varchar` |  |  | [ADEMPIERE.AD_PACKAGE_IMP_INST.CREATEDDATE](../../../source/tables/adempiere.ad_package_imp_inst.md) | `latest."createddate"` |
| `UPDATEDDATE` | `varchar` |  |  | [ADEMPIERE.AD_PACKAGE_IMP_INST.UPDATEDDATE](../../../source/tables/adempiere.ad_package_imp_inst.md) | `latest."updateddate"` |
| `UNINSTALL` | `boolean` |  |  | [ADEMPIERE.AD_PACKAGE_IMP_INST.UNINSTALL](../../../source/tables/adempiere.ad_package_imp_inst.md) | `CASE latest."uninstall" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `AD_PACKAGE_IMP_INST_UU` | `varchar` |  |  | [ADEMPIERE.AD_PACKAGE_IMP_INST.AD_PACKAGE_IMP_INST_UU](../../../source/tables/adempiere.ad_package_imp_inst.md) | `latest."ad_package_imp_inst_uu"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `AD_PACKAGE_IMP_INST_ID` | unique | primary-key | the source's primary key | — |
| `AD_PACKAGE_IMP_INST_ID` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='AD_PACKAGE_IMP_INST') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'AD_PACKAGE_IMP_INST') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "AD_PACKAGE_IMP_INST_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "AD_PACKAGE_IMP_INST_ID",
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
    "AD_PACKAGE_IMP_INST_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
