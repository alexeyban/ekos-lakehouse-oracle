---
title: "ADEMPIERE__AD_ZOOMCONDITION"
order: 442
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.1dd80d
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__AD_ZOOMCONDITION

The silver table `silver_ADEMPIERE.AD_ZOOMCONDITION` holds the source table `ADEMPIERE.AD_ZOOMCONDITION` cleaned and typed for use: 17 column(s) checked by 16 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.AD_ZOOMCONDITION](../../../source/data-model/ad/ad_zoomcondition.md) |
| Bronze | `bronze_idem_ADEMPIERE.AD_ZOOMCONDITION` |
| Relation | `silver_ADEMPIERE.AD_ZOOMCONDITION` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__AD_ZOOMCONDITION.sql` |
| Materialized | table |
| Key | AD_ZOOMCONDITION_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.AD_ZOOMCONDITION.AD_CLIENT_ID](../../../source/data-model/ad/ad_zoomcondition.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.AD_ZOOMCONDITION.AD_ORG_ID](../../../source/data-model/ad/ad_zoomcondition.md) | `latest."ad_org_id"` |
| `AD_TABLE_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID" | [ADEMPIERE.AD_ZOOMCONDITION.AD_TABLE_ID](../../../source/data-model/ad/ad_zoomcondition.md) | `latest."ad_table_id"` |
| `AD_WINDOW_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_WINDOW."AD_WINDOW_ID" | [ADEMPIERE.AD_ZOOMCONDITION.AD_WINDOW_ID](../../../source/data-model/ad/ad_zoomcondition.md) | `latest."ad_window_id"` |
| `AD_ZOOMCONDITION_ID` | `bigint` | unique, not_null | [ADEMPIERE.AD_ZOOMCONDITION.AD_ZOOMCONDITION_ID](../../../source/data-model/ad/ad_zoomcondition.md) | `latest."ad_zoomcondition_id"` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_ZOOMCONDITION.CREATED](../../../source/data-model/ad/ad_zoomcondition.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.AD_ZOOMCONDITION.CREATEDBY](../../../source/data-model/ad/ad_zoomcondition.md) | `latest."createdby"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.AD_ZOOMCONDITION.DESCRIPTION](../../../source/data-model/ad/ad_zoomcondition.md) | `latest."description"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.AD_ZOOMCONDITION.ISACTIVE](../../../source/data-model/ad/ad_zoomcondition.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_ZOOMCONDITION.UPDATED](../../../source/data-model/ad/ad_zoomcondition.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.AD_ZOOMCONDITION.UPDATEDBY](../../../source/data-model/ad/ad_zoomcondition.md) | `latest."updatedby"` |
| `SEQNO` | `bigint` |  | [ADEMPIERE.AD_ZOOMCONDITION.SEQNO](../../../source/data-model/ad/ad_zoomcondition.md) | `latest."seqno"` |
| `WHERECLAUSE` | `varchar` |  | [ADEMPIERE.AD_ZOOMCONDITION.WHERECLAUSE](../../../source/data-model/ad/ad_zoomcondition.md) | `latest."whereclause"` |
| `NAME` | `varchar` | not_null | [ADEMPIERE.AD_ZOOMCONDITION.NAME](../../../source/data-model/ad/ad_zoomcondition.md) | `latest."name"` |
| `AD_ZOOMCONDITION_UU` | `varchar` |  | [ADEMPIERE.AD_ZOOMCONDITION.AD_ZOOMCONDITION_UU](../../../source/data-model/ad/ad_zoomcondition.md) | `latest."ad_zoomcondition_uu"` |
| `ZOOMLOGIC` | `varchar` |  | [ADEMPIERE.AD_ZOOMCONDITION.ZOOMLOGIC](../../../source/data-model/ad/ad_zoomcondition.md) | `latest."zoomlogic"` |
| `ENTITYTYPE` | `varchar` | not_null, relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE" | [ADEMPIERE.AD_ZOOMCONDITION.ENTITYTYPE](../../../source/data-model/ad/ad_zoomcondition.md) | `latest."entitytype"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_TABLE_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_TABLE_ID` | relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID" | foreign-key | foreign key ADTABLE_ADZOOMCONDITION |
| `AD_WINDOW_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_WINDOW_ID` | relationships → ADEMPIERE__AD_WINDOW."AD_WINDOW_ID" | foreign-key | foreign key ADWINDOW_ADZOOMCONDITION |
| `AD_ZOOMCONDITION_ID` | unique | primary-key | the source's primary key |
| `AD_ZOOMCONDITION_ID` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `NAME` | not_null | not-null | the source column is NOT NULL |
| `ENTITYTYPE` | not_null | not-null | the source column is NOT NULL |
| `ENTITYTYPE` | relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE" | foreign-key | foreign key ENTITYTYPE_ADZOOMCONDITION |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='AD_ZOOMCONDITION') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'AD_ZOOMCONDITION') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "AD_ZOOMCONDITION_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    "AD_TABLE_ID",
    "AD_WINDOW_ID",
    "AD_ZOOMCONDITION_ID",
    "CREATED",
    "CREATEDBY",
    "DESCRIPTION",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "UPDATED",
    "UPDATEDBY",
    "SEQNO",
    "WHERECLAUSE",
    "NAME",
    "AD_ZOOMCONDITION_UU",
    "ZOOMLOGIC",
    "ENTITYTYPE",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
