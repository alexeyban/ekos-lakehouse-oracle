---
title: "ADEMPIERE__C_BANKACCOUNT_PROCESSOR"
order: 563
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.7a59c4
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__C_BANKACCOUNT_PROCESSOR

|  |  |
|---|---|
| Source | [ADEMPIERE.C_BANKACCOUNT_PROCESSOR](../../../source/tables/adempiere.c_bankaccount_processor.md) |
| Bronze | `bronze_idem_ADEMPIERE.C_BANKACCOUNT_PROCESSOR` |
| Relation | `silver_ADEMPIERE.C_BANKACCOUNT_PROCESSOR` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__C_BANKACCOUNT_PROCESSOR.sql` |
| Materialized | table |
| Key | C_BANKACCOUNT_ID, C_PAYMENTPROCESSOR_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.C_BANKACCOUNT_PROCESSOR.AD_CLIENT_ID](../../../source/tables/adempiere.c_bankaccount_processor.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.C_BANKACCOUNT_PROCESSOR.AD_ORG_ID](../../../source/tables/adempiere.c_bankaccount_processor.md) | `latest."ad_org_id"` |
| `C_BANKACCOUNT_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__C_BANKACCOUNT."C_BANKACCOUNT_ID" | [ADEMPIERE.C_BANKACCOUNT_PROCESSOR.C_BANKACCOUNT_ID](../../../source/tables/adempiere.c_bankaccount_processor.md) | `latest."c_bankaccount_id"` |
| `C_BANKACCOUNT_PROCESSOR_UU` | `varchar` |  |  | [ADEMPIERE.C_BANKACCOUNT_PROCESSOR.C_BANKACCOUNT_PROCESSOR_UU](../../../source/tables/adempiere.c_bankaccount_processor.md) | `latest."c_bankaccount_processor_uu"` |
| `C_PAYMENTPROCESSOR_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__C_PAYMENTPROCESSOR."C_PAYMENTPROCESSOR_ID" | [ADEMPIERE.C_BANKACCOUNT_PROCESSOR.C_PAYMENTPROCESSOR_ID](../../../source/tables/adempiere.c_bankaccount_processor.md) | `latest."c_paymentprocessor_id"` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.C_BANKACCOUNT_PROCESSOR.CREATED](../../../source/tables/adempiere.c_bankaccount_processor.md) | `latest."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.C_BANKACCOUNT_PROCESSOR.CREATEDBY](../../../source/tables/adempiere.c_bankaccount_processor.md) | `latest."createdby"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.C_BANKACCOUNT_PROCESSOR.ISACTIVE](../../../source/tables/adempiere.c_bankaccount_processor.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.C_BANKACCOUNT_PROCESSOR.UPDATED](../../../source/tables/adempiere.c_bankaccount_processor.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.C_BANKACCOUNT_PROCESSOR.UPDATEDBY](../../../source/tables/adempiere.c_bankaccount_processor.md) | `latest."updatedby"` |
| `ACCEPTAMEX` | `boolean` |  | not_null | [ADEMPIERE.C_BANKACCOUNT_PROCESSOR.ACCEPTAMEX](../../../source/tables/adempiere.c_bankaccount_processor.md) | `CASE latest."acceptamex" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ACCEPTATM` | `boolean` |  | not_null | [ADEMPIERE.C_BANKACCOUNT_PROCESSOR.ACCEPTATM](../../../source/tables/adempiere.c_bankaccount_processor.md) | `CASE latest."acceptatm" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ACCEPTCHECK` | `boolean` |  | not_null | [ADEMPIERE.C_BANKACCOUNT_PROCESSOR.ACCEPTCHECK](../../../source/tables/adempiere.c_bankaccount_processor.md) | `CASE latest."acceptcheck" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ACCEPTCORPORATE` | `boolean` |  | not_null | [ADEMPIERE.C_BANKACCOUNT_PROCESSOR.ACCEPTCORPORATE](../../../source/tables/adempiere.c_bankaccount_processor.md) | `CASE latest."acceptcorporate" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ACCEPTDINERS` | `boolean` |  | not_null | [ADEMPIERE.C_BANKACCOUNT_PROCESSOR.ACCEPTDINERS](../../../source/tables/adempiere.c_bankaccount_processor.md) | `CASE latest."acceptdiners" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ACCEPTDIRECTDEBIT` | `boolean` |  | not_null | [ADEMPIERE.C_BANKACCOUNT_PROCESSOR.ACCEPTDIRECTDEBIT](../../../source/tables/adempiere.c_bankaccount_processor.md) | `CASE latest."acceptdirectdebit" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ACCEPTDIRECTDEPOSIT` | `boolean` |  | not_null | [ADEMPIERE.C_BANKACCOUNT_PROCESSOR.ACCEPTDIRECTDEPOSIT](../../../source/tables/adempiere.c_bankaccount_processor.md) | `CASE latest."acceptdirectdeposit" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ACCEPTDISCOVER` | `boolean` |  | not_null | [ADEMPIERE.C_BANKACCOUNT_PROCESSOR.ACCEPTDISCOVER](../../../source/tables/adempiere.c_bankaccount_processor.md) | `CASE latest."acceptdiscover" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ACCEPTMC` | `boolean` |  | not_null | [ADEMPIERE.C_BANKACCOUNT_PROCESSOR.ACCEPTMC](../../../source/tables/adempiere.c_bankaccount_processor.md) | `CASE latest."acceptmc" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ACCEPTVISA` | `boolean` |  | not_null | [ADEMPIERE.C_BANKACCOUNT_PROCESSOR.ACCEPTVISA](../../../source/tables/adempiere.c_bankaccount_processor.md) | `CASE latest."acceptvisa" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `PARTNERID` | `varchar` |  |  | [ADEMPIERE.C_BANKACCOUNT_PROCESSOR.PARTNERID](../../../source/tables/adempiere.c_bankaccount_processor.md) | `latest."partnerid"` |
| `VENDORID` | `varchar` |  |  | [ADEMPIERE.C_BANKACCOUNT_PROCESSOR.VENDORID](../../../source/tables/adempiere.c_bankaccount_processor.md) | `latest."vendorid"` |
| `USERID` | `varchar` |  | not_null | [ADEMPIERE.C_BANKACCOUNT_PROCESSOR.USERID](../../../source/tables/adempiere.c_bankaccount_processor.md) | `latest."userid"` |
| `PASSWORD` | `varchar` |  | not_null | [ADEMPIERE.C_BANKACCOUNT_PROCESSOR.PASSWORD](../../../source/tables/adempiere.c_bankaccount_processor.md) | `latest."password"` |
| `MINIMUMAMT` | `decimal(38,0)` |  |  | [ADEMPIERE.C_BANKACCOUNT_PROCESSOR.MINIMUMAMT](../../../source/tables/adempiere.c_bankaccount_processor.md) | `latest."minimumamt"` |
| `C_CURRENCY_ID` | `bigint` |  | relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID" | [ADEMPIERE.C_BANKACCOUNT_PROCESSOR.C_CURRENCY_ID](../../../source/tables/adempiere.c_bankaccount_processor.md) | `latest."c_currency_id"` |
| `REQUIREVV` | `boolean` |  | not_null | [ADEMPIERE.C_BANKACCOUNT_PROCESSOR.REQUIREVV](../../../source/tables/adempiere.c_bankaccount_processor.md) | `CASE latest."requirevv" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| _model_ | unique combination (C_BANKACCOUNT_ID, C_PAYMENTPROCESSOR_ID) | primary-key | the source's primary key | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `C_BANKACCOUNT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `C_BANKACCOUNT_ID` | relationships → ADEMPIERE__C_BANKACCOUNT."C_BANKACCOUNT_ID" | foreign-key | foreign key CBANKACCOUNT_CBANKACCOUNTPROCE | — |
| `C_PAYMENTPROCESSOR_ID` | not_null | not-null | the source column is NOT NULL | — |
| `C_PAYMENTPROCESSOR_ID` | relationships → ADEMPIERE__C_PAYMENTPROCESSOR."C_PAYMENTPROCESSOR_ID" | foreign-key | foreign key CPAYMENTPROCESSOR_CBANKACCOUNT | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `ACCEPTAMEX` | not_null | not-null | the source column is NOT NULL | — |
| `ACCEPTATM` | not_null | not-null | the source column is NOT NULL | — |
| `ACCEPTCHECK` | not_null | not-null | the source column is NOT NULL | — |
| `ACCEPTCORPORATE` | not_null | not-null | the source column is NOT NULL | — |
| `ACCEPTDINERS` | not_null | not-null | the source column is NOT NULL | — |
| `ACCEPTDIRECTDEBIT` | not_null | not-null | the source column is NOT NULL | — |
| `ACCEPTDIRECTDEPOSIT` | not_null | not-null | the source column is NOT NULL | — |
| `ACCEPTDISCOVER` | not_null | not-null | the source column is NOT NULL | — |
| `ACCEPTMC` | not_null | not-null | the source column is NOT NULL | — |
| `ACCEPTVISA` | not_null | not-null | the source column is NOT NULL | — |
| `USERID` | not_null | not-null | the source column is NOT NULL | — |
| `PASSWORD` | not_null | not-null | the source column is NOT NULL | — |
| `C_CURRENCY_ID` | relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID" | foreign-key | foreign key CCURRENCY_CBANKACCOUNTPROCESSO | — |
| `REQUIREVV` | not_null | not-null | the source column is NOT NULL | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='C_BANKACCOUNT_PROCESSOR') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'C_BANKACCOUNT_PROCESSOR') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "C_BANKACCOUNT_ID", "C_PAYMENTPROCESSOR_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    "C_BANKACCOUNT_ID",
    "C_BANKACCOUNT_PROCESSOR_UU",
    "C_PAYMENTPROCESSOR_ID",
    "CREATED",
    "CREATEDBY",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "UPDATED",
    "UPDATEDBY",
    case "ACCEPTAMEX" when 'Y' then true when 'N' then false end as "ACCEPTAMEX",
    case "ACCEPTATM" when 'Y' then true when 'N' then false end as "ACCEPTATM",
    case "ACCEPTCHECK" when 'Y' then true when 'N' then false end as "ACCEPTCHECK",
    case "ACCEPTCORPORATE" when 'Y' then true when 'N' then false end as "ACCEPTCORPORATE",
    case "ACCEPTDINERS" when 'Y' then true when 'N' then false end as "ACCEPTDINERS",
    case "ACCEPTDIRECTDEBIT" when 'Y' then true when 'N' then false end as "ACCEPTDIRECTDEBIT",
    case "ACCEPTDIRECTDEPOSIT" when 'Y' then true when 'N' then false end as "ACCEPTDIRECTDEPOSIT",
    case "ACCEPTDISCOVER" when 'Y' then true when 'N' then false end as "ACCEPTDISCOVER",
    case "ACCEPTMC" when 'Y' then true when 'N' then false end as "ACCEPTMC",
    case "ACCEPTVISA" when 'Y' then true when 'N' then false end as "ACCEPTVISA",
    "PARTNERID",
    "VENDORID",
    "USERID",
    "PASSWORD",
    "MINIMUMAMT",
    "C_CURRENCY_ID",
    case "REQUIREVV" when 'Y' then true when 'N' then false end as "REQUIREVV",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
