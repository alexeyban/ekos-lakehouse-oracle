---
title: "ADEMPIERE__AD_USERDEF_THEME_DETAIL"
order: 405
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.cf5edb
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__AD_USERDEF_THEME_DETAIL

The silver table `silver_ADEMPIERE.AD_USERDEF_THEME_DETAIL` holds the source table `ADEMPIERE.AD_USERDEF_THEME_DETAIL` cleaned and typed for use: 12 column(s) checked by 17 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.AD_USERDEF_THEME_DETAIL](../../../source/data-model/ad/ad_userdef_theme_detail.md) |
| Bronze | `bronze_idem_ADEMPIERE.AD_USERDEF_THEME_DETAIL` |
| Relation | `silver_ADEMPIERE.AD_USERDEF_THEME_DETAIL` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__AD_USERDEF_THEME_DETAIL.sql` |
| Materialized | table |
| Key | AD_USERDEF_THEME_DETAIL_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `AD_CLIENT_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" | [ADEMPIERE.AD_USERDEF_THEME_DETAIL.AD_CLIENT_ID](../../../source/data-model/ad/ad_userdef_theme_detail.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | [ADEMPIERE.AD_USERDEF_THEME_DETAIL.AD_ORG_ID](../../../source/data-model/ad/ad_userdef_theme_detail.md) | `latest."ad_org_id"` |
| `AD_USERDEF_THEME_DETAIL_ID` | `bigint` | unique, not_null | [ADEMPIERE.AD_USERDEF_THEME_DETAIL.AD_USERDEF_THEME_DETAIL_ID](../../../source/data-model/ad/ad_userdef_theme_detail.md) | `latest."ad_userdef_theme_detail_id"` |
| `AD_USERDEF_THEME_DETAIL_UU` | `varchar` |  | [ADEMPIERE.AD_USERDEF_THEME_DETAIL.AD_USERDEF_THEME_DETAIL_UU](../../../source/data-model/ad/ad_userdef_theme_detail.md) | `latest."ad_userdef_theme_detail_uu"` |
| `AD_USERDEF_THEME_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_USERDEF_THEME."AD_USERDEF_THEME_ID" | [ADEMPIERE.AD_USERDEF_THEME_DETAIL.AD_USERDEF_THEME_ID](../../../source/data-model/ad/ad_userdef_theme_detail.md) | `latest."ad_userdef_theme_id"` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_USERDEF_THEME_DETAIL.CREATED](../../../source/data-model/ad/ad_userdef_theme_detail.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null, relationships → ADEMPIERE__AD_USER."AD_USER_ID" | [ADEMPIERE.AD_USERDEF_THEME_DETAIL.CREATEDBY](../../../source/data-model/ad/ad_userdef_theme_detail.md) | `latest."createdby"` |
| `CURRENTVALUE` | `varchar` | not_null | [ADEMPIERE.AD_USERDEF_THEME_DETAIL.CURRENTVALUE](../../../source/data-model/ad/ad_userdef_theme_detail.md) | `latest."currentvalue"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.AD_USERDEF_THEME_DETAIL.ISACTIVE](../../../source/data-model/ad/ad_userdef_theme_detail.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `NEWVALUE` | `varchar` | not_null | [ADEMPIERE.AD_USERDEF_THEME_DETAIL.NEWVALUE](../../../source/data-model/ad/ad_userdef_theme_detail.md) | `latest."newvalue"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_USERDEF_THEME_DETAIL.UPDATED](../../../source/data-model/ad/ad_userdef_theme_detail.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null, relationships → ADEMPIERE__AD_USER."AD_USER_ID" | [ADEMPIERE.AD_USERDEF_THEME_DETAIL.UPDATEDBY](../../../source/data-model/ad/ad_userdef_theme_detail.md) | `latest."updatedby"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" | foreign-key | foreign key ADCLIENT_ADUSERDEFTHEMEDETAIL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | foreign-key | foreign key ADORG_ADUSERDEFTHEMEDETAIL |
| `AD_USERDEF_THEME_DETAIL_ID` | unique | primary-key | the source's primary key |
| `AD_USERDEF_THEME_DETAIL_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_USERDEF_THEME_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_USERDEF_THEME_ID` | relationships → ADEMPIERE__AD_USERDEF_THEME."AD_USERDEF_THEME_ID" | foreign-key | foreign key ADUSERDEFTHEME_ADUSERDEFTHEMEDETAIL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | foreign-key | foreign key CREATEDBY_ADUSERDEFTHEMEDETAIL |
| `CURRENTVALUE` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `NEWVALUE` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | foreign-key | foreign key UPDATEDBY_ADUSERDEFTHEMEDETAIL |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='AD_USERDEF_THEME_DETAIL') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'AD_USERDEF_THEME_DETAIL') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "AD_USERDEF_THEME_DETAIL_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    "AD_USERDEF_THEME_DETAIL_ID",
    "AD_USERDEF_THEME_DETAIL_UU",
    "AD_USERDEF_THEME_ID",
    "CREATED",
    "CREATEDBY",
    "CURRENTVALUE",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "NEWVALUE",
    "UPDATED",
    "UPDATEDBY",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
