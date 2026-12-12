---
title: "ADEMPIERE__AD_USERQUERY"
order: 409
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.1ddf9d
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__AD_USERQUERY

The silver table `silver_ADEMPIERE.AD_USERQUERY` holds the source table `ADEMPIERE.AD_USERQUERY` cleaned and typed for use: 18 column(s) checked by 16 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.AD_USERQUERY](../../../source/data-model/ad/ad_userquery.md) |
| Bronze | `bronze_idem_ADEMPIERE.AD_USERQUERY` |
| Relation | `silver_ADEMPIERE.AD_USERQUERY` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__AD_USERQUERY.sql` |
| Materialized | table |
| Key | AD_USERQUERY_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `AD_USERQUERY_ID` | `bigint` | unique, not_null | [ADEMPIERE.AD_USERQUERY.AD_USERQUERY_ID](../../../source/data-model/ad/ad_userquery.md) | `latest."ad_userquery_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.AD_USERQUERY.AD_CLIENT_ID](../../../source/data-model/ad/ad_userquery.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.AD_USERQUERY.AD_ORG_ID](../../../source/data-model/ad/ad_userquery.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.AD_USERQUERY.ISACTIVE](../../../source/data-model/ad/ad_userquery.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_USERQUERY.CREATED](../../../source/data-model/ad/ad_userquery.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.AD_USERQUERY.CREATEDBY](../../../source/data-model/ad/ad_userquery.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_USERQUERY.UPDATED](../../../source/data-model/ad/ad_userquery.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.AD_USERQUERY.UPDATEDBY](../../../source/data-model/ad/ad_userquery.md) | `latest."updatedby"` |
| `NAME` | `varchar` | not_null | [ADEMPIERE.AD_USERQUERY.NAME](../../../source/data-model/ad/ad_userquery.md) | `latest."name"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.AD_USERQUERY.DESCRIPTION](../../../source/data-model/ad/ad_userquery.md) | `latest."description"` |
| `AD_USER_ID` | `bigint` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | [ADEMPIERE.AD_USERQUERY.AD_USER_ID](../../../source/data-model/ad/ad_userquery.md) | `latest."ad_user_id"` |
| `AD_TABLE_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID" | [ADEMPIERE.AD_USERQUERY.AD_TABLE_ID](../../../source/data-model/ad/ad_userquery.md) | `latest."ad_table_id"` |
| `CODE` | `varchar` |  | [ADEMPIERE.AD_USERQUERY.CODE](../../../source/data-model/ad/ad_userquery.md) | `latest."code"` |
| `AD_TAB_ID` | `bigint` | relationships → ADEMPIERE__AD_TAB."AD_TAB_ID" | [ADEMPIERE.AD_USERQUERY.AD_TAB_ID](../../../source/data-model/ad/ad_userquery.md) | `latest."ad_tab_id"` |
| `AD_USERQUERY_UU` | `varchar` |  | [ADEMPIERE.AD_USERQUERY.AD_USERQUERY_UU](../../../source/data-model/ad/ad_userquery.md) | `latest."ad_userquery_uu"` |
| `AD_WINDOW_ID` | `bigint` | relationships → ADEMPIERE__AD_WINDOW."AD_WINDOW_ID" | [ADEMPIERE.AD_USERQUERY.AD_WINDOW_ID](../../../source/data-model/ad/ad_userquery.md) | `latest."ad_window_id"` |
| `AD_ROLE_ID` | `bigint` | relationships → ADEMPIERE__AD_ROLE."AD_ROLE_ID" | [ADEMPIERE.AD_USERQUERY.AD_ROLE_ID](../../../source/data-model/ad/ad_userquery.md) | `latest."ad_role_id"` |
| `ISDEFAULT` | `boolean` |  | [ADEMPIERE.AD_USERQUERY.ISDEFAULT](../../../source/data-model/ad/ad_userquery.md) | `CASE latest."isdefault" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `AD_USERQUERY_ID` | unique | primary-key | the source's primary key |
| `AD_USERQUERY_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `NAME` | not_null | not-null | the source column is NOT NULL |
| `AD_USER_ID` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | foreign-key | foreign key ADUSER_ADUSERQUERY |
| `AD_TABLE_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_TABLE_ID` | relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID" | foreign-key | foreign key ADTABLE_ADUSERQUERY |
| `AD_TAB_ID` | relationships → ADEMPIERE__AD_TAB."AD_TAB_ID" | foreign-key | foreign key ADTAB_ADUSERQUERY |
| `AD_WINDOW_ID` | relationships → ADEMPIERE__AD_WINDOW."AD_WINDOW_ID" | foreign-key | foreign key ADWINDOW_ADUSERQUERY |
| `AD_ROLE_ID` | relationships → ADEMPIERE__AD_ROLE."AD_ROLE_ID" | foreign-key | foreign key ADROLE_ADUSERQUERY |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='AD_USERQUERY') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'AD_USERQUERY') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "AD_USERQUERY_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "AD_USERQUERY_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "NAME",
    "DESCRIPTION",
    "AD_USER_ID",
    "AD_TABLE_ID",
    "CODE",
    "AD_TAB_ID",
    "AD_USERQUERY_UU",
    "AD_WINDOW_ID",
    "AD_ROLE_ID",
    case "ISDEFAULT" when 'Y' then true when 'N' then false end as "ISDEFAULT",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
