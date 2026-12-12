---
title: "ADEMPIERE__C_PAYSCHEDULE"
order: 667
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.139ebc
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__C_PAYSCHEDULE

The silver table `silver_ADEMPIERE.C_PAYSCHEDULE` holds the source table `ADEMPIERE.C_PAYSCHEDULE` cleaned and typed for use: 17 column(s) checked by 18 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.C_PAYSCHEDULE](../../../source/data-model/c/c_payschedule.md) |
| Bronze | `bronze_idem_ADEMPIERE.C_PAYSCHEDULE` |
| Relation | `silver_ADEMPIERE.C_PAYSCHEDULE` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__C_PAYSCHEDULE.sql` |
| Materialized | table |
| Key | C_PAYSCHEDULE_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `C_PAYSCHEDULE_ID` | `bigint` | unique, not_null | [ADEMPIERE.C_PAYSCHEDULE.C_PAYSCHEDULE_ID](../../../source/data-model/c/c_payschedule.md) | `latest."c_payschedule_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.C_PAYSCHEDULE.AD_CLIENT_ID](../../../source/data-model/c/c_payschedule.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.C_PAYSCHEDULE.AD_ORG_ID](../../../source/data-model/c/c_payschedule.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.C_PAYSCHEDULE.ISACTIVE](../../../source/data-model/c/c_payschedule.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.C_PAYSCHEDULE.CREATED](../../../source/data-model/c/c_payschedule.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.C_PAYSCHEDULE.CREATEDBY](../../../source/data-model/c/c_payschedule.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.C_PAYSCHEDULE.UPDATED](../../../source/data-model/c/c_payschedule.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.C_PAYSCHEDULE.UPDATEDBY](../../../source/data-model/c/c_payschedule.md) | `latest."updatedby"` |
| `C_PAYMENTTERM_ID` | `bigint` | not_null, relationships → ADEMPIERE__C_PAYMENTTERM."C_PAYMENTTERM_ID" | [ADEMPIERE.C_PAYSCHEDULE.C_PAYMENTTERM_ID](../../../source/data-model/c/c_payschedule.md) | `latest."c_paymentterm_id"` |
| `PERCENTAGE` | `decimal(38,0)` | not_null | [ADEMPIERE.C_PAYSCHEDULE.PERCENTAGE](../../../source/data-model/c/c_payschedule.md) | `latest."percentage"` |
| `NETDAYS` | `bigint` | not_null | [ADEMPIERE.C_PAYSCHEDULE.NETDAYS](../../../source/data-model/c/c_payschedule.md) | `latest."netdays"` |
| `NETDAY` | `varchar` | accepted values `1` Monday, `2` Tuesday, `3` Wednesday, `4` Thursday, `5` Friday, `6` Saturday, `7` Sunday | [ADEMPIERE.C_PAYSCHEDULE.NETDAY](../../../source/data-model/c/c_payschedule.md) | `latest."netday"` |
| `DISCOUNTDAYS` | `bigint` | not_null | [ADEMPIERE.C_PAYSCHEDULE.DISCOUNTDAYS](../../../source/data-model/c/c_payschedule.md) | `latest."discountdays"` |
| `DISCOUNT` | `decimal(38,0)` | not_null | [ADEMPIERE.C_PAYSCHEDULE.DISCOUNT](../../../source/data-model/c/c_payschedule.md) | `latest."discount"` |
| `ISVALID` | `boolean` | not_null | [ADEMPIERE.C_PAYSCHEDULE.ISVALID](../../../source/data-model/c/c_payschedule.md) | `CASE latest."isvalid" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `GRACEDAYS` | `bigint` | not_null | [ADEMPIERE.C_PAYSCHEDULE.GRACEDAYS](../../../source/data-model/c/c_payschedule.md) | `latest."gracedays"` |
| `C_PAYSCHEDULE_UU` | `varchar` |  | [ADEMPIERE.C_PAYSCHEDULE.C_PAYSCHEDULE_UU](../../../source/data-model/c/c_payschedule.md) | `latest."c_payschedule_uu"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `C_PAYSCHEDULE_ID` | unique | primary-key | the source's primary key |
| `C_PAYSCHEDULE_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `C_PAYMENTTERM_ID` | not_null | not-null | the source column is NOT NULL |
| `C_PAYMENTTERM_ID` | relationships → ADEMPIERE__C_PAYMENTTERM."C_PAYMENTTERM_ID" | foreign-key | foreign key CPAYMENTTERM_CPAYSCHEDULE |
| `PERCENTAGE` | not_null | not-null | the source column is NOT NULL |
| `NETDAYS` | not_null | not-null | the source column is NOT NULL |
| `NETDAY` | accepted values `1` Monday, `2` Tuesday, `3` Wednesday, `4` Thursday, `5` Friday, `6` Saturday, `7` Sunday | code-list | the application model's list (code-declared; the dictionary can add values) |
| `DISCOUNTDAYS` | not_null | not-null | the source column is NOT NULL |
| `DISCOUNT` | not_null | not-null | the source column is NOT NULL |
| `ISVALID` | not_null | not-null | the source column is NOT NULL |
| `GRACEDAYS` | not_null | not-null | the source column is NOT NULL |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='C_PAYSCHEDULE') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'C_PAYSCHEDULE') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "C_PAYSCHEDULE_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "C_PAYSCHEDULE_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "C_PAYMENTTERM_ID",
    "PERCENTAGE",
    "NETDAYS",
    "NETDAY",
    "DISCOUNTDAYS",
    "DISCOUNT",
    case "ISVALID" when 'Y' then true when 'N' then false end as "ISVALID",
    "GRACEDAYS",
    "C_PAYSCHEDULE_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
