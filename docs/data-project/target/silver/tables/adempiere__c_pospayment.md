---
title: "ADEMPIERE__C_POSPAYMENT"
order: 677
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.bbd1ff
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__C_POSPAYMENT

The silver table `silver_ADEMPIERE.C_POSPAYMENT` holds the source table `ADEMPIERE.C_POSPAYMENT` cleaned and typed for use: 30 column(s) checked by 20 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.C_POSPAYMENT](../../../source/data-model/c/c_pospayment.md) |
| Bronze | `bronze_idem_ADEMPIERE.C_POSPAYMENT` |
| Relation | `silver_ADEMPIERE.C_POSPAYMENT` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__C_POSPAYMENT.sql` |
| Materialized | table |
| Key | C_POSPAYMENT_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `ACCOUNTNO` | `varchar` |  | [ADEMPIERE.C_POSPAYMENT.ACCOUNTNO](../../../source/data-model/c/c_pospayment.md) | `latest."accountno"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.C_POSPAYMENT.AD_CLIENT_ID](../../../source/data-model/c/c_pospayment.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.C_POSPAYMENT.AD_ORG_ID](../../../source/data-model/c/c_pospayment.md) | `latest."ad_org_id"` |
| `A_NAME` | `varchar` |  | [ADEMPIERE.C_POSPAYMENT.A_NAME](../../../source/data-model/c/c_pospayment.md) | `latest."a_name"` |
| `CHECKNO` | `varchar` |  | [ADEMPIERE.C_POSPAYMENT.CHECKNO](../../../source/data-model/c/c_pospayment.md) | `latest."checkno"` |
| `CHECKSTATUS` | `varchar` | accepted values `C` Charged, `D` Delayed, `P` Replaced, `R` Received, `T` Returned | [ADEMPIERE.C_POSPAYMENT.CHECKSTATUS](../../../source/data-model/c/c_pospayment.md) | `latest."checkstatus"` |
| `C_ORDER_ID` | `bigint` | not_null, relationships → ADEMPIERE__C_ORDER."C_ORDER_ID" | [ADEMPIERE.C_POSPAYMENT.C_ORDER_ID](../../../source/data-model/c/c_pospayment.md) | `latest."c_order_id"` |
| `C_PAYMENT_ID` | `bigint` | relationships → ADEMPIERE__C_PAYMENT."C_PAYMENT_ID" | [ADEMPIERE.C_POSPAYMENT.C_PAYMENT_ID](../../../source/data-model/c/c_pospayment.md) | `latest."c_payment_id"` |
| `C_POSPAYMENT_ID` | `bigint` | unique, not_null | [ADEMPIERE.C_POSPAYMENT.C_POSPAYMENT_ID](../../../source/data-model/c/c_pospayment.md) | `latest."c_pospayment_id"` |
| `C_POSPAYMENT_UU` | `varchar` |  | [ADEMPIERE.C_POSPAYMENT.C_POSPAYMENT_UU](../../../source/data-model/c/c_pospayment.md) | `latest."c_pospayment_uu"` |
| `C_POSTENDERTYPE_ID` | `bigint` | not_null, relationships → ADEMPIERE__C_POSTENDERTYPE."C_POSTENDERTYPE_ID" | [ADEMPIERE.C_POSPAYMENT.C_POSTENDERTYPE_ID](../../../source/data-model/c/c_pospayment.md) | `latest."c_postendertype_id"` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.C_POSPAYMENT.CREATED](../../../source/data-model/c/c_pospayment.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.C_POSPAYMENT.CREATEDBY](../../../source/data-model/c/c_pospayment.md) | `latest."createdby"` |
| `CREDITCARDNUMBER` | `varchar` |  | [ADEMPIERE.C_POSPAYMENT.CREDITCARDNUMBER](../../../source/data-model/c/c_pospayment.md) | `latest."creditcardnumber"` |
| `CREDITCARDTYPE` | `varchar` | accepted values `A` Amex, `C` ATM, `D` Diners, `M` MasterCard, `N` Discover, `P` Purchase Card, `V` Visa | [ADEMPIERE.C_POSPAYMENT.CREDITCARDTYPE](../../../source/data-model/c/c_pospayment.md) | `latest."creditcardtype"` |
| `DATEPROMISED` | `timestamp(6)` |  | [ADEMPIERE.C_POSPAYMENT.DATEPROMISED](../../../source/data-model/c/c_pospayment.md) | `latest."datepromised"` |
| `DEPOSITGROUP` | `varchar` |  | [ADEMPIERE.C_POSPAYMENT.DEPOSITGROUP](../../../source/data-model/c/c_pospayment.md) | `latest."depositgroup"` |
| `HELP` | `varchar` |  | [ADEMPIERE.C_POSPAYMENT.HELP](../../../source/data-model/c/c_pospayment.md) | `latest."help"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.C_POSPAYMENT.ISACTIVE](../../../source/data-model/c/c_pospayment.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISPOSTDATED` | `boolean` | not_null | [ADEMPIERE.C_POSPAYMENT.ISPOSTDATED](../../../source/data-model/c/c_pospayment.md) | `CASE latest."ispostdated" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `MICR` | `varchar` |  | [ADEMPIERE.C_POSPAYMENT.MICR](../../../source/data-model/c/c_pospayment.md) | `latest."micr"` |
| `PAYAMT` | `decimal(38,10)` | not_null | [ADEMPIERE.C_POSPAYMENT.PAYAMT](../../../source/data-model/c/c_pospayment.md) | `latest."payamt"` |
| `PROCESSED` | `boolean` | not_null | [ADEMPIERE.C_POSPAYMENT.PROCESSED](../../../source/data-model/c/c_pospayment.md) | `CASE latest."processed" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ROUTINGNO` | `varchar` |  | [ADEMPIERE.C_POSPAYMENT.ROUTINGNO](../../../source/data-model/c/c_pospayment.md) | `latest."routingno"` |
| `TENDERTYPE` | `varchar` | accepted values `A` Direct Deposit, `C` Credit Card, `D` Direct Debit, `K` Check, `T` Account, `X` Cash | [ADEMPIERE.C_POSPAYMENT.TENDERTYPE](../../../source/data-model/c/c_pospayment.md) | `latest."tendertype"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.C_POSPAYMENT.UPDATED](../../../source/data-model/c/c_pospayment.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.C_POSPAYMENT.UPDATEDBY](../../../source/data-model/c/c_pospayment.md) | `latest."updatedby"` |
| `VOICEAUTHCODE` | `varchar` |  | [ADEMPIERE.C_POSPAYMENT.VOICEAUTHCODE](../../../source/data-model/c/c_pospayment.md) | `latest."voiceauthcode"` |
| `IBAN` | `varchar` |  | [ADEMPIERE.C_POSPAYMENT.IBAN](../../../source/data-model/c/c_pospayment.md) | `latest."iban"` |
| `SWIFTCODE` | `varchar` |  | [ADEMPIERE.C_POSPAYMENT.SWIFTCODE](../../../source/data-model/c/c_pospayment.md) | `latest."swiftcode"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `CHECKSTATUS` | accepted values `C` Charged, `D` Delayed, `P` Replaced, `R` Received, `T` Returned | code-list | the application model's list (code-declared; the dictionary can add values) |
| `C_ORDER_ID` | not_null | not-null | the source column is NOT NULL |
| `C_ORDER_ID` | relationships → ADEMPIERE__C_ORDER."C_ORDER_ID" | foreign-key | foreign key CORDER_CPOSPAYMENT |
| `C_PAYMENT_ID` | relationships → ADEMPIERE__C_PAYMENT."C_PAYMENT_ID" | foreign-key | foreign key CPAYMENT_CPOSPAYMENT |
| `C_POSPAYMENT_ID` | unique | primary-key | the source's primary key |
| `C_POSPAYMENT_ID` | not_null | not-null | the source column is NOT NULL |
| `C_POSTENDERTYPE_ID` | not_null | not-null | the source column is NOT NULL |
| `C_POSTENDERTYPE_ID` | relationships → ADEMPIERE__C_POSTENDERTYPE."C_POSTENDERTYPE_ID" | foreign-key | foreign key CPOSTENDERTYPE_CPOSPAYMENT |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `CREDITCARDTYPE` | accepted values `A` Amex, `C` ATM, `D` Diners, `M` MasterCard, `N` Discover, `P` Purchase Card, `V` Visa | code-list | the application model's list (code-declared; the dictionary can add values) |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `ISPOSTDATED` | not_null | not-null | the source column is NOT NULL |
| `PAYAMT` | not_null | not-null | the source column is NOT NULL |
| `PROCESSED` | not_null | not-null | the source column is NOT NULL |
| `TENDERTYPE` | accepted values `A` Direct Deposit, `C` Credit Card, `D` Direct Debit, `K` Check, `T` Account, `X` Cash | code-list | the application model's list (code-declared; the dictionary can add values) |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='C_POSPAYMENT') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'C_POSPAYMENT') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "C_POSPAYMENT_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "ACCOUNTNO",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    "A_NAME",
    "CHECKNO",
    "CHECKSTATUS",
    "C_ORDER_ID",
    "C_PAYMENT_ID",
    "C_POSPAYMENT_ID",
    "C_POSPAYMENT_UU",
    "C_POSTENDERTYPE_ID",
    "CREATED",
    "CREATEDBY",
    "CREDITCARDNUMBER",
    "CREDITCARDTYPE",
    "DATEPROMISED",
    "DEPOSITGROUP",
    "HELP",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    case "ISPOSTDATED" when 'Y' then true when 'N' then false end as "ISPOSTDATED",
    "MICR",
    "PAYAMT",
    case "PROCESSED" when 'Y' then true when 'N' then false end as "PROCESSED",
    "ROUTINGNO",
    "TENDERTYPE",
    "UPDATED",
    "UPDATEDBY",
    "VOICEAUTHCODE",
    "IBAN",
    "SWIFTCODE",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
