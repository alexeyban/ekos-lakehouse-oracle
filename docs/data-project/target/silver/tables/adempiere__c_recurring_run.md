---
title: "ADEMPIERE__C_RECURRING_RUN"
order: 689
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.e1f67f
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__C_RECURRING_RUN

The silver table `silver_ADEMPIERE.C_RECURRING_RUN` holds the source table `ADEMPIERE.C_RECURRING_RUN` cleaned and typed for use: 16 column(s) checked by 16 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.C_RECURRING_RUN](../../../source/data-model/c/c_recurring_run.md) |
| Bronze | `bronze_idem_ADEMPIERE.C_RECURRING_RUN` |
| Relation | `silver_ADEMPIERE.C_RECURRING_RUN` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__C_RECURRING_RUN.sql` |
| Materialized | table |
| Key | C_RECURRING_RUN_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `C_RECURRING_RUN_ID` | `bigint` | unique, not_null | [ADEMPIERE.C_RECURRING_RUN.C_RECURRING_RUN_ID](../../../source/data-model/c/c_recurring_run.md) | `latest."c_recurring_run_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.C_RECURRING_RUN.AD_CLIENT_ID](../../../source/data-model/c/c_recurring_run.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.C_RECURRING_RUN.AD_ORG_ID](../../../source/data-model/c/c_recurring_run.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.C_RECURRING_RUN.ISACTIVE](../../../source/data-model/c/c_recurring_run.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.C_RECURRING_RUN.CREATED](../../../source/data-model/c/c_recurring_run.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.C_RECURRING_RUN.CREATEDBY](../../../source/data-model/c/c_recurring_run.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.C_RECURRING_RUN.UPDATED](../../../source/data-model/c/c_recurring_run.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.C_RECURRING_RUN.UPDATEDBY](../../../source/data-model/c/c_recurring_run.md) | `latest."updatedby"` |
| `C_PAYMENT_ID` | `bigint` | relationships → ADEMPIERE__C_PAYMENT."C_PAYMENT_ID" | [ADEMPIERE.C_RECURRING_RUN.C_PAYMENT_ID](../../../source/data-model/c/c_recurring_run.md) | `latest."c_payment_id"` |
| `C_ORDER_ID` | `bigint` | relationships → ADEMPIERE__C_ORDER."C_ORDER_ID" | [ADEMPIERE.C_RECURRING_RUN.C_ORDER_ID](../../../source/data-model/c/c_recurring_run.md) | `latest."c_order_id"` |
| `C_INVOICE_ID` | `bigint` | relationships → ADEMPIERE__C_INVOICE."C_INVOICE_ID" | [ADEMPIERE.C_RECURRING_RUN.C_INVOICE_ID](../../../source/data-model/c/c_recurring_run.md) | `latest."c_invoice_id"` |
| `C_PROJECT_ID` | `bigint` | relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID" | [ADEMPIERE.C_RECURRING_RUN.C_PROJECT_ID](../../../source/data-model/c/c_recurring_run.md) | `latest."c_project_id"` |
| `GL_JOURNALBATCH_ID` | `bigint` | relationships → ADEMPIERE__GL_JOURNALBATCH."GL_JOURNALBATCH_ID" | [ADEMPIERE.C_RECURRING_RUN.GL_JOURNALBATCH_ID](../../../source/data-model/c/c_recurring_run.md) | `latest."gl_journalbatch_id"` |
| `C_RECURRING_ID` | `bigint` | not_null, relationships → ADEMPIERE__C_RECURRING."C_RECURRING_ID" | [ADEMPIERE.C_RECURRING_RUN.C_RECURRING_ID](../../../source/data-model/c/c_recurring_run.md) | `latest."c_recurring_id"` |
| `DATEDOC` | `timestamp(6)` |  | [ADEMPIERE.C_RECURRING_RUN.DATEDOC](../../../source/data-model/c/c_recurring_run.md) | `latest."datedoc"` |
| `C_RECURRING_RUN_UU` | `varchar` |  | [ADEMPIERE.C_RECURRING_RUN.C_RECURRING_RUN_UU](../../../source/data-model/c/c_recurring_run.md) | `latest."c_recurring_run_uu"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `C_RECURRING_RUN_ID` | unique | primary-key | the source's primary key |
| `C_RECURRING_RUN_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `C_PAYMENT_ID` | relationships → ADEMPIERE__C_PAYMENT."C_PAYMENT_ID" | foreign-key | foreign key CPAYMENT_CRECURRINGRUN |
| `C_ORDER_ID` | relationships → ADEMPIERE__C_ORDER."C_ORDER_ID" | foreign-key | foreign key CORDER_CRECURRINGRUN |
| `C_INVOICE_ID` | relationships → ADEMPIERE__C_INVOICE."C_INVOICE_ID" | foreign-key | foreign key CINVOICE_CRECURRINGRUN |
| `C_PROJECT_ID` | relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID" | foreign-key | foreign key CPROJECT_CRECURRINGRUN |
| `GL_JOURNALBATCH_ID` | relationships → ADEMPIERE__GL_JOURNALBATCH."GL_JOURNALBATCH_ID" | foreign-key | foreign key GLJOURNALBATCH_CRECURRINGRUN |
| `C_RECURRING_ID` | not_null | not-null | the source column is NOT NULL |
| `C_RECURRING_ID` | relationships → ADEMPIERE__C_RECURRING."C_RECURRING_ID" | foreign-key | foreign key CRECURRING_CRECURRINGRUN |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='C_RECURRING_RUN') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'C_RECURRING_RUN') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "C_RECURRING_RUN_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "C_RECURRING_RUN_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "C_PAYMENT_ID",
    "C_ORDER_ID",
    "C_INVOICE_ID",
    "C_PROJECT_ID",
    "GL_JOURNALBATCH_ID",
    "C_RECURRING_ID",
    "DATEDOC",
    "C_RECURRING_RUN_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
