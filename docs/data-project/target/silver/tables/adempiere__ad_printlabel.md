---
title: "ADEMPIERE__AD_PRINTLABEL"
order: 311
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.b648ef
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__AD_PRINTLABEL

The silver table `silver_ADEMPIERE.AD_PRINTLABEL` holds the source table `ADEMPIERE.AD_PRINTLABEL` cleaned and typed for use: 17 column(s) checked by 17 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.AD_PRINTLABEL](../../../source/data-model/ad/ad_printlabel.md) |
| Bronze | `bronze_idem_ADEMPIERE.AD_PRINTLABEL` |
| Relation | `silver_ADEMPIERE.AD_PRINTLABEL` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__AD_PRINTLABEL.sql` |
| Materialized | table |
| Key | AD_PRINTLABEL_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `AD_PRINTLABEL_ID` | `bigint` | unique, not_null | [ADEMPIERE.AD_PRINTLABEL.AD_PRINTLABEL_ID](../../../source/data-model/ad/ad_printlabel.md) | `latest."ad_printlabel_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.AD_PRINTLABEL.AD_CLIENT_ID](../../../source/data-model/ad/ad_printlabel.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.AD_PRINTLABEL.AD_ORG_ID](../../../source/data-model/ad/ad_printlabel.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.AD_PRINTLABEL.ISACTIVE](../../../source/data-model/ad/ad_printlabel.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_PRINTLABEL.CREATED](../../../source/data-model/ad/ad_printlabel.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.AD_PRINTLABEL.CREATEDBY](../../../source/data-model/ad/ad_printlabel.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_PRINTLABEL.UPDATED](../../../source/data-model/ad/ad_printlabel.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.AD_PRINTLABEL.UPDATEDBY](../../../source/data-model/ad/ad_printlabel.md) | `latest."updatedby"` |
| `NAME` | `varchar` | not_null | [ADEMPIERE.AD_PRINTLABEL.NAME](../../../source/data-model/ad/ad_printlabel.md) | `latest."name"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.AD_PRINTLABEL.DESCRIPTION](../../../source/data-model/ad/ad_printlabel.md) | `latest."description"` |
| `AD_TABLE_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID" | [ADEMPIERE.AD_PRINTLABEL.AD_TABLE_ID](../../../source/data-model/ad/ad_printlabel.md) | `latest."ad_table_id"` |
| `PRINTERNAME` | `varchar` |  | [ADEMPIERE.AD_PRINTLABEL.PRINTERNAME](../../../source/data-model/ad/ad_printlabel.md) | `latest."printername"` |
| `ISLANDSCAPE` | `boolean` | not_null | [ADEMPIERE.AD_PRINTLABEL.ISLANDSCAPE](../../../source/data-model/ad/ad_printlabel.md) | `CASE latest."islandscape" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `LABELHEIGHT` | `bigint` | not_null | [ADEMPIERE.AD_PRINTLABEL.LABELHEIGHT](../../../source/data-model/ad/ad_printlabel.md) | `latest."labelheight"` |
| `LABELWIDTH` | `bigint` | not_null | [ADEMPIERE.AD_PRINTLABEL.LABELWIDTH](../../../source/data-model/ad/ad_printlabel.md) | `latest."labelwidth"` |
| `AD_LABELPRINTER_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_LABELPRINTER."AD_LABELPRINTER_ID" | [ADEMPIERE.AD_PRINTLABEL.AD_LABELPRINTER_ID](../../../source/data-model/ad/ad_printlabel.md) | `latest."ad_labelprinter_id"` |
| `AD_PRINTLABEL_UU` | `varchar` |  | [ADEMPIERE.AD_PRINTLABEL.AD_PRINTLABEL_UU](../../../source/data-model/ad/ad_printlabel.md) | `latest."ad_printlabel_uu"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `AD_PRINTLABEL_ID` | unique | primary-key | the source's primary key |
| `AD_PRINTLABEL_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `NAME` | not_null | not-null | the source column is NOT NULL |
| `AD_TABLE_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_TABLE_ID` | relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID" | foreign-key | foreign key ADTABLE_ADPRINTLABEL |
| `ISLANDSCAPE` | not_null | not-null | the source column is NOT NULL |
| `LABELHEIGHT` | not_null | not-null | the source column is NOT NULL |
| `LABELWIDTH` | not_null | not-null | the source column is NOT NULL |
| `AD_LABELPRINTER_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_LABELPRINTER_ID` | relationships → ADEMPIERE__AD_LABELPRINTER."AD_LABELPRINTER_ID" | foreign-key | foreign key ADLABELPRINTER_PRINTLABEL |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='AD_PRINTLABEL') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'AD_PRINTLABEL') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "AD_PRINTLABEL_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "AD_PRINTLABEL_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "NAME",
    "DESCRIPTION",
    "AD_TABLE_ID",
    "PRINTERNAME",
    case "ISLANDSCAPE" when 'Y' then true when 'N' then false end as "ISLANDSCAPE",
    "LABELHEIGHT",
    "LABELWIDTH",
    "AD_LABELPRINTER_ID",
    "AD_PRINTLABEL_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
