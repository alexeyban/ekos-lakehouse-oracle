---
title: "ADEMPIERE__AD_TOOLBARBUTTON"
order: 377
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.9638ae
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__AD_TOOLBARBUTTON

The silver table `silver_ADEMPIERE.AD_TOOLBARBUTTON` holds the source table `ADEMPIERE.AD_TOOLBARBUTTON` cleaned and typed for use: 28 column(s) checked by 20 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.AD_TOOLBARBUTTON](../../../source/data-model/ad/ad_toolbarbutton.md) |
| Bronze | `bronze_idem_ADEMPIERE.AD_TOOLBARBUTTON` |
| Relation | `silver_ADEMPIERE.AD_TOOLBARBUTTON` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__AD_TOOLBARBUTTON.sql` |
| Materialized | table |
| Key | AD_TOOLBARBUTTON_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `ACTIONCLASSNAME` | `varchar` |  | [ADEMPIERE.AD_TOOLBARBUTTON.ACTIONCLASSNAME](../../../source/data-model/ad/ad_toolbarbutton.md) | `latest."actionclassname"` |
| `ACTIONNAME` | `varchar` |  | [ADEMPIERE.AD_TOOLBARBUTTON.ACTIONNAME](../../../source/data-model/ad/ad_toolbarbutton.md) | `latest."actionname"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.AD_TOOLBARBUTTON.AD_CLIENT_ID](../../../source/data-model/ad/ad_toolbarbutton.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.AD_TOOLBARBUTTON.AD_ORG_ID](../../../source/data-model/ad/ad_toolbarbutton.md) | `latest."ad_org_id"` |
| `AD_TOOLBARBUTTON_ID` | `bigint` | unique, not_null | [ADEMPIERE.AD_TOOLBARBUTTON.AD_TOOLBARBUTTON_ID](../../../source/data-model/ad/ad_toolbarbutton.md) | `latest."ad_toolbarbutton_id"` |
| `CLASSNAME` | `varchar` |  | [ADEMPIERE.AD_TOOLBARBUTTON.CLASSNAME](../../../source/data-model/ad/ad_toolbarbutton.md) | `latest."classname"` |
| `COMPONENTNAME` | `varchar` | not_null | [ADEMPIERE.AD_TOOLBARBUTTON.COMPONENTNAME](../../../source/data-model/ad/ad_toolbarbutton.md) | `latest."componentname"` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_TOOLBARBUTTON.CREATED](../../../source/data-model/ad/ad_toolbarbutton.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.AD_TOOLBARBUTTON.CREATEDBY](../../../source/data-model/ad/ad_toolbarbutton.md) | `latest."createdby"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.AD_TOOLBARBUTTON.ISACTIVE](../../../source/data-model/ad/ad_toolbarbutton.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISCUSTOMIZATION` | `boolean` | not_null | [ADEMPIERE.AD_TOOLBARBUTTON.ISCUSTOMIZATION](../../../source/data-model/ad/ad_toolbarbutton.md) | `CASE latest."iscustomization" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `KEYSTROKE_KEYCODE` | `bigint` |  | [ADEMPIERE.AD_TOOLBARBUTTON.KEYSTROKE_KEYCODE](../../../source/data-model/ad/ad_toolbarbutton.md) | `latest."keystroke_keycode"` |
| `KEYSTROKE_MODIFIERS` | `bigint` |  | [ADEMPIERE.AD_TOOLBARBUTTON.KEYSTROKE_MODIFIERS](../../../source/data-model/ad/ad_toolbarbutton.md) | `latest."keystroke_modifiers"` |
| `NAME` | `varchar` | not_null | [ADEMPIERE.AD_TOOLBARBUTTON.NAME](../../../source/data-model/ad/ad_toolbarbutton.md) | `latest."name"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_TOOLBARBUTTON.UPDATED](../../../source/data-model/ad/ad_toolbarbutton.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.AD_TOOLBARBUTTON.UPDATEDBY](../../../source/data-model/ad/ad_toolbarbutton.md) | `latest."updatedby"` |
| `AD_TOOLBARBUTTON_UU` | `varchar` |  | [ADEMPIERE.AD_TOOLBARBUTTON.AD_TOOLBARBUTTON_UU](../../../source/data-model/ad/ad_toolbarbutton.md) | `latest."ad_toolbarbutton_uu"` |
| `ACTION` | `varchar` | not_null, accepted values `B` Workbench, `D` Detail, `F` WorkFlow, `I` Info, `P` Process, `R` Report, `T` Task, `W` Window, `X` Form | [ADEMPIERE.AD_TOOLBARBUTTON.ACTION](../../../source/data-model/ad/ad_toolbarbutton.md) | `latest."action"` |
| `AD_TAB_ID` | `bigint` | relationships → ADEMPIERE__AD_TAB."AD_TAB_ID" | [ADEMPIERE.AD_TOOLBARBUTTON.AD_TAB_ID](../../../source/data-model/ad/ad_toolbarbutton.md) | `latest."ad_tab_id"` |
| `AD_PROCESS_ID` | `bigint` | relationships → ADEMPIERE__AD_PROCESS."AD_PROCESS_ID" | [ADEMPIERE.AD_TOOLBARBUTTON.AD_PROCESS_ID](../../../source/data-model/ad/ad_toolbarbutton.md) | `latest."ad_process_id"` |
| `DISPLAYLOGIC` | `varchar` |  | [ADEMPIERE.AD_TOOLBARBUTTON.DISPLAYLOGIC](../../../source/data-model/ad/ad_toolbarbutton.md) | `latest."displaylogic"` |
| `SEQNO` | `bigint` |  | [ADEMPIERE.AD_TOOLBARBUTTON.SEQNO](../../../source/data-model/ad/ad_toolbarbutton.md) | `latest."seqno"` |
| `ISADVANCEDBUTTON` | `boolean` | not_null | [ADEMPIERE.AD_TOOLBARBUTTON.ISADVANCEDBUTTON](../../../source/data-model/ad/ad_toolbarbutton.md) | `CASE latest."isadvancedbutton" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISADDSEPARATOR` | `boolean` | not_null | [ADEMPIERE.AD_TOOLBARBUTTON.ISADDSEPARATOR](../../../source/data-model/ad/ad_toolbarbutton.md) | `CASE latest."isaddseparator" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ENTITYTYPE` | `varchar` | not_null, relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE" | [ADEMPIERE.AD_TOOLBARBUTTON.ENTITYTYPE](../../../source/data-model/ad/ad_toolbarbutton.md) | `latest."entitytype"` |
| `ISSHOWMORE` | `boolean` |  | [ADEMPIERE.AD_TOOLBARBUTTON.ISSHOWMORE](../../../source/data-model/ad/ad_toolbarbutton.md) | `CASE latest."isshowmore" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `READONLYLOGIC` | `varchar` |  | [ADEMPIERE.AD_TOOLBARBUTTON.READONLYLOGIC](../../../source/data-model/ad/ad_toolbarbutton.md) | `latest."readonlylogic"` |
| `PRESSEDLOGIC` | `varchar` |  | [ADEMPIERE.AD_TOOLBARBUTTON.PRESSEDLOGIC](../../../source/data-model/ad/ad_toolbarbutton.md) | `latest."pressedlogic"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_TOOLBARBUTTON_ID` | unique | primary-key | the source's primary key |
| `AD_TOOLBARBUTTON_ID` | not_null | not-null | the source column is NOT NULL |
| `COMPONENTNAME` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `ISCUSTOMIZATION` | not_null | not-null | the source column is NOT NULL |
| `NAME` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `ACTION` | not_null | not-null | the source column is NOT NULL |
| `ACTION` | accepted values `B` Workbench, `D` Detail, `F` WorkFlow, `I` Info, `P` Process, `R` Report, `T` Task, `W` Window, `X` Form | code-list | the application model's list (code-declared; the dictionary can add values) |
| `AD_TAB_ID` | relationships → ADEMPIERE__AD_TAB."AD_TAB_ID" | foreign-key | foreign key ADTAB_ADTOOLBARBUTTON |
| `AD_PROCESS_ID` | relationships → ADEMPIERE__AD_PROCESS."AD_PROCESS_ID" | foreign-key | foreign key ADPROCESS_ADTOOLBARBUTTON |
| `ISADVANCEDBUTTON` | not_null | not-null | the source column is NOT NULL |
| `ISADDSEPARATOR` | not_null | not-null | the source column is NOT NULL |
| `ENTITYTYPE` | not_null | not-null | the source column is NOT NULL |
| `ENTITYTYPE` | relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE" | foreign-key | foreign key ENTITYTYPE_ADTOOLBARBUTTON |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='AD_TOOLBARBUTTON') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'AD_TOOLBARBUTTON') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "AD_TOOLBARBUTTON_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "ACTIONCLASSNAME",
    "ACTIONNAME",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    "AD_TOOLBARBUTTON_ID",
    "CLASSNAME",
    "COMPONENTNAME",
    "CREATED",
    "CREATEDBY",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    case "ISCUSTOMIZATION" when 'Y' then true when 'N' then false end as "ISCUSTOMIZATION",
    "KEYSTROKE_KEYCODE",
    "KEYSTROKE_MODIFIERS",
    "NAME",
    "UPDATED",
    "UPDATEDBY",
    "AD_TOOLBARBUTTON_UU",
    "ACTION",
    "AD_TAB_ID",
    "AD_PROCESS_ID",
    "DISPLAYLOGIC",
    "SEQNO",
    case "ISADVANCEDBUTTON" when 'Y' then true when 'N' then false end as "ISADVANCEDBUTTON",
    case "ISADDSEPARATOR" when 'Y' then true when 'N' then false end as "ISADDSEPARATOR",
    "ENTITYTYPE",
    case "ISSHOWMORE" when 'Y' then true when 'N' then false end as "ISSHOWMORE",
    "READONLYLOGIC",
    "PRESSEDLOGIC",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
