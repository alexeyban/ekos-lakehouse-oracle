---
title: "ADEMPIERE__FACT_ACCT_SUMMARY"
order: 751
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.f98608
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__FACT_ACCT_SUMMARY

|  |  |
|---|---|
| Source | [ADEMPIERE.FACT_ACCT_SUMMARY](../../../source/tables/adempiere.fact_acct_summary.md) |
| Bronze | `bronze_idem_ADEMPIERE.FACT_ACCT_SUMMARY` |
| Relation | `silver_ADEMPIERE.FACT_ACCT_SUMMARY` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__FACT_ACCT_SUMMARY.sql` |
| Materialized | table |
| Key | none — every row kept |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.FACT_ACCT_SUMMARY.AD_CLIENT_ID](../../../source/tables/adempiere.fact_acct_summary.md) | `bronze."ad_client_id"` |
| `AD_ORGTRX_ID` | `bigint` |  | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | [ADEMPIERE.FACT_ACCT_SUMMARY.AD_ORGTRX_ID](../../../source/tables/adempiere.fact_acct_summary.md) | `bronze."ad_orgtrx_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.FACT_ACCT_SUMMARY.AD_ORG_ID](../../../source/tables/adempiere.fact_acct_summary.md) | `bronze."ad_org_id"` |
| `ACCOUNT_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID" | [ADEMPIERE.FACT_ACCT_SUMMARY.ACCOUNT_ID](../../../source/tables/adempiere.fact_acct_summary.md) | `bronze."account_id"` |
| `AMTACCTCR` | `decimal(38,10)` |  | not_null | [ADEMPIERE.FACT_ACCT_SUMMARY.AMTACCTCR](../../../source/tables/adempiere.fact_acct_summary.md) | `bronze."amtacctcr"` |
| `AMTACCTDR` | `decimal(38,10)` |  | not_null | [ADEMPIERE.FACT_ACCT_SUMMARY.AMTACCTDR](../../../source/tables/adempiere.fact_acct_summary.md) | `bronze."amtacctdr"` |
| `C_ACCTSCHEMA_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID" | [ADEMPIERE.FACT_ACCT_SUMMARY.C_ACCTSCHEMA_ID](../../../source/tables/adempiere.fact_acct_summary.md) | `bronze."c_acctschema_id"` |
| `C_ACTIVITY_ID` | `bigint` |  | relationships → ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID" | [ADEMPIERE.FACT_ACCT_SUMMARY.C_ACTIVITY_ID](../../../source/tables/adempiere.fact_acct_summary.md) | `bronze."c_activity_id"` |
| `C_BPARTNER_ID` | `bigint` |  | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | [ADEMPIERE.FACT_ACCT_SUMMARY.C_BPARTNER_ID](../../../source/tables/adempiere.fact_acct_summary.md) | `bronze."c_bpartner_id"` |
| `C_CAMPAIGN_ID` | `bigint` |  | relationships → ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID" | [ADEMPIERE.FACT_ACCT_SUMMARY.C_CAMPAIGN_ID](../../../source/tables/adempiere.fact_acct_summary.md) | `bronze."c_campaign_id"` |
| `C_LOCFROM_ID` | `bigint` |  | relationships → ADEMPIERE__C_LOCATION."C_LOCATION_ID" | [ADEMPIERE.FACT_ACCT_SUMMARY.C_LOCFROM_ID](../../../source/tables/adempiere.fact_acct_summary.md) | `bronze."c_locfrom_id"` |
| `C_LOCTO_ID` | `bigint` |  | relationships → ADEMPIERE__C_LOCATION."C_LOCATION_ID" | [ADEMPIERE.FACT_ACCT_SUMMARY.C_LOCTO_ID](../../../source/tables/adempiere.fact_acct_summary.md) | `bronze."c_locto_id"` |
| `C_PERIOD_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__C_PERIOD."C_PERIOD_ID" | [ADEMPIERE.FACT_ACCT_SUMMARY.C_PERIOD_ID](../../../source/tables/adempiere.fact_acct_summary.md) | `bronze."c_period_id"` |
| `C_PROJECTPHASE_ID` | `bigint` |  | relationships → ADEMPIERE__C_PROJECTPHASE."C_PROJECTPHASE_ID" | [ADEMPIERE.FACT_ACCT_SUMMARY.C_PROJECTPHASE_ID](../../../source/tables/adempiere.fact_acct_summary.md) | `bronze."c_projectphase_id"` |
| `C_PROJECTTASK_ID` | `bigint` |  | relationships → ADEMPIERE__C_PROJECTTASK."C_PROJECTTASK_ID" | [ADEMPIERE.FACT_ACCT_SUMMARY.C_PROJECTTASK_ID](../../../source/tables/adempiere.fact_acct_summary.md) | `bronze."c_projecttask_id"` |
| `C_PROJECT_ID` | `bigint` |  | relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID" | [ADEMPIERE.FACT_ACCT_SUMMARY.C_PROJECT_ID](../../../source/tables/adempiere.fact_acct_summary.md) | `bronze."c_project_id"` |
| `C_SALESREGION_ID` | `bigint` |  | relationships → ADEMPIERE__C_SALESREGION."C_SALESREGION_ID" | [ADEMPIERE.FACT_ACCT_SUMMARY.C_SALESREGION_ID](../../../source/tables/adempiere.fact_acct_summary.md) | `bronze."c_salesregion_id"` |
| `C_SUBACCT_ID` | `bigint` |  | relationships → ADEMPIERE__C_SUBACCT."C_SUBACCT_ID" | [ADEMPIERE.FACT_ACCT_SUMMARY.C_SUBACCT_ID](../../../source/tables/adempiere.fact_acct_summary.md) | `bronze."c_subacct_id"` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.FACT_ACCT_SUMMARY.CREATED](../../../source/tables/adempiere.fact_acct_summary.md) | `bronze."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.FACT_ACCT_SUMMARY.CREATEDBY](../../../source/tables/adempiere.fact_acct_summary.md) | `bronze."createdby"` |
| `GL_BUDGET_ID` | `bigint` |  | relationships → ADEMPIERE__GL_BUDGET."GL_BUDGET_ID" | [ADEMPIERE.FACT_ACCT_SUMMARY.GL_BUDGET_ID](../../../source/tables/adempiere.fact_acct_summary.md) | `bronze."gl_budget_id"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.FACT_ACCT_SUMMARY.ISACTIVE](../../../source/tables/adempiere.fact_acct_summary.md) | `CASE bronze."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `M_PRODUCT_ID` | `bigint` |  | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | [ADEMPIERE.FACT_ACCT_SUMMARY.M_PRODUCT_ID](../../../source/tables/adempiere.fact_acct_summary.md) | `bronze."m_product_id"` |
| `PA_REPORTCUBE_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__PA_REPORTCUBE."PA_REPORTCUBE_ID" | [ADEMPIERE.FACT_ACCT_SUMMARY.PA_REPORTCUBE_ID](../../../source/tables/adempiere.fact_acct_summary.md) | `bronze."pa_reportcube_id"` |
| `POSTINGTYPE` | `boolean` |  | not_null | [ADEMPIERE.FACT_ACCT_SUMMARY.POSTINGTYPE](../../../source/tables/adempiere.fact_acct_summary.md) | `CASE bronze."postingtype" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `QTY` | `decimal(38,10)` |  | not_null | [ADEMPIERE.FACT_ACCT_SUMMARY.QTY](../../../source/tables/adempiere.fact_acct_summary.md) | `bronze."qty"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.FACT_ACCT_SUMMARY.UPDATED](../../../source/tables/adempiere.fact_acct_summary.md) | `bronze."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.FACT_ACCT_SUMMARY.UPDATEDBY](../../../source/tables/adempiere.fact_acct_summary.md) | `bronze."updatedby"` |
| `USER1_ID` | `bigint` |  | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID" | [ADEMPIERE.FACT_ACCT_SUMMARY.USER1_ID](../../../source/tables/adempiere.fact_acct_summary.md) | `bronze."user1_id"` |
| `USER2_ID` | `bigint` |  | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID" | [ADEMPIERE.FACT_ACCT_SUMMARY.USER2_ID](../../../source/tables/adempiere.fact_acct_summary.md) | `bronze."user2_id"` |
| `USERELEMENT1_ID` | `bigint` |  |  | [ADEMPIERE.FACT_ACCT_SUMMARY.USERELEMENT1_ID](../../../source/tables/adempiere.fact_acct_summary.md) | `bronze."userelement1_id"` |
| `USERELEMENT2_ID` | `bigint` |  |  | [ADEMPIERE.FACT_ACCT_SUMMARY.USERELEMENT2_ID](../../../source/tables/adempiere.fact_acct_summary.md) | `bronze."userelement2_id"` |
| `DATEACCT` | `timestamp(6)` |  |  | [ADEMPIERE.FACT_ACCT_SUMMARY.DATEACCT](../../../source/tables/adempiere.fact_acct_summary.md) | `bronze."dateacct"` |
| `FACT_ACCT_SUMMARY_UU` | `varchar` |  |  | [ADEMPIERE.FACT_ACCT_SUMMARY.FACT_ACCT_SUMMARY_UU](../../../source/tables/adempiere.fact_acct_summary.md) | `bronze."fact_acct_summary_uu"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORGTRX_ID` | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | foreign-key | foreign key ADORGTRX_FACTACCTSUMMARY | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `ACCOUNT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `ACCOUNT_ID` | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID" | foreign-key | foreign key ACCOUNT_FACTACCTSUMMARY | — |
| `AMTACCTCR` | not_null | not-null | the source column is NOT NULL | — |
| `AMTACCTDR` | not_null | not-null | the source column is NOT NULL | — |
| `C_ACCTSCHEMA_ID` | not_null | not-null | the source column is NOT NULL | — |
| `C_ACCTSCHEMA_ID` | relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID" | foreign-key | foreign key CACCTSCHEMA_FACTACCTSUMMARY | — |
| `C_ACTIVITY_ID` | relationships → ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID" | foreign-key | foreign key CACTIVITY_FACTACCTSUMMARY | — |
| `C_BPARTNER_ID` | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | foreign-key | foreign key CBPARTNER_FACTACCTSUMMARY | — |
| `C_CAMPAIGN_ID` | relationships → ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID" | foreign-key | foreign key CCAMPAIGN_FACTACCTSUMMARY | — |
| `C_LOCFROM_ID` | relationships → ADEMPIERE__C_LOCATION."C_LOCATION_ID" | foreign-key | foreign key CLOCFROM_FACTACCTSUMMARY | — |
| `C_LOCTO_ID` | relationships → ADEMPIERE__C_LOCATION."C_LOCATION_ID" | foreign-key | foreign key CLOCTO_FACTACCTSUMMARY | — |
| `C_PERIOD_ID` | not_null | not-null | the source column is NOT NULL | — |
| `C_PERIOD_ID` | relationships → ADEMPIERE__C_PERIOD."C_PERIOD_ID" | foreign-key | foreign key CPERIOD_FACTACCTSUMMARY | — |
| `C_PROJECTPHASE_ID` | relationships → ADEMPIERE__C_PROJECTPHASE."C_PROJECTPHASE_ID" | foreign-key | foreign key CPROJECTPHASE_FACTACCTSUMMARY | — |
| `C_PROJECTTASK_ID` | relationships → ADEMPIERE__C_PROJECTTASK."C_PROJECTTASK_ID" | foreign-key | foreign key CPROJECTTASK_FACTACCTSUMMARY | — |
| `C_PROJECT_ID` | relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID" | foreign-key | foreign key CPROJECT_FACTACCTSUMMARY | — |
| `C_SALESREGION_ID` | relationships → ADEMPIERE__C_SALESREGION."C_SALESREGION_ID" | foreign-key | foreign key CSALESREGION_FACTACCTSUMMARY | — |
| `C_SUBACCT_ID` | relationships → ADEMPIERE__C_SUBACCT."C_SUBACCT_ID" | foreign-key | foreign key CSUBACCT_FACTACCTSUMMARY | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `GL_BUDGET_ID` | relationships → ADEMPIERE__GL_BUDGET."GL_BUDGET_ID" | foreign-key | foreign key GLBUDGET_FACTACCTSUMMARY | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `M_PRODUCT_ID` | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | foreign-key | foreign key MPRODUCT_FACTACCTSUMMARY | — |
| `PA_REPORTCUBE_ID` | not_null | not-null | the source column is NOT NULL | — |
| `PA_REPORTCUBE_ID` | relationships → ADEMPIERE__PA_REPORTCUBE."PA_REPORTCUBE_ID" | foreign-key | foreign key PAREPORTCUBE_FACTACCTSUMMARY | — |
| `POSTINGTYPE` | not_null | not-null | the source column is NOT NULL | — |
| `QTY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `USER1_ID` | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID" | foreign-key | foreign key USER1_FACTACCTSUMMARY | — |
| `USER2_ID` | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID" | foreign-key | foreign key USER2_FACTACCTSUMMARY | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='FACT_ACCT_SUMMARY') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'FACT_ACCT_SUMMARY') }}
)

select
    "AD_CLIENT_ID",
    "AD_ORGTRX_ID",
    "AD_ORG_ID",
    "ACCOUNT_ID",
    "AMTACCTCR",
    "AMTACCTDR",
    "C_ACCTSCHEMA_ID",
    "C_ACTIVITY_ID",
    "C_BPARTNER_ID",
    "C_CAMPAIGN_ID",
    "C_LOCFROM_ID",
    "C_LOCTO_ID",
    "C_PERIOD_ID",
    "C_PROJECTPHASE_ID",
    "C_PROJECTTASK_ID",
    "C_PROJECT_ID",
    "C_SALESREGION_ID",
    "C_SUBACCT_ID",
    "CREATED",
    "CREATEDBY",
    "GL_BUDGET_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "M_PRODUCT_ID",
    "PA_REPORTCUBE_ID",
    case "POSTINGTYPE" when 'Y' then true when 'N' then false end as "POSTINGTYPE",
    "QTY",
    "UPDATED",
    "UPDATEDBY",
    "USER1_ID",
    "USER2_ID",
    "USERELEMENT1_ID",
    "USERELEMENT2_ID",
    "DATEACCT",
    "FACT_ACCT_SUMMARY_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from bronze
```
