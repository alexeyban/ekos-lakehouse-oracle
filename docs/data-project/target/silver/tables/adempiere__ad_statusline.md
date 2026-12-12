---
title: "ADEMPIERE__AD_STATUSLINE"
order: 356
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.297cbb
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__AD_STATUSLINE

The silver table `silver_ADEMPIERE.AD_STATUSLINE` holds the source table `ADEMPIERE.AD_STATUSLINE` cleaned and typed for use: 14 column(s) checked by 20 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.AD_STATUSLINE](../../../source/data-model/ad/ad_statusline.md) |
| Bronze | `bronze_idem_ADEMPIERE.AD_STATUSLINE` |
| Relation | `silver_ADEMPIERE.AD_STATUSLINE` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__AD_STATUSLINE.sql` |
| Materialized | table |
| Key | AD_STATUSLINE_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `AD_STATUSLINE_ID` | `bigint` | unique, not_null | [ADEMPIERE.AD_STATUSLINE.AD_STATUSLINE_ID](../../../source/data-model/ad/ad_statusline.md) | `latest."ad_statusline_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" | [ADEMPIERE.AD_STATUSLINE.AD_CLIENT_ID](../../../source/data-model/ad/ad_statusline.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | [ADEMPIERE.AD_STATUSLINE.AD_ORG_ID](../../../source/data-model/ad/ad_statusline.md) | `latest."ad_org_id"` |
| `AD_STATUSLINE_UU` | `varchar` |  | [ADEMPIERE.AD_STATUSLINE.AD_STATUSLINE_UU](../../../source/data-model/ad/ad_statusline.md) | `latest."ad_statusline_uu"` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_STATUSLINE.CREATED](../../../source/data-model/ad/ad_statusline.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null, relationships → ADEMPIERE__AD_USER."AD_USER_ID" | [ADEMPIERE.AD_STATUSLINE.CREATEDBY](../../../source/data-model/ad/ad_statusline.md) | `latest."createdby"` |
| `ENTITYTYPE` | `varchar` | not_null, relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE" | [ADEMPIERE.AD_STATUSLINE.ENTITYTYPE](../../../source/data-model/ad/ad_statusline.md) | `latest."entitytype"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.AD_STATUSLINE.ISACTIVE](../../../source/data-model/ad/ad_statusline.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `NAME` | `varchar` | not_null | [ADEMPIERE.AD_STATUSLINE.NAME](../../../source/data-model/ad/ad_statusline.md) | `latest."name"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_STATUSLINE.UPDATED](../../../source/data-model/ad/ad_statusline.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null, relationships → ADEMPIERE__AD_USER."AD_USER_ID" | [ADEMPIERE.AD_STATUSLINE.UPDATEDBY](../../../source/data-model/ad/ad_statusline.md) | `latest."updatedby"` |
| `AD_MESSAGE_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_MESSAGE."AD_MESSAGE_ID" | [ADEMPIERE.AD_STATUSLINE.AD_MESSAGE_ID](../../../source/data-model/ad/ad_statusline.md) | `latest."ad_message_id"` |
| `SQLSTATEMENT` | `varchar` | not_null | [ADEMPIERE.AD_STATUSLINE.SQLSTATEMENT](../../../source/data-model/ad/ad_statusline.md) | `latest."sqlstatement"` |
| `AD_STYLE_ID` | `bigint` | relationships → ADEMPIERE__AD_STYLE."AD_STYLE_ID" | [ADEMPIERE.AD_STATUSLINE.AD_STYLE_ID](../../../source/data-model/ad/ad_statusline.md) | `latest."ad_style_id"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `AD_STATUSLINE_ID` | unique | primary-key | the source's primary key |
| `AD_STATUSLINE_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" | foreign-key | foreign key ADCLIENT_ADSTATUSLINE |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | foreign-key | foreign key ADORG_ADSTATUSLINE |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | foreign-key | foreign key CREATEDBY_ADSTATUSLINE |
| `ENTITYTYPE` | not_null | not-null | the source column is NOT NULL |
| `ENTITYTYPE` | relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE" | foreign-key | foreign key ENTITYTYPE_ADSTATUSLINE |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `NAME` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | foreign-key | foreign key UPDATEDBY_ADSTATUSLINE |
| `AD_MESSAGE_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_MESSAGE_ID` | relationships → ADEMPIERE__AD_MESSAGE."AD_MESSAGE_ID" | foreign-key | foreign key ADMESSAGE_ADSTATUSLINE |
| `SQLSTATEMENT` | not_null | not-null | the source column is NOT NULL |
| `AD_STYLE_ID` | relationships → ADEMPIERE__AD_STYLE."AD_STYLE_ID" | foreign-key | foreign key ADSTYLE_ADSTATUSLINE |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='AD_STATUSLINE') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'AD_STATUSLINE') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "AD_STATUSLINE_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "AD_STATUSLINE_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    "AD_STATUSLINE_UU",
    "CREATED",
    "CREATEDBY",
    "ENTITYTYPE",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "NAME",
    "UPDATED",
    "UPDATEDBY",
    "AD_MESSAGE_ID",
    "SQLSTATEMENT",
    "AD_STYLE_ID",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
