---
title: "ADEMPIERE__C_PAYSELECTIONCHECK"
order: 669
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.fd83aa
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__C_PAYSELECTIONCHECK

The silver table `silver_ADEMPIERE.C_PAYSELECTIONCHECK` holds the source table `ADEMPIERE.C_PAYSELECTIONCHECK` cleaned and typed for use: 23 column(s) checked by 25 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.C_PAYSELECTIONCHECK](../../../source/data-model/c/c_payselectioncheck.md) |
| Bronze | `bronze_idem_ADEMPIERE.C_PAYSELECTIONCHECK` |
| Relation | `silver_ADEMPIERE.C_PAYSELECTIONCHECK` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__C_PAYSELECTIONCHECK.sql` |
| Materialized | table |
| Key | C_PAYSELECTIONCHECK_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `C_PAYSELECTIONCHECK_ID` | `bigint` | unique, not_null | [ADEMPIERE.C_PAYSELECTIONCHECK.C_PAYSELECTIONCHECK_ID](../../../source/data-model/c/c_payselectioncheck.md) | `latest."c_payselectioncheck_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.C_PAYSELECTIONCHECK.AD_CLIENT_ID](../../../source/data-model/c/c_payselectioncheck.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.C_PAYSELECTIONCHECK.AD_ORG_ID](../../../source/data-model/c/c_payselectioncheck.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.C_PAYSELECTIONCHECK.ISACTIVE](../../../source/data-model/c/c_payselectioncheck.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.C_PAYSELECTIONCHECK.CREATED](../../../source/data-model/c/c_payselectioncheck.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.C_PAYSELECTIONCHECK.CREATEDBY](../../../source/data-model/c/c_payselectioncheck.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.C_PAYSELECTIONCHECK.UPDATED](../../../source/data-model/c/c_payselectioncheck.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.C_PAYSELECTIONCHECK.UPDATEDBY](../../../source/data-model/c/c_payselectioncheck.md) | `latest."updatedby"` |
| `C_PAYSELECTION_ID` | `bigint` | not_null, relationships → ADEMPIERE__C_PAYSELECTION."C_PAYSELECTION_ID" | [ADEMPIERE.C_PAYSELECTIONCHECK.C_PAYSELECTION_ID](../../../source/data-model/c/c_payselectioncheck.md) | `latest."c_payselection_id"` |
| `C_BPARTNER_ID` | `bigint` | not_null, relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | [ADEMPIERE.C_PAYSELECTIONCHECK.C_BPARTNER_ID](../../../source/data-model/c/c_payselectioncheck.md) | `latest."c_bpartner_id"` |
| `PAYAMT` | `decimal(38,1)` | not_null | [ADEMPIERE.C_PAYSELECTIONCHECK.PAYAMT](../../../source/data-model/c/c_payselectioncheck.md) | `latest."payamt"` |
| `QTY` | `decimal(38,0)` | not_null | [ADEMPIERE.C_PAYSELECTIONCHECK.QTY](../../../source/data-model/c/c_payselectioncheck.md) | `latest."qty"` |
| `C_PAYMENT_ID` | `bigint` | relationships → ADEMPIERE__C_PAYMENT."C_PAYMENT_ID" | [ADEMPIERE.C_PAYSELECTIONCHECK.C_PAYMENT_ID](../../../source/data-model/c/c_payselectioncheck.md) | `latest."c_payment_id"` |
| `DOCUMENTNO` | `varchar` |  | [ADEMPIERE.C_PAYSELECTIONCHECK.DOCUMENTNO](../../../source/data-model/c/c_payselectioncheck.md) | `latest."documentno"` |
| `ISPRINTED` | `boolean` | not_null | [ADEMPIERE.C_PAYSELECTIONCHECK.ISPRINTED](../../../source/data-model/c/c_payselectioncheck.md) | `CASE latest."isprinted" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `PAYMENTRULE` | `varchar` | not_null, accepted values `B` Cash, `D` Direct Debit, `K` Credit Card, `M` Mixed POS Payment, `P` On Credit, `S` Check, `T` Direct Deposit | [ADEMPIERE.C_PAYSELECTIONCHECK.PAYMENTRULE](../../../source/data-model/c/c_payselectioncheck.md) | `latest."paymentrule"` |
| `PROCESSED` | `boolean` | not_null | [ADEMPIERE.C_PAYSELECTIONCHECK.PROCESSED](../../../source/data-model/c/c_payselectioncheck.md) | `CASE latest."processed" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `DISCOUNTAMT` | `decimal(38,0)` | not_null | [ADEMPIERE.C_PAYSELECTIONCHECK.DISCOUNTAMT](../../../source/data-model/c/c_payselectioncheck.md) | `latest."discountamt"` |
| `ISRECEIPT` | `boolean` | not_null | [ADEMPIERE.C_PAYSELECTIONCHECK.ISRECEIPT](../../../source/data-model/c/c_payselectioncheck.md) | `CASE latest."isreceipt" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `C_BP_BANKACCOUNT_ID` | `bigint` | relationships → ADEMPIERE__C_BP_BANKACCOUNT."C_BP_BANKACCOUNT_ID" | [ADEMPIERE.C_PAYSELECTIONCHECK.C_BP_BANKACCOUNT_ID](../../../source/data-model/c/c_payselectioncheck.md) | `latest."c_bp_bankaccount_id"` |
| `ISGENERATEDDRAFT` | `boolean` | not_null | [ADEMPIERE.C_PAYSELECTIONCHECK.ISGENERATEDDRAFT](../../../source/data-model/c/c_payselectioncheck.md) | `CASE latest."isgenerateddraft" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `C_PAYSELECTIONCHECK_UU` | `varchar` |  | [ADEMPIERE.C_PAYSELECTIONCHECK.C_PAYSELECTIONCHECK_UU](../../../source/data-model/c/c_payselectioncheck.md) | `latest."c_payselectioncheck_uu"` |
| `WRITEOFFAMT` | `decimal(38,0)` | not_null | [ADEMPIERE.C_PAYSELECTIONCHECK.WRITEOFFAMT](../../../source/data-model/c/c_payselectioncheck.md) | `latest."writeoffamt"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `C_PAYSELECTIONCHECK_ID` | unique | primary-key | the source's primary key |
| `C_PAYSELECTIONCHECK_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `C_PAYSELECTION_ID` | not_null | not-null | the source column is NOT NULL |
| `C_PAYSELECTION_ID` | relationships → ADEMPIERE__C_PAYSELECTION."C_PAYSELECTION_ID" | foreign-key | foreign key CPAYSELECTION_CPAYSELECTCHECK |
| `C_BPARTNER_ID` | not_null | not-null | the source column is NOT NULL |
| `C_BPARTNER_ID` | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | foreign-key | foreign key CBPARTNER_CPAYSELECTIONCHECK |
| `PAYAMT` | not_null | not-null | the source column is NOT NULL |
| `QTY` | not_null | not-null | the source column is NOT NULL |
| `C_PAYMENT_ID` | relationships → ADEMPIERE__C_PAYMENT."C_PAYMENT_ID" | foreign-key | foreign key CPAYMENT_CPAYSELECTIONCHECK |
| `ISPRINTED` | not_null | not-null | the source column is NOT NULL |
| `PAYMENTRULE` | not_null | not-null | the source column is NOT NULL |
| `PAYMENTRULE` | accepted values `B` Cash, `D` Direct Debit, `K` Credit Card, `M` Mixed POS Payment, `P` On Credit, `S` Check, `T` Direct Deposit | code-list | the application model's list (code-declared; the dictionary can add values) |
| `PROCESSED` | not_null | not-null | the source column is NOT NULL |
| `DISCOUNTAMT` | not_null | not-null | the source column is NOT NULL |
| `ISRECEIPT` | not_null | not-null | the source column is NOT NULL |
| `C_BP_BANKACCOUNT_ID` | relationships → ADEMPIERE__C_BP_BANKACCOUNT."C_BP_BANKACCOUNT_ID" | foreign-key | foreign key CBPBANKACCOUNT_CPAYSELECTIONCH |
| `ISGENERATEDDRAFT` | not_null | not-null | the source column is NOT NULL |
| `WRITEOFFAMT` | not_null | not-null | the source column is NOT NULL |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='C_PAYSELECTIONCHECK') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'C_PAYSELECTIONCHECK') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "C_PAYSELECTIONCHECK_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "C_PAYSELECTIONCHECK_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "C_PAYSELECTION_ID",
    "C_BPARTNER_ID",
    "PAYAMT",
    "QTY",
    "C_PAYMENT_ID",
    "DOCUMENTNO",
    case "ISPRINTED" when 'Y' then true when 'N' then false end as "ISPRINTED",
    "PAYMENTRULE",
    case "PROCESSED" when 'Y' then true when 'N' then false end as "PROCESSED",
    "DISCOUNTAMT",
    case "ISRECEIPT" when 'Y' then true when 'N' then false end as "ISRECEIPT",
    "C_BP_BANKACCOUNT_ID",
    case "ISGENERATEDDRAFT" when 'Y' then true when 'N' then false end as "ISGENERATEDDRAFT",
    "C_PAYSELECTIONCHECK_UU",
    "WRITEOFFAMT",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
