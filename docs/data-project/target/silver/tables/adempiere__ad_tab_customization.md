---
title: "ADEMPIERE__AD_TAB_CUSTOMIZATION"
order: 371
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.e07bcc
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__AD_TAB_CUSTOMIZATION

The silver table `silver_ADEMPIERE.AD_TAB_CUSTOMIZATION` holds the source table `ADEMPIERE.AD_TAB_CUSTOMIZATION` cleaned and typed for use: 15 column(s) checked by 15 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.AD_TAB_CUSTOMIZATION](../../../source/data-model/ad/ad_tab_customization.md) |
| Bronze | `bronze_idem_ADEMPIERE.AD_TAB_CUSTOMIZATION` |
| Relation | `silver_ADEMPIERE.AD_TAB_CUSTOMIZATION` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__AD_TAB_CUSTOMIZATION.sql` |
| Materialized | table |
| Key | AD_TAB_CUSTOMIZATION_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.AD_TAB_CUSTOMIZATION.AD_CLIENT_ID](../../../source/data-model/ad/ad_tab_customization.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.AD_TAB_CUSTOMIZATION.AD_ORG_ID](../../../source/data-model/ad/ad_tab_customization.md) | `latest."ad_org_id"` |
| `AD_TAB_CUSTOMIZATION_ID` | `bigint` | unique, not_null | [ADEMPIERE.AD_TAB_CUSTOMIZATION.AD_TAB_CUSTOMIZATION_ID](../../../source/data-model/ad/ad_tab_customization.md) | `latest."ad_tab_customization_id"` |
| `AD_TAB_ID` | `bigint` | relationships → ADEMPIERE__AD_TAB."AD_TAB_ID" | [ADEMPIERE.AD_TAB_CUSTOMIZATION.AD_TAB_ID](../../../source/data-model/ad/ad_tab_customization.md) | `latest."ad_tab_id"` |
| `AD_USER_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_USER."AD_USER_ID" | [ADEMPIERE.AD_TAB_CUSTOMIZATION.AD_USER_ID](../../../source/data-model/ad/ad_tab_customization.md) | `latest."ad_user_id"` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_TAB_CUSTOMIZATION.CREATED](../../../source/data-model/ad/ad_tab_customization.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.AD_TAB_CUSTOMIZATION.CREATEDBY](../../../source/data-model/ad/ad_tab_customization.md) | `latest."createdby"` |
| `CUSTOM` | `varchar` | not_null | [ADEMPIERE.AD_TAB_CUSTOMIZATION.CUSTOM](../../../source/data-model/ad/ad_tab_customization.md) | `latest."custom"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.AD_TAB_CUSTOMIZATION.ISACTIVE](../../../source/data-model/ad/ad_tab_customization.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_TAB_CUSTOMIZATION.UPDATED](../../../source/data-model/ad/ad_tab_customization.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.AD_TAB_CUSTOMIZATION.UPDATEDBY](../../../source/data-model/ad/ad_tab_customization.md) | `latest."updatedby"` |
| `AD_TAB_CUSTOMIZATION_UU` | `varchar` |  | [ADEMPIERE.AD_TAB_CUSTOMIZATION.AD_TAB_CUSTOMIZATION_UU](../../../source/data-model/ad/ad_tab_customization.md) | `latest."ad_tab_customization_uu"` |
| `ISDISPLAYEDGRID` | `varchar` | accepted values `N` No, `Y` Yes | [ADEMPIERE.AD_TAB_CUSTOMIZATION.ISDISPLAYEDGRID](../../../source/data-model/ad/ad_tab_customization.md) | `latest."isdisplayedgrid"` |
| `ISQUICKFORM` | `boolean` |  | [ADEMPIERE.AD_TAB_CUSTOMIZATION.ISQUICKFORM](../../../source/data-model/ad/ad_tab_customization.md) | `CASE latest."isquickform" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISAUTOHIDEEMPTYCOLUMN` | `varchar` | accepted values `N` No, `Y` Yes | [ADEMPIERE.AD_TAB_CUSTOMIZATION.ISAUTOHIDEEMPTYCOLUMN](../../../source/data-model/ad/ad_tab_customization.md) | `latest."isautohideemptycolumn"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_TAB_CUSTOMIZATION_ID` | unique | primary-key | the source's primary key |
| `AD_TAB_CUSTOMIZATION_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_TAB_ID` | relationships → ADEMPIERE__AD_TAB."AD_TAB_ID" | foreign-key | foreign key ADTAB_ADTABCUSTOMIZATION |
| `AD_USER_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_USER_ID` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | foreign-key | foreign key ADUSER_ADTABCUSTOMIZATION |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `CUSTOM` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `ISDISPLAYEDGRID` | accepted values `N` No, `Y` Yes | code-list | the application model's list (code-declared; the dictionary can add values) |
| `ISAUTOHIDEEMPTYCOLUMN` | accepted values `N` No, `Y` Yes | code-list | the application model's list (code-declared; the dictionary can add values) |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='AD_TAB_CUSTOMIZATION') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'AD_TAB_CUSTOMIZATION') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "AD_TAB_CUSTOMIZATION_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    "AD_TAB_CUSTOMIZATION_ID",
    "AD_TAB_ID",
    "AD_USER_ID",
    "CREATED",
    "CREATEDBY",
    "CUSTOM",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "UPDATED",
    "UPDATEDBY",
    "AD_TAB_CUSTOMIZATION_UU",
    "ISDISPLAYEDGRID",
    case "ISQUICKFORM" when 'Y' then true when 'N' then false end as "ISQUICKFORM",
    "ISAUTOHIDEEMPTYCOLUMN",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
