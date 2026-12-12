---
title: "ADEMPIERE__C_CURRENCY_ACCT"
order: 611
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.b0c98c
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__C_CURRENCY_ACCT

The silver table `silver_ADEMPIERE.C_CURRENCY_ACCT` holds the source table `ADEMPIERE.C_CURRENCY_ACCT` cleaned and typed for use: 14 column(s) checked by 16 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.C_CURRENCY_ACCT](../../../source/data-model/c/c_currency_acct.md) |
| Bronze | `bronze_idem_ADEMPIERE.C_CURRENCY_ACCT` |
| Relation | `silver_ADEMPIERE.C_CURRENCY_ACCT` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__C_CURRENCY_ACCT.sql` |
| Materialized | table |
| Key | C_ACCTSCHEMA_ID, C_CURRENCY_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `C_ACCTSCHEMA_ID` | `bigint` | not_null, relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID" | [ADEMPIERE.C_CURRENCY_ACCT.C_ACCTSCHEMA_ID](../../../source/data-model/c/c_currency_acct.md) | `latest."c_acctschema_id"` |
| `C_CURRENCY_ID` | `bigint` | not_null, relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID" | [ADEMPIERE.C_CURRENCY_ACCT.C_CURRENCY_ID](../../../source/data-model/c/c_currency_acct.md) | `latest."c_currency_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.C_CURRENCY_ACCT.AD_CLIENT_ID](../../../source/data-model/c/c_currency_acct.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.C_CURRENCY_ACCT.AD_ORG_ID](../../../source/data-model/c/c_currency_acct.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.C_CURRENCY_ACCT.ISACTIVE](../../../source/data-model/c/c_currency_acct.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.C_CURRENCY_ACCT.CREATED](../../../source/data-model/c/c_currency_acct.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.C_CURRENCY_ACCT.CREATEDBY](../../../source/data-model/c/c_currency_acct.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.C_CURRENCY_ACCT.UPDATED](../../../source/data-model/c/c_currency_acct.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.C_CURRENCY_ACCT.UPDATEDBY](../../../source/data-model/c/c_currency_acct.md) | `latest."updatedby"` |
| `UNREALIZEDGAIN_ACCT` | `bigint` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.C_CURRENCY_ACCT.UNREALIZEDGAIN_ACCT](../../../source/data-model/c/c_currency_acct.md) | `latest."unrealizedgain_acct"` |
| `UNREALIZEDLOSS_ACCT` | `bigint` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.C_CURRENCY_ACCT.UNREALIZEDLOSS_ACCT](../../../source/data-model/c/c_currency_acct.md) | `latest."unrealizedloss_acct"` |
| `REALIZEDGAIN_ACCT` | `bigint` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.C_CURRENCY_ACCT.REALIZEDGAIN_ACCT](../../../source/data-model/c/c_currency_acct.md) | `latest."realizedgain_acct"` |
| `REALIZEDLOSS_ACCT` | `bigint` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.C_CURRENCY_ACCT.REALIZEDLOSS_ACCT](../../../source/data-model/c/c_currency_acct.md) | `latest."realizedloss_acct"` |
| `C_CURRENCY_ACCT_UU` | `varchar` |  | [ADEMPIERE.C_CURRENCY_ACCT.C_CURRENCY_ACCT_UU](../../../source/data-model/c/c_currency_acct.md) | `latest."c_currency_acct_uu"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| _model_ | unique combination (C_ACCTSCHEMA_ID, C_CURRENCY_ID) | primary-key | the source's primary key |
| `C_ACCTSCHEMA_ID` | not_null | not-null | the source column is NOT NULL |
| `C_ACCTSCHEMA_ID` | relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID" | foreign-key | foreign key CACCTSCHEMA_CCURRENCYACCT |
| `C_CURRENCY_ID` | not_null | not-null | the source column is NOT NULL |
| `C_CURRENCY_ID` | relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID" | foreign-key | foreign key CCURRENCY_CCURRENCYACCT |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UNREALIZEDGAIN_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key VC_UNREALIZEDGAIN_CCURRENCY |
| `UNREALIZEDLOSS_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key VC_UNREALIZEDLOSS_CCURRENCY |
| `REALIZEDGAIN_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key VC_REALIZEDGAIN_CCURRENCY |
| `REALIZEDLOSS_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key VC_REALIZEDLOSS_CCURRENCY |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='C_CURRENCY_ACCT') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'C_CURRENCY_ACCT') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "C_ACCTSCHEMA_ID", "C_CURRENCY_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "C_ACCTSCHEMA_ID",
    "C_CURRENCY_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "UNREALIZEDGAIN_ACCT",
    "UNREALIZEDLOSS_ACCT",
    "REALIZEDGAIN_ACCT",
    "REALIZEDLOSS_ACCT",
    "C_CURRENCY_ACCT_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
