---
title: "ADEMPIERE__C_DEPOSITBATCHLINE"
order: 617
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.73a1f9
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__C_DEPOSITBATCHLINE

The silver table `silver_ADEMPIERE.C_DEPOSITBATCHLINE` holds the source table `ADEMPIERE.C_DEPOSITBATCHLINE` cleaned and typed for use: 15 column(s) checked by 17 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.C_DEPOSITBATCHLINE](../../../source/data-model/c/c_depositbatchline.md) |
| Bronze | `bronze_idem_ADEMPIERE.C_DEPOSITBATCHLINE` |
| Relation | `silver_ADEMPIERE.C_DEPOSITBATCHLINE` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__C_DEPOSITBATCHLINE.sql` |
| Materialized | table |
| Key | C_DEPOSITBATCHLINE_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.C_DEPOSITBATCHLINE.AD_CLIENT_ID](../../../source/data-model/c/c_depositbatchline.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.C_DEPOSITBATCHLINE.AD_ORG_ID](../../../source/data-model/c/c_depositbatchline.md) | `latest."ad_org_id"` |
| `C_PAYMENT_ID` | `bigint` | not_null, relationships → ADEMPIERE__C_PAYMENT."C_PAYMENT_ID" | [ADEMPIERE.C_DEPOSITBATCHLINE.C_PAYMENT_ID](../../../source/data-model/c/c_depositbatchline.md) | `latest."c_payment_id"` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.C_DEPOSITBATCHLINE.CREATED](../../../source/data-model/c/c_depositbatchline.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.C_DEPOSITBATCHLINE.CREATEDBY](../../../source/data-model/c/c_depositbatchline.md) | `latest."createdby"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.C_DEPOSITBATCHLINE.ISACTIVE](../../../source/data-model/c/c_depositbatchline.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `LINE` | `bigint` | not_null | [ADEMPIERE.C_DEPOSITBATCHLINE.LINE](../../../source/data-model/c/c_depositbatchline.md) | `latest."line"` |
| `PAYAMT` | `decimal(38,10)` | not_null | [ADEMPIERE.C_DEPOSITBATCHLINE.PAYAMT](../../../source/data-model/c/c_depositbatchline.md) | `latest."payamt"` |
| `PROCESSED` | `boolean` | not_null | [ADEMPIERE.C_DEPOSITBATCHLINE.PROCESSED](../../../source/data-model/c/c_depositbatchline.md) | `CASE latest."processed" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `PROCESSING` | `boolean` | not_null | [ADEMPIERE.C_DEPOSITBATCHLINE.PROCESSING](../../../source/data-model/c/c_depositbatchline.md) | `CASE latest."processing" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.C_DEPOSITBATCHLINE.UPDATED](../../../source/data-model/c/c_depositbatchline.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.C_DEPOSITBATCHLINE.UPDATEDBY](../../../source/data-model/c/c_depositbatchline.md) | `latest."updatedby"` |
| `C_DEPOSITBATCH_ID` | `bigint` | not_null, relationships → ADEMPIERE__C_DEPOSITBATCH."C_DEPOSITBATCH_ID" | [ADEMPIERE.C_DEPOSITBATCHLINE.C_DEPOSITBATCH_ID](../../../source/data-model/c/c_depositbatchline.md) | `latest."c_depositbatch_id"` |
| `C_DEPOSITBATCHLINE_ID` | `bigint` | unique, not_null | [ADEMPIERE.C_DEPOSITBATCHLINE.C_DEPOSITBATCHLINE_ID](../../../source/data-model/c/c_depositbatchline.md) | `latest."c_depositbatchline_id"` |
| `C_DEPOSITBATCHLINE_UU` | `varchar` |  | [ADEMPIERE.C_DEPOSITBATCHLINE.C_DEPOSITBATCHLINE_UU](../../../source/data-model/c/c_depositbatchline.md) | `latest."c_depositbatchline_uu"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `C_PAYMENT_ID` | not_null | not-null | the source column is NOT NULL |
| `C_PAYMENT_ID` | relationships → ADEMPIERE__C_PAYMENT."C_PAYMENT_ID" | foreign-key | foreign key CPAYMENT_CDEPOSITBATCHLINE |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `LINE` | not_null | not-null | the source column is NOT NULL |
| `PAYAMT` | not_null | not-null | the source column is NOT NULL |
| `PROCESSED` | not_null | not-null | the source column is NOT NULL |
| `PROCESSING` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `C_DEPOSITBATCH_ID` | not_null | not-null | the source column is NOT NULL |
| `C_DEPOSITBATCH_ID` | relationships → ADEMPIERE__C_DEPOSITBATCH."C_DEPOSITBATCH_ID" | foreign-key | foreign key CDEPOSITBATCH_CDEPOSITBATCHLIN |
| `C_DEPOSITBATCHLINE_ID` | unique | primary-key | the source's primary key |
| `C_DEPOSITBATCHLINE_ID` | not_null | not-null | the source column is NOT NULL |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='C_DEPOSITBATCHLINE') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'C_DEPOSITBATCHLINE') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "C_DEPOSITBATCHLINE_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    "C_PAYMENT_ID",
    "CREATED",
    "CREATEDBY",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "LINE",
    "PAYAMT",
    case "PROCESSED" when 'Y' then true when 'N' then false end as "PROCESSED",
    case "PROCESSING" when 'Y' then true when 'N' then false end as "PROCESSING",
    "UPDATED",
    "UPDATEDBY",
    "C_DEPOSITBATCH_ID",
    "C_DEPOSITBATCHLINE_ID",
    "C_DEPOSITBATCHLINE_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
