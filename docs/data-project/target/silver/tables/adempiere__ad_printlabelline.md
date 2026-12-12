---
title: "ADEMPIERE__AD_PRINTLABELLINE"
order: 312
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.0c1b60
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__AD_PRINTLABELLINE

The silver table `silver_ADEMPIERE.AD_PRINTLABELLINE` holds the source table `ADEMPIERE.AD_PRINTLABELLINE` cleaned and typed for use: 18 column(s) checked by 20 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.AD_PRINTLABELLINE](../../../source/data-model/ad/ad_printlabelline.md) |
| Bronze | `bronze_idem_ADEMPIERE.AD_PRINTLABELLINE` |
| Relation | `silver_ADEMPIERE.AD_PRINTLABELLINE` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__AD_PRINTLABELLINE.sql` |
| Materialized | table |
| Key | AD_PRINTLABELLINE_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `AD_PRINTLABELLINE_ID` | `bigint` | unique, not_null | [ADEMPIERE.AD_PRINTLABELLINE.AD_PRINTLABELLINE_ID](../../../source/data-model/ad/ad_printlabelline.md) | `latest."ad_printlabelline_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.AD_PRINTLABELLINE.AD_CLIENT_ID](../../../source/data-model/ad/ad_printlabelline.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.AD_PRINTLABELLINE.AD_ORG_ID](../../../source/data-model/ad/ad_printlabelline.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.AD_PRINTLABELLINE.ISACTIVE](../../../source/data-model/ad/ad_printlabelline.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_PRINTLABELLINE.CREATED](../../../source/data-model/ad/ad_printlabelline.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.AD_PRINTLABELLINE.CREATEDBY](../../../source/data-model/ad/ad_printlabelline.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_PRINTLABELLINE.UPDATED](../../../source/data-model/ad/ad_printlabelline.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.AD_PRINTLABELLINE.UPDATEDBY](../../../source/data-model/ad/ad_printlabelline.md) | `latest."updatedby"` |
| `AD_PRINTLABEL_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_PRINTLABEL."AD_PRINTLABEL_ID" | [ADEMPIERE.AD_PRINTLABELLINE.AD_PRINTLABEL_ID](../../../source/data-model/ad/ad_printlabelline.md) | `latest."ad_printlabel_id"` |
| `NAME` | `varchar` | not_null | [ADEMPIERE.AD_PRINTLABELLINE.NAME](../../../source/data-model/ad/ad_printlabelline.md) | `latest."name"` |
| `SEQNO` | `bigint` | not_null | [ADEMPIERE.AD_PRINTLABELLINE.SEQNO](../../../source/data-model/ad/ad_printlabelline.md) | `latest."seqno"` |
| `LABELFORMATTYPE` | `varchar` | not_null, accepted values `F` Field, `T` Text | [ADEMPIERE.AD_PRINTLABELLINE.LABELFORMATTYPE](../../../source/data-model/ad/ad_printlabelline.md) | `latest."labelformattype"` |
| `PRINTNAME` | `varchar` |  | [ADEMPIERE.AD_PRINTLABELLINE.PRINTNAME](../../../source/data-model/ad/ad_printlabelline.md) | `latest."printname"` |
| `AD_COLUMN_ID` | `bigint` | relationships → ADEMPIERE__AD_COLUMN."AD_COLUMN_ID" | [ADEMPIERE.AD_PRINTLABELLINE.AD_COLUMN_ID](../../../source/data-model/ad/ad_printlabelline.md) | `latest."ad_column_id"` |
| `AD_LABELPRINTERFUNCTION_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_LABELPRINTERFUNCTION."AD_LABELPRINTERFUNCTION_ID" | [ADEMPIERE.AD_PRINTLABELLINE.AD_LABELPRINTERFUNCTION_ID](../../../source/data-model/ad/ad_printlabelline.md) | `latest."ad_labelprinterfunction_id"` |
| `XPOSITION` | `bigint` | not_null | [ADEMPIERE.AD_PRINTLABELLINE.XPOSITION](../../../source/data-model/ad/ad_printlabelline.md) | `latest."xposition"` |
| `YPOSITION` | `bigint` | not_null | [ADEMPIERE.AD_PRINTLABELLINE.YPOSITION](../../../source/data-model/ad/ad_printlabelline.md) | `latest."yposition"` |
| `AD_PRINTLABELLINE_UU` | `varchar` |  | [ADEMPIERE.AD_PRINTLABELLINE.AD_PRINTLABELLINE_UU](../../../source/data-model/ad/ad_printlabelline.md) | `latest."ad_printlabelline_uu"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `AD_PRINTLABELLINE_ID` | unique | primary-key | the source's primary key |
| `AD_PRINTLABELLINE_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `AD_PRINTLABEL_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_PRINTLABEL_ID` | relationships → ADEMPIERE__AD_PRINTLABEL."AD_PRINTLABEL_ID" | foreign-key | foreign key ADPRINTLABEL_ADPRINTLABELLINE |
| `NAME` | not_null | not-null | the source column is NOT NULL |
| `SEQNO` | not_null | not-null | the source column is NOT NULL |
| `LABELFORMATTYPE` | not_null | not-null | the source column is NOT NULL |
| `LABELFORMATTYPE` | accepted values `F` Field, `T` Text | code-list | the application model's list (code-declared; the dictionary can add values) |
| `AD_COLUMN_ID` | relationships → ADEMPIERE__AD_COLUMN."AD_COLUMN_ID" | foreign-key | foreign key ADCOLUMN_ADPRINTLABELLINE |
| `AD_LABELPRINTERFUNCTION_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_LABELPRINTERFUNCTION_ID` | relationships → ADEMPIERE__AD_LABELPRINTERFUNCTION."AD_LABELPRINTERFUNCTION_ID" | foreign-key | foreign key ADLABELPRINTFUNC_LABELLINE |
| `XPOSITION` | not_null | not-null | the source column is NOT NULL |
| `YPOSITION` | not_null | not-null | the source column is NOT NULL |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='AD_PRINTLABELLINE') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'AD_PRINTLABELLINE') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "AD_PRINTLABELLINE_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "AD_PRINTLABELLINE_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "AD_PRINTLABEL_ID",
    "NAME",
    "SEQNO",
    "LABELFORMATTYPE",
    "PRINTNAME",
    "AD_COLUMN_ID",
    "AD_LABELPRINTERFUNCTION_ID",
    "XPOSITION",
    "YPOSITION",
    "AD_PRINTLABELLINE_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
