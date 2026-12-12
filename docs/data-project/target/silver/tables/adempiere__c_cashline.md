---
title: "ADEMPIERE__C_CASHLINE"
order: 588
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.3d0451
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__C_CASHLINE

The silver table `silver_ADEMPIERE.C_CASHLINE` holds the source table `ADEMPIERE.C_CASHLINE` cleaned and typed for use: 23 column(s) checked by 21 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.C_CASHLINE](../../../source/data-model/c/c_cashline.md) |
| Bronze | `bronze_idem_ADEMPIERE.C_CASHLINE` |
| Relation | `silver_ADEMPIERE.C_CASHLINE` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__C_CASHLINE.sql` |
| Materialized | table |
| Key | C_CASHLINE_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `C_CASHLINE_ID` | `bigint` | unique, not_null | [ADEMPIERE.C_CASHLINE.C_CASHLINE_ID](../../../source/data-model/c/c_cashline.md) | `bronze."c_cashline_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.C_CASHLINE.AD_CLIENT_ID](../../../source/data-model/c/c_cashline.md) | `bronze."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.C_CASHLINE.AD_ORG_ID](../../../source/data-model/c/c_cashline.md) | `bronze."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.C_CASHLINE.ISACTIVE](../../../source/data-model/c/c_cashline.md) | `CASE bronze."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.C_CASHLINE.CREATED](../../../source/data-model/c/c_cashline.md) | `bronze."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.C_CASHLINE.CREATEDBY](../../../source/data-model/c/c_cashline.md) | `bronze."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.C_CASHLINE.UPDATED](../../../source/data-model/c/c_cashline.md) | `bronze."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.C_CASHLINE.UPDATEDBY](../../../source/data-model/c/c_cashline.md) | `bronze."updatedby"` |
| `C_CASH_ID` | `bigint` | not_null, relationships → ADEMPIERE__C_CASH."C_CASH_ID" | [ADEMPIERE.C_CASHLINE.C_CASH_ID](../../../source/data-model/c/c_cashline.md) | `bronze."c_cash_id"` |
| `LINE` | `bigint` | not_null | [ADEMPIERE.C_CASHLINE.LINE](../../../source/data-model/c/c_cashline.md) | `bronze."line"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.C_CASHLINE.DESCRIPTION](../../../source/data-model/c/c_cashline.md) | `bronze."description"` |
| `CASHTYPE` | `varchar` | not_null, accepted values `C` Charge, `D` Difference, `E` General Expense, `I` Invoice, `R` General Receipts, `T` Bank Account Transfer | [ADEMPIERE.C_CASHLINE.CASHTYPE](../../../source/data-model/c/c_cashline.md) | `bronze."cashtype"` |
| `C_BANKACCOUNT_ID` | `bigint` | relationships → ADEMPIERE__C_BANKACCOUNT."C_BANKACCOUNT_ID" | [ADEMPIERE.C_CASHLINE.C_BANKACCOUNT_ID](../../../source/data-model/c/c_cashline.md) | `bronze."c_bankaccount_id"` |
| `C_CHARGE_ID` | `bigint` | relationships → ADEMPIERE__C_CHARGE."C_CHARGE_ID" | [ADEMPIERE.C_CASHLINE.C_CHARGE_ID](../../../source/data-model/c/c_cashline.md) | `bronze."c_charge_id"` |
| `C_INVOICE_ID` | `bigint` | relationships → ADEMPIERE__C_INVOICE."C_INVOICE_ID" | [ADEMPIERE.C_CASHLINE.C_INVOICE_ID](../../../source/data-model/c/c_cashline.md) | `bronze."c_invoice_id"` |
| `C_CURRENCY_ID` | `bigint` | relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID" | [ADEMPIERE.C_CASHLINE.C_CURRENCY_ID](../../../source/data-model/c/c_cashline.md) | `bronze."c_currency_id"` |
| `AMOUNT` | `decimal(38,2)` | not_null | [ADEMPIERE.C_CASHLINE.AMOUNT](../../../source/data-model/c/c_cashline.md) | `bronze."amount"` |
| `DISCOUNTAMT` | `decimal(38,0)` |  | [ADEMPIERE.C_CASHLINE.DISCOUNTAMT](../../../source/data-model/c/c_cashline.md) | `bronze."discountamt"` |
| `WRITEOFFAMT` | `decimal(38,0)` |  | [ADEMPIERE.C_CASHLINE.WRITEOFFAMT](../../../source/data-model/c/c_cashline.md) | `bronze."writeoffamt"` |
| `ISGENERATED` | `boolean` |  | [ADEMPIERE.C_CASHLINE.ISGENERATED](../../../source/data-model/c/c_cashline.md) | `CASE bronze."isgenerated" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `PROCESSED` | `boolean` | not_null | [ADEMPIERE.C_CASHLINE.PROCESSED](../../../source/data-model/c/c_cashline.md) | `CASE bronze."processed" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `C_PAYMENT_ID` | `bigint` | relationships → ADEMPIERE__C_PAYMENT."C_PAYMENT_ID" | [ADEMPIERE.C_CASHLINE.C_PAYMENT_ID](../../../source/data-model/c/c_cashline.md) | `bronze."c_payment_id"` |
| `C_CASHLINE_UU` | `varchar` |  | [ADEMPIERE.C_CASHLINE.C_CASHLINE_UU](../../../source/data-model/c/c_cashline.md) | `bronze."c_cashline_uu"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `C_CASHLINE_ID` | unique | primary-key | the source's primary key |
| `C_CASHLINE_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `C_CASH_ID` | not_null | not-null | the source column is NOT NULL |
| `C_CASH_ID` | relationships → ADEMPIERE__C_CASH."C_CASH_ID" | foreign-key | foreign key CCASH_CCASHLINE |
| `LINE` | not_null | not-null | the source column is NOT NULL |
| `CASHTYPE` | not_null | not-null | the source column is NOT NULL |
| `CASHTYPE` | accepted values `C` Charge, `D` Difference, `E` General Expense, `I` Invoice, `R` General Receipts, `T` Bank Account Transfer | code-list | the application model's list (code-declared; the dictionary can add values) |
| `C_BANKACCOUNT_ID` | relationships → ADEMPIERE__C_BANKACCOUNT."C_BANKACCOUNT_ID" | foreign-key | foreign key CBANKACCT_CCASHLINE |
| `C_CHARGE_ID` | relationships → ADEMPIERE__C_CHARGE."C_CHARGE_ID" | foreign-key | foreign key CCHARGE_CCASHLINE |
| `C_INVOICE_ID` | relationships → ADEMPIERE__C_INVOICE."C_INVOICE_ID" | foreign-key | foreign key CINVOICE_CCASHLINE |
| `C_CURRENCY_ID` | relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID" | foreign-key | foreign key CCURRENCY_CCASHLINE |
| `AMOUNT` | not_null | not-null | the source column is NOT NULL |
| `PROCESSED` | not_null | not-null | the source column is NOT NULL |
| `C_PAYMENT_ID` | relationships → ADEMPIERE__C_PAYMENT."C_PAYMENT_ID" | foreign-key | foreign key CPAYMENT_CCASHLINE |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='C_CASHLINE') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'C_CASHLINE') }}
)

select
    "C_CASHLINE_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "C_CASH_ID",
    "LINE",
    "DESCRIPTION",
    "CASHTYPE",
    "C_BANKACCOUNT_ID",
    "C_CHARGE_ID",
    "C_INVOICE_ID",
    "C_CURRENCY_ID",
    "AMOUNT",
    "DISCOUNTAMT",
    "WRITEOFFAMT",
    case "ISGENERATED" when 'Y' then true when 'N' then false end as "ISGENERATED",
    case "PROCESSED" when 'Y' then true when 'N' then false end as "PROCESSED",
    "C_PAYMENT_ID",
    "C_CASHLINE_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from bronze
```
