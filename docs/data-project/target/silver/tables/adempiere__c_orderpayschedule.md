---
title: "ADEMPIERE__C_ORDERPAYSCHEDULE"
order: 656
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.99f248
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__C_ORDERPAYSCHEDULE

The silver table `silver_ADEMPIERE.C_ORDERPAYSCHEDULE` holds the source table `ADEMPIERE.C_ORDERPAYSCHEDULE` cleaned and typed for use: 18 column(s) checked by 18 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.C_ORDERPAYSCHEDULE](../../../source/data-model/c/c_orderpayschedule.md) |
| Bronze | `bronze_idem_ADEMPIERE.C_ORDERPAYSCHEDULE` |
| Relation | `silver_ADEMPIERE.C_ORDERPAYSCHEDULE` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__C_ORDERPAYSCHEDULE.sql` |
| Materialized | table |
| Key | C_ORDERPAYSCHEDULE_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.C_ORDERPAYSCHEDULE.AD_CLIENT_ID](../../../source/data-model/c/c_orderpayschedule.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.C_ORDERPAYSCHEDULE.AD_ORG_ID](../../../source/data-model/c/c_orderpayschedule.md) | `latest."ad_org_id"` |
| `C_ORDER_ID` | `bigint` | not_null, relationships → ADEMPIERE__C_ORDER."C_ORDER_ID" | [ADEMPIERE.C_ORDERPAYSCHEDULE.C_ORDER_ID](../../../source/data-model/c/c_orderpayschedule.md) | `latest."c_order_id"` |
| `C_ORDERPAYSCHEDULE_ID` | `bigint` | unique, not_null | [ADEMPIERE.C_ORDERPAYSCHEDULE.C_ORDERPAYSCHEDULE_ID](../../../source/data-model/c/c_orderpayschedule.md) | `latest."c_orderpayschedule_id"` |
| `C_PAYSCHEDULE_ID` | `bigint` | relationships → ADEMPIERE__C_PAYSCHEDULE."C_PAYSCHEDULE_ID" | [ADEMPIERE.C_ORDERPAYSCHEDULE.C_PAYSCHEDULE_ID](../../../source/data-model/c/c_orderpayschedule.md) | `latest."c_payschedule_id"` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.C_ORDERPAYSCHEDULE.CREATED](../../../source/data-model/c/c_orderpayschedule.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.C_ORDERPAYSCHEDULE.CREATEDBY](../../../source/data-model/c/c_orderpayschedule.md) | `latest."createdby"` |
| `DISCOUNTAMT` | `decimal(38,10)` | not_null | [ADEMPIERE.C_ORDERPAYSCHEDULE.DISCOUNTAMT](../../../source/data-model/c/c_orderpayschedule.md) | `latest."discountamt"` |
| `DISCOUNTDATE` | `timestamp(6)` | not_null | [ADEMPIERE.C_ORDERPAYSCHEDULE.DISCOUNTDATE](../../../source/data-model/c/c_orderpayschedule.md) | `latest."discountdate"` |
| `DUEAMT` | `decimal(38,10)` | not_null | [ADEMPIERE.C_ORDERPAYSCHEDULE.DUEAMT](../../../source/data-model/c/c_orderpayschedule.md) | `latest."dueamt"` |
| `DUEDATE` | `timestamp(6)` | not_null | [ADEMPIERE.C_ORDERPAYSCHEDULE.DUEDATE](../../../source/data-model/c/c_orderpayschedule.md) | `latest."duedate"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.C_ORDERPAYSCHEDULE.ISACTIVE](../../../source/data-model/c/c_orderpayschedule.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISVALID` | `boolean` | not_null | [ADEMPIERE.C_ORDERPAYSCHEDULE.ISVALID](../../../source/data-model/c/c_orderpayschedule.md) | `CASE latest."isvalid" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `PROCESSED` | `boolean` | not_null | [ADEMPIERE.C_ORDERPAYSCHEDULE.PROCESSED](../../../source/data-model/c/c_orderpayschedule.md) | `CASE latest."processed" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `PROCESSING` | `boolean` |  | [ADEMPIERE.C_ORDERPAYSCHEDULE.PROCESSING](../../../source/data-model/c/c_orderpayschedule.md) | `CASE latest."processing" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.C_ORDERPAYSCHEDULE.UPDATED](../../../source/data-model/c/c_orderpayschedule.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.C_ORDERPAYSCHEDULE.UPDATEDBY](../../../source/data-model/c/c_orderpayschedule.md) | `latest."updatedby"` |
| `C_ORDERPAYSCHEDULE_UU` | `varchar` |  | [ADEMPIERE.C_ORDERPAYSCHEDULE.C_ORDERPAYSCHEDULE_UU](../../../source/data-model/c/c_orderpayschedule.md) | `latest."c_orderpayschedule_uu"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `C_ORDER_ID` | not_null | not-null | the source column is NOT NULL |
| `C_ORDER_ID` | relationships → ADEMPIERE__C_ORDER."C_ORDER_ID" | foreign-key | foreign key CORDER_CORDERPAYSCHEDULE |
| `C_ORDERPAYSCHEDULE_ID` | unique | primary-key | the source's primary key |
| `C_ORDERPAYSCHEDULE_ID` | not_null | not-null | the source column is NOT NULL |
| `C_PAYSCHEDULE_ID` | relationships → ADEMPIERE__C_PAYSCHEDULE."C_PAYSCHEDULE_ID" | foreign-key | foreign key CPAYSCHEDULE_CORDERPAYSCHEDULE |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `DISCOUNTAMT` | not_null | not-null | the source column is NOT NULL |
| `DISCOUNTDATE` | not_null | not-null | the source column is NOT NULL |
| `DUEAMT` | not_null | not-null | the source column is NOT NULL |
| `DUEDATE` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `ISVALID` | not_null | not-null | the source column is NOT NULL |
| `PROCESSED` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='C_ORDERPAYSCHEDULE') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'C_ORDERPAYSCHEDULE') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "C_ORDERPAYSCHEDULE_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    "C_ORDER_ID",
    "C_ORDERPAYSCHEDULE_ID",
    "C_PAYSCHEDULE_ID",
    "CREATED",
    "CREATEDBY",
    "DISCOUNTAMT",
    "DISCOUNTDATE",
    "DUEAMT",
    "DUEDATE",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    case "ISVALID" when 'Y' then true when 'N' then false end as "ISVALID",
    case "PROCESSED" when 'Y' then true when 'N' then false end as "PROCESSED",
    case "PROCESSING" when 'Y' then true when 'N' then false end as "PROCESSING",
    "UPDATED",
    "UPDATEDBY",
    "C_ORDERPAYSCHEDULE_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
