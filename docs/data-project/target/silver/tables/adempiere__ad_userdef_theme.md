---
title: "ADEMPIERE__AD_USERDEF_THEME"
order: 404
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.e6da7d
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__AD_USERDEF_THEME

The silver table `silver_ADEMPIERE.AD_USERDEF_THEME` holds the source table `ADEMPIERE.AD_USERDEF_THEME` cleaned and typed for use: 15 column(s) checked by 17 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.AD_USERDEF_THEME](../../../source/data-model/ad/ad_userdef_theme.md) |
| Bronze | `bronze_idem_ADEMPIERE.AD_USERDEF_THEME` |
| Relation | `silver_ADEMPIERE.AD_USERDEF_THEME` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__AD_USERDEF_THEME.sql` |
| Materialized | table |
| Key | AD_USERDEF_THEME_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `AD_CLIENT_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" | [ADEMPIERE.AD_USERDEF_THEME.AD_CLIENT_ID](../../../source/data-model/ad/ad_userdef_theme.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | [ADEMPIERE.AD_USERDEF_THEME.AD_ORG_ID](../../../source/data-model/ad/ad_userdef_theme.md) | `latest."ad_org_id"` |
| `AD_ROLE_ID` | `bigint` | relationships → ADEMPIERE__AD_ROLE."AD_ROLE_ID" | [ADEMPIERE.AD_USERDEF_THEME.AD_ROLE_ID](../../../source/data-model/ad/ad_userdef_theme.md) | `latest."ad_role_id"` |
| `AD_USER_ID` | `bigint` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | [ADEMPIERE.AD_USERDEF_THEME.AD_USER_ID](../../../source/data-model/ad/ad_userdef_theme.md) | `latest."ad_user_id"` |
| `AD_USERDEF_THEME_ID` | `bigint` | unique, not_null | [ADEMPIERE.AD_USERDEF_THEME.AD_USERDEF_THEME_ID](../../../source/data-model/ad/ad_userdef_theme.md) | `latest."ad_userdef_theme_id"` |
| `AD_USERDEF_THEME_UU` | `varchar` |  | [ADEMPIERE.AD_USERDEF_THEME.AD_USERDEF_THEME_UU](../../../source/data-model/ad/ad_userdef_theme.md) | `latest."ad_userdef_theme_uu"` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_USERDEF_THEME.CREATED](../../../source/data-model/ad/ad_userdef_theme.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null, relationships → ADEMPIERE__AD_USER."AD_USER_ID" | [ADEMPIERE.AD_USERDEF_THEME.CREATEDBY](../../../source/data-model/ad/ad_userdef_theme.md) | `latest."createdby"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.AD_USERDEF_THEME.DESCRIPTION](../../../source/data-model/ad/ad_userdef_theme.md) | `latest."description"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.AD_USERDEF_THEME.ISACTIVE](../../../source/data-model/ad/ad_userdef_theme.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `NAME` | `varchar` | not_null | [ADEMPIERE.AD_USERDEF_THEME.NAME](../../../source/data-model/ad/ad_userdef_theme.md) | `latest."name"` |
| `THEME` | `varchar` | not_null | [ADEMPIERE.AD_USERDEF_THEME.THEME](../../../source/data-model/ad/ad_userdef_theme.md) | `latest."theme"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_USERDEF_THEME.UPDATED](../../../source/data-model/ad/ad_userdef_theme.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null, relationships → ADEMPIERE__AD_USER."AD_USER_ID" | [ADEMPIERE.AD_USERDEF_THEME.UPDATEDBY](../../../source/data-model/ad/ad_userdef_theme.md) | `latest."updatedby"` |
| `STYLESHEET` | `varchar` |  | [ADEMPIERE.AD_USERDEF_THEME.STYLESHEET](../../../source/data-model/ad/ad_userdef_theme.md) | `latest."stylesheet"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" | foreign-key | foreign key ADCLIENT_ADUSERDEFTHEME |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | foreign-key | foreign key ADORG_ADUSERDEFTHEME |
| `AD_ROLE_ID` | relationships → ADEMPIERE__AD_ROLE."AD_ROLE_ID" | foreign-key | foreign key ADROLE_ADUSERDEFTHEME |
| `AD_USER_ID` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | foreign-key | foreign key ADUSER_ADUSERDEFTHEME |
| `AD_USERDEF_THEME_ID` | unique | primary-key | the source's primary key |
| `AD_USERDEF_THEME_ID` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | foreign-key | foreign key CREATEDBY_ADUSERDEFTHEME |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `NAME` | not_null | not-null | the source column is NOT NULL |
| `THEME` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | foreign-key | foreign key UPDATEDBY_ADUSERDEFTHEME |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='AD_USERDEF_THEME') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'AD_USERDEF_THEME') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "AD_USERDEF_THEME_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    "AD_ROLE_ID",
    "AD_USER_ID",
    "AD_USERDEF_THEME_ID",
    "AD_USERDEF_THEME_UU",
    "CREATED",
    "CREATEDBY",
    "DESCRIPTION",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "NAME",
    "THEME",
    "UPDATED",
    "UPDATEDBY",
    "STYLESHEET",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
