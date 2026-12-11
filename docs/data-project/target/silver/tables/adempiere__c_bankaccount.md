---
title: "ADEMPIERE__C_BANKACCOUNT"
order: 560
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.94c6f8
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__C_BANKACCOUNT

Own Bank Account

|  |  |
|---|---|
| Source | [ADEMPIERE.C_BANKACCOUNT](../../../source/tables/adempiere.c_bankaccount.md) |
| Bronze | `bronze_idem_ADEMPIERE.C_BANKACCOUNT` |
| Relation | `silver_ADEMPIERE.C_BANKACCOUNT` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__C_BANKACCOUNT.sql` |
| Materialized | table |
| Key | C_BANKACCOUNT_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `C_BANKACCOUNT_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.C_BANKACCOUNT.C_BANKACCOUNT_ID](../../../source/tables/adempiere.c_bankaccount.md) | `latest."c_bankaccount_id"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.C_BANKACCOUNT.AD_CLIENT_ID](../../../source/tables/adempiere.c_bankaccount.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.C_BANKACCOUNT.AD_ORG_ID](../../../source/tables/adempiere.c_bankaccount.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.C_BANKACCOUNT.ISACTIVE](../../../source/tables/adempiere.c_bankaccount.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.C_BANKACCOUNT.CREATED](../../../source/tables/adempiere.c_bankaccount.md) | `latest."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.C_BANKACCOUNT.CREATEDBY](../../../source/tables/adempiere.c_bankaccount.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.C_BANKACCOUNT.UPDATED](../../../source/tables/adempiere.c_bankaccount.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.C_BANKACCOUNT.UPDATEDBY](../../../source/tables/adempiere.c_bankaccount.md) | `latest."updatedby"` |
| `C_BANK_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__C_BANK."C_BANK_ID" | [ADEMPIERE.C_BANKACCOUNT.C_BANK_ID](../../../source/tables/adempiere.c_bankaccount.md) | `latest."c_bank_id"` |
| `C_CURRENCY_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID" | [ADEMPIERE.C_BANKACCOUNT.C_CURRENCY_ID](../../../source/tables/adempiere.c_bankaccount.md) | `latest."c_currency_id"` |
| `BANKACCOUNTTYPE` | `varchar` |  | not_null, accepted_values ['B', 'C', 'D', 'S'] | [ADEMPIERE.C_BANKACCOUNT.BANKACCOUNTTYPE](../../../source/tables/adempiere.c_bankaccount.md) | `latest."bankaccounttype"` |
| `ACCOUNTNO` | `varchar` |  | not_null | [ADEMPIERE.C_BANKACCOUNT.ACCOUNTNO](../../../source/tables/adempiere.c_bankaccount.md) | `latest."accountno"` |
| `CURRENTBALANCE` | `decimal(38,0)` |  | not_null | [ADEMPIERE.C_BANKACCOUNT.CURRENTBALANCE](../../../source/tables/adempiere.c_bankaccount.md) | `latest."currentbalance"` |
| `CREDITLIMIT` | `decimal(38,0)` |  | not_null | [ADEMPIERE.C_BANKACCOUNT.CREDITLIMIT](../../../source/tables/adempiere.c_bankaccount.md) | `latest."creditlimit"` |
| `ISDEFAULT` | `boolean` |  | not_null | [ADEMPIERE.C_BANKACCOUNT.ISDEFAULT](../../../source/tables/adempiere.c_bankaccount.md) | `CASE latest."isdefault" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `IBAN` | `varchar` |  |  | [ADEMPIERE.C_BANKACCOUNT.IBAN](../../../source/tables/adempiere.c_bankaccount.md) | `latest."iban"` |
| `DESCRIPTION` | `varchar` |  |  | [ADEMPIERE.C_BANKACCOUNT.DESCRIPTION](../../../source/tables/adempiere.c_bankaccount.md) | `latest."description"` |
| `BBAN` | `varchar` |  |  | [ADEMPIERE.C_BANKACCOUNT.BBAN](../../../source/tables/adempiere.c_bankaccount.md) | `latest."bban"` |
| `PAYMENTEXPORTCLASS` | `varchar` |  |  | [ADEMPIERE.C_BANKACCOUNT.PAYMENTEXPORTCLASS](../../../source/tables/adempiere.c_bankaccount.md) | `latest."paymentexportclass"` |
| `C_BANKACCOUNT_UU` | `varchar` |  |  | [ADEMPIERE.C_BANKACCOUNT.C_BANKACCOUNT_UU](../../../source/tables/adempiere.c_bankaccount.md) | `latest."c_bankaccount_uu"` |
| `NAME` | `varchar` |  | not_null | [ADEMPIERE.C_BANKACCOUNT.NAME](../../../source/tables/adempiere.c_bankaccount.md) | `latest."name"` |
| `VALUE` | `varchar` |  | not_null | [ADEMPIERE.C_BANKACCOUNT.VALUE](../../../source/tables/adempiere.c_bankaccount.md) | `latest."value"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `C_BANKACCOUNT_ID` | unique | primary-key | the source's primary key | — |
| `C_BANKACCOUNT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `C_BANK_ID` | not_null | not-null | the source column is NOT NULL | — |
| `C_BANK_ID` | relationships → ADEMPIERE__C_BANK."C_BANK_ID" | foreign-key | foreign key CBANK_CBANKACCOUNT | — |
| `C_CURRENCY_ID` | not_null | not-null | the source column is NOT NULL | — |
| `C_CURRENCY_ID` | relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID" | foreign-key | foreign key CCURRENCY_CBANKACCOUNT | — |
| `BANKACCOUNTTYPE` | not_null | not-null | the source column is NOT NULL | — |
| `BANKACCOUNTTYPE` | accepted_values ['B', 'C', 'D', 'S'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `ACCOUNTNO` | not_null | not-null | the source column is NOT NULL | — |
| `CURRENTBALANCE` | not_null | not-null | the source column is NOT NULL | — |
| `CREDITLIMIT` | not_null | not-null | the source column is NOT NULL | — |
| `ISDEFAULT` | not_null | not-null | the source column is NOT NULL | — |
| `NAME` | not_null | not-null | the source column is NOT NULL | — |
| `VALUE` | not_null | not-null | the source column is NOT NULL | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='C_BANKACCOUNT') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'C_BANKACCOUNT') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "C_BANKACCOUNT_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "C_BANKACCOUNT_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "C_BANK_ID",
    "C_CURRENCY_ID",
    "BANKACCOUNTTYPE",
    "ACCOUNTNO",
    "CURRENTBALANCE",
    "CREDITLIMIT",
    case "ISDEFAULT" when 'Y' then true when 'N' then false end as "ISDEFAULT",
    "IBAN",
    "DESCRIPTION",
    "BBAN",
    "PAYMENTEXPORTCLASS",
    "C_BANKACCOUNT_UU",
    "NAME",
    "VALUE",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
