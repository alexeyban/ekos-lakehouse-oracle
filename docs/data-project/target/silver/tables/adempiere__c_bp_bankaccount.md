---
title: "ADEMPIERE__C_BP_BANKACCOUNT"
order: 572
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.207a3d
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__C_BP_BANKACCOUNT

Default Payment Info

|  |  |
|---|---|
| Source | [ADEMPIERE.C_BP_BANKACCOUNT](../../../source/tables/adempiere.c_bp_bankaccount.md) |
| Bronze | `bronze_idem_ADEMPIERE.C_BP_BANKACCOUNT` |
| Relation | `silver_ADEMPIERE.C_BP_BANKACCOUNT` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__C_BP_BANKACCOUNT.sql` |
| Materialized | table |
| Key | C_BP_BANKACCOUNT_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `C_BP_BANKACCOUNT_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.C_BP_BANKACCOUNT.C_BP_BANKACCOUNT_ID](../../../source/tables/adempiere.c_bp_bankaccount.md) | `latest."c_bp_bankaccount_id"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.C_BP_BANKACCOUNT.AD_CLIENT_ID](../../../source/tables/adempiere.c_bp_bankaccount.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.C_BP_BANKACCOUNT.AD_ORG_ID](../../../source/tables/adempiere.c_bp_bankaccount.md) | `latest."ad_org_id"` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.C_BP_BANKACCOUNT.CREATED](../../../source/tables/adempiere.c_bp_bankaccount.md) | `latest."created"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.C_BP_BANKACCOUNT.UPDATED](../../../source/tables/adempiere.c_bp_bankaccount.md) | `latest."updated"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.C_BP_BANKACCOUNT.ISACTIVE](../../../source/tables/adempiere.c_bp_bankaccount.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.C_BP_BANKACCOUNT.CREATEDBY](../../../source/tables/adempiere.c_bp_bankaccount.md) | `latest."createdby"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.C_BP_BANKACCOUNT.UPDATEDBY](../../../source/tables/adempiere.c_bp_bankaccount.md) | `latest."updatedby"` |
| `C_BPARTNER_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | [ADEMPIERE.C_BP_BANKACCOUNT.C_BPARTNER_ID](../../../source/tables/adempiere.c_bp_bankaccount.md) | `latest."c_bpartner_id"` |
| `C_BANK_ID` | `bigint` |  | relationships → ADEMPIERE__C_BANK."C_BANK_ID" | [ADEMPIERE.C_BP_BANKACCOUNT.C_BANK_ID](../../../source/tables/adempiere.c_bp_bankaccount.md) | `latest."c_bank_id"` |
| `ISACH` | `boolean` |  | not_null | [ADEMPIERE.C_BP_BANKACCOUNT.ISACH](../../../source/tables/adempiere.c_bp_bankaccount.md) | `CASE latest."isach" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `BANKACCOUNTTYPE` | `varchar` |  | accepted_values ['B', 'C', 'D', 'S'] | [ADEMPIERE.C_BP_BANKACCOUNT.BANKACCOUNTTYPE](../../../source/tables/adempiere.c_bp_bankaccount.md) | `latest."bankaccounttype"` |
| `ROUTINGNO` | `varchar` |  |  | [ADEMPIERE.C_BP_BANKACCOUNT.ROUTINGNO](../../../source/tables/adempiere.c_bp_bankaccount.md) | `latest."routingno"` |
| `ACCOUNTNO` | `varchar` |  |  | [ADEMPIERE.C_BP_BANKACCOUNT.ACCOUNTNO](../../../source/tables/adempiere.c_bp_bankaccount.md) | `latest."accountno"` |
| `CREDITCARDTYPE` | `varchar` |  | accepted_values ['A', 'C', 'D', 'M', 'N', 'P', 'V'] | [ADEMPIERE.C_BP_BANKACCOUNT.CREDITCARDTYPE](../../../source/tables/adempiere.c_bp_bankaccount.md) | `latest."creditcardtype"` |
| `CREDITCARDNUMBER` | `varchar` |  |  | [ADEMPIERE.C_BP_BANKACCOUNT.CREDITCARDNUMBER](../../../source/tables/adempiere.c_bp_bankaccount.md) | `latest."creditcardnumber"` |
| `CREDITCARDVV` | `varchar` | Verification Value |  | [ADEMPIERE.C_BP_BANKACCOUNT.CREDITCARDVV](../../../source/tables/adempiere.c_bp_bankaccount.md) | `latest."creditcardvv"` |
| `CREDITCARDEXPMM` | `bigint` |  |  | [ADEMPIERE.C_BP_BANKACCOUNT.CREDITCARDEXPMM](../../../source/tables/adempiere.c_bp_bankaccount.md) | `latest."creditcardexpmm"` |
| `CREDITCARDEXPYY` | `bigint` |  |  | [ADEMPIERE.C_BP_BANKACCOUNT.CREDITCARDEXPYY](../../../source/tables/adempiere.c_bp_bankaccount.md) | `latest."creditcardexpyy"` |
| `A_NAME` | `varchar` |  |  | [ADEMPIERE.C_BP_BANKACCOUNT.A_NAME](../../../source/tables/adempiere.c_bp_bankaccount.md) | `latest."a_name"` |
| `A_STREET` | `varchar` |  |  | [ADEMPIERE.C_BP_BANKACCOUNT.A_STREET](../../../source/tables/adempiere.c_bp_bankaccount.md) | `latest."a_street"` |
| `A_CITY` | `varchar` |  |  | [ADEMPIERE.C_BP_BANKACCOUNT.A_CITY](../../../source/tables/adempiere.c_bp_bankaccount.md) | `latest."a_city"` |
| `A_STATE` | `varchar` |  |  | [ADEMPIERE.C_BP_BANKACCOUNT.A_STATE](../../../source/tables/adempiere.c_bp_bankaccount.md) | `latest."a_state"` |
| `A_ZIP` | `varchar` |  |  | [ADEMPIERE.C_BP_BANKACCOUNT.A_ZIP](../../../source/tables/adempiere.c_bp_bankaccount.md) | `latest."a_zip"` |
| `A_IDENT_DL` | `varchar` |  |  | [ADEMPIERE.C_BP_BANKACCOUNT.A_IDENT_DL](../../../source/tables/adempiere.c_bp_bankaccount.md) | `latest."a_ident_dl"` |
| `A_EMAIL` | `varchar` |  |  | [ADEMPIERE.C_BP_BANKACCOUNT.A_EMAIL](../../../source/tables/adempiere.c_bp_bankaccount.md) | `latest."a_email"` |
| `A_IDENT_SSN` | `varchar` |  |  | [ADEMPIERE.C_BP_BANKACCOUNT.A_IDENT_SSN](../../../source/tables/adempiere.c_bp_bankaccount.md) | `latest."a_ident_ssn"` |
| `R_AVSADDR` | `varchar` |  | accepted_values ['N', 'X', 'Y'] | [ADEMPIERE.C_BP_BANKACCOUNT.R_AVSADDR](../../../source/tables/adempiere.c_bp_bankaccount.md) | `latest."r_avsaddr"` |
| `R_AVSZIP` | `varchar` |  | accepted_values ['N', 'X', 'Y'] | [ADEMPIERE.C_BP_BANKACCOUNT.R_AVSZIP](../../../source/tables/adempiere.c_bp_bankaccount.md) | `latest."r_avszip"` |
| `A_COUNTRY` | `varchar` |  |  | [ADEMPIERE.C_BP_BANKACCOUNT.A_COUNTRY](../../../source/tables/adempiere.c_bp_bankaccount.md) | `latest."a_country"` |
| `AD_USER_ID` | `bigint` |  | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | [ADEMPIERE.C_BP_BANKACCOUNT.AD_USER_ID](../../../source/tables/adempiere.c_bp_bankaccount.md) | `latest."ad_user_id"` |
| `BPBANKACCTUSE` | `varchar` |  | accepted_values ['B', 'D', 'N', 'T'] | [ADEMPIERE.C_BP_BANKACCOUNT.BPBANKACCTUSE](../../../source/tables/adempiere.c_bp_bankaccount.md) | `latest."bpbankacctuse"` |
| `C_BP_BANKACCOUNT_UU` | `varchar` |  |  | [ADEMPIERE.C_BP_BANKACCOUNT.C_BP_BANKACCOUNT_UU](../../../source/tables/adempiere.c_bp_bankaccount.md) | `latest."c_bp_bankaccount_uu"` |
| `CUSTOMERPAYMENTPROFILEID` | `varchar` |  |  | [ADEMPIERE.C_BP_BANKACCOUNT.CUSTOMERPAYMENTPROFILEID](../../../source/tables/adempiere.c_bp_bankaccount.md) | `latest."customerpaymentprofileid"` |
| `C_PAYMENTPROCESSOR_ID` | `bigint` |  | relationships → ADEMPIERE__C_PAYMENTPROCESSOR."C_PAYMENTPROCESSOR_ID" | [ADEMPIERE.C_BP_BANKACCOUNT.C_PAYMENTPROCESSOR_ID](../../../source/tables/adempiere.c_bp_bankaccount.md) | `latest."c_paymentprocessor_id"` |
| `IBAN` | `varchar` |  |  | [ADEMPIERE.C_BP_BANKACCOUNT.IBAN](../../../source/tables/adempiere.c_bp_bankaccount.md) | `latest."iban"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `C_BP_BANKACCOUNT_ID` | unique | primary-key | the source's primary key | — |
| `C_BP_BANKACCOUNT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `C_BPARTNER_ID` | not_null | not-null | the source column is NOT NULL | — |
| `C_BPARTNER_ID` | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | foreign-key | foreign key CBPARTNER_CBPBANKACCOUNT | — |
| `C_BANK_ID` | relationships → ADEMPIERE__C_BANK."C_BANK_ID" | foreign-key | foreign key CBANK_CBPBANKACCOUNT | — |
| `ISACH` | not_null | not-null | the source column is NOT NULL | — |
| `BANKACCOUNTTYPE` | accepted_values ['B', 'C', 'D', 'S'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `CREDITCARDTYPE` | accepted_values ['A', 'C', 'D', 'M', 'N', 'P', 'V'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `R_AVSADDR` | accepted_values ['N', 'X', 'Y'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `R_AVSZIP` | accepted_values ['N', 'X', 'Y'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `AD_USER_ID` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | foreign-key | foreign key ADUSER_CBPBANKACCOUNT | — |
| `BPBANKACCTUSE` | accepted_values ['B', 'D', 'N', 'T'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `C_PAYMENTPROCESSOR_ID` | relationships → ADEMPIERE__C_PAYMENTPROCESSOR."C_PAYMENTPROCESSOR_ID" | foreign-key | foreign key CPAYMENTPROCESSOR_CBPBANKACCOU | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='C_BP_BANKACCOUNT') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'C_BP_BANKACCOUNT') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "C_BP_BANKACCOUNT_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "C_BP_BANKACCOUNT_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    "CREATED",
    "UPDATED",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATEDBY",
    "UPDATEDBY",
    "C_BPARTNER_ID",
    "C_BANK_ID",
    case "ISACH" when 'Y' then true when 'N' then false end as "ISACH",
    "BANKACCOUNTTYPE",
    "ROUTINGNO",
    "ACCOUNTNO",
    "CREDITCARDTYPE",
    "CREDITCARDNUMBER",
    "CREDITCARDVV",
    "CREDITCARDEXPMM",
    "CREDITCARDEXPYY",
    "A_NAME",
    "A_STREET",
    "A_CITY",
    "A_STATE",
    "A_ZIP",
    "A_IDENT_DL",
    "A_EMAIL",
    "A_IDENT_SSN",
    "R_AVSADDR",
    "R_AVSZIP",
    "A_COUNTRY",
    "AD_USER_ID",
    "BPBANKACCTUSE",
    "C_BP_BANKACCOUNT_UU",
    "CUSTOMERPAYMENTPROFILEID",
    "C_PAYMENTPROCESSOR_ID",
    "IBAN",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
