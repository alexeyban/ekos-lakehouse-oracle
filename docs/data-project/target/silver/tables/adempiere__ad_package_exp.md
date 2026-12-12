---
title: "ADEMPIERE__AD_PACKAGE_EXP"
order: 286
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.fdfd4b
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__AD_PACKAGE_EXP

The silver table `silver_ADEMPIERE.AD_PACKAGE_EXP` holds the source table `ADEMPIERE.AD_PACKAGE_EXP` cleaned and typed for use: 23 column(s) checked by 15 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.AD_PACKAGE_EXP](../../../source/data-model/ad/ad_package_exp.md) |
| Bronze | `bronze_idem_ADEMPIERE.AD_PACKAGE_EXP` |
| Relation | `silver_ADEMPIERE.AD_PACKAGE_EXP` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__AD_PACKAGE_EXP.sql` |
| Materialized | table |
| Key | AD_PACKAGE_EXP_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `AD_PACKAGE_EXP_ID` | `bigint` | unique, not_null | [ADEMPIERE.AD_PACKAGE_EXP.AD_PACKAGE_EXP_ID](../../../source/data-model/ad/ad_package_exp.md) | `latest."ad_package_exp_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.AD_PACKAGE_EXP.AD_CLIENT_ID](../../../source/data-model/ad/ad_package_exp.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.AD_PACKAGE_EXP.AD_ORG_ID](../../../source/data-model/ad/ad_package_exp.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.AD_PACKAGE_EXP.ISACTIVE](../../../source/data-model/ad/ad_package_exp.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_PACKAGE_EXP.CREATED](../../../source/data-model/ad/ad_package_exp.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.AD_PACKAGE_EXP.CREATEDBY](../../../source/data-model/ad/ad_package_exp.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_PACKAGE_EXP.UPDATED](../../../source/data-model/ad/ad_package_exp.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.AD_PACKAGE_EXP.UPDATEDBY](../../../source/data-model/ad/ad_package_exp.md) | `latest."updatedby"` |
| `AD_PACKAGE_TYPE` | `varchar` | accepted values `L` Local Transfer, `R` Remote Transfer, `X` XML File | [ADEMPIERE.AD_PACKAGE_EXP.AD_PACKAGE_TYPE](../../../source/data-model/ad/ad_package_exp.md) | `latest."ad_package_type"` |
| `EMAIL` | `varchar` |  | [ADEMPIERE.AD_PACKAGE_EXP.EMAIL](../../../source/data-model/ad/ad_package_exp.md) | `latest."email"` |
| `INSTRUCTIONS` | `varchar` |  | [ADEMPIERE.AD_PACKAGE_EXP.INSTRUCTIONS](../../../source/data-model/ad/ad_package_exp.md) | `latest."instructions"` |
| `NAME` | `varchar` | not_null | [ADEMPIERE.AD_PACKAGE_EXP.NAME](../../../source/data-model/ad/ad_package_exp.md) | `latest."name"` |
| `PROCESSED` | `boolean` |  | [ADEMPIERE.AD_PACKAGE_EXP.PROCESSED](../../../source/data-model/ad/ad_package_exp.md) | `CASE latest."processed" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `RELEASENO` | `varchar` | accepted values `Release 2.5.2a` Release 2.5.2a, `Release 2.5.2b` Release 2.5.2b, `Release 2.5.2c` Release 2.5.2c, `Release 2.5.2d` Release 2.5.2d, `Release 2.5.2e` Release 2.5.2e, `Release 2.5.3a` Release 2.5.3a, `Release 2.5.3b` Release 2.5.3b, `Release 3.1.0` Release 3.1.0, `Release 3.2.0` Release 3.2.0, `Release 3.3.0` Release 3.3.0, `all` No specific release | [ADEMPIERE.AD_PACKAGE_EXP.RELEASENO](../../../source/data-model/ad/ad_package_exp.md) | `latest."releaseno"` |
| `VERSION` | `varchar` |  | [ADEMPIERE.AD_PACKAGE_EXP.VERSION](../../../source/data-model/ad/ad_package_exp.md) | `latest."version"` |
| `USERNAME` | `varchar` |  | [ADEMPIERE.AD_PACKAGE_EXP.USERNAME](../../../source/data-model/ad/ad_package_exp.md) | `latest."username"` |
| `PROCESSING` | `boolean` | not_null | [ADEMPIERE.AD_PACKAGE_EXP.PROCESSING](../../../source/data-model/ad/ad_package_exp.md) | `CASE latest."processing" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `PK_VERSION` | `varchar` | not_null | [ADEMPIERE.AD_PACKAGE_EXP.PK_VERSION](../../../source/data-model/ad/ad_package_exp.md) | `latest."pk_version"` |
| `FILE_DIRECTORY` | `varchar` |  | [ADEMPIERE.AD_PACKAGE_EXP.FILE_DIRECTORY](../../../source/data-model/ad/ad_package_exp.md) | `latest."file_directory"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.AD_PACKAGE_EXP.DESCRIPTION](../../../source/data-model/ad/ad_package_exp.md) | `latest."description"` |
| `AD_PACKAGE_EXP_UU` | `varchar` |  | [ADEMPIERE.AD_PACKAGE_EXP.AD_PACKAGE_EXP_UU](../../../source/data-model/ad/ad_package_exp.md) | `latest."ad_package_exp_uu"` |
| `DATEFROM` | `timestamp(6)` |  | [ADEMPIERE.AD_PACKAGE_EXP.DATEFROM](../../../source/data-model/ad/ad_package_exp.md) | `latest."datefrom"` |
| `ISEXPORTDICTIONARYENTITY` | `boolean` | not_null | [ADEMPIERE.AD_PACKAGE_EXP.ISEXPORTDICTIONARYENTITY](../../../source/data-model/ad/ad_package_exp.md) | `CASE latest."isexportdictionaryentity" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `AD_PACKAGE_EXP_ID` | unique | primary-key | the source's primary key |
| `AD_PACKAGE_EXP_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `AD_PACKAGE_TYPE` | accepted values `L` Local Transfer, `R` Remote Transfer, `X` XML File | code-list | the application model's list (code-declared; the dictionary can add values) |
| `NAME` | not_null | not-null | the source column is NOT NULL |
| `RELEASENO` | accepted values `Release 2.5.2a` Release 2.5.2a, `Release 2.5.2b` Release 2.5.2b, `Release 2.5.2c` Release 2.5.2c, `Release 2.5.2d` Release 2.5.2d, `Release 2.5.2e` Release 2.5.2e, `Release 2.5.3a` Release 2.5.3a, `Release 2.5.3b` Release 2.5.3b, `Release 3.1.0` Release 3.1.0, `Release 3.2.0` Release 3.2.0, `Release 3.3.0` Release 3.3.0, `all` No specific release | code-list | the application model's list (code-declared; the dictionary can add values) |
| `PROCESSING` | not_null | not-null | the source column is NOT NULL |
| `PK_VERSION` | not_null | not-null | the source column is NOT NULL |
| `ISEXPORTDICTIONARYENTITY` | not_null | not-null | the source column is NOT NULL |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='AD_PACKAGE_EXP') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'AD_PACKAGE_EXP') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "AD_PACKAGE_EXP_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "AD_PACKAGE_EXP_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "AD_PACKAGE_TYPE",
    "EMAIL",
    "INSTRUCTIONS",
    "NAME",
    case "PROCESSED" when 'Y' then true when 'N' then false end as "PROCESSED",
    "RELEASENO",
    "VERSION",
    "USERNAME",
    case "PROCESSING" when 'Y' then true when 'N' then false end as "PROCESSING",
    "PK_VERSION",
    "FILE_DIRECTORY",
    "DESCRIPTION",
    "AD_PACKAGE_EXP_UU",
    "DATEFROM",
    case "ISEXPORTDICTIONARYENTITY" when 'Y' then true when 'N' then false end as "ISEXPORTDICTIONARYENTITY",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
