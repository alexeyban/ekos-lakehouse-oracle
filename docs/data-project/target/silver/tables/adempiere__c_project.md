---
title: "ADEMPIERE__C_PROJECT"
order: 679
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.572344
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__C_PROJECT

The silver table `silver_ADEMPIERE.C_PROJECT` holds the source table `ADEMPIERE.C_PROJECT` cleaned and typed for use: 48 column(s) checked by 45 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.C_PROJECT](../../../source/data-model/c/c_project.md) |
| Bronze | `bronze_idem_ADEMPIERE.C_PROJECT` |
| Relation | `silver_ADEMPIERE.C_PROJECT` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__C_PROJECT.sql` |
| Materialized | table |
| Key | C_PROJECT_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `C_PROJECT_ID` | `bigint` | unique, not_null | [ADEMPIERE.C_PROJECT.C_PROJECT_ID](../../../source/data-model/c/c_project.md) | `bronze."c_project_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" | [ADEMPIERE.C_PROJECT.AD_CLIENT_ID](../../../source/data-model/c/c_project.md) | `bronze."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | [ADEMPIERE.C_PROJECT.AD_ORG_ID](../../../source/data-model/c/c_project.md) | `bronze."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.C_PROJECT.ISACTIVE](../../../source/data-model/c/c_project.md) | `CASE bronze."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.C_PROJECT.CREATED](../../../source/data-model/c/c_project.md) | `bronze."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.C_PROJECT.CREATEDBY](../../../source/data-model/c/c_project.md) | `bronze."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.C_PROJECT.UPDATED](../../../source/data-model/c/c_project.md) | `bronze."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.C_PROJECT.UPDATEDBY](../../../source/data-model/c/c_project.md) | `bronze."updatedby"` |
| `VALUE` | `varchar` | not_null | [ADEMPIERE.C_PROJECT.VALUE](../../../source/data-model/c/c_project.md) | `bronze."value"` |
| `NAME` | `varchar` | not_null | [ADEMPIERE.C_PROJECT.NAME](../../../source/data-model/c/c_project.md) | `bronze."name"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.C_PROJECT.DESCRIPTION](../../../source/data-model/c/c_project.md) | `bronze."description"` |
| `NOTE` | `varchar` |  | [ADEMPIERE.C_PROJECT.NOTE](../../../source/data-model/c/c_project.md) | `bronze."note"` |
| `ISSUMMARY` | `boolean` | not_null | [ADEMPIERE.C_PROJECT.ISSUMMARY](../../../source/data-model/c/c_project.md) | `CASE bronze."issummary" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `AD_USER_ID` | `bigint` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | [ADEMPIERE.C_PROJECT.AD_USER_ID](../../../source/data-model/c/c_project.md) | `bronze."ad_user_id"` |
| `C_BPARTNER_ID` | `bigint` | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | [ADEMPIERE.C_PROJECT.C_BPARTNER_ID](../../../source/data-model/c/c_project.md) | `bronze."c_bpartner_id"` |
| `C_BPARTNER_LOCATION_ID` | `bigint` | relationships → ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID" | [ADEMPIERE.C_PROJECT.C_BPARTNER_LOCATION_ID](../../../source/data-model/c/c_project.md) | `bronze."c_bpartner_location_id"` |
| `POREFERENCE` | `varchar` |  | [ADEMPIERE.C_PROJECT.POREFERENCE](../../../source/data-model/c/c_project.md) | `bronze."poreference"` |
| `C_PAYMENTTERM_ID` | `bigint` | relationships → ADEMPIERE__C_PAYMENTTERM."C_PAYMENTTERM_ID" | [ADEMPIERE.C_PROJECT.C_PAYMENTTERM_ID](../../../source/data-model/c/c_project.md) | `bronze."c_paymentterm_id"` |
| `C_CURRENCY_ID` | `bigint` | not_null, relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID" | [ADEMPIERE.C_PROJECT.C_CURRENCY_ID](../../../source/data-model/c/c_project.md) | `bronze."c_currency_id"` |
| `M_PRICELIST_VERSION_ID` | `bigint` | relationships → ADEMPIERE__M_PRICELIST_VERSION."M_PRICELIST_VERSION_ID" | [ADEMPIERE.C_PROJECT.M_PRICELIST_VERSION_ID](../../../source/data-model/c/c_project.md) | `bronze."m_pricelist_version_id"` |
| `C_CAMPAIGN_ID` | `bigint` | relationships → ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID" | [ADEMPIERE.C_PROJECT.C_CAMPAIGN_ID](../../../source/data-model/c/c_project.md) | `bronze."c_campaign_id"` |
| `ISCOMMITMENT` | `boolean` | not_null | [ADEMPIERE.C_PROJECT.ISCOMMITMENT](../../../source/data-model/c/c_project.md) | `CASE bronze."iscommitment" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `PLANNEDAMT` | `decimal(38,0)` | not_null | [ADEMPIERE.C_PROJECT.PLANNEDAMT](../../../source/data-model/c/c_project.md) | `bronze."plannedamt"` |
| `PLANNEDQTY` | `decimal(38,0)` | not_null | [ADEMPIERE.C_PROJECT.PLANNEDQTY](../../../source/data-model/c/c_project.md) | `bronze."plannedqty"` |
| `PLANNEDMARGINAMT` | `decimal(38,0)` | not_null | [ADEMPIERE.C_PROJECT.PLANNEDMARGINAMT](../../../source/data-model/c/c_project.md) | `bronze."plannedmarginamt"` |
| `COMMITTEDAMT` | `decimal(38,0)` | not_null | [ADEMPIERE.C_PROJECT.COMMITTEDAMT](../../../source/data-model/c/c_project.md) | `bronze."committedamt"` |
| `DATECONTRACT` | `timestamp(6)` |  | [ADEMPIERE.C_PROJECT.DATECONTRACT](../../../source/data-model/c/c_project.md) | `bronze."datecontract"` |
| `DATEFINISH` | `timestamp(6)` |  | [ADEMPIERE.C_PROJECT.DATEFINISH](../../../source/data-model/c/c_project.md) | `bronze."datefinish"` |
| `GENERATETO` | `boolean` |  | [ADEMPIERE.C_PROJECT.GENERATETO](../../../source/data-model/c/c_project.md) | `CASE bronze."generateto" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `PROCESSED` | `boolean` | not_null | [ADEMPIERE.C_PROJECT.PROCESSED](../../../source/data-model/c/c_project.md) | `CASE bronze."processed" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `SALESREP_ID` | `bigint` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | [ADEMPIERE.C_PROJECT.SALESREP_ID](../../../source/data-model/c/c_project.md) | `bronze."salesrep_id"` |
| `COPYFROM` | `varchar` |  | [ADEMPIERE.C_PROJECT.COPYFROM](../../../source/data-model/c/c_project.md) | `bronze."copyfrom"` |
| `C_PROJECTTYPE_ID` | `bigint` | relationships → ADEMPIERE__C_PROJECTTYPE."C_PROJECTTYPE_ID" | [ADEMPIERE.C_PROJECT.C_PROJECTTYPE_ID](../../../source/data-model/c/c_project.md) | `bronze."c_projecttype_id"` |
| `COMMITTEDQTY` | `decimal(38,0)` | not_null | [ADEMPIERE.C_PROJECT.COMMITTEDQTY](../../../source/data-model/c/c_project.md) | `bronze."committedqty"` |
| `INVOICEDAMT` | `decimal(38,0)` | not_null | [ADEMPIERE.C_PROJECT.INVOICEDAMT](../../../source/data-model/c/c_project.md) | `bronze."invoicedamt"` |
| `INVOICEDQTY` | `decimal(38,0)` | not_null | [ADEMPIERE.C_PROJECT.INVOICEDQTY](../../../source/data-model/c/c_project.md) | `bronze."invoicedqty"` |
| `PROJECTBALANCEAMT` | `decimal(38,0)` | not_null | [ADEMPIERE.C_PROJECT.PROJECTBALANCEAMT](../../../source/data-model/c/c_project.md) | `bronze."projectbalanceamt"` |
| `C_PHASE_ID` | `bigint` | relationships → ADEMPIERE__C_PHASE."C_PHASE_ID" | [ADEMPIERE.C_PROJECT.C_PHASE_ID](../../../source/data-model/c/c_project.md) | `bronze."c_phase_id"` |
| `ISCOMMITCEILING` | `boolean` | not_null | [ADEMPIERE.C_PROJECT.ISCOMMITCEILING](../../../source/data-model/c/c_project.md) | `CASE bronze."iscommitceiling" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `M_WAREHOUSE_ID` | `bigint` | relationships → ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID" | [ADEMPIERE.C_PROJECT.M_WAREHOUSE_ID](../../../source/data-model/c/c_project.md) | `bronze."m_warehouse_id"` |
| `PROJECTCATEGORY` | `varchar` | accepted values `A` Asset Project, `N` General, `S` Service (Charge) Project, `W` Work Order (Job) | [ADEMPIERE.C_PROJECT.PROJECTCATEGORY](../../../source/data-model/c/c_project.md) | `bronze."projectcategory"` |
| `PROCESSING` | `boolean` |  | [ADEMPIERE.C_PROJECT.PROCESSING](../../../source/data-model/c/c_project.md) | `CASE bronze."processing" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `C_BPARTNERSR_ID` | `bigint` | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | [ADEMPIERE.C_PROJECT.C_BPARTNERSR_ID](../../../source/data-model/c/c_project.md) | `bronze."c_bpartnersr_id"` |
| `PROJINVOICERULE` | `varchar` | not_null, accepted values `-` None, `C` Committed Amount, `P` Product  Quantity, `T` Time&amp;Material, `c` Time&amp;Material max Committed | [ADEMPIERE.C_PROJECT.PROJINVOICERULE](../../../source/data-model/c/c_project.md) | `bronze."projinvoicerule"` |
| `PROJECTLINELEVEL` | `varchar` | not_null, accepted values `A` Phase, `P` Project, `T` Task | [ADEMPIERE.C_PROJECT.PROJECTLINELEVEL](../../../source/data-model/c/c_project.md) | `bronze."projectlinelevel"` |
| `C_PROJECT_UU` | `varchar` |  | [ADEMPIERE.C_PROJECT.C_PROJECT_UU](../../../source/data-model/c/c_project.md) | `bronze."c_project_uu"` |
| `AD_ORGTRX_ID` | `bigint` | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | [ADEMPIERE.C_PROJECT.AD_ORGTRX_ID](../../../source/data-model/c/c_project.md) | `bronze."ad_orgtrx_id"` |
| `C_ACTIVITY_ID` | `bigint` | relationships → ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID" | [ADEMPIERE.C_PROJECT.C_ACTIVITY_ID](../../../source/data-model/c/c_project.md) | `bronze."c_activity_id"` |

Description is given for 1 of 48 rows only: `COMMITTEDAMT` (Business Partner Commitment).

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `C_PROJECT_ID` | unique | primary-key | the source's primary key |
| `C_PROJECT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" | foreign-key | foreign key ADCLIENT_CPROJECT |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | foreign-key | foreign key ADORG_CPROJECT |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `VALUE` | not_null | not-null | the source column is NOT NULL |
| `NAME` | not_null | not-null | the source column is NOT NULL |
| `ISSUMMARY` | not_null | not-null | the source column is NOT NULL |
| `AD_USER_ID` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | foreign-key | foreign key ADUSER_CPROJECT |
| `C_BPARTNER_ID` | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | foreign-key | foreign key CBPARTNER_CPROJECT |
| `C_BPARTNER_LOCATION_ID` | relationships → ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID" | foreign-key | foreign key CBPLOCATION_CPROJECT |
| `C_PAYMENTTERM_ID` | relationships → ADEMPIERE__C_PAYMENTTERM."C_PAYMENTTERM_ID" | foreign-key | foreign key CPAYMENTTERM_CPROJECT |
| `C_CURRENCY_ID` | not_null | not-null | the source column is NOT NULL |
| `C_CURRENCY_ID` | relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID" | foreign-key | foreign key CCURRENCY_CPROJECT |
| `M_PRICELIST_VERSION_ID` | relationships → ADEMPIERE__M_PRICELIST_VERSION."M_PRICELIST_VERSION_ID" | foreign-key | foreign key MPRICELISTVERSION_CPROJECT |
| `C_CAMPAIGN_ID` | relationships → ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID" | foreign-key | foreign key CCAMPAIGN_CPROJECT |
| `ISCOMMITMENT` | not_null | not-null | the source column is NOT NULL |
| `PLANNEDAMT` | not_null | not-null | the source column is NOT NULL |
| `PLANNEDQTY` | not_null | not-null | the source column is NOT NULL |
| `PLANNEDMARGINAMT` | not_null | not-null | the source column is NOT NULL |
| `COMMITTEDAMT` | not_null | not-null | the source column is NOT NULL |
| `PROCESSED` | not_null | not-null | the source column is NOT NULL |
| `SALESREP_ID` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | foreign-key | foreign key ADUSER_SR_CPROJECT |
| `C_PROJECTTYPE_ID` | relationships → ADEMPIERE__C_PROJECTTYPE."C_PROJECTTYPE_ID" | foreign-key | foreign key CPROJECTTYPE_CPROJECT |
| `COMMITTEDQTY` | not_null | not-null | the source column is NOT NULL |
| `INVOICEDAMT` | not_null | not-null | the source column is NOT NULL |
| `INVOICEDQTY` | not_null | not-null | the source column is NOT NULL |
| `PROJECTBALANCEAMT` | not_null | not-null | the source column is NOT NULL |
| `C_PHASE_ID` | relationships → ADEMPIERE__C_PHASE."C_PHASE_ID" | foreign-key | foreign key CPHASE_CPROJECT |
| `ISCOMMITCEILING` | not_null | not-null | the source column is NOT NULL |
| `M_WAREHOUSE_ID` | relationships → ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID" | foreign-key | foreign key MWAREHOUSE_CPROJECT |
| `PROJECTCATEGORY` | accepted values `A` Asset Project, `N` General, `S` Service (Charge) Project, `W` Work Order (Job) | code-list | the application model's list (code-declared; the dictionary can add values) |
| `C_BPARTNERSR_ID` | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | foreign-key | foreign key CBPARTNERSR_CPROJECT |
| `PROJINVOICERULE` | not_null | not-null | the source column is NOT NULL |
| `PROJINVOICERULE` | accepted values `-` None, `C` Committed Amount, `P` Product  Quantity, `T` Time&amp;Material, `c` Time&amp;Material max Committed | code-list | the application model's list (code-declared; the dictionary can add values) |
| `PROJECTLINELEVEL` | not_null | not-null | the source column is NOT NULL |
| `PROJECTLINELEVEL` | accepted values `A` Phase, `P` Project, `T` Task | code-list | the application model's list (code-declared; the dictionary can add values) |
| `AD_ORGTRX_ID` | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | foreign-key | foreign key ADORGTRX_CPROJECT |
| `C_ACTIVITY_ID` | relationships → ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID" | foreign-key | foreign key CACTIVITY_CPROJECT |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='C_PROJECT') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'C_PROJECT') }}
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
    "VALUE",
    "NAME",
    "DESCRIPTION",
    "NOTE",
    case "ISSUMMARY" when 'Y' then true when 'N' then false end as "ISSUMMARY",
    "AD_USER_ID",
    "C_BPARTNER_ID",
    "C_BPARTNER_LOCATION_ID",
    "POREFERENCE",
    "C_PAYMENTTERM_ID",
    "C_CURRENCY_ID",
    "M_PRICELIST_VERSION_ID",
    "C_CAMPAIGN_ID",
    case "ISCOMMITMENT" when 'Y' then true when 'N' then false end as "ISCOMMITMENT",
    "PLANNEDAMT",
    "PLANNEDQTY",
    "PLANNEDMARGINAMT",
    "COMMITTEDAMT",
    "DATECONTRACT",
    "DATEFINISH",
    case "GENERATETO" when 'Y' then true when 'N' then false end as "GENERATETO",
    case "PROCESSED" when 'Y' then true when 'N' then false end as "PROCESSED",
    "SALESREP_ID",
    "COPYFROM",
    "C_PROJECTTYPE_ID",
    "COMMITTEDQTY",
    "INVOICEDAMT",
    "INVOICEDQTY",
    "PROJECTBALANCEAMT",
    "C_PHASE_ID",
    case "ISCOMMITCEILING" when 'Y' then true when 'N' then false end as "ISCOMMITCEILING",
    "M_WAREHOUSE_ID",
    "PROJECTCATEGORY",
    case "PROCESSING" when 'Y' then true when 'N' then false end as "PROCESSING",
    "C_BPARTNERSR_ID",
    "PROJINVOICERULE",
    "PROJECTLINELEVEL",
    "C_PROJECT_UU",
    "AD_ORGTRX_ID",
    "C_ACTIVITY_ID",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from bronze
```
