---
title: "ADEMPIERE__AD_USERDEF_WIN"
order: 406
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.fb1719
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__AD_USERDEF_WIN

The silver table `silver_ADEMPIERE.AD_USERDEF_WIN` holds the source table `ADEMPIERE.AD_USERDEF_WIN` cleaned and typed for use: 19 column(s) checked by 17 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.AD_USERDEF_WIN](../../../source/data-model/ad/ad_userdef_win.md) |
| Bronze | `bronze_idem_ADEMPIERE.AD_USERDEF_WIN` |
| Relation | `silver_ADEMPIERE.AD_USERDEF_WIN` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__AD_USERDEF_WIN.sql` |
| Materialized | table |
| Key | AD_USERDEF_WIN_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `AD_USERDEF_WIN_ID` | `bigint` | unique, not_null | [ADEMPIERE.AD_USERDEF_WIN.AD_USERDEF_WIN_ID](../../../source/data-model/ad/ad_userdef_win.md) | `latest."ad_userdef_win_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.AD_USERDEF_WIN.AD_CLIENT_ID](../../../source/data-model/ad/ad_userdef_win.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.AD_USERDEF_WIN.AD_ORG_ID](../../../source/data-model/ad/ad_userdef_win.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.AD_USERDEF_WIN.ISACTIVE](../../../source/data-model/ad/ad_userdef_win.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_USERDEF_WIN.CREATED](../../../source/data-model/ad/ad_userdef_win.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.AD_USERDEF_WIN.CREATEDBY](../../../source/data-model/ad/ad_userdef_win.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_USERDEF_WIN.UPDATED](../../../source/data-model/ad/ad_userdef_win.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.AD_USERDEF_WIN.UPDATEDBY](../../../source/data-model/ad/ad_userdef_win.md) | `latest."updatedby"` |
| `AD_ROLE_ID` | `bigint` | relationships → ADEMPIERE__AD_ROLE."AD_ROLE_ID" | [ADEMPIERE.AD_USERDEF_WIN.AD_ROLE_ID](../../../source/data-model/ad/ad_userdef_win.md) | `latest."ad_role_id"` |
| `AD_USER_ID` | `bigint` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | [ADEMPIERE.AD_USERDEF_WIN.AD_USER_ID](../../../source/data-model/ad/ad_userdef_win.md) | `latest."ad_user_id"` |
| `AD_WINDOW_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_WINDOW."AD_WINDOW_ID" | [ADEMPIERE.AD_USERDEF_WIN.AD_WINDOW_ID](../../../source/data-model/ad/ad_userdef_win.md) | `latest."ad_window_id"` |
| `NAME` | `varchar` |  | [ADEMPIERE.AD_USERDEF_WIN.NAME](../../../source/data-model/ad/ad_userdef_win.md) | `latest."name"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.AD_USERDEF_WIN.DESCRIPTION](../../../source/data-model/ad/ad_userdef_win.md) | `latest."description"` |
| `HELP` | `varchar` |  | [ADEMPIERE.AD_USERDEF_WIN.HELP](../../../source/data-model/ad/ad_userdef_win.md) | `latest."help"` |
| `AD_LANGUAGE` | `varchar` | relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE" | [ADEMPIERE.AD_USERDEF_WIN.AD_LANGUAGE](../../../source/data-model/ad/ad_userdef_win.md) | `latest."ad_language"` |
| `ISDEFAULT` | `boolean` | not_null | [ADEMPIERE.AD_USERDEF_WIN.ISDEFAULT](../../../source/data-model/ad/ad_userdef_win.md) | `CASE latest."isdefault" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISREADONLY` | `boolean` | not_null | [ADEMPIERE.AD_USERDEF_WIN.ISREADONLY](../../../source/data-model/ad/ad_userdef_win.md) | `CASE latest."isreadonly" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISUSERUPDATEABLE` | `boolean` | not_null | [ADEMPIERE.AD_USERDEF_WIN.ISUSERUPDATEABLE](../../../source/data-model/ad/ad_userdef_win.md) | `CASE latest."isuserupdateable" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `AD_USERDEF_WIN_UU` | `varchar` |  | [ADEMPIERE.AD_USERDEF_WIN.AD_USERDEF_WIN_UU](../../../source/data-model/ad/ad_userdef_win.md) | `latest."ad_userdef_win_uu"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `AD_USERDEF_WIN_ID` | unique | primary-key | the source's primary key |
| `AD_USERDEF_WIN_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `AD_ROLE_ID` | relationships → ADEMPIERE__AD_ROLE."AD_ROLE_ID" | foreign-key | foreign key ADROLE_ADUSERDEFWIN |
| `AD_USER_ID` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | foreign-key | foreign key ADUSER_ADUSERDEFWIN |
| `AD_WINDOW_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_WINDOW_ID` | relationships → ADEMPIERE__AD_WINDOW."AD_WINDOW_ID" | foreign-key | foreign key ADWINDOW_ADUSERDEFWIN |
| `AD_LANGUAGE` | relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE" | foreign-key | foreign key ADLANGU_ADUSERDEFWIN |
| `ISDEFAULT` | not_null | not-null | the source column is NOT NULL |
| `ISREADONLY` | not_null | not-null | the source column is NOT NULL |
| `ISUSERUPDATEABLE` | not_null | not-null | the source column is NOT NULL |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='AD_USERDEF_WIN') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'AD_USERDEF_WIN') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "AD_USERDEF_WIN_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "AD_USERDEF_WIN_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "AD_ROLE_ID",
    "AD_USER_ID",
    "AD_WINDOW_ID",
    "NAME",
    "DESCRIPTION",
    "HELP",
    "AD_LANGUAGE",
    case "ISDEFAULT" when 'Y' then true when 'N' then false end as "ISDEFAULT",
    case "ISREADONLY" when 'Y' then true when 'N' then false end as "ISREADONLY",
    case "ISUSERUPDATEABLE" when 'Y' then true when 'N' then false end as "ISUSERUPDATEABLE",
    "AD_USERDEF_WIN_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
