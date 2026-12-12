---
title: "ADEMPIERE__AD_REF_TABLE"
order: 331
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.6cca6d
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__AD_REF_TABLE

The silver table `silver_ADEMPIERE.AD_REF_TABLE` holds the source table `ADEMPIERE.AD_REF_TABLE` cleaned and typed for use: 18 column(s) checked by 23 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.AD_REF_TABLE](../../../source/data-model/ad/ad_ref_table.md) |
| Bronze | `bronze_idem_ADEMPIERE.AD_REF_TABLE` |
| Relation | `silver_ADEMPIERE.AD_REF_TABLE` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__AD_REF_TABLE.sql` |
| Materialized | table |
| Key | AD_REFERENCE_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `AD_REFERENCE_ID` | `bigint` | unique, not_null, relationships → ADEMPIERE__AD_REFERENCE."AD_REFERENCE_ID" | [ADEMPIERE.AD_REF_TABLE.AD_REFERENCE_ID](../../../source/data-model/ad/ad_ref_table.md) | `latest."ad_reference_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" | [ADEMPIERE.AD_REF_TABLE.AD_CLIENT_ID](../../../source/data-model/ad/ad_ref_table.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | [ADEMPIERE.AD_REF_TABLE.AD_ORG_ID](../../../source/data-model/ad/ad_ref_table.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.AD_REF_TABLE.ISACTIVE](../../../source/data-model/ad/ad_ref_table.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_REF_TABLE.CREATED](../../../source/data-model/ad/ad_ref_table.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.AD_REF_TABLE.CREATEDBY](../../../source/data-model/ad/ad_ref_table.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_REF_TABLE.UPDATED](../../../source/data-model/ad/ad_ref_table.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.AD_REF_TABLE.UPDATEDBY](../../../source/data-model/ad/ad_ref_table.md) | `latest."updatedby"` |
| `AD_TABLE_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID" | [ADEMPIERE.AD_REF_TABLE.AD_TABLE_ID](../../../source/data-model/ad/ad_ref_table.md) | `latest."ad_table_id"` |
| `AD_KEY` | `bigint` | not_null, relationships → ADEMPIERE__AD_COLUMN."AD_COLUMN_ID" | [ADEMPIERE.AD_REF_TABLE.AD_KEY](../../../source/data-model/ad/ad_ref_table.md) | `latest."ad_key"` |
| `AD_DISPLAY` | `bigint` | not_null, relationships → ADEMPIERE__AD_COLUMN."AD_COLUMN_ID" | [ADEMPIERE.AD_REF_TABLE.AD_DISPLAY](../../../source/data-model/ad/ad_ref_table.md) | `latest."ad_display"` |
| `ISVALUEDISPLAYED` | `boolean` | not_null | [ADEMPIERE.AD_REF_TABLE.ISVALUEDISPLAYED](../../../source/data-model/ad/ad_ref_table.md) | `CASE latest."isvaluedisplayed" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `WHERECLAUSE` | `varchar` |  | [ADEMPIERE.AD_REF_TABLE.WHERECLAUSE](../../../source/data-model/ad/ad_ref_table.md) | `latest."whereclause"` |
| `ORDERBYCLAUSE` | `varchar` |  | [ADEMPIERE.AD_REF_TABLE.ORDERBYCLAUSE](../../../source/data-model/ad/ad_ref_table.md) | `latest."orderbyclause"` |
| `ENTITYTYPE` | `varchar` | not_null, relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE" | [ADEMPIERE.AD_REF_TABLE.ENTITYTYPE](../../../source/data-model/ad/ad_ref_table.md) | `latest."entitytype"` |
| `AD_WINDOW_ID` | `bigint` | relationships → ADEMPIERE__AD_WINDOW."AD_WINDOW_ID" | [ADEMPIERE.AD_REF_TABLE.AD_WINDOW_ID](../../../source/data-model/ad/ad_ref_table.md) | `latest."ad_window_id"` |
| `AD_REF_TABLE_UU` | `varchar` |  | [ADEMPIERE.AD_REF_TABLE.AD_REF_TABLE_UU](../../../source/data-model/ad/ad_ref_table.md) | `latest."ad_ref_table_uu"` |
| `AD_INFOWINDOW_ID` | `bigint` | relationships → ADEMPIERE__AD_INFOWINDOW."AD_INFOWINDOW_ID" | [ADEMPIERE.AD_REF_TABLE.AD_INFOWINDOW_ID](../../../source/data-model/ad/ad_ref_table.md) | `latest."ad_infowindow_id"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `AD_REFERENCE_ID` | unique | primary-key | the source's primary key |
| `AD_REFERENCE_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_REFERENCE_ID` | relationships → ADEMPIERE__AD_REFERENCE."AD_REFERENCE_ID" | foreign-key | foreign key AD_REFERENCE_REFTABLE |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" | foreign-key | foreign key REF_TABLECLIENT |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | foreign-key | foreign key REF_TABLEORG |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `AD_TABLE_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_TABLE_ID` | relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID" | foreign-key | foreign key ADD_TABLE_REFTABLE |
| `AD_KEY` | not_null | not-null | the source column is NOT NULL |
| `AD_KEY` | relationships → ADEMPIERE__AD_COLUMN."AD_COLUMN_ID" | foreign-key | foreign key AD_COLUMN_REFTABLE_ID |
| `AD_DISPLAY` | not_null | not-null | the source column is NOT NULL |
| `AD_DISPLAY` | relationships → ADEMPIERE__AD_COLUMN."AD_COLUMN_ID" | foreign-key | foreign key AD_COLUMN_REFTABLE_DISPLAY |
| `ISVALUEDISPLAYED` | not_null | not-null | the source column is NOT NULL |
| `ENTITYTYPE` | not_null | not-null | the source column is NOT NULL |
| `ENTITYTYPE` | relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE" | foreign-key | foreign key ENTITYT_ADREFTABLE |
| `AD_WINDOW_ID` | relationships → ADEMPIERE__AD_WINDOW."AD_WINDOW_ID" | foreign-key | foreign key ADWINDOW_ADREFTABLE |
| `AD_INFOWINDOW_ID` | relationships → ADEMPIERE__AD_INFOWINDOW."AD_INFOWINDOW_ID" | foreign-key | foreign key ADINFOWINDOW_ADREFTABLE |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='AD_REF_TABLE') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'AD_REF_TABLE') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "AD_REFERENCE_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "AD_REFERENCE_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "AD_TABLE_ID",
    "AD_KEY",
    "AD_DISPLAY",
    case "ISVALUEDISPLAYED" when 'Y' then true when 'N' then false end as "ISVALUEDISPLAYED",
    "WHERECLAUSE",
    "ORDERBYCLAUSE",
    "ENTITYTYPE",
    "AD_WINDOW_ID",
    "AD_REF_TABLE_UU",
    "AD_INFOWINDOW_ID",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
