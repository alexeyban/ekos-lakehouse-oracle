---
title: "ADEMPIERE__C_DUNNINGLEVEL"
order: 624
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.525f6d
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__C_DUNNINGLEVEL

|  |  |
|---|---|
| Source | [ADEMPIERE.C_DUNNINGLEVEL](../../../source/tables/adempiere.c_dunninglevel.md) |
| Bronze | `bronze_idem_ADEMPIERE.C_DUNNINGLEVEL` |
| Relation | `silver_ADEMPIERE.C_DUNNINGLEVEL` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__C_DUNNINGLEVEL.sql` |
| Materialized | table |
| Key | C_DUNNINGLEVEL_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `C_DUNNINGLEVEL_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.C_DUNNINGLEVEL.C_DUNNINGLEVEL_ID](../../../source/tables/adempiere.c_dunninglevel.md) | `latest."c_dunninglevel_id"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.C_DUNNINGLEVEL.AD_CLIENT_ID](../../../source/tables/adempiere.c_dunninglevel.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.C_DUNNINGLEVEL.AD_ORG_ID](../../../source/tables/adempiere.c_dunninglevel.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.C_DUNNINGLEVEL.ISACTIVE](../../../source/tables/adempiere.c_dunninglevel.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.C_DUNNINGLEVEL.CREATED](../../../source/tables/adempiere.c_dunninglevel.md) | `latest."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.C_DUNNINGLEVEL.CREATEDBY](../../../source/tables/adempiere.c_dunninglevel.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.C_DUNNINGLEVEL.UPDATED](../../../source/tables/adempiere.c_dunninglevel.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.C_DUNNINGLEVEL.UPDATEDBY](../../../source/tables/adempiere.c_dunninglevel.md) | `latest."updatedby"` |
| `C_DUNNING_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__C_DUNNING."C_DUNNING_ID" | [ADEMPIERE.C_DUNNINGLEVEL.C_DUNNING_ID](../../../source/tables/adempiere.c_dunninglevel.md) | `latest."c_dunning_id"` |
| `PRINTNAME` | `varchar` |  | not_null | [ADEMPIERE.C_DUNNINGLEVEL.PRINTNAME](../../../source/tables/adempiere.c_dunninglevel.md) | `latest."printname"` |
| `DAYSAFTERDUE` | `bigint` |  | not_null | [ADEMPIERE.C_DUNNINGLEVEL.DAYSAFTERDUE](../../../source/tables/adempiere.c_dunninglevel.md) | `latest."daysafterdue"` |
| `DAYSBETWEENDUNNING` | `bigint` |  | not_null | [ADEMPIERE.C_DUNNINGLEVEL.DAYSBETWEENDUNNING](../../../source/tables/adempiere.c_dunninglevel.md) | `latest."daysbetweendunning"` |
| `NOTE` | `varchar` |  |  | [ADEMPIERE.C_DUNNINGLEVEL.NOTE](../../../source/tables/adempiere.c_dunninglevel.md) | `latest."note"` |
| `CHARGEINTEREST` | `boolean` |  | not_null | [ADEMPIERE.C_DUNNINGLEVEL.CHARGEINTEREST](../../../source/tables/adempiere.c_dunninglevel.md) | `CASE latest."chargeinterest" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `INTERESTPERCENT` | `decimal(38,0)` |  |  | [ADEMPIERE.C_DUNNINGLEVEL.INTERESTPERCENT](../../../source/tables/adempiere.c_dunninglevel.md) | `latest."interestpercent"` |
| `CHARGEFEE` | `boolean` |  | not_null | [ADEMPIERE.C_DUNNINGLEVEL.CHARGEFEE](../../../source/tables/adempiere.c_dunninglevel.md) | `CASE latest."chargefee" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `FEEAMT` | `decimal(38,0)` |  |  | [ADEMPIERE.C_DUNNINGLEVEL.FEEAMT](../../../source/tables/adempiere.c_dunninglevel.md) | `latest."feeamt"` |
| `DUNNING_PRINTFORMAT_ID` | `bigint` |  | relationships → ADEMPIERE__AD_PRINTFORMAT."AD_PRINTFORMAT_ID" | [ADEMPIERE.C_DUNNINGLEVEL.DUNNING_PRINTFORMAT_ID](../../../source/tables/adempiere.c_dunninglevel.md) | `latest."dunning_printformat_id"` |
| `NAME` | `varchar` |  | not_null | [ADEMPIERE.C_DUNNINGLEVEL.NAME](../../../source/tables/adempiere.c_dunninglevel.md) | `latest."name"` |
| `DESCRIPTION` | `varchar` |  |  | [ADEMPIERE.C_DUNNINGLEVEL.DESCRIPTION](../../../source/tables/adempiere.c_dunninglevel.md) | `latest."description"` |
| `ISSHOWALLDUE` | `boolean` |  | not_null | [ADEMPIERE.C_DUNNINGLEVEL.ISSHOWALLDUE](../../../source/tables/adempiere.c_dunninglevel.md) | `CASE latest."isshowalldue" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISSHOWNOTDUE` | `boolean` |  | not_null | [ADEMPIERE.C_DUNNINGLEVEL.ISSHOWNOTDUE](../../../source/tables/adempiere.c_dunninglevel.md) | `CASE latest."isshownotdue" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISSETCREDITSTOP` | `boolean` |  | not_null | [ADEMPIERE.C_DUNNINGLEVEL.ISSETCREDITSTOP](../../../source/tables/adempiere.c_dunninglevel.md) | `CASE latest."issetcreditstop" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISSETPAYMENTTERM` | `boolean` |  | not_null | [ADEMPIERE.C_DUNNINGLEVEL.ISSETPAYMENTTERM](../../../source/tables/adempiere.c_dunninglevel.md) | `CASE latest."issetpaymentterm" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `C_PAYMENTTERM_ID` | `bigint` |  | relationships → ADEMPIERE__C_PAYMENTTERM."C_PAYMENTTERM_ID" | [ADEMPIERE.C_DUNNINGLEVEL.C_PAYMENTTERM_ID](../../../source/tables/adempiere.c_dunninglevel.md) | `latest."c_paymentterm_id"` |
| `INVOICECOLLECTIONTYPE` | `varchar` |  | accepted_values ['C', 'D', 'L', 'U'] | [ADEMPIERE.C_DUNNINGLEVEL.INVOICECOLLECTIONTYPE](../../../source/tables/adempiere.c_dunninglevel.md) | `latest."invoicecollectiontype"` |
| `ISSTATEMENT` | `boolean` |  | not_null | [ADEMPIERE.C_DUNNINGLEVEL.ISSTATEMENT](../../../source/tables/adempiere.c_dunninglevel.md) | `CASE latest."isstatement" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `C_DUNNINGLEVEL_UU` | `varchar` |  |  | [ADEMPIERE.C_DUNNINGLEVEL.C_DUNNINGLEVEL_UU](../../../source/tables/adempiere.c_dunninglevel.md) | `latest."c_dunninglevel_uu"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `C_DUNNINGLEVEL_ID` | unique | primary-key | the source's primary key | — |
| `C_DUNNINGLEVEL_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `C_DUNNING_ID` | not_null | not-null | the source column is NOT NULL | — |
| `C_DUNNING_ID` | relationships → ADEMPIERE__C_DUNNING."C_DUNNING_ID" | foreign-key | foreign key CDUNNING_CDUNNINGLEVEL | — |
| `PRINTNAME` | not_null | not-null | the source column is NOT NULL | — |
| `DAYSAFTERDUE` | not_null | not-null | the source column is NOT NULL | — |
| `DAYSBETWEENDUNNING` | not_null | not-null | the source column is NOT NULL | — |
| `CHARGEINTEREST` | not_null | not-null | the source column is NOT NULL | — |
| `CHARGEFEE` | not_null | not-null | the source column is NOT NULL | — |
| `DUNNING_PRINTFORMAT_ID` | relationships → ADEMPIERE__AD_PRINTFORMAT."AD_PRINTFORMAT_ID" | foreign-key | foreign key ADPRINTFORMAT_CDUNNINGLEVEL | — |
| `NAME` | not_null | not-null | the source column is NOT NULL | — |
| `ISSHOWALLDUE` | not_null | not-null | the source column is NOT NULL | — |
| `ISSHOWNOTDUE` | not_null | not-null | the source column is NOT NULL | — |
| `ISSETCREDITSTOP` | not_null | not-null | the source column is NOT NULL | — |
| `ISSETPAYMENTTERM` | not_null | not-null | the source column is NOT NULL | — |
| `C_PAYMENTTERM_ID` | relationships → ADEMPIERE__C_PAYMENTTERM."C_PAYMENTTERM_ID" | foreign-key | foreign key CPAYMENTTERM_CDUNNINGLEVEL | — |
| `INVOICECOLLECTIONTYPE` | accepted_values ['C', 'D', 'L', 'U'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `ISSTATEMENT` | not_null | not-null | the source column is NOT NULL | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='C_DUNNINGLEVEL') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'C_DUNNINGLEVEL') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "C_DUNNINGLEVEL_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "C_DUNNINGLEVEL_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "C_DUNNING_ID",
    "PRINTNAME",
    "DAYSAFTERDUE",
    "DAYSBETWEENDUNNING",
    "NOTE",
    case "CHARGEINTEREST" when 'Y' then true when 'N' then false end as "CHARGEINTEREST",
    "INTERESTPERCENT",
    case "CHARGEFEE" when 'Y' then true when 'N' then false end as "CHARGEFEE",
    "FEEAMT",
    "DUNNING_PRINTFORMAT_ID",
    "NAME",
    "DESCRIPTION",
    case "ISSHOWALLDUE" when 'Y' then true when 'N' then false end as "ISSHOWALLDUE",
    case "ISSHOWNOTDUE" when 'Y' then true when 'N' then false end as "ISSHOWNOTDUE",
    case "ISSETCREDITSTOP" when 'Y' then true when 'N' then false end as "ISSETCREDITSTOP",
    case "ISSETPAYMENTTERM" when 'Y' then true when 'N' then false end as "ISSETPAYMENTTERM",
    "C_PAYMENTTERM_ID",
    "INVOICECOLLECTIONTYPE",
    case "ISSTATEMENT" when 'Y' then true when 'N' then false end as "ISSTATEMENT",
    "C_DUNNINGLEVEL_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
