---
title: "ADEMPIERE__AD_USERDEF_TAB"
order: 403
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.f71f52
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__AD_USERDEF_TAB

The silver table `silver_ADEMPIERE.AD_USERDEF_TAB` holds the source table `ADEMPIERE.AD_USERDEF_TAB` cleaned and typed for use: 27 column(s) checked by 18 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.AD_USERDEF_TAB](../../../source/data-model/ad/ad_userdef_tab.md) |
| Bronze | `bronze_idem_ADEMPIERE.AD_USERDEF_TAB` |
| Relation | `silver_ADEMPIERE.AD_USERDEF_TAB` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__AD_USERDEF_TAB.sql` |
| Materialized | table |
| Key | AD_USERDEF_TAB_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `AD_USERDEF_TAB_ID` | `bigint` | unique, not_null | [ADEMPIERE.AD_USERDEF_TAB.AD_USERDEF_TAB_ID](../../../source/data-model/ad/ad_userdef_tab.md) | `latest."ad_userdef_tab_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.AD_USERDEF_TAB.AD_CLIENT_ID](../../../source/data-model/ad/ad_userdef_tab.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.AD_USERDEF_TAB.AD_ORG_ID](../../../source/data-model/ad/ad_userdef_tab.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.AD_USERDEF_TAB.ISACTIVE](../../../source/data-model/ad/ad_userdef_tab.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_USERDEF_TAB.CREATED](../../../source/data-model/ad/ad_userdef_tab.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.AD_USERDEF_TAB.CREATEDBY](../../../source/data-model/ad/ad_userdef_tab.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_USERDEF_TAB.UPDATED](../../../source/data-model/ad/ad_userdef_tab.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.AD_USERDEF_TAB.UPDATEDBY](../../../source/data-model/ad/ad_userdef_tab.md) | `latest."updatedby"` |
| `AD_USERDEF_WIN_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_USERDEF_WIN."AD_USERDEF_WIN_ID" | [ADEMPIERE.AD_USERDEF_TAB.AD_USERDEF_WIN_ID](../../../source/data-model/ad/ad_userdef_tab.md) | `latest."ad_userdef_win_id"` |
| `AD_TAB_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_TAB."AD_TAB_ID" | [ADEMPIERE.AD_USERDEF_TAB.AD_TAB_ID](../../../source/data-model/ad/ad_userdef_tab.md) | `latest."ad_tab_id"` |
| `ISMULTIROWONLY` | `boolean` | not_null | [ADEMPIERE.AD_USERDEF_TAB.ISMULTIROWONLY](../../../source/data-model/ad/ad_userdef_tab.md) | `CASE latest."ismultirowonly" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `NAME` | `varchar` |  | [ADEMPIERE.AD_USERDEF_TAB.NAME](../../../source/data-model/ad/ad_userdef_tab.md) | `latest."name"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.AD_USERDEF_TAB.DESCRIPTION](../../../source/data-model/ad/ad_userdef_tab.md) | `latest."description"` |
| `HELP` | `varchar` |  | [ADEMPIERE.AD_USERDEF_TAB.HELP](../../../source/data-model/ad/ad_userdef_tab.md) | `latest."help"` |
| `ISREADONLY` | `boolean` |  | [ADEMPIERE.AD_USERDEF_TAB.ISREADONLY](../../../source/data-model/ad/ad_userdef_tab.md) | `CASE latest."isreadonly" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISSINGLEROW` | `boolean` |  | [ADEMPIERE.AD_USERDEF_TAB.ISSINGLEROW](../../../source/data-model/ad/ad_userdef_tab.md) | `CASE latest."issinglerow" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `AD_USERDEF_TAB_UU` | `varchar` |  | [ADEMPIERE.AD_USERDEF_TAB.AD_USERDEF_TAB_UU](../../../source/data-model/ad/ad_userdef_tab.md) | `latest."ad_userdef_tab_uu"` |
| `READONLYLOGIC` | `varchar` |  | [ADEMPIERE.AD_USERDEF_TAB.READONLYLOGIC](../../../source/data-model/ad/ad_userdef_tab.md) | `latest."readonlylogic"` |
| `WHERECLAUSE` | `varchar` |  | [ADEMPIERE.AD_USERDEF_TAB.WHERECLAUSE](../../../source/data-model/ad/ad_userdef_tab.md) | `latest."whereclause"` |
| `ORDERBYCLAUSE` | `varchar` |  | [ADEMPIERE.AD_USERDEF_TAB.ORDERBYCLAUSE](../../../source/data-model/ad/ad_userdef_tab.md) | `latest."orderbyclause"` |
| `SEQNO` | `bigint` |  | [ADEMPIERE.AD_USERDEF_TAB.SEQNO](../../../source/data-model/ad/ad_userdef_tab.md) | `latest."seqno"` |
| `AD_PROCESS_ID` | `bigint` | relationships → ADEMPIERE__AD_PROCESS."AD_PROCESS_ID" | [ADEMPIERE.AD_USERDEF_TAB.AD_PROCESS_ID](../../../source/data-model/ad/ad_userdef_tab.md) | `latest."ad_process_id"` |
| `DISPLAYLOGIC` | `varchar` |  | [ADEMPIERE.AD_USERDEF_TAB.DISPLAYLOGIC](../../../source/data-model/ad/ad_userdef_tab.md) | `latest."displaylogic"` |
| `ISLOOKUPONLYSELECTION` | `varchar` | accepted values `N` No, `Y` Yes | [ADEMPIERE.AD_USERDEF_TAB.ISLOOKUPONLYSELECTION](../../../source/data-model/ad/ad_userdef_tab.md) | `latest."islookuponlyselection"` |
| `ISALLOWADVANCEDLOOKUP` | `varchar` | accepted values `N` No, `Y` Yes | [ADEMPIERE.AD_USERDEF_TAB.ISALLOWADVANCEDLOOKUP](../../../source/data-model/ad/ad_userdef_tab.md) | `latest."isallowadvancedlookup"` |
| `ISHIGHVOLUME` | `varchar` | accepted values `N` No, `Y` Yes | [ADEMPIERE.AD_USERDEF_TAB.ISHIGHVOLUME](../../../source/data-model/ad/ad_userdef_tab.md) | `latest."ishighvolume"` |
| `DELETECONFIRMATIONLOGIC` | `varchar` |  | [ADEMPIERE.AD_USERDEF_TAB.DELETECONFIRMATIONLOGIC](../../../source/data-model/ad/ad_userdef_tab.md) | `latest."deleteconfirmationlogic"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `AD_USERDEF_TAB_ID` | unique | primary-key | the source's primary key |
| `AD_USERDEF_TAB_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `AD_USERDEF_WIN_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_USERDEF_WIN_ID` | relationships → ADEMPIERE__AD_USERDEF_WIN."AD_USERDEF_WIN_ID" | foreign-key | foreign key ADUSERDEFWIN_ADUSERDEFTAB |
| `AD_TAB_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_TAB_ID` | relationships → ADEMPIERE__AD_TAB."AD_TAB_ID" | foreign-key | foreign key ADTAB_ADUSERDEFTAB |
| `ISMULTIROWONLY` | not_null | not-null | the source column is NOT NULL |
| `AD_PROCESS_ID` | relationships → ADEMPIERE__AD_PROCESS."AD_PROCESS_ID" | foreign-key | foreign key ADPROCESS_ADUSERDEFTAB |
| `ISLOOKUPONLYSELECTION` | accepted values `N` No, `Y` Yes | code-list | the application model's list (code-declared; the dictionary can add values) |
| `ISALLOWADVANCEDLOOKUP` | accepted values `N` No, `Y` Yes | code-list | the application model's list (code-declared; the dictionary can add values) |
| `ISHIGHVOLUME` | accepted values `N` No, `Y` Yes | code-list | the application model's list (code-declared; the dictionary can add values) |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='AD_USERDEF_TAB') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'AD_USERDEF_TAB') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "AD_USERDEF_TAB_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "AD_USERDEF_TAB_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "AD_USERDEF_WIN_ID",
    "AD_TAB_ID",
    case "ISMULTIROWONLY" when 'Y' then true when 'N' then false end as "ISMULTIROWONLY",
    "NAME",
    "DESCRIPTION",
    "HELP",
    case "ISREADONLY" when 'Y' then true when 'N' then false end as "ISREADONLY",
    case "ISSINGLEROW" when 'Y' then true when 'N' then false end as "ISSINGLEROW",
    "AD_USERDEF_TAB_UU",
    "READONLYLOGIC",
    "WHERECLAUSE",
    "ORDERBYCLAUSE",
    "SEQNO",
    "AD_PROCESS_ID",
    "DISPLAYLOGIC",
    "ISLOOKUPONLYSELECTION",
    "ISALLOWADVANCEDLOOKUP",
    "ISHIGHVOLUME",
    "DELETECONFIRMATIONLOGIC",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
