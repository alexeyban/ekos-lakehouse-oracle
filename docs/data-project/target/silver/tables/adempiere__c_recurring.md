---
title: "ADEMPIERE__C_RECURRING"
order: 687
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.6f922d
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__C_RECURRING

The silver table `silver_ADEMPIERE.C_RECURRING` holds the source table `ADEMPIERE.C_RECURRING` cleaned and typed for use: 26 column(s) checked by 22 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.C_RECURRING](../../../source/data-model/c/c_recurring.md) |
| Bronze | `bronze_idem_ADEMPIERE.C_RECURRING` |
| Relation | `silver_ADEMPIERE.C_RECURRING` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__C_RECURRING.sql` |
| Materialized | table |
| Key | C_RECURRING_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `C_RECURRING_ID` | `bigint` | unique, not_null | [ADEMPIERE.C_RECURRING.C_RECURRING_ID](../../../source/data-model/c/c_recurring.md) | `latest."c_recurring_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.C_RECURRING.AD_CLIENT_ID](../../../source/data-model/c/c_recurring.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.C_RECURRING.AD_ORG_ID](../../../source/data-model/c/c_recurring.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.C_RECURRING.ISACTIVE](../../../source/data-model/c/c_recurring.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.C_RECURRING.CREATED](../../../source/data-model/c/c_recurring.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.C_RECURRING.CREATEDBY](../../../source/data-model/c/c_recurring.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.C_RECURRING.UPDATED](../../../source/data-model/c/c_recurring.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.C_RECURRING.UPDATEDBY](../../../source/data-model/c/c_recurring.md) | `latest."updatedby"` |
| `NAME` | `varchar` | not_null | [ADEMPIERE.C_RECURRING.NAME](../../../source/data-model/c/c_recurring.md) | `latest."name"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.C_RECURRING.DESCRIPTION](../../../source/data-model/c/c_recurring.md) | `latest."description"` |
| `HELP` | `varchar` |  | [ADEMPIERE.C_RECURRING.HELP](../../../source/data-model/c/c_recurring.md) | `latest."help"` |
| `RECURRINGTYPE` | `varchar` | not_null, accepted values `G` GL Journal, `I` Invoice, `J` Project, `O` Order, `P` Payment | [ADEMPIERE.C_RECURRING.RECURRINGTYPE](../../../source/data-model/c/c_recurring.md) | `latest."recurringtype"` |
| `C_ORDER_ID` | `bigint` | relationships → ADEMPIERE__C_ORDER."C_ORDER_ID" | [ADEMPIERE.C_RECURRING.C_ORDER_ID](../../../source/data-model/c/c_recurring.md) | `latest."c_order_id"` |
| `C_INVOICE_ID` | `bigint` | relationships → ADEMPIERE__C_INVOICE."C_INVOICE_ID" | [ADEMPIERE.C_RECURRING.C_INVOICE_ID](../../../source/data-model/c/c_recurring.md) | `latest."c_invoice_id"` |
| `C_PAYMENT_ID` | `bigint` | relationships → ADEMPIERE__C_PAYMENT."C_PAYMENT_ID" | [ADEMPIERE.C_RECURRING.C_PAYMENT_ID](../../../source/data-model/c/c_recurring.md) | `latest."c_payment_id"` |
| `C_PROJECT_ID` | `bigint` | relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID" | [ADEMPIERE.C_RECURRING.C_PROJECT_ID](../../../source/data-model/c/c_recurring.md) | `latest."c_project_id"` |
| `GL_JOURNALBATCH_ID` | `bigint` | relationships → ADEMPIERE__GL_JOURNALBATCH."GL_JOURNALBATCH_ID" | [ADEMPIERE.C_RECURRING.GL_JOURNALBATCH_ID](../../../source/data-model/c/c_recurring.md) | `latest."gl_journalbatch_id"` |
| `FREQUENCYTYPE` | `varchar` | not_null, accepted values `D` Daily, `M` Monthly, `Q` Quarterly, `W` Weekly | [ADEMPIERE.C_RECURRING.FREQUENCYTYPE](../../../source/data-model/c/c_recurring.md) | `latest."frequencytype"` |
| `RUNSMAX` | `bigint` | not_null | [ADEMPIERE.C_RECURRING.RUNSMAX](../../../source/data-model/c/c_recurring.md) | `latest."runsmax"` |
| `RUNSREMAINING` | `bigint` | not_null | [ADEMPIERE.C_RECURRING.RUNSREMAINING](../../../source/data-model/c/c_recurring.md) | `latest."runsremaining"` |
| `DATELASTRUN` | `timestamp(6)` |  | [ADEMPIERE.C_RECURRING.DATELASTRUN](../../../source/data-model/c/c_recurring.md) | `latest."datelastrun"` |
| `DATENEXTRUN` | `timestamp(6)` |  | [ADEMPIERE.C_RECURRING.DATENEXTRUN](../../../source/data-model/c/c_recurring.md) | `latest."datenextrun"` |
| `PROCESSING` | `boolean` |  | [ADEMPIERE.C_RECURRING.PROCESSING](../../../source/data-model/c/c_recurring.md) | `CASE latest."processing" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `FREQUENCY` | `bigint` |  | [ADEMPIERE.C_RECURRING.FREQUENCY](../../../source/data-model/c/c_recurring.md) | `latest."frequency"` |
| `C_RECURRING_UU` | `varchar` |  | [ADEMPIERE.C_RECURRING.C_RECURRING_UU](../../../source/data-model/c/c_recurring.md) | `latest."c_recurring_uu"` |
| `C_RECURRINGGROUP_ID` | `bigint` | relationships → ADEMPIERE__C_RECURRINGGROUP."C_RECURRINGGROUP_ID" | [ADEMPIERE.C_RECURRING.C_RECURRINGGROUP_ID](../../../source/data-model/c/c_recurring.md) | `latest."c_recurringgroup_id"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `C_RECURRING_ID` | unique | primary-key | the source's primary key |
| `C_RECURRING_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `NAME` | not_null | not-null | the source column is NOT NULL |
| `RECURRINGTYPE` | not_null | not-null | the source column is NOT NULL |
| `RECURRINGTYPE` | accepted values `G` GL Journal, `I` Invoice, `J` Project, `O` Order, `P` Payment | code-list | the application model's list (code-declared; the dictionary can add values) |
| `C_ORDER_ID` | relationships → ADEMPIERE__C_ORDER."C_ORDER_ID" | foreign-key | foreign key CORDER_CRECURRING |
| `C_INVOICE_ID` | relationships → ADEMPIERE__C_INVOICE."C_INVOICE_ID" | foreign-key | foreign key CINVOICE_CRECURRING |
| `C_PAYMENT_ID` | relationships → ADEMPIERE__C_PAYMENT."C_PAYMENT_ID" | foreign-key | foreign key CPAYMENT_CRECURRING |
| `C_PROJECT_ID` | relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID" | foreign-key | foreign key CPROJECT_CRECURRING |
| `GL_JOURNALBATCH_ID` | relationships → ADEMPIERE__GL_JOURNALBATCH."GL_JOURNALBATCH_ID" | foreign-key | foreign key GLJOURNALBATCH_CRECURRING |
| `FREQUENCYTYPE` | not_null | not-null | the source column is NOT NULL |
| `FREQUENCYTYPE` | accepted values `D` Daily, `M` Monthly, `Q` Quarterly, `W` Weekly | code-list | the application model's list (code-declared; the dictionary can add values) |
| `RUNSMAX` | not_null | not-null | the source column is NOT NULL |
| `RUNSREMAINING` | not_null | not-null | the source column is NOT NULL |
| `C_RECURRINGGROUP_ID` | relationships → ADEMPIERE__C_RECURRINGGROUP."C_RECURRINGGROUP_ID" | foreign-key | foreign key CRECURRINGGROUP_CRECURRING |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='C_RECURRING') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'C_RECURRING') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "C_RECURRING_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "C_RECURRING_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "NAME",
    "DESCRIPTION",
    "HELP",
    "RECURRINGTYPE",
    "C_ORDER_ID",
    "C_INVOICE_ID",
    "C_PAYMENT_ID",
    "C_PROJECT_ID",
    "GL_JOURNALBATCH_ID",
    "FREQUENCYTYPE",
    "RUNSMAX",
    "RUNSREMAINING",
    "DATELASTRUN",
    "DATENEXTRUN",
    case "PROCESSING" when 'Y' then true when 'N' then false end as "PROCESSING",
    "FREQUENCY",
    "C_RECURRING_UU",
    "C_RECURRINGGROUP_ID",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
