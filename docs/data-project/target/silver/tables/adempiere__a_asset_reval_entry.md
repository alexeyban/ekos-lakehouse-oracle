---
title: "ADEMPIERE__A_ASSET_REVAL_ENTRY"
order: 475
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.54dff1
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__A_ASSET_REVAL_ENTRY

|  |  |
|---|---|
| Source | [ADEMPIERE.A_ASSET_REVAL_ENTRY](../../../source/tables/adempiere.a_asset_reval_entry.md) |
| Bronze | `bronze_idem_ADEMPIERE.A_ASSET_REVAL_ENTRY` |
| Relation | `silver_ADEMPIERE.A_ASSET_REVAL_ENTRY` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__A_ASSET_REVAL_ENTRY.sql` |
| Materialized | table |
| Key | A_ASSET_REVAL_ENTRY_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `A_ASSET_REVAL_ENTRY_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.A_ASSET_REVAL_ENTRY.A_ASSET_REVAL_ENTRY_ID](../../../source/tables/adempiere.a_asset_reval_entry.md) | `latest."a_asset_reval_entry_id"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.A_ASSET_REVAL_ENTRY.AD_CLIENT_ID](../../../source/tables/adempiere.a_asset_reval_entry.md) | `latest."ad_client_id"` |
| `A_EFFECTIVE_DATE` | `timestamp(6)` |  | not_null | [ADEMPIERE.A_ASSET_REVAL_ENTRY.A_EFFECTIVE_DATE](../../../source/tables/adempiere.a_asset_reval_entry.md) | `latest."a_effective_date"` |
| `A_REVAL_CAL_METHOD` | `varchar` |  | not_null, accepted_values ['DFT', 'IDF', 'YBF'] | [ADEMPIERE.A_ASSET_REVAL_ENTRY.A_REVAL_CAL_METHOD](../../../source/tables/adempiere.a_asset_reval_entry.md) | `latest."a_reval_cal_method"` |
| `A_REVAL_MULTIPLIER` | `varchar` |  | not_null, accepted_values ['FAC', 'IND'] | [ADEMPIERE.A_ASSET_REVAL_ENTRY.A_REVAL_MULTIPLIER](../../../source/tables/adempiere.a_asset_reval_entry.md) | `latest."a_reval_multiplier"` |
| `C_CURRENCY_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID" | [ADEMPIERE.A_ASSET_REVAL_ENTRY.C_CURRENCY_ID](../../../source/tables/adempiere.a_asset_reval_entry.md) | `latest."c_currency_id"` |
| `C_PERIOD_ID` | `bigint` |  | relationships → ADEMPIERE__C_PERIOD."C_PERIOD_ID" | [ADEMPIERE.A_ASSET_REVAL_ENTRY.C_PERIOD_ID](../../../source/tables/adempiere.a_asset_reval_entry.md) | `latest."c_period_id"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.A_ASSET_REVAL_ENTRY.CREATEDBY](../../../source/tables/adempiere.a_asset_reval_entry.md) | `latest."createdby"` |
| `DATEDOC` | `timestamp(6)` |  |  | [ADEMPIERE.A_ASSET_REVAL_ENTRY.DATEDOC](../../../source/tables/adempiere.a_asset_reval_entry.md) | `latest."datedoc"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.A_ASSET_REVAL_ENTRY.UPDATEDBY](../../../source/tables/adempiere.a_asset_reval_entry.md) | `latest."updatedby"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.A_ASSET_REVAL_ENTRY.UPDATED](../../../source/tables/adempiere.a_asset_reval_entry.md) | `latest."updated"` |
| `PROCESSING` | `boolean` |  | not_null | [ADEMPIERE.A_ASSET_REVAL_ENTRY.PROCESSING](../../../source/tables/adempiere.a_asset_reval_entry.md) | `CASE latest."processing" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `PROCESSED` | `boolean` |  | not_null | [ADEMPIERE.A_ASSET_REVAL_ENTRY.PROCESSED](../../../source/tables/adempiere.a_asset_reval_entry.md) | `CASE latest."processed" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `POSTINGTYPE` | `varchar` |  | not_null, accepted_values ['A', 'B', 'E', 'R', 'S'] | [ADEMPIERE.A_ASSET_REVAL_ENTRY.POSTINGTYPE](../../../source/tables/adempiere.a_asset_reval_entry.md) | `latest."postingtype"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.A_ASSET_REVAL_ENTRY.ISACTIVE](../../../source/tables/adempiere.a_asset_reval_entry.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `GL_CATEGORY_ID` | `bigint` |  | relationships → ADEMPIERE__GL_CATEGORY."GL_CATEGORY_ID" | [ADEMPIERE.A_ASSET_REVAL_ENTRY.GL_CATEGORY_ID](../../../source/tables/adempiere.a_asset_reval_entry.md) | `latest."gl_category_id"` |
| `DOCUMENTNO` | `varchar` |  | not_null | [ADEMPIERE.A_ASSET_REVAL_ENTRY.DOCUMENTNO](../../../source/tables/adempiere.a_asset_reval_entry.md) | `latest."documentno"` |
| `DESCRIPTION` | `varchar` |  | not_null | [ADEMPIERE.A_ASSET_REVAL_ENTRY.DESCRIPTION](../../../source/tables/adempiere.a_asset_reval_entry.md) | `latest."description"` |
| `DATEACCT` | `timestamp(6)` |  |  | [ADEMPIERE.A_ASSET_REVAL_ENTRY.DATEACCT](../../../source/tables/adempiere.a_asset_reval_entry.md) | `latest."dateacct"` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.A_ASSET_REVAL_ENTRY.CREATED](../../../source/tables/adempiere.a_asset_reval_entry.md) | `latest."created"` |
| `C_DOCTYPE_ID` | `bigint` |  | relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID" | [ADEMPIERE.A_ASSET_REVAL_ENTRY.C_DOCTYPE_ID](../../../source/tables/adempiere.a_asset_reval_entry.md) | `latest."c_doctype_id"` |
| `C_ACCTSCHEMA_ID` | `bigint` |  | relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID" | [ADEMPIERE.A_ASSET_REVAL_ENTRY.C_ACCTSCHEMA_ID](../../../source/tables/adempiere.a_asset_reval_entry.md) | `latest."c_acctschema_id"` |
| `A_REVAL_EFFECTIVE_DATE` | `varchar` |  | not_null, accepted_values ['DA', 'RD', 'SD'] | [ADEMPIERE.A_ASSET_REVAL_ENTRY.A_REVAL_EFFECTIVE_DATE](../../../source/tables/adempiere.a_asset_reval_entry.md) | `latest."a_reval_effective_date"` |
| `A_REV_CODE` | `varchar` |  | not_null, accepted_values ['R01', 'R02', 'R03'] | [ADEMPIERE.A_ASSET_REVAL_ENTRY.A_REV_CODE](../../../source/tables/adempiere.a_asset_reval_entry.md) | `latest."a_rev_code"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.A_ASSET_REVAL_ENTRY.AD_ORG_ID](../../../source/tables/adempiere.a_asset_reval_entry.md) | `latest."ad_org_id"` |
| `A_ASSET_REVAL_ENTRY_UU` | `varchar` |  |  | [ADEMPIERE.A_ASSET_REVAL_ENTRY.A_ASSET_REVAL_ENTRY_UU](../../../source/tables/adempiere.a_asset_reval_entry.md) | `latest."a_asset_reval_entry_uu"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `A_ASSET_REVAL_ENTRY_ID` | unique | primary-key | the source's primary key | — |
| `A_ASSET_REVAL_ENTRY_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `A_EFFECTIVE_DATE` | not_null | not-null | the source column is NOT NULL | — |
| `A_REVAL_CAL_METHOD` | not_null | not-null | the source column is NOT NULL | — |
| `A_REVAL_CAL_METHOD` | accepted_values ['DFT', 'IDF', 'YBF'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `A_REVAL_MULTIPLIER` | not_null | not-null | the source column is NOT NULL | — |
| `A_REVAL_MULTIPLIER` | accepted_values ['FAC', 'IND'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `C_CURRENCY_ID` | not_null | not-null | the source column is NOT NULL | — |
| `C_CURRENCY_ID` | relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID" | foreign-key | foreign key CCURRENCY_AASSETREVALENTRY | — |
| `C_PERIOD_ID` | relationships → ADEMPIERE__C_PERIOD."C_PERIOD_ID" | foreign-key | foreign key CPERIOD_AASSETREVALENTRY | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `PROCESSING` | not_null | not-null | the source column is NOT NULL | — |
| `PROCESSED` | not_null | not-null | the source column is NOT NULL | — |
| `POSTINGTYPE` | not_null | not-null | the source column is NOT NULL | — |
| `POSTINGTYPE` | accepted_values ['A', 'B', 'E', 'R', 'S'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `GL_CATEGORY_ID` | relationships → ADEMPIERE__GL_CATEGORY."GL_CATEGORY_ID" | foreign-key | foreign key GLCATEGORY_AASSETREVALENTRY | — |
| `DOCUMENTNO` | not_null | not-null | the source column is NOT NULL | — |
| `DESCRIPTION` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `C_DOCTYPE_ID` | relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID" | foreign-key | foreign key CDOCTYPE_AASSETREVALENTRY | — |
| `C_ACCTSCHEMA_ID` | relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID" | foreign-key | foreign key CACCTSCHEMA_AASSETREVALENTRY | — |
| `A_REVAL_EFFECTIVE_DATE` | not_null | not-null | the source column is NOT NULL | — |
| `A_REVAL_EFFECTIVE_DATE` | accepted_values ['DA', 'RD', 'SD'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `A_REV_CODE` | not_null | not-null | the source column is NOT NULL | — |
| `A_REV_CODE` | accepted_values ['R01', 'R02', 'R03'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='A_ASSET_REVAL_ENTRY') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'A_ASSET_REVAL_ENTRY') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "A_ASSET_REVAL_ENTRY_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "A_ASSET_REVAL_ENTRY_ID",
    "AD_CLIENT_ID",
    "A_EFFECTIVE_DATE",
    "A_REVAL_CAL_METHOD",
    "A_REVAL_MULTIPLIER",
    "C_CURRENCY_ID",
    "C_PERIOD_ID",
    "CREATEDBY",
    "DATEDOC",
    "UPDATEDBY",
    "UPDATED",
    case "PROCESSING" when 'Y' then true when 'N' then false end as "PROCESSING",
    case "PROCESSED" when 'Y' then true when 'N' then false end as "PROCESSED",
    "POSTINGTYPE",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "GL_CATEGORY_ID",
    "DOCUMENTNO",
    "DESCRIPTION",
    "DATEACCT",
    "CREATED",
    "C_DOCTYPE_ID",
    "C_ACCTSCHEMA_ID",
    "A_REVAL_EFFECTIVE_DATE",
    "A_REV_CODE",
    "AD_ORG_ID",
    "A_ASSET_REVAL_ENTRY_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
