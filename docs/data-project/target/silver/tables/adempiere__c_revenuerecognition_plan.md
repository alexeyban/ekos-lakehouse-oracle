---
title: "ADEMPIERE__C_REVENUERECOGNITION_PLAN"
order: 694
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.ee1d89
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__C_REVENUERECOGNITION_PLAN

The silver table `silver_ADEMPIERE.C_REVENUERECOGNITION_PLAN` holds the source table `ADEMPIERE.C_REVENUERECOGNITION_PLAN` cleaned and typed for use: 17 column(s) checked by 23 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

Based on on Plan, the GL Journals are generated

|  |  |
|---|---|
| Source | [ADEMPIERE.C_REVENUERECOGNITION_PLAN](../../../source/data-model/c/c_revenuerecognition_plan.md) |
| Bronze | `bronze_idem_ADEMPIERE.C_REVENUERECOGNITION_PLAN` |
| Relation | `silver_ADEMPIERE.C_REVENUERECOGNITION_PLAN` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__C_REVENUERECOGNITION_PLAN.sql` |
| Materialized | table |
| Key | C_REVENUERECOGNITION_PLAN_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `C_REVENUERECOGNITION_PLAN_ID` | `bigint` | unique, not_null | [ADEMPIERE.C_REVENUERECOGNITION_PLAN.C_REVENUERECOGNITION_PLAN_ID](../../../source/data-model/c/c_revenuerecognition_plan.md) | `latest."c_revenuerecognition_plan_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.C_REVENUERECOGNITION_PLAN.AD_CLIENT_ID](../../../source/data-model/c/c_revenuerecognition_plan.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.C_REVENUERECOGNITION_PLAN.AD_ORG_ID](../../../source/data-model/c/c_revenuerecognition_plan.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.C_REVENUERECOGNITION_PLAN.ISACTIVE](../../../source/data-model/c/c_revenuerecognition_plan.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.C_REVENUERECOGNITION_PLAN.CREATED](../../../source/data-model/c/c_revenuerecognition_plan.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.C_REVENUERECOGNITION_PLAN.CREATEDBY](../../../source/data-model/c/c_revenuerecognition_plan.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.C_REVENUERECOGNITION_PLAN.UPDATED](../../../source/data-model/c/c_revenuerecognition_plan.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.C_REVENUERECOGNITION_PLAN.UPDATEDBY](../../../source/data-model/c/c_revenuerecognition_plan.md) | `latest."updatedby"` |
| `C_ACCTSCHEMA_ID` | `bigint` | not_null, relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID" | [ADEMPIERE.C_REVENUERECOGNITION_PLAN.C_ACCTSCHEMA_ID](../../../source/data-model/c/c_revenuerecognition_plan.md) | `latest."c_acctschema_id"` |
| `C_REVENUERECOGNITION_ID` | `bigint` | not_null, relationships → ADEMPIERE__C_REVENUERECOGNITION."C_REVENUERECOGNITION_ID" | [ADEMPIERE.C_REVENUERECOGNITION_PLAN.C_REVENUERECOGNITION_ID](../../../source/data-model/c/c_revenuerecognition_plan.md) | `latest."c_revenuerecognition_id"` |
| `C_INVOICELINE_ID` | `bigint` | not_null, relationships → ADEMPIERE__C_INVOICELINE."C_INVOICELINE_ID" | [ADEMPIERE.C_REVENUERECOGNITION_PLAN.C_INVOICELINE_ID](../../../source/data-model/c/c_revenuerecognition_plan.md) | `latest."c_invoiceline_id"` |
| `UNEARNEDREVENUE_ACCT` | `bigint` | not_null, relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.C_REVENUERECOGNITION_PLAN.UNEARNEDREVENUE_ACCT](../../../source/data-model/c/c_revenuerecognition_plan.md) | `latest."unearnedrevenue_acct"` |
| `P_REVENUE_ACCT` | `bigint` | not_null, relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.C_REVENUERECOGNITION_PLAN.P_REVENUE_ACCT](../../../source/data-model/c/c_revenuerecognition_plan.md) | `latest."p_revenue_acct"` |
| `C_CURRENCY_ID` | `bigint` | not_null, relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID" | [ADEMPIERE.C_REVENUERECOGNITION_PLAN.C_CURRENCY_ID](../../../source/data-model/c/c_revenuerecognition_plan.md) | `latest."c_currency_id"` |
| `TOTALAMT` | `decimal(38,10)` | not_null | [ADEMPIERE.C_REVENUERECOGNITION_PLAN.TOTALAMT](../../../source/data-model/c/c_revenuerecognition_plan.md) | `latest."totalamt"` |
| `RECOGNIZEDAMT` | `decimal(38,10)` | not_null | [ADEMPIERE.C_REVENUERECOGNITION_PLAN.RECOGNIZEDAMT](../../../source/data-model/c/c_revenuerecognition_plan.md) | `latest."recognizedamt"` |
| `C_REVENUERECOGNITION_PLAN_UU` | `varchar` |  | [ADEMPIERE.C_REVENUERECOGNITION_PLAN.C_REVENUERECOGNITION_PLAN_UU](../../../source/data-model/c/c_revenuerecognition_plan.md) | `latest."c_revenuerecognition_plan_uu"` |

Description is given for 1 of 17 rows only: `C_CURRENCY_ID` (Dericed From Invoice).

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `C_REVENUERECOGNITION_PLAN_ID` | unique | primary-key | the source's primary key |
| `C_REVENUERECOGNITION_PLAN_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `C_ACCTSCHEMA_ID` | not_null | not-null | the source column is NOT NULL |
| `C_ACCTSCHEMA_ID` | relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID" | foreign-key | foreign key CACCTSCHEMA_CREVRECPLAN |
| `C_REVENUERECOGNITION_ID` | not_null | not-null | the source column is NOT NULL |
| `C_REVENUERECOGNITION_ID` | relationships → ADEMPIERE__C_REVENUERECOGNITION."C_REVENUERECOGNITION_ID" | foreign-key | foreign key CREVENUERECOGNITION_PLAN |
| `C_INVOICELINE_ID` | not_null | not-null | the source column is NOT NULL |
| `C_INVOICELINE_ID` | relationships → ADEMPIERE__C_INVOICELINE."C_INVOICELINE_ID" | foreign-key | foreign key CINVOICELINE_CREVENUERECPLAN |
| `UNEARNEDREVENUE_ACCT` | not_null | not-null | the source column is NOT NULL |
| `UNEARNEDREVENUE_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key VC_UNEARNEDREVENUE_CREVENUEREC |
| `P_REVENUE_ACCT` | not_null | not-null | the source column is NOT NULL |
| `P_REVENUE_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key VC_PREVENUE_CREVENUERECOGNITIO |
| `C_CURRENCY_ID` | not_null | not-null | the source column is NOT NULL |
| `C_CURRENCY_ID` | relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID" | foreign-key | foreign key CCURRENCY_CREVENUERECPLAN |
| `TOTALAMT` | not_null | not-null | the source column is NOT NULL |
| `RECOGNIZEDAMT` | not_null | not-null | the source column is NOT NULL |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='C_REVENUERECOGNITION_PLAN') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'C_REVENUERECOGNITION_PLAN') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "C_REVENUERECOGNITION_PLAN_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "C_REVENUERECOGNITION_PLAN_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "C_ACCTSCHEMA_ID",
    "C_REVENUERECOGNITION_ID",
    "C_INVOICELINE_ID",
    "UNEARNEDREVENUE_ACCT",
    "P_REVENUE_ACCT",
    "C_CURRENCY_ID",
    "TOTALAMT",
    "RECOGNIZEDAMT",
    "C_REVENUERECOGNITION_PLAN_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
