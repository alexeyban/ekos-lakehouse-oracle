---
title: "ADEMPIERE__GL_JOURNALLINE"
order: 766
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.64d542
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__GL_JOURNALLINE

|  |  |
|---|---|
| Source | [ADEMPIERE.GL_JOURNALLINE](../../../source/tables/adempiere.gl_journalline.md) |
| Bronze | `bronze_idem_ADEMPIERE.GL_JOURNALLINE` |
| Relation | `silver_ADEMPIERE.GL_JOURNALLINE` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__GL_JOURNALLINE.sql` |
| Materialized | table |
| Key | GL_JOURNALLINE_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `GL_JOURNALLINE_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.GL_JOURNALLINE.GL_JOURNALLINE_ID](../../../source/tables/adempiere.gl_journalline.md) | `bronze."gl_journalline_id"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" | [ADEMPIERE.GL_JOURNALLINE.AD_CLIENT_ID](../../../source/tables/adempiere.gl_journalline.md) | `bronze."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | [ADEMPIERE.GL_JOURNALLINE.AD_ORG_ID](../../../source/tables/adempiere.gl_journalline.md) | `bronze."ad_org_id"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.GL_JOURNALLINE.ISACTIVE](../../../source/tables/adempiere.gl_journalline.md) | `CASE bronze."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.GL_JOURNALLINE.CREATED](../../../source/tables/adempiere.gl_journalline.md) | `bronze."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.GL_JOURNALLINE.CREATEDBY](../../../source/tables/adempiere.gl_journalline.md) | `bronze."createdby"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.GL_JOURNALLINE.UPDATED](../../../source/tables/adempiere.gl_journalline.md) | `bronze."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.GL_JOURNALLINE.UPDATEDBY](../../../source/tables/adempiere.gl_journalline.md) | `bronze."updatedby"` |
| `GL_JOURNAL_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__GL_JOURNAL."GL_JOURNAL_ID" | [ADEMPIERE.GL_JOURNALLINE.GL_JOURNAL_ID](../../../source/tables/adempiere.gl_journalline.md) | `bronze."gl_journal_id"` |
| `LINE` | `bigint` |  | not_null | [ADEMPIERE.GL_JOURNALLINE.LINE](../../../source/tables/adempiere.gl_journalline.md) | `bronze."line"` |
| `ISGENERATED` | `boolean` |  | not_null | [ADEMPIERE.GL_JOURNALLINE.ISGENERATED](../../../source/tables/adempiere.gl_journalline.md) | `CASE bronze."isgenerated" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `DESCRIPTION` | `varchar` |  |  | [ADEMPIERE.GL_JOURNALLINE.DESCRIPTION](../../../source/tables/adempiere.gl_journalline.md) | `bronze."description"` |
| `AMTSOURCEDR` | `decimal(38,0)` |  | not_null | [ADEMPIERE.GL_JOURNALLINE.AMTSOURCEDR](../../../source/tables/adempiere.gl_journalline.md) | `bronze."amtsourcedr"` |
| `AMTSOURCECR` | `decimal(38,0)` |  | not_null | [ADEMPIERE.GL_JOURNALLINE.AMTSOURCECR](../../../source/tables/adempiere.gl_journalline.md) | `bronze."amtsourcecr"` |
| `C_CURRENCY_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID" | [ADEMPIERE.GL_JOURNALLINE.C_CURRENCY_ID](../../../source/tables/adempiere.gl_journalline.md) | `bronze."c_currency_id"` |
| `CURRENCYRATE` | `decimal(38,0)` |  | not_null | [ADEMPIERE.GL_JOURNALLINE.CURRENCYRATE](../../../source/tables/adempiere.gl_journalline.md) | `bronze."currencyrate"` |
| `DATEACCT` | `timestamp(6)` |  | not_null | [ADEMPIERE.GL_JOURNALLINE.DATEACCT](../../../source/tables/adempiere.gl_journalline.md) | `bronze."dateacct"` |
| `AMTACCTDR` | `decimal(38,0)` |  | not_null | [ADEMPIERE.GL_JOURNALLINE.AMTACCTDR](../../../source/tables/adempiere.gl_journalline.md) | `bronze."amtacctdr"` |
| `AMTACCTCR` | `decimal(38,0)` |  | not_null | [ADEMPIERE.GL_JOURNALLINE.AMTACCTCR](../../../source/tables/adempiere.gl_journalline.md) | `bronze."amtacctcr"` |
| `C_UOM_ID` | `bigint` |  | relationships → ADEMPIERE__C_UOM."C_UOM_ID" | [ADEMPIERE.GL_JOURNALLINE.C_UOM_ID](../../../source/tables/adempiere.gl_journalline.md) | `bronze."c_uom_id"` |
| `QTY` | `decimal(38,0)` |  |  | [ADEMPIERE.GL_JOURNALLINE.QTY](../../../source/tables/adempiere.gl_journalline.md) | `bronze."qty"` |
| `C_VALIDCOMBINATION_ID` | `bigint` |  | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.GL_JOURNALLINE.C_VALIDCOMBINATION_ID](../../../source/tables/adempiere.gl_journalline.md) | `bronze."c_validcombination_id"` |
| `C_CONVERSIONTYPE_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__C_CONVERSIONTYPE."C_CONVERSIONTYPE_ID" | [ADEMPIERE.GL_JOURNALLINE.C_CONVERSIONTYPE_ID](../../../source/tables/adempiere.gl_journalline.md) | `bronze."c_conversiontype_id"` |
| `PROCESSED` | `boolean` |  | not_null | [ADEMPIERE.GL_JOURNALLINE.PROCESSED](../../../source/tables/adempiere.gl_journalline.md) | `CASE bronze."processed" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `A_ASSET_GROUP_ID` | `bigint` |  | relationships → ADEMPIERE__A_ASSET_GROUP."A_ASSET_GROUP_ID" | [ADEMPIERE.GL_JOURNALLINE.A_ASSET_GROUP_ID](../../../source/tables/adempiere.gl_journalline.md) | `bronze."a_asset_group_id"` |
| `A_ASSET_ID` | `bigint` |  | relationships → ADEMPIERE__A_ASSET."A_ASSET_ID" | [ADEMPIERE.GL_JOURNALLINE.A_ASSET_ID](../../../source/tables/adempiere.gl_journalline.md) | `bronze."a_asset_id"` |
| `A_CREATEASSET` | `boolean` |  |  | [ADEMPIERE.GL_JOURNALLINE.A_CREATEASSET](../../../source/tables/adempiere.gl_journalline.md) | `CASE bronze."a_createasset" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `A_PROCESSED` | `boolean` |  |  | [ADEMPIERE.GL_JOURNALLINE.A_PROCESSED](../../../source/tables/adempiere.gl_journalline.md) | `CASE bronze."a_processed" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `GL_JOURNALLINE_UU` | `varchar` |  |  | [ADEMPIERE.GL_JOURNALLINE.GL_JOURNALLINE_UU](../../../source/tables/adempiere.gl_journalline.md) | `bronze."gl_journalline_uu"` |
| `AD_ORGTRX_ID` | `bigint` |  | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | [ADEMPIERE.GL_JOURNALLINE.AD_ORGTRX_ID](../../../source/tables/adempiere.gl_journalline.md) | `bronze."ad_orgtrx_id"` |
| `ACCOUNT_ID` | `bigint` |  | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID" | [ADEMPIERE.GL_JOURNALLINE.ACCOUNT_ID](../../../source/tables/adempiere.gl_journalline.md) | `bronze."account_id"` |
| `C_ACTIVITY_ID` | `bigint` |  | relationships → ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID" | [ADEMPIERE.GL_JOURNALLINE.C_ACTIVITY_ID](../../../source/tables/adempiere.gl_journalline.md) | `bronze."c_activity_id"` |
| `C_BPARTNER_ID` | `bigint` |  | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | [ADEMPIERE.GL_JOURNALLINE.C_BPARTNER_ID](../../../source/tables/adempiere.gl_journalline.md) | `bronze."c_bpartner_id"` |
| `C_CAMPAIGN_ID` | `bigint` |  | relationships → ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID" | [ADEMPIERE.GL_JOURNALLINE.C_CAMPAIGN_ID](../../../source/tables/adempiere.gl_journalline.md) | `bronze."c_campaign_id"` |
| `C_LOCFROM_ID` | `bigint` |  | relationships → ADEMPIERE__C_LOCATION."C_LOCATION_ID" | [ADEMPIERE.GL_JOURNALLINE.C_LOCFROM_ID](../../../source/tables/adempiere.gl_journalline.md) | `bronze."c_locfrom_id"` |
| `C_LOCTO_ID` | `bigint` |  | relationships → ADEMPIERE__C_LOCATION."C_LOCATION_ID" | [ADEMPIERE.GL_JOURNALLINE.C_LOCTO_ID](../../../source/tables/adempiere.gl_journalline.md) | `bronze."c_locto_id"` |
| `C_PROJECT_ID` | `bigint` |  | relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID" | [ADEMPIERE.GL_JOURNALLINE.C_PROJECT_ID](../../../source/tables/adempiere.gl_journalline.md) | `bronze."c_project_id"` |
| `C_SALESREGION_ID` | `bigint` |  | relationships → ADEMPIERE__C_SALESREGION."C_SALESREGION_ID" | [ADEMPIERE.GL_JOURNALLINE.C_SALESREGION_ID](../../../source/tables/adempiere.gl_journalline.md) | `bronze."c_salesregion_id"` |
| `C_SUBACCT_ID` | `bigint` |  | relationships → ADEMPIERE__C_SUBACCT."C_SUBACCT_ID" | [ADEMPIERE.GL_JOURNALLINE.C_SUBACCT_ID](../../../source/tables/adempiere.gl_journalline.md) | `bronze."c_subacct_id"` |
| `M_PRODUCT_ID` | `bigint` |  | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | [ADEMPIERE.GL_JOURNALLINE.M_PRODUCT_ID](../../../source/tables/adempiere.gl_journalline.md) | `bronze."m_product_id"` |
| `USER1_ID` | `bigint` |  | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID" | [ADEMPIERE.GL_JOURNALLINE.USER1_ID](../../../source/tables/adempiere.gl_journalline.md) | `bronze."user1_id"` |
| `USER2_ID` | `bigint` |  | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID" | [ADEMPIERE.GL_JOURNALLINE.USER2_ID](../../../source/tables/adempiere.gl_journalline.md) | `bronze."user2_id"` |
| `ALIAS_VALIDCOMBINATION_ID` | `bigint` |  | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.GL_JOURNALLINE.ALIAS_VALIDCOMBINATION_ID](../../../source/tables/adempiere.gl_journalline.md) | `bronze."alias_validcombination_id"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `GL_JOURNALLINE_ID` | unique | primary-key | the source's primary key | — |
| `GL_JOURNALLINE_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" | foreign-key | foreign key ADCLIENT_GLJOURNALLINE | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | foreign-key | foreign key ADORG_GLJOURNALLINE | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `GL_JOURNAL_ID` | not_null | not-null | the source column is NOT NULL | — |
| `GL_JOURNAL_ID` | relationships → ADEMPIERE__GL_JOURNAL."GL_JOURNAL_ID" | foreign-key | foreign key GLJOURNAL_GLJOURNALLINE | — |
| `LINE` | not_null | not-null | the source column is NOT NULL | — |
| `ISGENERATED` | not_null | not-null | the source column is NOT NULL | — |
| `AMTSOURCEDR` | not_null | not-null | the source column is NOT NULL | — |
| `AMTSOURCECR` | not_null | not-null | the source column is NOT NULL | — |
| `C_CURRENCY_ID` | not_null | not-null | the source column is NOT NULL | — |
| `C_CURRENCY_ID` | relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID" | foreign-key | foreign key CCURRENCY_GLJOURNALLINE | — |
| `CURRENCYRATE` | not_null | not-null | the source column is NOT NULL | — |
| `DATEACCT` | not_null | not-null | the source column is NOT NULL | — |
| `AMTACCTDR` | not_null | not-null | the source column is NOT NULL | — |
| `AMTACCTCR` | not_null | not-null | the source column is NOT NULL | — |
| `C_UOM_ID` | relationships → ADEMPIERE__C_UOM."C_UOM_ID" | foreign-key | foreign key CUOM_GLJOURNALLINE | — |
| `C_VALIDCOMBINATION_ID` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key CVC_GLJOURNALLINE | — |
| `C_CONVERSIONTYPE_ID` | not_null | not-null | the source column is NOT NULL | — |
| `C_CONVERSIONTYPE_ID` | relationships → ADEMPIERE__C_CONVERSIONTYPE."C_CONVERSIONTYPE_ID" | foreign-key | foreign key CCONVERSIONTYPE_GLJOURNALLINE | — |
| `PROCESSED` | not_null | not-null | the source column is NOT NULL | — |
| `A_ASSET_GROUP_ID` | relationships → ADEMPIERE__A_ASSET_GROUP."A_ASSET_GROUP_ID" | foreign-key | foreign key AASSETGROUP_GLJOURNALLINE | — |
| `A_ASSET_ID` | relationships → ADEMPIERE__A_ASSET."A_ASSET_ID" | foreign-key | foreign key AASSET_GLJOURNALLINE | — |
| `AD_ORGTRX_ID` | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | foreign-key | foreign key ADORGTRX_GLJOURNALLINE | — |
| `ACCOUNT_ID` | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID" | foreign-key | foreign key ACCOUNT_GLJOURNALLINE | — |
| `C_ACTIVITY_ID` | relationships → ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID" | foreign-key | foreign key CACTIVITY_GLJOURNALLINE | — |
| `C_BPARTNER_ID` | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | foreign-key | foreign key CBPARTNER_GLJOURNALLINE | — |
| `C_CAMPAIGN_ID` | relationships → ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID" | foreign-key | foreign key CCAMPAIGN_GLJOURNALLINE | — |
| `C_LOCFROM_ID` | relationships → ADEMPIERE__C_LOCATION."C_LOCATION_ID" | foreign-key | foreign key CLOCFROM_GLJOURNALLINE | — |
| `C_LOCTO_ID` | relationships → ADEMPIERE__C_LOCATION."C_LOCATION_ID" | foreign-key | foreign key CLOCTO_GLJOURNALLINE | — |
| `C_PROJECT_ID` | relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID" | foreign-key | foreign key CPROJECT_GLJOURNALLINE | — |
| `C_SALESREGION_ID` | relationships → ADEMPIERE__C_SALESREGION."C_SALESREGION_ID" | foreign-key | foreign key CSALESREGION_GLJOURNALLINE | — |
| `C_SUBACCT_ID` | relationships → ADEMPIERE__C_SUBACCT."C_SUBACCT_ID" | foreign-key | foreign key CSUBACCT_GLJOURNALLINE | — |
| `M_PRODUCT_ID` | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | foreign-key | foreign key MPRODUCT_GLJOURNALLINE | — |
| `USER1_ID` | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID" | foreign-key | foreign key USER1_GLJOURNALLINE | — |
| `USER2_ID` | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID" | foreign-key | foreign key USER2_GLJOURNALLINE | — |
| `ALIAS_VALIDCOMBINATION_ID` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key ALIASVALIDCOMBINATION_GLJOURNA | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='GL_JOURNALLINE') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'GL_JOURNALLINE') }}
)

select
    "GL_JOURNALLINE_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "GL_JOURNAL_ID",
    "LINE",
    case "ISGENERATED" when 'Y' then true when 'N' then false end as "ISGENERATED",
    "DESCRIPTION",
    "AMTSOURCEDR",
    "AMTSOURCECR",
    "C_CURRENCY_ID",
    "CURRENCYRATE",
    "DATEACCT",
    "AMTACCTDR",
    "AMTACCTCR",
    "C_UOM_ID",
    "QTY",
    "C_VALIDCOMBINATION_ID",
    "C_CONVERSIONTYPE_ID",
    case "PROCESSED" when 'Y' then true when 'N' then false end as "PROCESSED",
    "A_ASSET_GROUP_ID",
    "A_ASSET_ID",
    case "A_CREATEASSET" when 'Y' then true when 'N' then false end as "A_CREATEASSET",
    case "A_PROCESSED" when 'Y' then true when 'N' then false end as "A_PROCESSED",
    "GL_JOURNALLINE_UU",
    "AD_ORGTRX_ID",
    "ACCOUNT_ID",
    "C_ACTIVITY_ID",
    "C_BPARTNER_ID",
    "C_CAMPAIGN_ID",
    "C_LOCFROM_ID",
    "C_LOCTO_ID",
    "C_PROJECT_ID",
    "C_SALESREGION_ID",
    "C_SUBACCT_ID",
    "M_PRODUCT_ID",
    "USER1_ID",
    "USER2_ID",
    "ALIAS_VALIDCOMBINATION_ID",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from bronze
```
