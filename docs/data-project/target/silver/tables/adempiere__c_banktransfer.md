---
title: "ADEMPIERE__C_BANKTRANSFER"
order: 568
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.823307
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__C_BANKTRANSFER

The silver table `silver_ADEMPIERE.C_BANKTRANSFER` holds the source table `ADEMPIERE.C_BANKTRANSFER` cleaned and typed for use: 34 column(s) checked by 46 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.C_BANKTRANSFER](../../../source/data-model/c/c_banktransfer.md) |
| Bronze | `bronze_idem_ADEMPIERE.C_BANKTRANSFER` |
| Relation | `silver_ADEMPIERE.C_BANKTRANSFER` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__C_BANKTRANSFER.sql` |
| Materialized | table |
| Key | C_BANKTRANSFER_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `C_BANKTRANSFER_ID` | `bigint` | unique, not_null | [ADEMPIERE.C_BANKTRANSFER.C_BANKTRANSFER_ID](../../../source/data-model/c/c_banktransfer.md) | `latest."c_banktransfer_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.C_BANKTRANSFER.AD_CLIENT_ID](../../../source/data-model/c/c_banktransfer.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.C_BANKTRANSFER.AD_ORG_ID](../../../source/data-model/c/c_banktransfer.md) | `latest."ad_org_id"` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.C_BANKTRANSFER.CREATED](../../../source/data-model/c/c_banktransfer.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.C_BANKTRANSFER.CREATEDBY](../../../source/data-model/c/c_banktransfer.md) | `latest."createdby"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.C_BANKTRANSFER.DESCRIPTION](../../../source/data-model/c/c_banktransfer.md) | `latest."description"` |
| `DOCACTION` | `varchar` | not_null, accepted values `--` &lt;None&gt;, `AP` Approve, `CL` Close, `CO` Complete, `IN` Invalidate, `PO` Post, `PR` Prepare, `RA` Reverse - Accrual, `RC` Reverse - Correct, `RE` Re-activate, `RJ` Reject, `VO` Void, `WC` Wait Complete, `XL` Unlock | [ADEMPIERE.C_BANKTRANSFER.DOCACTION](../../../source/data-model/c/c_banktransfer.md) | `latest."docaction"` |
| `DOCSTATUS` | `varchar` | not_null, accepted values `??` Unknown, `AP` Approved, `CL` Closed, `CO` Completed, `DR` Drafted, `IN` Invalid, `IP` In Progress, `NA` Not Approved, `RE` Reversed, `VO` Voided, `WC` Waiting Confirmation, `WP` Waiting Payment | [ADEMPIERE.C_BANKTRANSFER.DOCSTATUS](../../../source/data-model/c/c_banktransfer.md) | `latest."docstatus"` |
| `DOCUMENTNO` | `varchar` | not_null | [ADEMPIERE.C_BANKTRANSFER.DOCUMENTNO](../../../source/data-model/c/c_banktransfer.md) | `latest."documentno"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.C_BANKTRANSFER.ISACTIVE](../../../source/data-model/c/c_banktransfer.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `C_BANKTRANSFER_UU` | `varchar` |  | [ADEMPIERE.C_BANKTRANSFER.C_BANKTRANSFER_UU](../../../source/data-model/c/c_banktransfer.md) | `latest."c_banktransfer_uu"` |
| `PROCESSED` | `boolean` | not_null | [ADEMPIERE.C_BANKTRANSFER.PROCESSED](../../../source/data-model/c/c_banktransfer.md) | `CASE latest."processed" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `PROCESSING` | `boolean` |  | [ADEMPIERE.C_BANKTRANSFER.PROCESSING](../../../source/data-model/c/c_banktransfer.md) | `CASE latest."processing" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.C_BANKTRANSFER.UPDATED](../../../source/data-model/c/c_banktransfer.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.C_BANKTRANSFER.UPDATEDBY](../../../source/data-model/c/c_banktransfer.md) | `latest."updatedby"` |
| `PAYDATE` | `timestamp(6)` | not_null | [ADEMPIERE.C_BANKTRANSFER.PAYDATE](../../../source/data-model/c/c_banktransfer.md) | `latest."paydate"` |
| `FROM_C_BANKACCOUNT_ID` | `bigint` | not_null, relationships → ADEMPIERE__C_BANKACCOUNT."C_BANKACCOUNT_ID" | [ADEMPIERE.C_BANKTRANSFER.FROM_C_BANKACCOUNT_ID](../../../source/data-model/c/c_banktransfer.md) | `latest."from_c_bankaccount_id"` |
| `FROM_AD_ORG_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | [ADEMPIERE.C_BANKTRANSFER.FROM_AD_ORG_ID](../../../source/data-model/c/c_banktransfer.md) | `latest."from_ad_org_id"` |
| `FROM_C_CHARGE_ID` | `bigint` | not_null, relationships → ADEMPIERE__C_CHARGE."C_CHARGE_ID" | [ADEMPIERE.C_BANKTRANSFER.FROM_C_CHARGE_ID](../../../source/data-model/c/c_banktransfer.md) | `latest."from_c_charge_id"` |
| `FROM_C_CURRENCY_ID` | `bigint` | not_null, relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID" | [ADEMPIERE.C_BANKTRANSFER.FROM_C_CURRENCY_ID](../../../source/data-model/c/c_banktransfer.md) | `latest."from_c_currency_id"` |
| `FROM_AMT` | `decimal(38,10)` | not_null | [ADEMPIERE.C_BANKTRANSFER.FROM_AMT](../../../source/data-model/c/c_banktransfer.md) | `latest."from_amt"` |
| `TO_C_BANKACCOUNT_ID` | `bigint` | not_null, relationships → ADEMPIERE__C_BANKACCOUNT."C_BANKACCOUNT_ID" | [ADEMPIERE.C_BANKTRANSFER.TO_C_BANKACCOUNT_ID](../../../source/data-model/c/c_banktransfer.md) | `latest."to_c_bankaccount_id"` |
| `TO_AD_ORG_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | [ADEMPIERE.C_BANKTRANSFER.TO_AD_ORG_ID](../../../source/data-model/c/c_banktransfer.md) | `latest."to_ad_org_id"` |
| `TO_C_CHARGE_ID` | `bigint` | not_null, relationships → ADEMPIERE__C_CHARGE."C_CHARGE_ID" | [ADEMPIERE.C_BANKTRANSFER.TO_C_CHARGE_ID](../../../source/data-model/c/c_banktransfer.md) | `latest."to_c_charge_id"` |
| `TO_C_CURRENCY_ID` | `bigint` | not_null, relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID" | [ADEMPIERE.C_BANKTRANSFER.TO_C_CURRENCY_ID](../../../source/data-model/c/c_banktransfer.md) | `latest."to_c_currency_id"` |
| `TO_AMT` | `decimal(38,10)` | not_null | [ADEMPIERE.C_BANKTRANSFER.TO_AMT](../../../source/data-model/c/c_banktransfer.md) | `latest."to_amt"` |
| `RATE` | `decimal(38,10)` | not_null | [ADEMPIERE.C_BANKTRANSFER.RATE](../../../source/data-model/c/c_banktransfer.md) | `latest."rate"` |
| `FROM_TENDERTYPE` | `varchar` | not_null, accepted values `A` Direct Deposit, `C` Credit Card, `D` Direct Debit, `K` Check, `T` Account, `X` Cash | [ADEMPIERE.C_BANKTRANSFER.FROM_TENDERTYPE](../../../source/data-model/c/c_banktransfer.md) | `latest."from_tendertype"` |
| `TO_TENDERTYPE` | `varchar` | not_null, accepted values `A` Direct Deposit, `C` Credit Card, `D` Direct Debit, `K` Check, `T` Account, `X` Cash | [ADEMPIERE.C_BANKTRANSFER.TO_TENDERTYPE](../../../source/data-model/c/c_banktransfer.md) | `latest."to_tendertype"` |
| `TO_C_BPARTNER_ID` | `bigint` | not_null, relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | [ADEMPIERE.C_BANKTRANSFER.TO_C_BPARTNER_ID](../../../source/data-model/c/c_banktransfer.md) | `latest."to_c_bpartner_id"` |
| `FROM_C_BPARTNER_ID` | `bigint` | not_null, relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | [ADEMPIERE.C_BANKTRANSFER.FROM_C_BPARTNER_ID](../../../source/data-model/c/c_banktransfer.md) | `latest."from_c_bpartner_id"` |
| `DATEACCT` | `timestamp(6)` | not_null | [ADEMPIERE.C_BANKTRANSFER.DATEACCT](../../../source/data-model/c/c_banktransfer.md) | `latest."dateacct"` |
| `C_CONVERSIONTYPE_ID` | `bigint` | relationships → ADEMPIERE__C_CONVERSIONTYPE."C_CONVERSIONTYPE_ID" | [ADEMPIERE.C_BANKTRANSFER.C_CONVERSIONTYPE_ID](../../../source/data-model/c/c_banktransfer.md) | `latest."c_conversiontype_id"` |
| `ISOVERRIDECURRENCYRATE` | `boolean` | not_null | [ADEMPIERE.C_BANKTRANSFER.ISOVERRIDECURRENCYRATE](../../../source/data-model/c/c_banktransfer.md) | `CASE latest."isoverridecurrencyrate" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `C_BANKTRANSFER_ID` | unique | primary-key | the source's primary key |
| `C_BANKTRANSFER_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `DOCACTION` | not_null | not-null | the source column is NOT NULL |
| `DOCACTION` | accepted values `--` &lt;None&gt;, `AP` Approve, `CL` Close, `CO` Complete, `IN` Invalidate, `PO` Post, `PR` Prepare, `RA` Reverse - Accrual, `RC` Reverse - Correct, `RE` Re-activate, `RJ` Reject, `VO` Void, `WC` Wait Complete, `XL` Unlock | code-list | the application model's list (code-declared; the dictionary can add values) |
| `DOCSTATUS` | not_null | not-null | the source column is NOT NULL |
| `DOCSTATUS` | accepted values `??` Unknown, `AP` Approved, `CL` Closed, `CO` Completed, `DR` Drafted, `IN` Invalid, `IP` In Progress, `NA` Not Approved, `RE` Reversed, `VO` Voided, `WC` Waiting Confirmation, `WP` Waiting Payment | code-list | the application model's list (code-declared; the dictionary can add values) |
| `DOCUMENTNO` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `PROCESSED` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `PAYDATE` | not_null | not-null | the source column is NOT NULL |
| `FROM_C_BANKACCOUNT_ID` | not_null | not-null | the source column is NOT NULL |
| `FROM_C_BANKACCOUNT_ID` | relationships → ADEMPIERE__C_BANKACCOUNT."C_BANKACCOUNT_ID" | foreign-key | foreign key FROMCBANKACCOUNT_CBANKTRANSFER |
| `FROM_AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `FROM_AD_ORG_ID` | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | foreign-key | foreign key FROMADORG_CBANKTRANSFER |
| `FROM_C_CHARGE_ID` | not_null | not-null | the source column is NOT NULL |
| `FROM_C_CHARGE_ID` | relationships → ADEMPIERE__C_CHARGE."C_CHARGE_ID" | foreign-key | foreign key FROMCCHARGE_CBANKTRANSFER |
| `FROM_C_CURRENCY_ID` | not_null | not-null | the source column is NOT NULL |
| `FROM_C_CURRENCY_ID` | relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID" | foreign-key | foreign key FROMCCURRENCY_CBANKTRANSFER |
| `FROM_AMT` | not_null | not-null | the source column is NOT NULL |
| `TO_C_BANKACCOUNT_ID` | not_null | not-null | the source column is NOT NULL |
| `TO_C_BANKACCOUNT_ID` | relationships → ADEMPIERE__C_BANKACCOUNT."C_BANKACCOUNT_ID" | foreign-key | foreign key TOCBANKACCOUNT_CBANKTRANSFER |
| `TO_AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `TO_AD_ORG_ID` | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | foreign-key | foreign key TOADORG_CBANKTRANSFER |
| `TO_C_CHARGE_ID` | not_null | not-null | the source column is NOT NULL |
| `TO_C_CHARGE_ID` | relationships → ADEMPIERE__C_CHARGE."C_CHARGE_ID" | foreign-key | foreign key TOCCHARGE_CBANKTRANSFER |
| `TO_C_CURRENCY_ID` | not_null | not-null | the source column is NOT NULL |
| `TO_C_CURRENCY_ID` | relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID" | foreign-key | foreign key TOCCURRENCY_CBANKTRANSFER |
| `TO_AMT` | not_null | not-null | the source column is NOT NULL |
| `RATE` | not_null | not-null | the source column is NOT NULL |
| `FROM_TENDERTYPE` | not_null | not-null | the source column is NOT NULL |
| `FROM_TENDERTYPE` | accepted values `A` Direct Deposit, `C` Credit Card, `D` Direct Debit, `K` Check, `T` Account, `X` Cash | code-list | the application model's list (code-declared; the dictionary can add values) |
| `TO_TENDERTYPE` | not_null | not-null | the source column is NOT NULL |
| `TO_TENDERTYPE` | accepted values `A` Direct Deposit, `C` Credit Card, `D` Direct Debit, `K` Check, `T` Account, `X` Cash | code-list | the application model's list (code-declared; the dictionary can add values) |
| `TO_C_BPARTNER_ID` | not_null | not-null | the source column is NOT NULL |
| `TO_C_BPARTNER_ID` | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | foreign-key | foreign key TOCBPARTNER_CBANKTRANSFER |
| `FROM_C_BPARTNER_ID` | not_null | not-null | the source column is NOT NULL |
| `FROM_C_BPARTNER_ID` | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | foreign-key | foreign key FROMCBPARTNER_CBANKTRANSFER |
| `DATEACCT` | not_null | not-null | the source column is NOT NULL |
| `C_CONVERSIONTYPE_ID` | relationships → ADEMPIERE__C_CONVERSIONTYPE."C_CONVERSIONTYPE_ID" | foreign-key | foreign key CCONVERSIONTYPE_CBANKTRANSFER |
| `ISOVERRIDECURRENCYRATE` | not_null | not-null | the source column is NOT NULL |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='C_BANKTRANSFER') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'C_BANKTRANSFER') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "C_BANKTRANSFER_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "C_BANKTRANSFER_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    "CREATED",
    "CREATEDBY",
    "DESCRIPTION",
    "DOCACTION",
    "DOCSTATUS",
    "DOCUMENTNO",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "C_BANKTRANSFER_UU",
    case "PROCESSED" when 'Y' then true when 'N' then false end as "PROCESSED",
    case "PROCESSING" when 'Y' then true when 'N' then false end as "PROCESSING",
    "UPDATED",
    "UPDATEDBY",
    "PAYDATE",
    "FROM_C_BANKACCOUNT_ID",
    "FROM_AD_ORG_ID",
    "FROM_C_CHARGE_ID",
    "FROM_C_CURRENCY_ID",
    "FROM_AMT",
    "TO_C_BANKACCOUNT_ID",
    "TO_AD_ORG_ID",
    "TO_C_CHARGE_ID",
    "TO_C_CURRENCY_ID",
    "TO_AMT",
    "RATE",
    "FROM_TENDERTYPE",
    "TO_TENDERTYPE",
    "TO_C_BPARTNER_ID",
    "FROM_C_BPARTNER_ID",
    "DATEACCT",
    "C_CONVERSIONTYPE_ID",
    case "ISOVERRIDECURRENCYRATE" when 'Y' then true when 'N' then false end as "ISOVERRIDECURRENCYRATE",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
