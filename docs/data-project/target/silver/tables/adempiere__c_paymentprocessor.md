---
title: "ADEMPIERE__C_PAYMENTPROCESSOR"
order: 663
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.a40bca
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__C_PAYMENTPROCESSOR

The silver table `silver_ADEMPIERE.C_PAYMENTPROCESSOR` holds the source table `ADEMPIERE.C_PAYMENTPROCESSOR` cleaned and typed for use: 36 column(s) checked by 27 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

Process Definition for Payments/Receipts (Check, CC, etc.)

|  |  |
|---|---|
| Source | [ADEMPIERE.C_PAYMENTPROCESSOR](../../../source/data-model/c/c_paymentprocessor.md) |
| Bronze | `bronze_idem_ADEMPIERE.C_PAYMENTPROCESSOR` |
| Relation | `silver_ADEMPIERE.C_PAYMENTPROCESSOR` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__C_PAYMENTPROCESSOR.sql` |
| Materialized | table |
| Key | C_PAYMENTPROCESSOR_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `C_PAYMENTPROCESSOR_ID` | `bigint` | unique, not_null | [ADEMPIERE.C_PAYMENTPROCESSOR.C_PAYMENTPROCESSOR_ID](../../../source/data-model/c/c_paymentprocessor.md) | `latest."c_paymentprocessor_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.C_PAYMENTPROCESSOR.AD_CLIENT_ID](../../../source/data-model/c/c_paymentprocessor.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.C_PAYMENTPROCESSOR.AD_ORG_ID](../../../source/data-model/c/c_paymentprocessor.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.C_PAYMENTPROCESSOR.ISACTIVE](../../../source/data-model/c/c_paymentprocessor.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.C_PAYMENTPROCESSOR.CREATED](../../../source/data-model/c/c_paymentprocessor.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.C_PAYMENTPROCESSOR.CREATEDBY](../../../source/data-model/c/c_paymentprocessor.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.C_PAYMENTPROCESSOR.UPDATED](../../../source/data-model/c/c_paymentprocessor.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.C_PAYMENTPROCESSOR.UPDATEDBY](../../../source/data-model/c/c_paymentprocessor.md) | `latest."updatedby"` |
| `NAME` | `varchar` | not_null | [ADEMPIERE.C_PAYMENTPROCESSOR.NAME](../../../source/data-model/c/c_paymentprocessor.md) | `latest."name"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.C_PAYMENTPROCESSOR.DESCRIPTION](../../../source/data-model/c/c_paymentprocessor.md) | `latest."description"` |
| `C_BANKACCOUNT_ID` | `bigint` | relationships → ADEMPIERE__C_BANKACCOUNT."C_BANKACCOUNT_ID" | [ADEMPIERE.C_PAYMENTPROCESSOR.C_BANKACCOUNT_ID](../../../source/data-model/c/c_paymentprocessor.md) | `latest."c_bankaccount_id"` |
| `AD_SEQUENCE_ID` | `bigint` | relationships → ADEMPIERE__AD_SEQUENCE."AD_SEQUENCE_ID" | [ADEMPIERE.C_PAYMENTPROCESSOR.AD_SEQUENCE_ID](../../../source/data-model/c/c_paymentprocessor.md) | `latest."ad_sequence_id"` |
| `PAYPROCESSORCLASS` | `varchar` |  | [ADEMPIERE.C_PAYMENTPROCESSOR.PAYPROCESSORCLASS](../../../source/data-model/c/c_paymentprocessor.md) | `latest."payprocessorclass"` |
| `HOSTADDRESS` | `varchar` |  | [ADEMPIERE.C_PAYMENTPROCESSOR.HOSTADDRESS](../../../source/data-model/c/c_paymentprocessor.md) | `latest."hostaddress"` |
| `HOSTPORT` | `bigint` |  | [ADEMPIERE.C_PAYMENTPROCESSOR.HOSTPORT](../../../source/data-model/c/c_paymentprocessor.md) | `latest."hostport"` |
| `PROXYADDRESS` | `varchar` |  | [ADEMPIERE.C_PAYMENTPROCESSOR.PROXYADDRESS](../../../source/data-model/c/c_paymentprocessor.md) | `latest."proxyaddress"` |
| `PROXYPORT` | `bigint` |  | [ADEMPIERE.C_PAYMENTPROCESSOR.PROXYPORT](../../../source/data-model/c/c_paymentprocessor.md) | `latest."proxyport"` |
| `PROXYLOGON` | `varchar` |  | [ADEMPIERE.C_PAYMENTPROCESSOR.PROXYLOGON](../../../source/data-model/c/c_paymentprocessor.md) | `latest."proxylogon"` |
| `PROXYPASSWORD` | `varchar` |  | [ADEMPIERE.C_PAYMENTPROCESSOR.PROXYPASSWORD](../../../source/data-model/c/c_paymentprocessor.md) | `latest."proxypassword"` |
| `ACCEPTVISA` | `boolean` | not_null | [ADEMPIERE.C_PAYMENTPROCESSOR.ACCEPTVISA](../../../source/data-model/c/c_paymentprocessor.md) | `CASE latest."acceptvisa" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ACCEPTMC` | `boolean` | not_null | [ADEMPIERE.C_PAYMENTPROCESSOR.ACCEPTMC](../../../source/data-model/c/c_paymentprocessor.md) | `CASE latest."acceptmc" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ACCEPTAMEX` | `boolean` | not_null | [ADEMPIERE.C_PAYMENTPROCESSOR.ACCEPTAMEX](../../../source/data-model/c/c_paymentprocessor.md) | `CASE latest."acceptamex" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ACCEPTDINERS` | `boolean` | not_null | [ADEMPIERE.C_PAYMENTPROCESSOR.ACCEPTDINERS](../../../source/data-model/c/c_paymentprocessor.md) | `CASE latest."acceptdiners" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ACCEPTDISCOVER` | `boolean` | not_null | [ADEMPIERE.C_PAYMENTPROCESSOR.ACCEPTDISCOVER](../../../source/data-model/c/c_paymentprocessor.md) | `CASE latest."acceptdiscover" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ACCEPTCORPORATE` | `boolean` | not_null | [ADEMPIERE.C_PAYMENTPROCESSOR.ACCEPTCORPORATE](../../../source/data-model/c/c_paymentprocessor.md) | `CASE latest."acceptcorporate" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ACCEPTCHECK` | `boolean` | not_null | [ADEMPIERE.C_PAYMENTPROCESSOR.ACCEPTCHECK](../../../source/data-model/c/c_paymentprocessor.md) | `CASE latest."acceptcheck" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ACCEPTATM` | `boolean` | not_null | [ADEMPIERE.C_PAYMENTPROCESSOR.ACCEPTATM](../../../source/data-model/c/c_paymentprocessor.md) | `CASE latest."acceptatm" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `REQUIREVV` | `boolean` | not_null | [ADEMPIERE.C_PAYMENTPROCESSOR.REQUIREVV](../../../source/data-model/c/c_paymentprocessor.md) | `CASE latest."requirevv" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `C_CURRENCY_ID` | `bigint` | relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID" | [ADEMPIERE.C_PAYMENTPROCESSOR.C_CURRENCY_ID](../../../source/data-model/c/c_paymentprocessor.md) | `latest."c_currency_id"` |
| `COSTPERTRX` | `decimal(38,1)` | not_null | [ADEMPIERE.C_PAYMENTPROCESSOR.COSTPERTRX](../../../source/data-model/c/c_paymentprocessor.md) | `latest."costpertrx"` |
| `COMMISSION` | `decimal(38,2)` | not_null | [ADEMPIERE.C_PAYMENTPROCESSOR.COMMISSION](../../../source/data-model/c/c_paymentprocessor.md) | `latest."commission"` |
| `MINIMUMAMT` | `decimal(38,0)` |  | [ADEMPIERE.C_PAYMENTPROCESSOR.MINIMUMAMT](../../../source/data-model/c/c_paymentprocessor.md) | `latest."minimumamt"` |
| `ACCEPTDIRECTDEBIT` | `boolean` | not_null | [ADEMPIERE.C_PAYMENTPROCESSOR.ACCEPTDIRECTDEBIT](../../../source/data-model/c/c_paymentprocessor.md) | `CASE latest."acceptdirectdebit" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ACCEPTDIRECTDEPOSIT` | `boolean` | not_null | [ADEMPIERE.C_PAYMENTPROCESSOR.ACCEPTDIRECTDEPOSIT](../../../source/data-model/c/c_paymentprocessor.md) | `CASE latest."acceptdirectdeposit" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `C_PAYMENTPROCESSOR_UU` | `varchar` |  | [ADEMPIERE.C_PAYMENTPROCESSOR.C_PAYMENTPROCESSOR_UU](../../../source/data-model/c/c_paymentprocessor.md) | `latest."c_paymentprocessor_uu"` |
| `TRXTYPE` | `varchar` | accepted values `A` Authorization, `C` Credit (Payment), `D` Delayed Capture, `F` Voice Authorization, `S` Sales, `V` Void | [ADEMPIERE.C_PAYMENTPROCESSOR.TRXTYPE](../../../source/data-model/c/c_paymentprocessor.md) | `latest."trxtype"` |

Description is given for 1 of 36 rows only: `REQUIREVV` (Verification Cide mandatory).

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `C_PAYMENTPROCESSOR_ID` | unique | primary-key | the source's primary key |
| `C_PAYMENTPROCESSOR_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `NAME` | not_null | not-null | the source column is NOT NULL |
| `C_BANKACCOUNT_ID` | relationships → ADEMPIERE__C_BANKACCOUNT."C_BANKACCOUNT_ID" | foreign-key | foreign key CBANKACCOUNT_CPAYMTPROCESSOR |
| `AD_SEQUENCE_ID` | relationships → ADEMPIERE__AD_SEQUENCE."AD_SEQUENCE_ID" | foreign-key | foreign key ADSEQUENCE_CPAYMENTPROCESSOR |
| `ACCEPTVISA` | not_null | not-null | the source column is NOT NULL |
| `ACCEPTMC` | not_null | not-null | the source column is NOT NULL |
| `ACCEPTAMEX` | not_null | not-null | the source column is NOT NULL |
| `ACCEPTDINERS` | not_null | not-null | the source column is NOT NULL |
| `ACCEPTDISCOVER` | not_null | not-null | the source column is NOT NULL |
| `ACCEPTCORPORATE` | not_null | not-null | the source column is NOT NULL |
| `ACCEPTCHECK` | not_null | not-null | the source column is NOT NULL |
| `ACCEPTATM` | not_null | not-null | the source column is NOT NULL |
| `REQUIREVV` | not_null | not-null | the source column is NOT NULL |
| `C_CURRENCY_ID` | relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID" | foreign-key | foreign key CCURRENCY_CPAYMENTPROCESSOR |
| `COSTPERTRX` | not_null | not-null | the source column is NOT NULL |
| `COMMISSION` | not_null | not-null | the source column is NOT NULL |
| `ACCEPTDIRECTDEBIT` | not_null | not-null | the source column is NOT NULL |
| `ACCEPTDIRECTDEPOSIT` | not_null | not-null | the source column is NOT NULL |
| `TRXTYPE` | accepted values `A` Authorization, `C` Credit (Payment), `D` Delayed Capture, `F` Voice Authorization, `S` Sales, `V` Void | code-list | the application model's list (code-declared; the dictionary can add values) |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='C_PAYMENTPROCESSOR') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'C_PAYMENTPROCESSOR') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "C_PAYMENTPROCESSOR_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "C_PAYMENTPROCESSOR_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "NAME",
    "DESCRIPTION",
    "C_BANKACCOUNT_ID",
    "AD_SEQUENCE_ID",
    "PAYPROCESSORCLASS",
    "HOSTADDRESS",
    "HOSTPORT",
    "PROXYADDRESS",
    "PROXYPORT",
    "PROXYLOGON",
    "PROXYPASSWORD",
    case "ACCEPTVISA" when 'Y' then true when 'N' then false end as "ACCEPTVISA",
    case "ACCEPTMC" when 'Y' then true when 'N' then false end as "ACCEPTMC",
    case "ACCEPTAMEX" when 'Y' then true when 'N' then false end as "ACCEPTAMEX",
    case "ACCEPTDINERS" when 'Y' then true when 'N' then false end as "ACCEPTDINERS",
    case "ACCEPTDISCOVER" when 'Y' then true when 'N' then false end as "ACCEPTDISCOVER",
    case "ACCEPTCORPORATE" when 'Y' then true when 'N' then false end as "ACCEPTCORPORATE",
    case "ACCEPTCHECK" when 'Y' then true when 'N' then false end as "ACCEPTCHECK",
    case "ACCEPTATM" when 'Y' then true when 'N' then false end as "ACCEPTATM",
    case "REQUIREVV" when 'Y' then true when 'N' then false end as "REQUIREVV",
    "C_CURRENCY_ID",
    "COSTPERTRX",
    "COMMISSION",
    "MINIMUMAMT",
    case "ACCEPTDIRECTDEBIT" when 'Y' then true when 'N' then false end as "ACCEPTDIRECTDEBIT",
    case "ACCEPTDIRECTDEPOSIT" when 'Y' then true when 'N' then false end as "ACCEPTDIRECTDEPOSIT",
    "C_PAYMENTPROCESSOR_UU",
    "TRXTYPE",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
