---
title: "ADEMPIERE__C_BANKSTATEMENTLINE"
order: 565
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.e3081c
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__C_BANKSTATEMENTLINE

|  |  |
|---|---|
| Source | [ADEMPIERE.C_BANKSTATEMENTLINE](../../../source/tables/adempiere.c_bankstatementline.md) |
| Bronze | `bronze_idem_ADEMPIERE.C_BANKSTATEMENTLINE` |
| Relation | `silver_ADEMPIERE.C_BANKSTATEMENTLINE` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__C_BANKSTATEMENTLINE.sql` |
| Materialized | table |
| Key | C_BANKSTATEMENTLINE_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `C_BANKSTATEMENTLINE_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.C_BANKSTATEMENTLINE.C_BANKSTATEMENTLINE_ID](../../../source/tables/adempiere.c_bankstatementline.md) | `bronze."c_bankstatementline_id"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.C_BANKSTATEMENTLINE.AD_CLIENT_ID](../../../source/tables/adempiere.c_bankstatementline.md) | `bronze."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.C_BANKSTATEMENTLINE.AD_ORG_ID](../../../source/tables/adempiere.c_bankstatementline.md) | `bronze."ad_org_id"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.C_BANKSTATEMENTLINE.ISACTIVE](../../../source/tables/adempiere.c_bankstatementline.md) | `CASE bronze."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.C_BANKSTATEMENTLINE.CREATED](../../../source/tables/adempiere.c_bankstatementline.md) | `bronze."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.C_BANKSTATEMENTLINE.CREATEDBY](../../../source/tables/adempiere.c_bankstatementline.md) | `bronze."createdby"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.C_BANKSTATEMENTLINE.UPDATED](../../../source/tables/adempiere.c_bankstatementline.md) | `bronze."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.C_BANKSTATEMENTLINE.UPDATEDBY](../../../source/tables/adempiere.c_bankstatementline.md) | `bronze."updatedby"` |
| `C_BANKSTATEMENT_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__C_BANKSTATEMENT."C_BANKSTATEMENT_ID" | [ADEMPIERE.C_BANKSTATEMENTLINE.C_BANKSTATEMENT_ID](../../../source/tables/adempiere.c_bankstatementline.md) | `bronze."c_bankstatement_id"` |
| `LINE` | `bigint` |  | not_null | [ADEMPIERE.C_BANKSTATEMENTLINE.LINE](../../../source/tables/adempiere.c_bankstatementline.md) | `bronze."line"` |
| `DESCRIPTION` | `varchar` |  |  | [ADEMPIERE.C_BANKSTATEMENTLINE.DESCRIPTION](../../../source/tables/adempiere.c_bankstatementline.md) | `bronze."description"` |
| `ISREVERSAL` | `boolean` |  | not_null | [ADEMPIERE.C_BANKSTATEMENTLINE.ISREVERSAL](../../../source/tables/adempiere.c_bankstatementline.md) | `CASE bronze."isreversal" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `C_PAYMENT_ID` | `bigint` |  | relationships → ADEMPIERE__C_PAYMENT."C_PAYMENT_ID" | [ADEMPIERE.C_BANKSTATEMENTLINE.C_PAYMENT_ID](../../../source/tables/adempiere.c_bankstatementline.md) | `bronze."c_payment_id"` |
| `VALUTADATE` | `timestamp(6)` | Date when amount is available | not_null | [ADEMPIERE.C_BANKSTATEMENTLINE.VALUTADATE](../../../source/tables/adempiere.c_bankstatementline.md) | `bronze."valutadate"` |
| `DATEACCT` | `timestamp(6)` | Posting date (the main date on statements, sometimes valuta date is later) | not_null | [ADEMPIERE.C_BANKSTATEMENTLINE.DATEACCT](../../../source/tables/adempiere.c_bankstatementline.md) | `bronze."dateacct"` |
| `C_CURRENCY_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID" | [ADEMPIERE.C_BANKSTATEMENTLINE.C_CURRENCY_ID](../../../source/tables/adempiere.c_bankstatementline.md) | `bronze."c_currency_id"` |
| `TRXAMT` | `decimal(38,1)` | Transaction Amount (may be different than bank account currency) | not_null | [ADEMPIERE.C_BANKSTATEMENTLINE.TRXAMT](../../../source/tables/adempiere.c_bankstatementline.md) | `bronze."trxamt"` |
| `STMTAMT` | `decimal(38,0)` | Statement Account (in Bank Statement Currency) | not_null | [ADEMPIERE.C_BANKSTATEMENTLINE.STMTAMT](../../../source/tables/adempiere.c_bankstatementline.md) | `bronze."stmtamt"` |
| `C_CHARGE_ID` | `bigint` |  | relationships → ADEMPIERE__C_CHARGE."C_CHARGE_ID" | [ADEMPIERE.C_BANKSTATEMENTLINE.C_CHARGE_ID](../../../source/tables/adempiere.c_bankstatementline.md) | `bronze."c_charge_id"` |
| `CHARGEAMT` | `decimal(38,2)` |  | not_null | [ADEMPIERE.C_BANKSTATEMENTLINE.CHARGEAMT](../../../source/tables/adempiere.c_bankstatementline.md) | `bronze."chargeamt"` |
| `INTERESTAMT` | `decimal(38,2)` |  | not_null | [ADEMPIERE.C_BANKSTATEMENTLINE.INTERESTAMT](../../../source/tables/adempiere.c_bankstatementline.md) | `bronze."interestamt"` |
| `MEMO` | `varchar` |  |  | [ADEMPIERE.C_BANKSTATEMENTLINE.MEMO](../../../source/tables/adempiere.c_bankstatementline.md) | `bronze."memo"` |
| `REFERENCENO` | `varchar` |  |  | [ADEMPIERE.C_BANKSTATEMENTLINE.REFERENCENO](../../../source/tables/adempiere.c_bankstatementline.md) | `bronze."referenceno"` |
| `ISMANUAL` | `boolean` |  | not_null | [ADEMPIERE.C_BANKSTATEMENTLINE.ISMANUAL](../../../source/tables/adempiere.c_bankstatementline.md) | `CASE bronze."ismanual" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `EFTTRXID` | `varchar` |  |  | [ADEMPIERE.C_BANKSTATEMENTLINE.EFTTRXID](../../../source/tables/adempiere.c_bankstatementline.md) | `bronze."efttrxid"` |
| `EFTTRXTYPE` | `varchar` |  |  | [ADEMPIERE.C_BANKSTATEMENTLINE.EFTTRXTYPE](../../../source/tables/adempiere.c_bankstatementline.md) | `bronze."efttrxtype"` |
| `EFTMEMO` | `varchar` |  |  | [ADEMPIERE.C_BANKSTATEMENTLINE.EFTMEMO](../../../source/tables/adempiere.c_bankstatementline.md) | `bronze."eftmemo"` |
| `EFTPAYEE` | `varchar` |  |  | [ADEMPIERE.C_BANKSTATEMENTLINE.EFTPAYEE](../../../source/tables/adempiere.c_bankstatementline.md) | `bronze."eftpayee"` |
| `EFTPAYEEACCOUNT` | `varchar` |  |  | [ADEMPIERE.C_BANKSTATEMENTLINE.EFTPAYEEACCOUNT](../../../source/tables/adempiere.c_bankstatementline.md) | `bronze."eftpayeeaccount"` |
| `CREATEPAYMENT` | `varchar` |  |  | [ADEMPIERE.C_BANKSTATEMENTLINE.CREATEPAYMENT](../../../source/tables/adempiere.c_bankstatementline.md) | `bronze."createpayment"` |
| `STATEMENTLINEDATE` | `timestamp(6)` |  | not_null | [ADEMPIERE.C_BANKSTATEMENTLINE.STATEMENTLINEDATE](../../../source/tables/adempiere.c_bankstatementline.md) | `bronze."statementlinedate"` |
| `EFTSTATEMENTLINEDATE` | `timestamp(6)` |  |  | [ADEMPIERE.C_BANKSTATEMENTLINE.EFTSTATEMENTLINEDATE](../../../source/tables/adempiere.c_bankstatementline.md) | `bronze."eftstatementlinedate"` |
| `EFTVALUTADATE` | `timestamp(6)` |  |  | [ADEMPIERE.C_BANKSTATEMENTLINE.EFTVALUTADATE](../../../source/tables/adempiere.c_bankstatementline.md) | `bronze."eftvalutadate"` |
| `EFTREFERENCE` | `varchar` |  |  | [ADEMPIERE.C_BANKSTATEMENTLINE.EFTREFERENCE](../../../source/tables/adempiere.c_bankstatementline.md) | `bronze."eftreference"` |
| `EFTCURRENCY` | `varchar` |  |  | [ADEMPIERE.C_BANKSTATEMENTLINE.EFTCURRENCY](../../../source/tables/adempiere.c_bankstatementline.md) | `bronze."eftcurrency"` |
| `EFTAMT` | `decimal(38,0)` |  |  | [ADEMPIERE.C_BANKSTATEMENTLINE.EFTAMT](../../../source/tables/adempiere.c_bankstatementline.md) | `bronze."eftamt"` |
| `EFTCHECKNO` | `varchar` |  |  | [ADEMPIERE.C_BANKSTATEMENTLINE.EFTCHECKNO](../../../source/tables/adempiere.c_bankstatementline.md) | `bronze."eftcheckno"` |
| `MATCHSTATEMENT` | `varchar` |  |  | [ADEMPIERE.C_BANKSTATEMENTLINE.MATCHSTATEMENT](../../../source/tables/adempiere.c_bankstatementline.md) | `bronze."matchstatement"` |
| `C_BPARTNER_ID` | `bigint` |  | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | [ADEMPIERE.C_BANKSTATEMENTLINE.C_BPARTNER_ID](../../../source/tables/adempiere.c_bankstatementline.md) | `bronze."c_bpartner_id"` |
| `C_INVOICE_ID` | `bigint` |  | relationships → ADEMPIERE__C_INVOICE."C_INVOICE_ID" | [ADEMPIERE.C_BANKSTATEMENTLINE.C_INVOICE_ID](../../../source/tables/adempiere.c_bankstatementline.md) | `bronze."c_invoice_id"` |
| `PROCESSED` | `boolean` |  | not_null | [ADEMPIERE.C_BANKSTATEMENTLINE.PROCESSED](../../../source/tables/adempiere.c_bankstatementline.md) | `CASE bronze."processed" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `C_BANKSTATEMENTLINE_UU` | `varchar` |  |  | [ADEMPIERE.C_BANKSTATEMENTLINE.C_BANKSTATEMENTLINE_UU](../../../source/tables/adempiere.c_bankstatementline.md) | `bronze."c_bankstatementline_uu"` |
| `C_DEPOSITBATCH_ID` | `bigint` |  | relationships → ADEMPIERE__C_DEPOSITBATCH."C_DEPOSITBATCH_ID" | [ADEMPIERE.C_BANKSTATEMENTLINE.C_DEPOSITBATCH_ID](../../../source/tables/adempiere.c_bankstatementline.md) | `bronze."c_depositbatch_id"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `C_BANKSTATEMENTLINE_ID` | unique | primary-key | the source's primary key | — |
| `C_BANKSTATEMENTLINE_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `C_BANKSTATEMENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `C_BANKSTATEMENT_ID` | relationships → ADEMPIERE__C_BANKSTATEMENT."C_BANKSTATEMENT_ID" | foreign-key | foreign key CBSTATEMENT_CBSTATEMENTLINE | — |
| `LINE` | not_null | not-null | the source column is NOT NULL | — |
| `ISREVERSAL` | not_null | not-null | the source column is NOT NULL | — |
| `C_PAYMENT_ID` | relationships → ADEMPIERE__C_PAYMENT."C_PAYMENT_ID" | foreign-key | foreign key CPAYMENT_CBANKSTMTLINE | — |
| `VALUTADATE` | not_null | not-null | the source column is NOT NULL | — |
| `DATEACCT` | not_null | not-null | the source column is NOT NULL | — |
| `C_CURRENCY_ID` | not_null | not-null | the source column is NOT NULL | — |
| `C_CURRENCY_ID` | relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID" | foreign-key | foreign key CCURRENCY_CBANKSTMTLINE | — |
| `TRXAMT` | not_null | not-null | the source column is NOT NULL | — |
| `STMTAMT` | not_null | not-null | the source column is NOT NULL | — |
| `C_CHARGE_ID` | relationships → ADEMPIERE__C_CHARGE."C_CHARGE_ID" | foreign-key | foreign key CCHARGE_CBANKSTMTLIME | — |
| `CHARGEAMT` | not_null | not-null | the source column is NOT NULL | — |
| `INTERESTAMT` | not_null | not-null | the source column is NOT NULL | — |
| `ISMANUAL` | not_null | not-null | the source column is NOT NULL | — |
| `STATEMENTLINEDATE` | not_null | not-null | the source column is NOT NULL | — |
| `C_BPARTNER_ID` | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | foreign-key | foreign key CBPARTNER_CBANKSTATEMENTLINE | — |
| `C_INVOICE_ID` | relationships → ADEMPIERE__C_INVOICE."C_INVOICE_ID" | foreign-key | foreign key CINVOICE_CBANKSTATEMENTLINE | — |
| `PROCESSED` | not_null | not-null | the source column is NOT NULL | — |
| `C_DEPOSITBATCH_ID` | relationships → ADEMPIERE__C_DEPOSITBATCH."C_DEPOSITBATCH_ID" | foreign-key | foreign key CDEPOSITBATCH_CBANKSTATEMENTLI | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='C_BANKSTATEMENTLINE') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'C_BANKSTATEMENTLINE') }}
)

select
    "C_BANKSTATEMENTLINE_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "C_BANKSTATEMENT_ID",
    "LINE",
    "DESCRIPTION",
    case "ISREVERSAL" when 'Y' then true when 'N' then false end as "ISREVERSAL",
    "C_PAYMENT_ID",
    "VALUTADATE",
    "DATEACCT",
    "C_CURRENCY_ID",
    "TRXAMT",
    "STMTAMT",
    "C_CHARGE_ID",
    "CHARGEAMT",
    "INTERESTAMT",
    "MEMO",
    "REFERENCENO",
    case "ISMANUAL" when 'Y' then true when 'N' then false end as "ISMANUAL",
    "EFTTRXID",
    "EFTTRXTYPE",
    "EFTMEMO",
    "EFTPAYEE",
    "EFTPAYEEACCOUNT",
    "CREATEPAYMENT",
    "STATEMENTLINEDATE",
    "EFTSTATEMENTLINEDATE",
    "EFTVALUTADATE",
    "EFTREFERENCE",
    "EFTCURRENCY",
    "EFTAMT",
    "EFTCHECKNO",
    "MATCHSTATEMENT",
    "C_BPARTNER_ID",
    "C_INVOICE_ID",
    case "PROCESSED" when 'Y' then true when 'N' then false end as "PROCESSED",
    "C_BANKSTATEMENTLINE_UU",
    "C_DEPOSITBATCH_ID",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from bronze
```
