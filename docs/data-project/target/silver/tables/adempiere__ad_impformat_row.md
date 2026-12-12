---
title: "ADEMPIERE__AD_IMPFORMAT_ROW"
order: 251
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.b70ead
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__AD_IMPFORMAT_ROW

The silver table `silver_ADEMPIERE.AD_IMPFORMAT_ROW` holds the source table `ADEMPIERE.AD_IMPFORMAT_ROW` cleaned and typed for use: 23 column(s) checked by 19 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.AD_IMPFORMAT_ROW](../../../source/data-model/ad/ad_impformat_row.md) |
| Bronze | `bronze_idem_ADEMPIERE.AD_IMPFORMAT_ROW` |
| Relation | `silver_ADEMPIERE.AD_IMPFORMAT_ROW` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__AD_IMPFORMAT_ROW.sql` |
| Materialized | table |
| Key | AD_IMPFORMAT_ROW_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `AD_IMPFORMAT_ROW_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.AD_IMPFORMAT_ROW.AD_IMPFORMAT_ROW_ID](../../../source/data-model/ad/ad_impformat_row.md) | `latest."ad_impformat_row_id"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.AD_IMPFORMAT_ROW.AD_CLIENT_ID](../../../source/data-model/ad/ad_impformat_row.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.AD_IMPFORMAT_ROW.AD_ORG_ID](../../../source/data-model/ad/ad_impformat_row.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.AD_IMPFORMAT_ROW.ISACTIVE](../../../source/data-model/ad/ad_impformat_row.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.AD_IMPFORMAT_ROW.CREATED](../../../source/data-model/ad/ad_impformat_row.md) | `latest."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.AD_IMPFORMAT_ROW.CREATEDBY](../../../source/data-model/ad/ad_impformat_row.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.AD_IMPFORMAT_ROW.UPDATED](../../../source/data-model/ad/ad_impformat_row.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.AD_IMPFORMAT_ROW.UPDATEDBY](../../../source/data-model/ad/ad_impformat_row.md) | `latest."updatedby"` |
| `AD_IMPFORMAT_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__AD_IMPFORMAT."AD_IMPFORMAT_ID" | [ADEMPIERE.AD_IMPFORMAT_ROW.AD_IMPFORMAT_ID](../../../source/data-model/ad/ad_impformat_row.md) | `latest."ad_impformat_id"` |
| `SEQNO` | `bigint` |  | not_null | [ADEMPIERE.AD_IMPFORMAT_ROW.SEQNO](../../../source/data-model/ad/ad_impformat_row.md) | `latest."seqno"` |
| `NAME` | `varchar` |  | not_null | [ADEMPIERE.AD_IMPFORMAT_ROW.NAME](../../../source/data-model/ad/ad_impformat_row.md) | `latest."name"` |
| `AD_COLUMN_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__AD_COLUMN."AD_COLUMN_ID" | [ADEMPIERE.AD_IMPFORMAT_ROW.AD_COLUMN_ID](../../../source/data-model/ad/ad_impformat_row.md) | `latest."ad_column_id"` |
| `STARTNO` | `bigint` |  |  | [ADEMPIERE.AD_IMPFORMAT_ROW.STARTNO](../../../source/data-model/ad/ad_impformat_row.md) | `latest."startno"` |
| `ENDNO` | `bigint` |  |  | [ADEMPIERE.AD_IMPFORMAT_ROW.ENDNO](../../../source/data-model/ad/ad_impformat_row.md) | `latest."endno"` |
| `DATATYPE` | `varchar` | (S)tring, (N)umber, (D)ate | not_null, accepted values `C` Constant, `D` Date, `N` Number, `S` String | [ADEMPIERE.AD_IMPFORMAT_ROW.DATATYPE](../../../source/data-model/ad/ad_impformat_row.md) | `latest."datatype"` |
| `DATAFORMAT` | `varchar` | ddMMyy - Java Date Format String |  | [ADEMPIERE.AD_IMPFORMAT_ROW.DATAFORMAT](../../../source/data-model/ad/ad_impformat_row.md) | `latest."dataformat"` |
| `DECIMALPOINT` | `varchar` | Default . | not_null | [ADEMPIERE.AD_IMPFORMAT_ROW.DECIMALPOINT](../../../source/data-model/ad/ad_impformat_row.md) | `latest."decimalpoint"` |
| `DIVIDEBY100` | `boolean` | If number - divide by 100 | not_null | [ADEMPIERE.AD_IMPFORMAT_ROW.DIVIDEBY100](../../../source/data-model/ad/ad_impformat_row.md) | `CASE latest."divideby100" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CONSTANTVALUE` | `varchar` |  |  | [ADEMPIERE.AD_IMPFORMAT_ROW.CONSTANTVALUE](../../../source/data-model/ad/ad_impformat_row.md) | `latest."constantvalue"` |
| `CALLOUT` | `varchar` |  |  | [ADEMPIERE.AD_IMPFORMAT_ROW.CALLOUT](../../../source/data-model/ad/ad_impformat_row.md) | `latest."callout"` |
| `SCRIPT` | `varchar` |  |  | [ADEMPIERE.AD_IMPFORMAT_ROW.SCRIPT](../../../source/data-model/ad/ad_impformat_row.md) | `latest."script"` |
| `AD_IMPFORMAT_ROW_UU` | `varchar` |  |  | [ADEMPIERE.AD_IMPFORMAT_ROW.AD_IMPFORMAT_ROW_UU](../../../source/data-model/ad/ad_impformat_row.md) | `latest."ad_impformat_row_uu"` |
| `IMPORTPREFIX` | `varchar` |  |  | [ADEMPIERE.AD_IMPFORMAT_ROW.IMPORTPREFIX](../../../source/data-model/ad/ad_impformat_row.md) | `latest."importprefix"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `AD_IMPFORMAT_ROW_ID` | unique | primary-key | the source's primary key |
| `AD_IMPFORMAT_ROW_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `AD_IMPFORMAT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_IMPFORMAT_ID` | relationships → ADEMPIERE__AD_IMPFORMAT."AD_IMPFORMAT_ID" | foreign-key | foreign key ADIMPFORMAT_ADIMPFORMATROW |
| `SEQNO` | not_null | not-null | the source column is NOT NULL |
| `NAME` | not_null | not-null | the source column is NOT NULL |
| `AD_COLUMN_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_COLUMN_ID` | relationships → ADEMPIERE__AD_COLUMN."AD_COLUMN_ID" | foreign-key | foreign key ADCOLUMN_ADIMPFORMATROW |
| `DATATYPE` | not_null | not-null | the source column is NOT NULL |
| `DATATYPE` | accepted values `C` Constant, `D` Date, `N` Number, `S` String | code-list | the application model's list (code-declared; the dictionary can add values) |
| `DECIMALPOINT` | not_null | not-null | the source column is NOT NULL |
| `DIVIDEBY100` | not_null | not-null | the source column is NOT NULL |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='AD_IMPFORMAT_ROW') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'AD_IMPFORMAT_ROW') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "AD_IMPFORMAT_ROW_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "AD_IMPFORMAT_ROW_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "AD_IMPFORMAT_ID",
    "SEQNO",
    "NAME",
    "AD_COLUMN_ID",
    "STARTNO",
    "ENDNO",
    "DATATYPE",
    "DATAFORMAT",
    "DECIMALPOINT",
    case "DIVIDEBY100" when 'Y' then true when 'N' then false end as "DIVIDEBY100",
    "CONSTANTVALUE",
    "CALLOUT",
    "SCRIPT",
    "AD_IMPFORMAT_ROW_UU",
    "IMPORTPREFIX",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
