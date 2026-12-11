---
title: "ADEMPIERE__FACT_ACCT"
order: 750
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.e96bd9
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__FACT_ACCT

|  |  |
|---|---|
| Source | [ADEMPIERE.FACT_ACCT](../../../source/tables/adempiere.fact_acct.md) |
| Bronze | `bronze_idem_ADEMPIERE.FACT_ACCT` |
| Relation | `silver_ADEMPIERE.FACT_ACCT` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__FACT_ACCT.sql` |
| Materialized | table |
| Key | FACT_ACCT_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `FACT_ACCT_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.FACT_ACCT.FACT_ACCT_ID](../../../source/tables/adempiere.fact_acct.md) | `bronze."fact_acct_id"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" | [ADEMPIERE.FACT_ACCT.AD_CLIENT_ID](../../../source/tables/adempiere.fact_acct.md) | `bronze."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | [ADEMPIERE.FACT_ACCT.AD_ORG_ID](../../../source/tables/adempiere.fact_acct.md) | `bronze."ad_org_id"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.FACT_ACCT.ISACTIVE](../../../source/tables/adempiere.fact_acct.md) | `CASE bronze."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.FACT_ACCT.CREATED](../../../source/tables/adempiere.fact_acct.md) | `bronze."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.FACT_ACCT.CREATEDBY](../../../source/tables/adempiere.fact_acct.md) | `bronze."createdby"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.FACT_ACCT.UPDATED](../../../source/tables/adempiere.fact_acct.md) | `bronze."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.FACT_ACCT.UPDATEDBY](../../../source/tables/adempiere.fact_acct.md) | `bronze."updatedby"` |
| `C_ACCTSCHEMA_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID" | [ADEMPIERE.FACT_ACCT.C_ACCTSCHEMA_ID](../../../source/tables/adempiere.fact_acct.md) | `bronze."c_acctschema_id"` |
| `ACCOUNT_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID" | [ADEMPIERE.FACT_ACCT.ACCOUNT_ID](../../../source/tables/adempiere.fact_acct.md) | `bronze."account_id"` |
| `DATETRX` | `timestamp(6)` |  | not_null | [ADEMPIERE.FACT_ACCT.DATETRX](../../../source/tables/adempiere.fact_acct.md) | `bronze."datetrx"` |
| `DATEACCT` | `timestamp(6)` |  | not_null | [ADEMPIERE.FACT_ACCT.DATEACCT](../../../source/tables/adempiere.fact_acct.md) | `bronze."dateacct"` |
| `C_PERIOD_ID` | `bigint` |  | relationships → ADEMPIERE__C_PERIOD."C_PERIOD_ID" | [ADEMPIERE.FACT_ACCT.C_PERIOD_ID](../../../source/tables/adempiere.fact_acct.md) | `bronze."c_period_id"` |
| `AD_TABLE_ID` | `bigint` | AD_Table_ID Definition | not_null, relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID" | [ADEMPIERE.FACT_ACCT.AD_TABLE_ID](../../../source/tables/adempiere.fact_acct.md) | `bronze."ad_table_id"` |
| `RECORD_ID` | `bigint` |  | not_null | [ADEMPIERE.FACT_ACCT.RECORD_ID](../../../source/tables/adempiere.fact_acct.md) | `bronze."record_id"` |
| `LINE_ID` | `bigint` |  |  | [ADEMPIERE.FACT_ACCT.LINE_ID](../../../source/tables/adempiere.fact_acct.md) | `bronze."line_id"` |
| `GL_CATEGORY_ID` | `bigint` |  | relationships → ADEMPIERE__GL_CATEGORY."GL_CATEGORY_ID" | [ADEMPIERE.FACT_ACCT.GL_CATEGORY_ID](../../../source/tables/adempiere.fact_acct.md) | `bronze."gl_category_id"` |
| `GL_BUDGET_ID` | `bigint` |  | relationships → ADEMPIERE__GL_BUDGET."GL_BUDGET_ID" | [ADEMPIERE.FACT_ACCT.GL_BUDGET_ID](../../../source/tables/adempiere.fact_acct.md) | `bronze."gl_budget_id"` |
| `C_TAX_ID` | `bigint` |  | relationships → ADEMPIERE__C_TAX."C_TAX_ID" | [ADEMPIERE.FACT_ACCT.C_TAX_ID](../../../source/tables/adempiere.fact_acct.md) | `bronze."c_tax_id"` |
| `M_LOCATOR_ID` | `bigint` |  | relationships → ADEMPIERE__M_LOCATOR."M_LOCATOR_ID" | [ADEMPIERE.FACT_ACCT.M_LOCATOR_ID](../../../source/tables/adempiere.fact_acct.md) | `bronze."m_locator_id"` |
| `POSTINGTYPE` | `varchar` |  | not_null, accepted_values ['A', 'B', 'E', 'R', 'S'] | [ADEMPIERE.FACT_ACCT.POSTINGTYPE](../../../source/tables/adempiere.fact_acct.md) | `bronze."postingtype"` |
| `C_CURRENCY_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID" | [ADEMPIERE.FACT_ACCT.C_CURRENCY_ID](../../../source/tables/adempiere.fact_acct.md) | `bronze."c_currency_id"` |
| `AMTSOURCEDR` | `decimal(38,10)` |  | not_null | [ADEMPIERE.FACT_ACCT.AMTSOURCEDR](../../../source/tables/adempiere.fact_acct.md) | `bronze."amtsourcedr"` |
| `AMTSOURCECR` | `decimal(38,10)` |  | not_null | [ADEMPIERE.FACT_ACCT.AMTSOURCECR](../../../source/tables/adempiere.fact_acct.md) | `bronze."amtsourcecr"` |
| `AMTACCTDR` | `decimal(38,10)` |  | not_null | [ADEMPIERE.FACT_ACCT.AMTACCTDR](../../../source/tables/adempiere.fact_acct.md) | `bronze."amtacctdr"` |
| `AMTACCTCR` | `decimal(38,10)` |  | not_null | [ADEMPIERE.FACT_ACCT.AMTACCTCR](../../../source/tables/adempiere.fact_acct.md) | `bronze."amtacctcr"` |
| `C_UOM_ID` | `bigint` |  | relationships → ADEMPIERE__C_UOM."C_UOM_ID" | [ADEMPIERE.FACT_ACCT.C_UOM_ID](../../../source/tables/adempiere.fact_acct.md) | `bronze."c_uom_id"` |
| `QTY` | `decimal(38,10)` |  |  | [ADEMPIERE.FACT_ACCT.QTY](../../../source/tables/adempiere.fact_acct.md) | `bronze."qty"` |
| `M_PRODUCT_ID` | `bigint` |  | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | [ADEMPIERE.FACT_ACCT.M_PRODUCT_ID](../../../source/tables/adempiere.fact_acct.md) | `bronze."m_product_id"` |
| `C_BPARTNER_ID` | `bigint` |  | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | [ADEMPIERE.FACT_ACCT.C_BPARTNER_ID](../../../source/tables/adempiere.fact_acct.md) | `bronze."c_bpartner_id"` |
| `AD_ORGTRX_ID` | `bigint` |  | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | [ADEMPIERE.FACT_ACCT.AD_ORGTRX_ID](../../../source/tables/adempiere.fact_acct.md) | `bronze."ad_orgtrx_id"` |
| `C_LOCFROM_ID` | `bigint` |  | relationships → ADEMPIERE__C_LOCATION."C_LOCATION_ID" | [ADEMPIERE.FACT_ACCT.C_LOCFROM_ID](../../../source/tables/adempiere.fact_acct.md) | `bronze."c_locfrom_id"` |
| `C_LOCTO_ID` | `bigint` |  | relationships → ADEMPIERE__C_LOCATION."C_LOCATION_ID" | [ADEMPIERE.FACT_ACCT.C_LOCTO_ID](../../../source/tables/adempiere.fact_acct.md) | `bronze."c_locto_id"` |
| `C_SALESREGION_ID` | `bigint` |  | relationships → ADEMPIERE__C_SALESREGION."C_SALESREGION_ID" | [ADEMPIERE.FACT_ACCT.C_SALESREGION_ID](../../../source/tables/adempiere.fact_acct.md) | `bronze."c_salesregion_id"` |
| `C_PROJECT_ID` | `bigint` |  | relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID" | [ADEMPIERE.FACT_ACCT.C_PROJECT_ID](../../../source/tables/adempiere.fact_acct.md) | `bronze."c_project_id"` |
| `C_CAMPAIGN_ID` | `bigint` |  | relationships → ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID" | [ADEMPIERE.FACT_ACCT.C_CAMPAIGN_ID](../../../source/tables/adempiere.fact_acct.md) | `bronze."c_campaign_id"` |
| `C_ACTIVITY_ID` | `bigint` |  | relationships → ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID" | [ADEMPIERE.FACT_ACCT.C_ACTIVITY_ID](../../../source/tables/adempiere.fact_acct.md) | `bronze."c_activity_id"` |
| `USER1_ID` | `bigint` |  | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID" | [ADEMPIERE.FACT_ACCT.USER1_ID](../../../source/tables/adempiere.fact_acct.md) | `bronze."user1_id"` |
| `USER2_ID` | `bigint` |  | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID" | [ADEMPIERE.FACT_ACCT.USER2_ID](../../../source/tables/adempiere.fact_acct.md) | `bronze."user2_id"` |
| `DESCRIPTION` | `varchar` |  |  | [ADEMPIERE.FACT_ACCT.DESCRIPTION](../../../source/tables/adempiere.fact_acct.md) | `bronze."description"` |
| `A_ASSET_ID` | `bigint` |  | relationships → ADEMPIERE__A_ASSET."A_ASSET_ID" | [ADEMPIERE.FACT_ACCT.A_ASSET_ID](../../../source/tables/adempiere.fact_acct.md) | `bronze."a_asset_id"` |
| `C_SUBACCT_ID` | `bigint` |  | relationships → ADEMPIERE__C_SUBACCT."C_SUBACCT_ID" | [ADEMPIERE.FACT_ACCT.C_SUBACCT_ID](../../../source/tables/adempiere.fact_acct.md) | `bronze."c_subacct_id"` |
| `USERELEMENT1_ID` | `bigint` |  |  | [ADEMPIERE.FACT_ACCT.USERELEMENT1_ID](../../../source/tables/adempiere.fact_acct.md) | `bronze."userelement1_id"` |
| `USERELEMENT2_ID` | `bigint` |  |  | [ADEMPIERE.FACT_ACCT.USERELEMENT2_ID](../../../source/tables/adempiere.fact_acct.md) | `bronze."userelement2_id"` |
| `C_PROJECTPHASE_ID` | `bigint` |  | relationships → ADEMPIERE__C_PROJECTPHASE."C_PROJECTPHASE_ID" | [ADEMPIERE.FACT_ACCT.C_PROJECTPHASE_ID](../../../source/tables/adempiere.fact_acct.md) | `bronze."c_projectphase_id"` |
| `C_PROJECTTASK_ID` | `bigint` |  | relationships → ADEMPIERE__C_PROJECTTASK."C_PROJECTTASK_ID" | [ADEMPIERE.FACT_ACCT.C_PROJECTTASK_ID](../../../source/tables/adempiere.fact_acct.md) | `bronze."c_projecttask_id"` |
| `FACT_ACCT_UU` | `varchar` |  |  | [ADEMPIERE.FACT_ACCT.FACT_ACCT_UU](../../../source/tables/adempiere.fact_acct.md) | `bronze."fact_acct_uu"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `FACT_ACCT_ID` | unique | primary-key | the source's primary key | — |
| `FACT_ACCT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" | foreign-key | foreign key AC_CLIENT_FACT_ACCT | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | foreign-key | foreign key AD_ORG_FACT_ACCT | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `C_ACCTSCHEMA_ID` | not_null | not-null | the source column is NOT NULL | — |
| `C_ACCTSCHEMA_ID` | relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID" | foreign-key | foreign key CACCTSCHEMA_FACTACCT | — |
| `ACCOUNT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `ACCOUNT_ID` | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID" | foreign-key | foreign key CELEMENTVALUE_FACTACCT | — |
| `DATETRX` | not_null | not-null | the source column is NOT NULL | — |
| `DATEACCT` | not_null | not-null | the source column is NOT NULL | — |
| `C_PERIOD_ID` | relationships → ADEMPIERE__C_PERIOD."C_PERIOD_ID" | foreign-key | foreign key CPERIOD_FACTACCT | — |
| `AD_TABLE_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_TABLE_ID` | relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID" | foreign-key | foreign key ADTABLE_FACTACCT | — |
| `RECORD_ID` | not_null | not-null | the source column is NOT NULL | — |
| `GL_CATEGORY_ID` | relationships → ADEMPIERE__GL_CATEGORY."GL_CATEGORY_ID" | foreign-key | foreign key GLCATEGORY_FACTACCT | — |
| `GL_BUDGET_ID` | relationships → ADEMPIERE__GL_BUDGET."GL_BUDGET_ID" | foreign-key | foreign key GLBUDGET_FACTACCT | — |
| `C_TAX_ID` | relationships → ADEMPIERE__C_TAX."C_TAX_ID" | foreign-key | foreign key CTAX_FACTACCT | — |
| `M_LOCATOR_ID` | relationships → ADEMPIERE__M_LOCATOR."M_LOCATOR_ID" | foreign-key | foreign key MLOCATOR_FACTACCT | — |
| `POSTINGTYPE` | not_null | not-null | the source column is NOT NULL | — |
| `POSTINGTYPE` | accepted_values ['A', 'B', 'E', 'R', 'S'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `C_CURRENCY_ID` | not_null | not-null | the source column is NOT NULL | — |
| `C_CURRENCY_ID` | relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID" | foreign-key | foreign key C_CURRENCY_FACT_ACCT | — |
| `AMTSOURCEDR` | not_null | not-null | the source column is NOT NULL | — |
| `AMTSOURCECR` | not_null | not-null | the source column is NOT NULL | — |
| `AMTACCTDR` | not_null | not-null | the source column is NOT NULL | — |
| `AMTACCTCR` | not_null | not-null | the source column is NOT NULL | — |
| `C_UOM_ID` | relationships → ADEMPIERE__C_UOM."C_UOM_ID" | foreign-key | foreign key C_UOM_FACT_ACCT | — |
| `M_PRODUCT_ID` | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | foreign-key | foreign key M_PRODUCT_FACT_ACCT | — |
| `C_BPARTNER_ID` | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | foreign-key | foreign key C_BUSPARTNER_FACT_ACCT | — |
| `AD_ORGTRX_ID` | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | foreign-key | foreign key AD_ORGTRX_FACT_ACCT | — |
| `C_LOCFROM_ID` | relationships → ADEMPIERE__C_LOCATION."C_LOCATION_ID" | foreign-key | foreign key C_LOCATIONFROM_FACT_ACCT | — |
| `C_LOCTO_ID` | relationships → ADEMPIERE__C_LOCATION."C_LOCATION_ID" | foreign-key | foreign key C_LOCATIONTO_FACT_ACCT | — |
| `C_SALESREGION_ID` | relationships → ADEMPIERE__C_SALESREGION."C_SALESREGION_ID" | foreign-key | foreign key C_SALESREGION_FACTACCT | — |
| `C_PROJECT_ID` | relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID" | foreign-key | foreign key C_PROJECT_FACT_ACCT | — |
| `C_CAMPAIGN_ID` | relationships → ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID" | foreign-key | foreign key SO_CAMPAIGN_FACT_ACCT | — |
| `C_ACTIVITY_ID` | relationships → ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID" | foreign-key | foreign key CACTIVITY_FACTACCT | — |
| `USER1_ID` | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID" | foreign-key | foreign key CELEMENTVALUEUSER1_FACTACCT | — |
| `USER2_ID` | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID" | foreign-key | foreign key CELEMENTVALUEUSER2_FACTACCT | — |
| `A_ASSET_ID` | relationships → ADEMPIERE__A_ASSET."A_ASSET_ID" | foreign-key | foreign key AASSET_FACTACCT | — |
| `C_SUBACCT_ID` | relationships → ADEMPIERE__C_SUBACCT."C_SUBACCT_ID" | foreign-key | foreign key CSUBACCT_FACTACCT | — |
| `C_PROJECTPHASE_ID` | relationships → ADEMPIERE__C_PROJECTPHASE."C_PROJECTPHASE_ID" | foreign-key | foreign key CPROJECTPHASE_FACTACCT | — |
| `C_PROJECTTASK_ID` | relationships → ADEMPIERE__C_PROJECTTASK."C_PROJECTTASK_ID" | foreign-key | foreign key CPROJECTTASK_FACTACCT | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='FACT_ACCT') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'FACT_ACCT') }}
)

select
    "FACT_ACCT_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "C_ACCTSCHEMA_ID",
    "ACCOUNT_ID",
    "DATETRX",
    "DATEACCT",
    "C_PERIOD_ID",
    "AD_TABLE_ID",
    "RECORD_ID",
    "LINE_ID",
    "GL_CATEGORY_ID",
    "GL_BUDGET_ID",
    "C_TAX_ID",
    "M_LOCATOR_ID",
    "POSTINGTYPE",
    "C_CURRENCY_ID",
    "AMTSOURCEDR",
    "AMTSOURCECR",
    "AMTACCTDR",
    "AMTACCTCR",
    "C_UOM_ID",
    "QTY",
    "M_PRODUCT_ID",
    "C_BPARTNER_ID",
    "AD_ORGTRX_ID",
    "C_LOCFROM_ID",
    "C_LOCTO_ID",
    "C_SALESREGION_ID",
    "C_PROJECT_ID",
    "C_CAMPAIGN_ID",
    "C_ACTIVITY_ID",
    "USER1_ID",
    "USER2_ID",
    "DESCRIPTION",
    "A_ASSET_ID",
    "C_SUBACCT_ID",
    "USERELEMENT1_ID",
    "USERELEMENT2_ID",
    "C_PROJECTPHASE_ID",
    "C_PROJECTTASK_ID",
    "FACT_ACCT_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from bronze
```
