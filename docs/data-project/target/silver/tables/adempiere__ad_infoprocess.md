---
title: "ADEMPIERE__AD_INFOPROCESS"
order: 257
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.7f0172
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__AD_INFOPROCESS

|  |  |
|---|---|
| Source | [ADEMPIERE.AD_INFOPROCESS](../../../source/tables/adempiere.ad_infoprocess.md) |
| Bronze | `bronze_idem_ADEMPIERE.AD_INFOPROCESS` |
| Relation | `silver_ADEMPIERE.AD_INFOPROCESS` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__AD_INFOPROCESS.sql` |
| Materialized | table |
| Key | AD_INFOPROCESS_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `AD_INFOPROCESS_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.AD_INFOPROCESS.AD_INFOPROCESS_ID](../../../source/tables/adempiere.ad_infoprocess.md) | `latest."ad_infoprocess_id"` |
| `AD_INFOPROCESS_UU` | `varchar` |  | not_null | [ADEMPIERE.AD_INFOPROCESS.AD_INFOPROCESS_UU](../../../source/tables/adempiere.ad_infoprocess.md) | `latest."ad_infoprocess_uu"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.AD_INFOPROCESS.AD_CLIENT_ID](../../../source/tables/adempiere.ad_infoprocess.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.AD_INFOPROCESS.AD_ORG_ID](../../../source/tables/adempiere.ad_infoprocess.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.AD_INFOPROCESS.ISACTIVE](../../../source/tables/adempiere.ad_infoprocess.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.AD_INFOPROCESS.CREATED](../../../source/tables/adempiere.ad_infoprocess.md) | `latest."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.AD_INFOPROCESS.CREATEDBY](../../../source/tables/adempiere.ad_infoprocess.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.AD_INFOPROCESS.UPDATED](../../../source/tables/adempiere.ad_infoprocess.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.AD_INFOPROCESS.UPDATEDBY](../../../source/tables/adempiere.ad_infoprocess.md) | `latest."updatedby"` |
| `IMAGEURL` | `varchar` |  |  | [ADEMPIERE.AD_INFOPROCESS.IMAGEURL](../../../source/tables/adempiere.ad_infoprocess.md) | `latest."imageurl"` |
| `SEQNO` | `bigint` |  | not_null | [ADEMPIERE.AD_INFOPROCESS.SEQNO](../../../source/tables/adempiere.ad_infoprocess.md) | `latest."seqno"` |
| `AD_PROCESS_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__AD_PROCESS."AD_PROCESS_ID" | [ADEMPIERE.AD_INFOPROCESS.AD_PROCESS_ID](../../../source/tables/adempiere.ad_infoprocess.md) | `latest."ad_process_id"` |
| `AD_INFOWINDOW_ID` | `bigint` |  | relationships → ADEMPIERE__AD_INFOWINDOW."AD_INFOWINDOW_ID" | [ADEMPIERE.AD_INFOPROCESS.AD_INFOWINDOW_ID](../../../source/tables/adempiere.ad_infoprocess.md) | `latest."ad_infowindow_id"` |
| `LAYOUTTYPE` | `varchar` |  | not_null, accepted_values ['B', 'L', 'M'] | [ADEMPIERE.AD_INFOPROCESS.LAYOUTTYPE](../../../source/tables/adempiere.ad_infoprocess.md) | `latest."layouttype"` |
| `DISPLAYLOGIC` | `varchar` |  |  | [ADEMPIERE.AD_INFOPROCESS.DISPLAYLOGIC](../../../source/tables/adempiere.ad_infoprocess.md) | `latest."displaylogic"` |
| `AD_INFOCOLUMN_ID` | `bigint` |  | relationships → ADEMPIERE__AD_INFOCOLUMN."AD_INFOCOLUMN_ID" | [ADEMPIERE.AD_INFOPROCESS.AD_INFOCOLUMN_ID](../../../source/tables/adempiere.ad_infoprocess.md) | `latest."ad_infocolumn_id"` |
| `ENTITYTYPE` | `varchar` |  | not_null, relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE" | [ADEMPIERE.AD_INFOPROCESS.ENTITYTYPE](../../../source/tables/adempiere.ad_infoprocess.md) | `latest."entitytype"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `AD_INFOPROCESS_ID` | unique | primary-key | the source's primary key | — |
| `AD_INFOPROCESS_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_INFOPROCESS_UU` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `SEQNO` | not_null | not-null | the source column is NOT NULL | — |
| `AD_PROCESS_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_PROCESS_ID` | relationships → ADEMPIERE__AD_PROCESS."AD_PROCESS_ID" | foreign-key | foreign key ADPROCESS_ADINFOPROCESS | — |
| `AD_INFOWINDOW_ID` | relationships → ADEMPIERE__AD_INFOWINDOW."AD_INFOWINDOW_ID" | foreign-key | foreign key ADINFOWINDOW_ADINFOPROCESS | — |
| `LAYOUTTYPE` | not_null | not-null | the source column is NOT NULL | — |
| `LAYOUTTYPE` | accepted_values ['B', 'L', 'M'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `AD_INFOCOLUMN_ID` | relationships → ADEMPIERE__AD_INFOCOLUMN."AD_INFOCOLUMN_ID" | foreign-key | foreign key ADINFOCOLUMN_ADINFOPROCESS | — |
| `ENTITYTYPE` | not_null | not-null | the source column is NOT NULL | — |
| `ENTITYTYPE` | relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE" | foreign-key | foreign key ENTITYTYPE_ADINFOPROCESS | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='AD_INFOPROCESS') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'AD_INFOPROCESS') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "AD_INFOPROCESS_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "AD_INFOPROCESS_ID",
    "AD_INFOPROCESS_UU",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "IMAGEURL",
    "SEQNO",
    "AD_PROCESS_ID",
    "AD_INFOWINDOW_ID",
    "LAYOUTTYPE",
    "DISPLAYLOGIC",
    "AD_INFOCOLUMN_ID",
    "ENTITYTYPE",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
