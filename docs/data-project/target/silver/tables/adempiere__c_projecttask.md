---
title: "ADEMPIERE__C_PROJECTTASK"
order: 684
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.3f0e00
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__C_PROJECTTASK

The silver table `silver_ADEMPIERE.C_PROJECTTASK` holds the source table `ADEMPIERE.C_PROJECTTASK` cleaned and typed for use: 20 column(s) checked by 18 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.C_PROJECTTASK](../../../source/data-model/c/c_projecttask.md) |
| Bronze | `bronze_idem_ADEMPIERE.C_PROJECTTASK` |
| Relation | `silver_ADEMPIERE.C_PROJECTTASK` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__C_PROJECTTASK.sql` |
| Materialized | table |
| Key | C_PROJECTTASK_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `C_PROJECTTASK_ID` | `bigint` | unique, not_null | [ADEMPIERE.C_PROJECTTASK.C_PROJECTTASK_ID](../../../source/data-model/c/c_projecttask.md) | `bronze."c_projecttask_id"` |
| `C_TASK_ID` | `bigint` | relationships → ADEMPIERE__C_TASK."C_TASK_ID" | [ADEMPIERE.C_PROJECTTASK.C_TASK_ID](../../../source/data-model/c/c_projecttask.md) | `bronze."c_task_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.C_PROJECTTASK.AD_CLIENT_ID](../../../source/data-model/c/c_projecttask.md) | `bronze."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.C_PROJECTTASK.AD_ORG_ID](../../../source/data-model/c/c_projecttask.md) | `bronze."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.C_PROJECTTASK.ISACTIVE](../../../source/data-model/c/c_projecttask.md) | `CASE bronze."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.C_PROJECTTASK.CREATED](../../../source/data-model/c/c_projecttask.md) | `bronze."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.C_PROJECTTASK.CREATEDBY](../../../source/data-model/c/c_projecttask.md) | `bronze."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.C_PROJECTTASK.UPDATED](../../../source/data-model/c/c_projecttask.md) | `bronze."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.C_PROJECTTASK.UPDATEDBY](../../../source/data-model/c/c_projecttask.md) | `bronze."updatedby"` |
| `SEQNO` | `bigint` | not_null | [ADEMPIERE.C_PROJECTTASK.SEQNO](../../../source/data-model/c/c_projecttask.md) | `bronze."seqno"` |
| `NAME` | `varchar` | not_null | [ADEMPIERE.C_PROJECTTASK.NAME](../../../source/data-model/c/c_projecttask.md) | `bronze."name"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.C_PROJECTTASK.DESCRIPTION](../../../source/data-model/c/c_projecttask.md) | `bronze."description"` |
| `HELP` | `varchar` |  | [ADEMPIERE.C_PROJECTTASK.HELP](../../../source/data-model/c/c_projecttask.md) | `bronze."help"` |
| `M_PRODUCT_ID` | `bigint` | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | [ADEMPIERE.C_PROJECTTASK.M_PRODUCT_ID](../../../source/data-model/c/c_projecttask.md) | `bronze."m_product_id"` |
| `C_PROJECTPHASE_ID` | `bigint` | not_null, relationships → ADEMPIERE__C_PROJECTPHASE."C_PROJECTPHASE_ID" | [ADEMPIERE.C_PROJECTTASK.C_PROJECTPHASE_ID](../../../source/data-model/c/c_projecttask.md) | `bronze."c_projectphase_id"` |
| `QTY` | `decimal(38,10)` |  | [ADEMPIERE.C_PROJECTTASK.QTY](../../../source/data-model/c/c_projecttask.md) | `bronze."qty"` |
| `PROJINVOICERULE` | `varchar` | accepted values `-` None, `C` Committed Amount, `P` Product  Quantity, `T` Time&amp;Material, `c` Time&amp;Material max Committed | [ADEMPIERE.C_PROJECTTASK.PROJINVOICERULE](../../../source/data-model/c/c_projecttask.md) | `bronze."projinvoicerule"` |
| `PLANNEDAMT` | `decimal(38,10)` | not_null | [ADEMPIERE.C_PROJECTTASK.PLANNEDAMT](../../../source/data-model/c/c_projecttask.md) | `bronze."plannedamt"` |
| `COMMITTEDAMT` | `decimal(38,10)` | not_null | [ADEMPIERE.C_PROJECTTASK.COMMITTEDAMT](../../../source/data-model/c/c_projecttask.md) | `bronze."committedamt"` |
| `C_PROJECTTASK_UU` | `varchar` |  | [ADEMPIERE.C_PROJECTTASK.C_PROJECTTASK_UU](../../../source/data-model/c/c_projecttask.md) | `bronze."c_projecttask_uu"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `C_PROJECTTASK_ID` | unique | primary-key | the source's primary key |
| `C_PROJECTTASK_ID` | not_null | not-null | the source column is NOT NULL |
| `C_TASK_ID` | relationships → ADEMPIERE__C_TASK."C_TASK_ID" | foreign-key | foreign key CTASK_CPROJECTTASK |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `SEQNO` | not_null | not-null | the source column is NOT NULL |
| `NAME` | not_null | not-null | the source column is NOT NULL |
| `M_PRODUCT_ID` | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | foreign-key | foreign key MPRODUCT_CPROJECTTASK |
| `C_PROJECTPHASE_ID` | not_null | not-null | the source column is NOT NULL |
| `C_PROJECTPHASE_ID` | relationships → ADEMPIERE__C_PROJECTPHASE."C_PROJECTPHASE_ID" | foreign-key | foreign key CPROJECTPHASE_CPROJECTTASK |
| `PROJINVOICERULE` | accepted values `-` None, `C` Committed Amount, `P` Product  Quantity, `T` Time&amp;Material, `c` Time&amp;Material max Committed | code-list | the application model's list (code-declared; the dictionary can add values) |
| `PLANNEDAMT` | not_null | not-null | the source column is NOT NULL |
| `COMMITTEDAMT` | not_null | not-null | the source column is NOT NULL |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='C_PROJECTTASK') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'C_PROJECTTASK') }}
)

select
    "C_PROJECTTASK_ID",
    "C_TASK_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "SEQNO",
    "NAME",
    "DESCRIPTION",
    "HELP",
    "M_PRODUCT_ID",
    "C_PROJECTPHASE_ID",
    "QTY",
    "PROJINVOICERULE",
    "PLANNEDAMT",
    "COMMITTEDAMT",
    "C_PROJECTTASK_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from bronze
```
