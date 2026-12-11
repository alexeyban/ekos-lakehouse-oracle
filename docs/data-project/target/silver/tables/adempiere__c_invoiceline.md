---
title: "ADEMPIERE__C_INVOICELINE"
order: 638
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.5374d9
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__C_INVOICELINE

|  |  |
|---|---|
| Source | [ADEMPIERE.C_INVOICELINE](../../../source/tables/adempiere.c_invoiceline.md) |
| Bronze | `bronze_idem_ADEMPIERE.C_INVOICELINE` |
| Relation | `silver_ADEMPIERE.C_INVOICELINE` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__C_INVOICELINE.sql` |
| Materialized | table |
| Key | C_INVOICELINE_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `C_INVOICELINE_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.C_INVOICELINE.C_INVOICELINE_ID](../../../source/tables/adempiere.c_invoiceline.md) | `bronze."c_invoiceline_id"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.C_INVOICELINE.AD_CLIENT_ID](../../../source/tables/adempiere.c_invoiceline.md) | `bronze."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | [ADEMPIERE.C_INVOICELINE.AD_ORG_ID](../../../source/tables/adempiere.c_invoiceline.md) | `bronze."ad_org_id"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.C_INVOICELINE.ISACTIVE](../../../source/tables/adempiere.c_invoiceline.md) | `CASE bronze."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.C_INVOICELINE.CREATED](../../../source/tables/adempiere.c_invoiceline.md) | `bronze."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.C_INVOICELINE.CREATEDBY](../../../source/tables/adempiere.c_invoiceline.md) | `bronze."createdby"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.C_INVOICELINE.UPDATED](../../../source/tables/adempiere.c_invoiceline.md) | `bronze."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.C_INVOICELINE.UPDATEDBY](../../../source/tables/adempiere.c_invoiceline.md) | `bronze."updatedby"` |
| `C_INVOICE_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__C_INVOICE."C_INVOICE_ID" | [ADEMPIERE.C_INVOICELINE.C_INVOICE_ID](../../../source/tables/adempiere.c_invoiceline.md) | `bronze."c_invoice_id"` |
| `C_ORDERLINE_ID` | `bigint` |  | relationships → ADEMPIERE__C_ORDERLINE."C_ORDERLINE_ID" | [ADEMPIERE.C_INVOICELINE.C_ORDERLINE_ID](../../../source/tables/adempiere.c_invoiceline.md) | `bronze."c_orderline_id"` |
| `M_INOUTLINE_ID` | `bigint` |  | relationships → ADEMPIERE__M_INOUTLINE."M_INOUTLINE_ID" | [ADEMPIERE.C_INVOICELINE.M_INOUTLINE_ID](../../../source/tables/adempiere.c_invoiceline.md) | `bronze."m_inoutline_id"` |
| `LINE` | `bigint` |  | not_null | [ADEMPIERE.C_INVOICELINE.LINE](../../../source/tables/adempiere.c_invoiceline.md) | `bronze."line"` |
| `DESCRIPTION` | `varchar` |  |  | [ADEMPIERE.C_INVOICELINE.DESCRIPTION](../../../source/tables/adempiere.c_invoiceline.md) | `bronze."description"` |
| `M_PRODUCT_ID` | `bigint` |  | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | [ADEMPIERE.C_INVOICELINE.M_PRODUCT_ID](../../../source/tables/adempiere.c_invoiceline.md) | `bronze."m_product_id"` |
| `QTYINVOICED` | `decimal(38,0)` |  | not_null | [ADEMPIERE.C_INVOICELINE.QTYINVOICED](../../../source/tables/adempiere.c_invoiceline.md) | `bronze."qtyinvoiced"` |
| `PRICELIST` | `decimal(38,2)` |  | not_null | [ADEMPIERE.C_INVOICELINE.PRICELIST](../../../source/tables/adempiere.c_invoiceline.md) | `bronze."pricelist"` |
| `PRICEACTUAL` | `decimal(38,3)` |  | not_null | [ADEMPIERE.C_INVOICELINE.PRICEACTUAL](../../../source/tables/adempiere.c_invoiceline.md) | `bronze."priceactual"` |
| `PRICELIMIT` | `decimal(38,3)` |  | not_null | [ADEMPIERE.C_INVOICELINE.PRICELIMIT](../../../source/tables/adempiere.c_invoiceline.md) | `bronze."pricelimit"` |
| `LINENETAMT` | `decimal(38,2)` |  | not_null | [ADEMPIERE.C_INVOICELINE.LINENETAMT](../../../source/tables/adempiere.c_invoiceline.md) | `bronze."linenetamt"` |
| `C_CHARGE_ID` | `bigint` |  | relationships → ADEMPIERE__C_CHARGE."C_CHARGE_ID" | [ADEMPIERE.C_INVOICELINE.C_CHARGE_ID](../../../source/tables/adempiere.c_invoiceline.md) | `bronze."c_charge_id"` |
| `C_UOM_ID` | `bigint` |  | relationships → ADEMPIERE__C_UOM."C_UOM_ID" | [ADEMPIERE.C_INVOICELINE.C_UOM_ID](../../../source/tables/adempiere.c_invoiceline.md) | `bronze."c_uom_id"` |
| `C_TAX_ID` | `bigint` |  | relationships → ADEMPIERE__C_TAX."C_TAX_ID" | [ADEMPIERE.C_INVOICELINE.C_TAX_ID](../../../source/tables/adempiere.c_invoiceline.md) | `bronze."c_tax_id"` |
| `S_RESOURCEASSIGNMENT_ID` | `bigint` |  | relationships → ADEMPIERE__S_RESOURCEASSIGNMENT."S_RESOURCEASSIGNMENT_ID" | [ADEMPIERE.C_INVOICELINE.S_RESOURCEASSIGNMENT_ID](../../../source/tables/adempiere.c_invoiceline.md) | `bronze."s_resourceassignment_id"` |
| `A_ASSET_ID` | `bigint` |  | relationships → ADEMPIERE__A_ASSET."A_ASSET_ID" | [ADEMPIERE.C_INVOICELINE.A_ASSET_ID](../../../source/tables/adempiere.c_invoiceline.md) | `bronze."a_asset_id"` |
| `TAXAMT` | `decimal(38,0)` |  |  | [ADEMPIERE.C_INVOICELINE.TAXAMT](../../../source/tables/adempiere.c_invoiceline.md) | `bronze."taxamt"` |
| `M_ATTRIBUTESETINSTANCE_ID` | `bigint` |  | relationships → ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID" | [ADEMPIERE.C_INVOICELINE.M_ATTRIBUTESETINSTANCE_ID](../../../source/tables/adempiere.c_invoiceline.md) | `bronze."m_attributesetinstance_id"` |
| `ISDESCRIPTION` | `boolean` |  | not_null | [ADEMPIERE.C_INVOICELINE.ISDESCRIPTION](../../../source/tables/adempiere.c_invoiceline.md) | `CASE bronze."isdescription" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISPRINTED` | `boolean` |  | not_null | [ADEMPIERE.C_INVOICELINE.ISPRINTED](../../../source/tables/adempiere.c_invoiceline.md) | `CASE bronze."isprinted" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `LINETOTALAMT` | `decimal(38,0)` |  |  | [ADEMPIERE.C_INVOICELINE.LINETOTALAMT](../../../source/tables/adempiere.c_invoiceline.md) | `bronze."linetotalamt"` |
| `REF_INVOICELINE_ID` | `bigint` |  | relationships → ADEMPIERE__C_INVOICELINE."C_INVOICELINE_ID" | [ADEMPIERE.C_INVOICELINE.REF_INVOICELINE_ID](../../../source/tables/adempiere.c_invoiceline.md) | `bronze."ref_invoiceline_id"` |
| `PROCESSED` | `boolean` |  | not_null | [ADEMPIERE.C_INVOICELINE.PROCESSED](../../../source/tables/adempiere.c_invoiceline.md) | `CASE bronze."processed" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `QTYENTERED` | `decimal(38,0)` |  | not_null | [ADEMPIERE.C_INVOICELINE.QTYENTERED](../../../source/tables/adempiere.c_invoiceline.md) | `bronze."qtyentered"` |
| `PRICEENTERED` | `decimal(38,3)` |  | not_null | [ADEMPIERE.C_INVOICELINE.PRICEENTERED](../../../source/tables/adempiere.c_invoiceline.md) | `bronze."priceentered"` |
| `C_PROJECT_ID` | `bigint` |  | relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID" | [ADEMPIERE.C_INVOICELINE.C_PROJECT_ID](../../../source/tables/adempiere.c_invoiceline.md) | `bronze."c_project_id"` |
| `C_PROJECTPHASE_ID` | `bigint` |  | relationships → ADEMPIERE__C_PROJECTPHASE."C_PROJECTPHASE_ID" | [ADEMPIERE.C_INVOICELINE.C_PROJECTPHASE_ID](../../../source/tables/adempiere.c_invoiceline.md) | `bronze."c_projectphase_id"` |
| `C_PROJECTTASK_ID` | `bigint` |  | relationships → ADEMPIERE__C_PROJECTTASK."C_PROJECTTASK_ID" | [ADEMPIERE.C_INVOICELINE.C_PROJECTTASK_ID](../../../source/tables/adempiere.c_invoiceline.md) | `bronze."c_projecttask_id"` |
| `RRSTARTDATE` | `timestamp(6)` |  |  | [ADEMPIERE.C_INVOICELINE.RRSTARTDATE](../../../source/tables/adempiere.c_invoiceline.md) | `bronze."rrstartdate"` |
| `RRAMT` | `decimal(38,10)` |  |  | [ADEMPIERE.C_INVOICELINE.RRAMT](../../../source/tables/adempiere.c_invoiceline.md) | `bronze."rramt"` |
| `C_CAMPAIGN_ID` | `bigint` |  | relationships → ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID" | [ADEMPIERE.C_INVOICELINE.C_CAMPAIGN_ID](../../../source/tables/adempiere.c_invoiceline.md) | `bronze."c_campaign_id"` |
| `C_ACTIVITY_ID` | `bigint` |  | relationships → ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID" | [ADEMPIERE.C_INVOICELINE.C_ACTIVITY_ID](../../../source/tables/adempiere.c_invoiceline.md) | `bronze."c_activity_id"` |
| `USER1_ID` | `bigint` |  | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID" | [ADEMPIERE.C_INVOICELINE.USER1_ID](../../../source/tables/adempiere.c_invoiceline.md) | `bronze."user1_id"` |
| `USER2_ID` | `bigint` |  | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID" | [ADEMPIERE.C_INVOICELINE.USER2_ID](../../../source/tables/adempiere.c_invoiceline.md) | `bronze."user2_id"` |
| `AD_ORGTRX_ID` | `bigint` |  | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | [ADEMPIERE.C_INVOICELINE.AD_ORGTRX_ID](../../../source/tables/adempiere.c_invoiceline.md) | `bronze."ad_orgtrx_id"` |
| `M_RMALINE_ID` | `bigint` |  | relationships → ADEMPIERE__M_RMALINE."M_RMALINE_ID" | [ADEMPIERE.C_INVOICELINE.M_RMALINE_ID](../../../source/tables/adempiere.c_invoiceline.md) | `bronze."m_rmaline_id"` |
| `A_CREATEASSET` | `boolean` |  |  | [ADEMPIERE.C_INVOICELINE.A_CREATEASSET](../../../source/tables/adempiere.c_invoiceline.md) | `CASE bronze."a_createasset" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `A_PROCESSED` | `boolean` |  |  | [ADEMPIERE.C_INVOICELINE.A_PROCESSED](../../../source/tables/adempiere.c_invoiceline.md) | `CASE bronze."a_processed" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `A_CAPVSEXP` | `varchar` |  | accepted_values ['Cap', 'Exp'] | [ADEMPIERE.C_INVOICELINE.A_CAPVSEXP](../../../source/tables/adempiere.c_invoiceline.md) | `bronze."a_capvsexp"` |
| `A_ASSET_GROUP_ID` | `bigint` |  | relationships → ADEMPIERE__A_ASSET_GROUP."A_ASSET_GROUP_ID" | [ADEMPIERE.C_INVOICELINE.A_ASSET_GROUP_ID](../../../source/tables/adempiere.c_invoiceline.md) | `bronze."a_asset_group_id"` |
| `C_INVOICELINE_UU` | `varchar` |  |  | [ADEMPIERE.C_INVOICELINE.C_INVOICELINE_UU](../../../source/tables/adempiere.c_invoiceline.md) | `bronze."c_invoiceline_uu"` |
| `ISFIXEDASSETINVOICE` | `boolean` |  |  | [ADEMPIERE.C_INVOICELINE.ISFIXEDASSETINVOICE](../../../source/tables/adempiere.c_invoiceline.md) | `CASE bronze."isfixedassetinvoice" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `C_1099BOX_ID` | `bigint` |  | relationships → ADEMPIERE__C_1099BOX."C_1099BOX_ID" | [ADEMPIERE.C_INVOICELINE.C_1099BOX_ID](../../../source/tables/adempiere.c_invoiceline.md) | `bronze."c_1099box_id"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `C_INVOICELINE_ID` | unique | primary-key | the source's primary key | — |
| `C_INVOICELINE_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | foreign-key | foreign key ADORG_CINVOICELINE | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `C_INVOICE_ID` | not_null | not-null | the source column is NOT NULL | — |
| `C_INVOICE_ID` | relationships → ADEMPIERE__C_INVOICE."C_INVOICE_ID" | foreign-key | foreign key CINVOICE_CINVOICELINE | — |
| `C_ORDERLINE_ID` | relationships → ADEMPIERE__C_ORDERLINE."C_ORDERLINE_ID" | foreign-key | foreign key CORDERLINE_CINVOICELINE | — |
| `M_INOUTLINE_ID` | relationships → ADEMPIERE__M_INOUTLINE."M_INOUTLINE_ID" | foreign-key | foreign key MINOUTLINE_CINVOICELINE | — |
| `LINE` | not_null | not-null | the source column is NOT NULL | — |
| `M_PRODUCT_ID` | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | foreign-key | foreign key MPRODUCT_CINVOICELINE | — |
| `QTYINVOICED` | not_null | not-null | the source column is NOT NULL | — |
| `PRICELIST` | not_null | not-null | the source column is NOT NULL | — |
| `PRICEACTUAL` | not_null | not-null | the source column is NOT NULL | — |
| `PRICELIMIT` | not_null | not-null | the source column is NOT NULL | — |
| `LINENETAMT` | not_null | not-null | the source column is NOT NULL | — |
| `C_CHARGE_ID` | relationships → ADEMPIERE__C_CHARGE."C_CHARGE_ID" | foreign-key | foreign key CCHARGE_CINVOICELINE | — |
| `C_UOM_ID` | relationships → ADEMPIERE__C_UOM."C_UOM_ID" | foreign-key | foreign key CUOM_CINVOICELINE | — |
| `C_TAX_ID` | relationships → ADEMPIERE__C_TAX."C_TAX_ID" | foreign-key | foreign key CTAX_CINVOICELINE | — |
| `S_RESOURCEASSIGNMENT_ID` | relationships → ADEMPIERE__S_RESOURCEASSIGNMENT."S_RESOURCEASSIGNMENT_ID" | foreign-key | foreign key SRESOURCEASSIGN_CINVOICELINE | — |
| `A_ASSET_ID` | relationships → ADEMPIERE__A_ASSET."A_ASSET_ID" | foreign-key | foreign key AASSET_CINVOICELINE | — |
| `M_ATTRIBUTESETINSTANCE_ID` | relationships → ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID" | foreign-key | foreign key MATTRSETINST_CINVOICELINE | — |
| `ISDESCRIPTION` | not_null | not-null | the source column is NOT NULL | — |
| `ISPRINTED` | not_null | not-null | the source column is NOT NULL | — |
| `REF_INVOICELINE_ID` | relationships → ADEMPIERE__C_INVOICELINE."C_INVOICELINE_ID" | foreign-key | foreign key CONVOICELINE_REF | — |
| `PROCESSED` | not_null | not-null | the source column is NOT NULL | — |
| `QTYENTERED` | not_null | not-null | the source column is NOT NULL | — |
| `PRICEENTERED` | not_null | not-null | the source column is NOT NULL | — |
| `C_PROJECT_ID` | relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID" | foreign-key | foreign key CPROJECT_CINVOICELINE | — |
| `C_PROJECTPHASE_ID` | relationships → ADEMPIERE__C_PROJECTPHASE."C_PROJECTPHASE_ID" | foreign-key | foreign key CPROJECTPHASE_CINVOICELINE | — |
| `C_PROJECTTASK_ID` | relationships → ADEMPIERE__C_PROJECTTASK."C_PROJECTTASK_ID" | foreign-key | foreign key CPROJECTTASK_CINVOICELINE | — |
| `C_CAMPAIGN_ID` | relationships → ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID" | foreign-key | foreign key CCAMPAIGN_CINVOICELINE | — |
| `C_ACTIVITY_ID` | relationships → ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID" | foreign-key | foreign key CACTIVITY_CINVOICELINE | — |
| `USER1_ID` | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID" | foreign-key | foreign key CELEMENRVALUEUSER1_CINVLINE | — |
| `USER2_ID` | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID" | foreign-key | foreign key CELEMENRVALUEUSER2_CINVLINE | — |
| `AD_ORGTRX_ID` | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | foreign-key | foreign key ADORGTRX_CINVOICELINE | — |
| `M_RMALINE_ID` | relationships → ADEMPIERE__M_RMALINE."M_RMALINE_ID" | foreign-key | foreign key MRMALINE_CINVOICELINE | — |
| `A_CAPVSEXP` | accepted_values ['Cap', 'Exp'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `A_ASSET_GROUP_ID` | relationships → ADEMPIERE__A_ASSET_GROUP."A_ASSET_GROUP_ID" | foreign-key | foreign key AASSETGROUP_CINVOICELINE | — |
| `C_1099BOX_ID` | relationships → ADEMPIERE__C_1099BOX."C_1099BOX_ID" | foreign-key | foreign key C1099BOX_CINVOICELINE | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='C_INVOICELINE') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'C_INVOICELINE') }}
)

select
    "C_INVOICELINE_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "C_INVOICE_ID",
    "C_ORDERLINE_ID",
    "M_INOUTLINE_ID",
    "LINE",
    "DESCRIPTION",
    "M_PRODUCT_ID",
    "QTYINVOICED",
    "PRICELIST",
    "PRICEACTUAL",
    "PRICELIMIT",
    "LINENETAMT",
    "C_CHARGE_ID",
    "C_UOM_ID",
    "C_TAX_ID",
    "S_RESOURCEASSIGNMENT_ID",
    "A_ASSET_ID",
    "TAXAMT",
    "M_ATTRIBUTESETINSTANCE_ID",
    case "ISDESCRIPTION" when 'Y' then true when 'N' then false end as "ISDESCRIPTION",
    case "ISPRINTED" when 'Y' then true when 'N' then false end as "ISPRINTED",
    "LINETOTALAMT",
    "REF_INVOICELINE_ID",
    case "PROCESSED" when 'Y' then true when 'N' then false end as "PROCESSED",
    "QTYENTERED",
    "PRICEENTERED",
    "C_PROJECT_ID",
    "C_PROJECTPHASE_ID",
    "C_PROJECTTASK_ID",
    "RRSTARTDATE",
    "RRAMT",
    "C_CAMPAIGN_ID",
    "C_ACTIVITY_ID",
    "USER1_ID",
    "USER2_ID",
    "AD_ORGTRX_ID",
    "M_RMALINE_ID",
    case "A_CREATEASSET" when 'Y' then true when 'N' then false end as "A_CREATEASSET",
    case "A_PROCESSED" when 'Y' then true when 'N' then false end as "A_PROCESSED",
    "A_CAPVSEXP",
    "A_ASSET_GROUP_ID",
    "C_INVOICELINE_UU",
    case "ISFIXEDASSETINVOICE" when 'Y' then true when 'N' then false end as "ISFIXEDASSETINVOICE",
    "C_1099BOX_ID",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from bronze
```
