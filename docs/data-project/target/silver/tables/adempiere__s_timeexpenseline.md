---
title: "ADEMPIERE__S_TIMEEXPENSELINE"
order: 1017
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.5bdea0
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__S_TIMEEXPENSELINE

|  |  |
|---|---|
| Source | [ADEMPIERE.S_TIMEEXPENSELINE](../../../source/tables/adempiere.s_timeexpenseline.md) |
| Bronze | `bronze_idem_ADEMPIERE.S_TIMEEXPENSELINE` |
| Relation | `silver_ADEMPIERE.S_TIMEEXPENSELINE` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__S_TIMEEXPENSELINE.sql` |
| Materialized | table |
| Key | S_TIMEEXPENSELINE_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `S_TIMEEXPENSELINE_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.S_TIMEEXPENSELINE.S_TIMEEXPENSELINE_ID](../../../source/tables/adempiere.s_timeexpenseline.md) | `bronze."s_timeexpenseline_id"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.S_TIMEEXPENSELINE.AD_CLIENT_ID](../../../source/tables/adempiere.s_timeexpenseline.md) | `bronze."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.S_TIMEEXPENSELINE.AD_ORG_ID](../../../source/tables/adempiere.s_timeexpenseline.md) | `bronze."ad_org_id"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.S_TIMEEXPENSELINE.ISACTIVE](../../../source/tables/adempiere.s_timeexpenseline.md) | `CASE bronze."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.S_TIMEEXPENSELINE.CREATED](../../../source/tables/adempiere.s_timeexpenseline.md) | `bronze."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.S_TIMEEXPENSELINE.CREATEDBY](../../../source/tables/adempiere.s_timeexpenseline.md) | `bronze."createdby"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.S_TIMEEXPENSELINE.UPDATED](../../../source/tables/adempiere.s_timeexpenseline.md) | `bronze."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.S_TIMEEXPENSELINE.UPDATEDBY](../../../source/tables/adempiere.s_timeexpenseline.md) | `bronze."updatedby"` |
| `S_TIMEEXPENSE_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__S_TIMEEXPENSE."S_TIMEEXPENSE_ID" | [ADEMPIERE.S_TIMEEXPENSELINE.S_TIMEEXPENSE_ID](../../../source/tables/adempiere.s_timeexpenseline.md) | `bronze."s_timeexpense_id"` |
| `LINE` | `bigint` |  | not_null | [ADEMPIERE.S_TIMEEXPENSELINE.LINE](../../../source/tables/adempiere.s_timeexpenseline.md) | `bronze."line"` |
| `ISTIMEREPORT` | `boolean` |  | not_null | [ADEMPIERE.S_TIMEEXPENSELINE.ISTIMEREPORT](../../../source/tables/adempiere.s_timeexpenseline.md) | `CASE bronze."istimereport" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `DATEEXPENSE` | `timestamp(6)` |  |  | [ADEMPIERE.S_TIMEEXPENSELINE.DATEEXPENSE](../../../source/tables/adempiere.s_timeexpenseline.md) | `bronze."dateexpense"` |
| `M_PRODUCT_ID` | `bigint` |  | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | [ADEMPIERE.S_TIMEEXPENSELINE.M_PRODUCT_ID](../../../source/tables/adempiere.s_timeexpenseline.md) | `bronze."m_product_id"` |
| `QTY` | `decimal(38,0)` |  |  | [ADEMPIERE.S_TIMEEXPENSELINE.QTY](../../../source/tables/adempiere.s_timeexpenseline.md) | `bronze."qty"` |
| `EXPENSEAMT` | `decimal(38,0)` |  |  | [ADEMPIERE.S_TIMEEXPENSELINE.EXPENSEAMT](../../../source/tables/adempiere.s_timeexpenseline.md) | `bronze."expenseamt"` |
| `C_CURRENCY_ID` | `bigint` |  | relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID" | [ADEMPIERE.S_TIMEEXPENSELINE.C_CURRENCY_ID](../../../source/tables/adempiere.s_timeexpenseline.md) | `bronze."c_currency_id"` |
| `CONVERTEDAMT` | `decimal(38,0)` |  |  | [ADEMPIERE.S_TIMEEXPENSELINE.CONVERTEDAMT](../../../source/tables/adempiere.s_timeexpenseline.md) | `bronze."convertedamt"` |
| `S_RESOURCEASSIGNMENT_ID` | `bigint` |  | relationships → ADEMPIERE__S_RESOURCEASSIGNMENT."S_RESOURCEASSIGNMENT_ID" | [ADEMPIERE.S_TIMEEXPENSELINE.S_RESOURCEASSIGNMENT_ID](../../../source/tables/adempiere.s_timeexpenseline.md) | `bronze."s_resourceassignment_id"` |
| `DESCRIPTION` | `varchar` |  |  | [ADEMPIERE.S_TIMEEXPENSELINE.DESCRIPTION](../../../source/tables/adempiere.s_timeexpenseline.md) | `bronze."description"` |
| `NOTE` | `varchar` |  |  | [ADEMPIERE.S_TIMEEXPENSELINE.NOTE](../../../source/tables/adempiere.s_timeexpenseline.md) | `bronze."note"` |
| `ISINVOICED` | `boolean` |  | not_null | [ADEMPIERE.S_TIMEEXPENSELINE.ISINVOICED](../../../source/tables/adempiere.s_timeexpenseline.md) | `CASE bronze."isinvoiced" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `C_BPARTNER_ID` | `bigint` |  | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | [ADEMPIERE.S_TIMEEXPENSELINE.C_BPARTNER_ID](../../../source/tables/adempiere.s_timeexpenseline.md) | `bronze."c_bpartner_id"` |
| `C_PROJECT_ID` | `bigint` |  | relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID" | [ADEMPIERE.S_TIMEEXPENSELINE.C_PROJECT_ID](../../../source/tables/adempiere.s_timeexpenseline.md) | `bronze."c_project_id"` |
| `C_ACTIVITY_ID` | `bigint` |  | relationships → ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID" | [ADEMPIERE.S_TIMEEXPENSELINE.C_ACTIVITY_ID](../../../source/tables/adempiere.s_timeexpenseline.md) | `bronze."c_activity_id"` |
| `C_CAMPAIGN_ID` | `bigint` |  | relationships → ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID" | [ADEMPIERE.S_TIMEEXPENSELINE.C_CAMPAIGN_ID](../../../source/tables/adempiere.s_timeexpenseline.md) | `bronze."c_campaign_id"` |
| `C_INVOICELINE_ID` | `bigint` |  | relationships → ADEMPIERE__C_INVOICELINE."C_INVOICELINE_ID" | [ADEMPIERE.S_TIMEEXPENSELINE.C_INVOICELINE_ID](../../../source/tables/adempiere.s_timeexpenseline.md) | `bronze."c_invoiceline_id"` |
| `INVOICEPRICE` | `decimal(38,0)` |  |  | [ADEMPIERE.S_TIMEEXPENSELINE.INVOICEPRICE](../../../source/tables/adempiere.s_timeexpenseline.md) | `bronze."invoiceprice"` |
| `C_UOM_ID` | `bigint` |  | relationships → ADEMPIERE__C_UOM."C_UOM_ID" | [ADEMPIERE.S_TIMEEXPENSELINE.C_UOM_ID](../../../source/tables/adempiere.s_timeexpenseline.md) | `bronze."c_uom_id"` |
| `C_ORDERLINE_ID` | `bigint` |  | relationships → ADEMPIERE__C_ORDERLINE."C_ORDERLINE_ID" | [ADEMPIERE.S_TIMEEXPENSELINE.C_ORDERLINE_ID](../../../source/tables/adempiere.s_timeexpenseline.md) | `bronze."c_orderline_id"` |
| `C_PROJECTPHASE_ID` | `bigint` |  | relationships → ADEMPIERE__C_PROJECTPHASE."C_PROJECTPHASE_ID" | [ADEMPIERE.S_TIMEEXPENSELINE.C_PROJECTPHASE_ID](../../../source/tables/adempiere.s_timeexpenseline.md) | `bronze."c_projectphase_id"` |
| `C_PROJECTTASK_ID` | `bigint` |  | relationships → ADEMPIERE__C_PROJECTTASK."C_PROJECTTASK_ID" | [ADEMPIERE.S_TIMEEXPENSELINE.C_PROJECTTASK_ID](../../../source/tables/adempiere.s_timeexpenseline.md) | `bronze."c_projecttask_id"` |
| `S_TIMETYPE_ID` | `bigint` |  | relationships → ADEMPIERE__S_TIMETYPE."S_TIMETYPE_ID" | [ADEMPIERE.S_TIMEEXPENSELINE.S_TIMETYPE_ID](../../../source/tables/adempiere.s_timeexpenseline.md) | `bronze."s_timetype_id"` |
| `PROCESSED` | `boolean` |  | not_null | [ADEMPIERE.S_TIMEEXPENSELINE.PROCESSED](../../../source/tables/adempiere.s_timeexpenseline.md) | `CASE bronze."processed" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `QTYINVOICED` | `decimal(38,10)` |  |  | [ADEMPIERE.S_TIMEEXPENSELINE.QTYINVOICED](../../../source/tables/adempiere.s_timeexpenseline.md) | `bronze."qtyinvoiced"` |
| `QTYREIMBURSED` | `decimal(38,10)` |  |  | [ADEMPIERE.S_TIMEEXPENSELINE.QTYREIMBURSED](../../../source/tables/adempiere.s_timeexpenseline.md) | `bronze."qtyreimbursed"` |
| `PRICEINVOICED` | `decimal(38,10)` |  |  | [ADEMPIERE.S_TIMEEXPENSELINE.PRICEINVOICED](../../../source/tables/adempiere.s_timeexpenseline.md) | `bronze."priceinvoiced"` |
| `PRICEREIMBURSED` | `decimal(38,10)` |  |  | [ADEMPIERE.S_TIMEEXPENSELINE.PRICEREIMBURSED](../../../source/tables/adempiere.s_timeexpenseline.md) | `bronze."pricereimbursed"` |
| `S_TIMEEXPENSELINE_UU` | `varchar` |  |  | [ADEMPIERE.S_TIMEEXPENSELINE.S_TIMEEXPENSELINE_UU](../../../source/tables/adempiere.s_timeexpenseline.md) | `bronze."s_timeexpenseline_uu"` |
| `LINENETAMT` | `decimal(38,0)` |  |  | [ADEMPIERE.S_TIMEEXPENSELINE.LINENETAMT](../../../source/tables/adempiere.s_timeexpenseline.md) | `bronze."linenetamt"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `S_TIMEEXPENSELINE_ID` | unique | primary-key | the source's primary key | — |
| `S_TIMEEXPENSELINE_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `S_TIMEEXPENSE_ID` | not_null | not-null | the source column is NOT NULL | — |
| `S_TIMEEXPENSE_ID` | relationships → ADEMPIERE__S_TIMEEXPENSE."S_TIMEEXPENSE_ID" | foreign-key | foreign key STIMEEXPENSE_LINE | — |
| `LINE` | not_null | not-null | the source column is NOT NULL | — |
| `ISTIMEREPORT` | not_null | not-null | the source column is NOT NULL | — |
| `M_PRODUCT_ID` | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | foreign-key | foreign key MPRODUCT_STIMEEXPENSELINE | — |
| `C_CURRENCY_ID` | relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID" | foreign-key | foreign key CCURRENCY_STIMEEXPENSELINE | — |
| `S_RESOURCEASSIGNMENT_ID` | relationships → ADEMPIERE__S_RESOURCEASSIGNMENT."S_RESOURCEASSIGNMENT_ID" | foreign-key | foreign key SRESOURCEASSIGN_STELINE | — |
| `ISINVOICED` | not_null | not-null | the source column is NOT NULL | — |
| `C_BPARTNER_ID` | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | foreign-key | foreign key CBPARTNER_STIMEEXPENSELINE | — |
| `C_PROJECT_ID` | relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID" | foreign-key | foreign key CPROJECT_STIMEEXPENSELINE | — |
| `C_ACTIVITY_ID` | relationships → ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID" | foreign-key | foreign key CACTIVITY_STIMEEXPENSELINE | — |
| `C_CAMPAIGN_ID` | relationships → ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID" | foreign-key | foreign key CCAMPAIGN_STIMEEXPENSELINE | — |
| `C_INVOICELINE_ID` | relationships → ADEMPIERE__C_INVOICELINE."C_INVOICELINE_ID" | foreign-key | foreign key CINVOICELINE_STIMEEXPENSELINE | — |
| `C_UOM_ID` | relationships → ADEMPIERE__C_UOM."C_UOM_ID" | foreign-key | foreign key CUOM_STIMEEXPENSELINE | — |
| `C_ORDERLINE_ID` | relationships → ADEMPIERE__C_ORDERLINE."C_ORDERLINE_ID" | foreign-key | foreign key CORDERLINE_STIMEEXPENSELINE | — |
| `C_PROJECTPHASE_ID` | relationships → ADEMPIERE__C_PROJECTPHASE."C_PROJECTPHASE_ID" | foreign-key | foreign key CPROJECTPHASE_STIMEEXPENSELINE | — |
| `C_PROJECTTASK_ID` | relationships → ADEMPIERE__C_PROJECTTASK."C_PROJECTTASK_ID" | foreign-key | foreign key CPROJECTTASK_STIMEEXPENSELINE | — |
| `S_TIMETYPE_ID` | relationships → ADEMPIERE__S_TIMETYPE."S_TIMETYPE_ID" | foreign-key | foreign key STIMETYPE_STIMEEXPENSELINE | — |
| `PROCESSED` | not_null | not-null | the source column is NOT NULL | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='S_TIMEEXPENSELINE') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'S_TIMEEXPENSELINE') }}
)

select
    "S_TIMEEXPENSELINE_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "S_TIMEEXPENSE_ID",
    "LINE",
    case "ISTIMEREPORT" when 'Y' then true when 'N' then false end as "ISTIMEREPORT",
    "DATEEXPENSE",
    "M_PRODUCT_ID",
    "QTY",
    "EXPENSEAMT",
    "C_CURRENCY_ID",
    "CONVERTEDAMT",
    "S_RESOURCEASSIGNMENT_ID",
    "DESCRIPTION",
    "NOTE",
    case "ISINVOICED" when 'Y' then true when 'N' then false end as "ISINVOICED",
    "C_BPARTNER_ID",
    "C_PROJECT_ID",
    "C_ACTIVITY_ID",
    "C_CAMPAIGN_ID",
    "C_INVOICELINE_ID",
    "INVOICEPRICE",
    "C_UOM_ID",
    "C_ORDERLINE_ID",
    "C_PROJECTPHASE_ID",
    "C_PROJECTTASK_ID",
    "S_TIMETYPE_ID",
    case "PROCESSED" when 'Y' then true when 'N' then false end as "PROCESSED",
    "QTYINVOICED",
    "QTYREIMBURSED",
    "PRICEINVOICED",
    "PRICEREIMBURSED",
    "S_TIMEEXPENSELINE_UU",
    "LINENETAMT",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from bronze
```
