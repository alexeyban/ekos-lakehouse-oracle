---
title: "ADEMPIERE__C_PROJECTPHASE"
order: 683
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.64003c
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__C_PROJECTPHASE

The silver table `silver_ADEMPIERE.C_PROJECTPHASE` holds the source table `ADEMPIERE.C_PROJECTPHASE` cleaned and typed for use: 27 column(s) checked by 21 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.C_PROJECTPHASE](../../../source/data-model/c/c_projectphase.md) |
| Bronze | `bronze_idem_ADEMPIERE.C_PROJECTPHASE` |
| Relation | `silver_ADEMPIERE.C_PROJECTPHASE` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__C_PROJECTPHASE.sql` |
| Materialized | table |
| Key | C_PROJECTPHASE_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `C_PROJECT_ID` | `bigint` | not_null, relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID" | [ADEMPIERE.C_PROJECTPHASE.C_PROJECT_ID](../../../source/data-model/c/c_projectphase.md) | `bronze."c_project_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.C_PROJECTPHASE.AD_CLIENT_ID](../../../source/data-model/c/c_projectphase.md) | `bronze."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.C_PROJECTPHASE.AD_ORG_ID](../../../source/data-model/c/c_projectphase.md) | `bronze."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.C_PROJECTPHASE.ISACTIVE](../../../source/data-model/c/c_projectphase.md) | `CASE bronze."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.C_PROJECTPHASE.CREATED](../../../source/data-model/c/c_projectphase.md) | `bronze."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.C_PROJECTPHASE.CREATEDBY](../../../source/data-model/c/c_projectphase.md) | `bronze."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.C_PROJECTPHASE.UPDATED](../../../source/data-model/c/c_projectphase.md) | `bronze."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.C_PROJECTPHASE.UPDATEDBY](../../../source/data-model/c/c_projectphase.md) | `bronze."updatedby"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.C_PROJECTPHASE.DESCRIPTION](../../../source/data-model/c/c_projectphase.md) | `bronze."description"` |
| `STARTDATE` | `timestamp(6)` |  | [ADEMPIERE.C_PROJECTPHASE.STARTDATE](../../../source/data-model/c/c_projectphase.md) | `bronze."startdate"` |
| `ENDDATE` | `timestamp(6)` |  | [ADEMPIERE.C_PROJECTPHASE.ENDDATE](../../../source/data-model/c/c_projectphase.md) | `bronze."enddate"` |
| `ISCOMPLETE` | `boolean` | not_null | [ADEMPIERE.C_PROJECTPHASE.ISCOMPLETE](../../../source/data-model/c/c_projectphase.md) | `CASE bronze."iscomplete" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `M_PRODUCT_ID` | `bigint` | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | [ADEMPIERE.C_PROJECTPHASE.M_PRODUCT_ID](../../../source/data-model/c/c_projectphase.md) | `bronze."m_product_id"` |
| `PRICEACTUAL` | `decimal(38,10)` |  | [ADEMPIERE.C_PROJECTPHASE.PRICEACTUAL](../../../source/data-model/c/c_projectphase.md) | `bronze."priceactual"` |
| `GENERATEORDER` | `varchar` |  | [ADEMPIERE.C_PROJECTPHASE.GENERATEORDER](../../../source/data-model/c/c_projectphase.md) | `bronze."generateorder"` |
| `C_ORDER_ID` | `bigint` | relationships → ADEMPIERE__C_ORDER."C_ORDER_ID" | [ADEMPIERE.C_PROJECTPHASE.C_ORDER_ID](../../../source/data-model/c/c_projectphase.md) | `bronze."c_order_id"` |
| `C_PHASE_ID` | `bigint` | relationships → ADEMPIERE__C_PHASE."C_PHASE_ID" | [ADEMPIERE.C_PROJECTPHASE.C_PHASE_ID](../../../source/data-model/c/c_projectphase.md) | `bronze."c_phase_id"` |
| `C_PROJECTPHASE_ID` | `bigint` | unique, not_null | [ADEMPIERE.C_PROJECTPHASE.C_PROJECTPHASE_ID](../../../source/data-model/c/c_projectphase.md) | `bronze."c_projectphase_id"` |
| `HELP` | `varchar` |  | [ADEMPIERE.C_PROJECTPHASE.HELP](../../../source/data-model/c/c_projectphase.md) | `bronze."help"` |
| `NAME` | `varchar` | not_null | [ADEMPIERE.C_PROJECTPHASE.NAME](../../../source/data-model/c/c_projectphase.md) | `bronze."name"` |
| `QTY` | `decimal(38,10)` |  | [ADEMPIERE.C_PROJECTPHASE.QTY](../../../source/data-model/c/c_projectphase.md) | `bronze."qty"` |
| `SEQNO` | `bigint` | not_null | [ADEMPIERE.C_PROJECTPHASE.SEQNO](../../../source/data-model/c/c_projectphase.md) | `bronze."seqno"` |
| `COMMITTEDAMT` | `decimal(38,10)` | not_null | [ADEMPIERE.C_PROJECTPHASE.COMMITTEDAMT](../../../source/data-model/c/c_projectphase.md) | `bronze."committedamt"` |
| `ISCOMMITCEILING` | `boolean` | not_null | [ADEMPIERE.C_PROJECTPHASE.ISCOMMITCEILING](../../../source/data-model/c/c_projectphase.md) | `CASE bronze."iscommitceiling" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `PROJINVOICERULE` | `varchar` | accepted values `-` None, `C` Committed Amount, `P` Product  Quantity, `T` Time&amp;Material, `c` Time&amp;Material max Committed | [ADEMPIERE.C_PROJECTPHASE.PROJINVOICERULE](../../../source/data-model/c/c_projectphase.md) | `bronze."projinvoicerule"` |
| `PLANNEDAMT` | `decimal(38,10)` | not_null | [ADEMPIERE.C_PROJECTPHASE.PLANNEDAMT](../../../source/data-model/c/c_projectphase.md) | `bronze."plannedamt"` |
| `C_PROJECTPHASE_UU` | `varchar` |  | [ADEMPIERE.C_PROJECTPHASE.C_PROJECTPHASE_UU](../../../source/data-model/c/c_projectphase.md) | `bronze."c_projectphase_uu"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `C_PROJECT_ID` | not_null | not-null | the source column is NOT NULL |
| `C_PROJECT_ID` | relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID" | foreign-key | foreign key CPROJECT_CPROJECTPHASE |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `ISCOMPLETE` | not_null | not-null | the source column is NOT NULL |
| `M_PRODUCT_ID` | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | foreign-key | foreign key MPRODUCT_CPROJECTPHASE |
| `C_ORDER_ID` | relationships → ADEMPIERE__C_ORDER."C_ORDER_ID" | foreign-key | foreign key CORDER_CPROJECTPHASE |
| `C_PHASE_ID` | relationships → ADEMPIERE__C_PHASE."C_PHASE_ID" | foreign-key | foreign key CPHASE_CPROJECTPHASE |
| `C_PROJECTPHASE_ID` | unique | primary-key | the source's primary key |
| `C_PROJECTPHASE_ID` | not_null | not-null | the source column is NOT NULL |
| `NAME` | not_null | not-null | the source column is NOT NULL |
| `SEQNO` | not_null | not-null | the source column is NOT NULL |
| `COMMITTEDAMT` | not_null | not-null | the source column is NOT NULL |
| `ISCOMMITCEILING` | not_null | not-null | the source column is NOT NULL |
| `PROJINVOICERULE` | accepted values `-` None, `C` Committed Amount, `P` Product  Quantity, `T` Time&amp;Material, `c` Time&amp;Material max Committed | code-list | the application model's list (code-declared; the dictionary can add values) |
| `PLANNEDAMT` | not_null | not-null | the source column is NOT NULL |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='C_PROJECTPHASE') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'C_PROJECTPHASE') }}
)

select
    "C_PROJECT_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "DESCRIPTION",
    "STARTDATE",
    "ENDDATE",
    case "ISCOMPLETE" when 'Y' then true when 'N' then false end as "ISCOMPLETE",
    "M_PRODUCT_ID",
    "PRICEACTUAL",
    "GENERATEORDER",
    "C_ORDER_ID",
    "C_PHASE_ID",
    "C_PROJECTPHASE_ID",
    "HELP",
    "NAME",
    "QTY",
    "SEQNO",
    "COMMITTEDAMT",
    case "ISCOMMITCEILING" when 'Y' then true when 'N' then false end as "ISCOMMITCEILING",
    "PROJINVOICERULE",
    "PLANNEDAMT",
    "C_PROJECTPHASE_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from bronze
```
