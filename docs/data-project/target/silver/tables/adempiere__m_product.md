---
title: "ADEMPIERE__M_PRODUCT"
order: 873
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.15eed7
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__M_PRODUCT

|  |  |
|---|---|
| Source | [ADEMPIERE.M_PRODUCT](../../../source/tables/adempiere.m_product.md) |
| Bronze | `bronze_idem_ADEMPIERE.M_PRODUCT` |
| Relation | `silver_ADEMPIERE.M_PRODUCT` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__M_PRODUCT.sql` |
| Materialized | table |
| Key | M_PRODUCT_ID |
| Read by | [gold__category_region_sales](../../../target/gold/marts/category_region_sales.md) |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `M_PRODUCT_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.M_PRODUCT.M_PRODUCT_ID](../../../source/tables/adempiere.m_product.md) | `bronze."m_product_id"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" | [ADEMPIERE.M_PRODUCT.AD_CLIENT_ID](../../../source/tables/adempiere.m_product.md) | `bronze."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | [ADEMPIERE.M_PRODUCT.AD_ORG_ID](../../../source/tables/adempiere.m_product.md) | `bronze."ad_org_id"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.M_PRODUCT.ISACTIVE](../../../source/tables/adempiere.m_product.md) | `CASE bronze."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.M_PRODUCT.CREATED](../../../source/tables/adempiere.m_product.md) | `bronze."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.M_PRODUCT.CREATEDBY](../../../source/tables/adempiere.m_product.md) | `bronze."createdby"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.M_PRODUCT.UPDATED](../../../source/tables/adempiere.m_product.md) | `bronze."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.M_PRODUCT.UPDATEDBY](../../../source/tables/adempiere.m_product.md) | `bronze."updatedby"` |
| `VALUE` | `varchar` |  | not_null | [ADEMPIERE.M_PRODUCT.VALUE](../../../source/tables/adempiere.m_product.md) | `bronze."value"` |
| `NAME` | `varchar` |  | not_null | [ADEMPIERE.M_PRODUCT.NAME](../../../source/tables/adempiere.m_product.md) | `bronze."name"` |
| `DESCRIPTION` | `varchar` |  |  | [ADEMPIERE.M_PRODUCT.DESCRIPTION](../../../source/tables/adempiere.m_product.md) | `bronze."description"` |
| `DOCUMENTNOTE` | `varchar` | Order/Invoice/.. additional note |  | [ADEMPIERE.M_PRODUCT.DOCUMENTNOTE](../../../source/tables/adempiere.m_product.md) | `bronze."documentnote"` |
| `HELP` | `varchar` |  |  | [ADEMPIERE.M_PRODUCT.HELP](../../../source/tables/adempiere.m_product.md) | `bronze."help"` |
| `UPC` | `varchar` |  |  | [ADEMPIERE.M_PRODUCT.UPC](../../../source/tables/adempiere.m_product.md) | `bronze."upc"` |
| `SKU` | `varchar` |  |  | [ADEMPIERE.M_PRODUCT.SKU](../../../source/tables/adempiere.m_product.md) | `bronze."sku"` |
| `C_UOM_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__C_UOM."C_UOM_ID" | [ADEMPIERE.M_PRODUCT.C_UOM_ID](../../../source/tables/adempiere.m_product.md) | `bronze."c_uom_id"` |
| `SALESREP_ID` | `bigint` |  | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | [ADEMPIERE.M_PRODUCT.SALESREP_ID](../../../source/tables/adempiere.m_product.md) | `bronze."salesrep_id"` |
| `ISSUMMARY` | `boolean` |  | not_null | [ADEMPIERE.M_PRODUCT.ISSUMMARY](../../../source/tables/adempiere.m_product.md) | `CASE bronze."issummary" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISSTOCKED` | `boolean` |  | not_null | [ADEMPIERE.M_PRODUCT.ISSTOCKED](../../../source/tables/adempiere.m_product.md) | `CASE bronze."isstocked" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISPURCHASED` | `boolean` |  | not_null | [ADEMPIERE.M_PRODUCT.ISPURCHASED](../../../source/tables/adempiere.m_product.md) | `CASE bronze."ispurchased" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISSOLD` | `boolean` |  | not_null | [ADEMPIERE.M_PRODUCT.ISSOLD](../../../source/tables/adempiere.m_product.md) | `CASE bronze."issold" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISBOM` | `boolean` |  | not_null | [ADEMPIERE.M_PRODUCT.ISBOM](../../../source/tables/adempiere.m_product.md) | `CASE bronze."isbom" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISINVOICEPRINTDETAILS` | `boolean` |  | not_null | [ADEMPIERE.M_PRODUCT.ISINVOICEPRINTDETAILS](../../../source/tables/adempiere.m_product.md) | `CASE bronze."isinvoiceprintdetails" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISPICKLISTPRINTDETAILS` | `boolean` |  | not_null | [ADEMPIERE.M_PRODUCT.ISPICKLISTPRINTDETAILS](../../../source/tables/adempiere.m_product.md) | `CASE bronze."ispicklistprintdetails" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISVERIFIED` | `boolean` |  | not_null | [ADEMPIERE.M_PRODUCT.ISVERIFIED](../../../source/tables/adempiere.m_product.md) | `CASE bronze."isverified" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `C_REVENUERECOGNITION_ID` | `bigint` |  | relationships → ADEMPIERE__C_REVENUERECOGNITION."C_REVENUERECOGNITION_ID" | [ADEMPIERE.M_PRODUCT.C_REVENUERECOGNITION_ID](../../../source/tables/adempiere.m_product.md) | `bronze."c_revenuerecognition_id"` |
| `M_PRODUCT_CATEGORY_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__M_PRODUCT_CATEGORY."M_PRODUCT_CATEGORY_ID" | [ADEMPIERE.M_PRODUCT.M_PRODUCT_CATEGORY_ID](../../../source/tables/adempiere.m_product.md) | `bronze."m_product_category_id"` |
| `CLASSIFICATION` | `varchar` | ABC Classification |  | [ADEMPIERE.M_PRODUCT.CLASSIFICATION](../../../source/tables/adempiere.m_product.md) | `bronze."classification"` |
| `VOLUME` | `decimal(38,0)` |  |  | [ADEMPIERE.M_PRODUCT.VOLUME](../../../source/tables/adempiere.m_product.md) | `bronze."volume"` |
| `WEIGHT` | `decimal(38,0)` |  |  | [ADEMPIERE.M_PRODUCT.WEIGHT](../../../source/tables/adempiere.m_product.md) | `bronze."weight"` |
| `SHELFWIDTH` | `bigint` |  |  | [ADEMPIERE.M_PRODUCT.SHELFWIDTH](../../../source/tables/adempiere.m_product.md) | `bronze."shelfwidth"` |
| `SHELFHEIGHT` | `decimal(38,0)` |  |  | [ADEMPIERE.M_PRODUCT.SHELFHEIGHT](../../../source/tables/adempiere.m_product.md) | `bronze."shelfheight"` |
| `SHELFDEPTH` | `bigint` |  |  | [ADEMPIERE.M_PRODUCT.SHELFDEPTH](../../../source/tables/adempiere.m_product.md) | `bronze."shelfdepth"` |
| `UNITSPERPALLET` | `decimal(38,0)` |  |  | [ADEMPIERE.M_PRODUCT.UNITSPERPALLET](../../../source/tables/adempiere.m_product.md) | `bronze."unitsperpallet"` |
| `C_TAXCATEGORY_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__C_TAXCATEGORY."C_TAXCATEGORY_ID" | [ADEMPIERE.M_PRODUCT.C_TAXCATEGORY_ID](../../../source/tables/adempiere.m_product.md) | `bronze."c_taxcategory_id"` |
| `S_RESOURCE_ID` | `bigint` |  | relationships → ADEMPIERE__S_RESOURCE."S_RESOURCE_ID" | [ADEMPIERE.M_PRODUCT.S_RESOURCE_ID](../../../source/tables/adempiere.m_product.md) | `bronze."s_resource_id"` |
| `DISCONTINUED` | `boolean` |  |  | [ADEMPIERE.M_PRODUCT.DISCONTINUED](../../../source/tables/adempiere.m_product.md) | `CASE bronze."discontinued" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `DISCONTINUEDBY` | `timestamp(6)` |  |  | [ADEMPIERE.M_PRODUCT.DISCONTINUEDBY](../../../source/tables/adempiere.m_product.md) | `bronze."discontinuedby"` |
| `PROCESSING` | `boolean` |  |  | [ADEMPIERE.M_PRODUCT.PROCESSING](../../../source/tables/adempiere.m_product.md) | `CASE bronze."processing" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `S_EXPENSETYPE_ID` | `bigint` |  | relationships → ADEMPIERE__S_EXPENSETYPE."S_EXPENSETYPE_ID" | [ADEMPIERE.M_PRODUCT.S_EXPENSETYPE_ID](../../../source/tables/adempiere.m_product.md) | `bronze."s_expensetype_id"` |
| `PRODUCTTYPE` | `varchar` |  | not_null, accepted_values ['A', 'E', 'I', 'O', 'R', 'S'] | [ADEMPIERE.M_PRODUCT.PRODUCTTYPE](../../../source/tables/adempiere.m_product.md) | `bronze."producttype"` |
| `IMAGEURL` | `varchar` |  |  | [ADEMPIERE.M_PRODUCT.IMAGEURL](../../../source/tables/adempiere.m_product.md) | `bronze."imageurl"` |
| `DESCRIPTIONURL` | `varchar` |  |  | [ADEMPIERE.M_PRODUCT.DESCRIPTIONURL](../../../source/tables/adempiere.m_product.md) | `bronze."descriptionurl"` |
| `GUARANTEEDAYS` | `bigint` |  |  | [ADEMPIERE.M_PRODUCT.GUARANTEEDAYS](../../../source/tables/adempiere.m_product.md) | `bronze."guaranteedays"` |
| `R_MAILTEXT_ID` | `bigint` |  | relationships → ADEMPIERE__R_MAILTEXT."R_MAILTEXT_ID" | [ADEMPIERE.M_PRODUCT.R_MAILTEXT_ID](../../../source/tables/adempiere.m_product.md) | `bronze."r_mailtext_id"` |
| `VERSIONNO` | `varchar` |  |  | [ADEMPIERE.M_PRODUCT.VERSIONNO](../../../source/tables/adempiere.m_product.md) | `bronze."versionno"` |
| `M_ATTRIBUTESET_ID` | `bigint` |  | relationships → ADEMPIERE__M_ATTRIBUTESET."M_ATTRIBUTESET_ID" | [ADEMPIERE.M_PRODUCT.M_ATTRIBUTESET_ID](../../../source/tables/adempiere.m_product.md) | `bronze."m_attributeset_id"` |
| `M_ATTRIBUTESETINSTANCE_ID` | `bigint` |  | relationships → ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID" | [ADEMPIERE.M_PRODUCT.M_ATTRIBUTESETINSTANCE_ID](../../../source/tables/adempiere.m_product.md) | `bronze."m_attributesetinstance_id"` |
| `DOWNLOADURL` | `varchar` |  |  | [ADEMPIERE.M_PRODUCT.DOWNLOADURL](../../../source/tables/adempiere.m_product.md) | `bronze."downloadurl"` |
| `M_FREIGHTCATEGORY_ID` | `bigint` |  | relationships → ADEMPIERE__M_FREIGHTCATEGORY."M_FREIGHTCATEGORY_ID" | [ADEMPIERE.M_PRODUCT.M_FREIGHTCATEGORY_ID](../../../source/tables/adempiere.m_product.md) | `bronze."m_freightcategory_id"` |
| `M_LOCATOR_ID` | `bigint` |  | relationships → ADEMPIERE__M_LOCATOR."M_LOCATOR_ID" | [ADEMPIERE.M_PRODUCT.M_LOCATOR_ID](../../../source/tables/adempiere.m_product.md) | `bronze."m_locator_id"` |
| `GUARANTEEDAYSMIN` | `bigint` |  |  | [ADEMPIERE.M_PRODUCT.GUARANTEEDAYSMIN](../../../source/tables/adempiere.m_product.md) | `bronze."guaranteedaysmin"` |
| `ISWEBSTOREFEATURED` | `boolean` |  | not_null | [ADEMPIERE.M_PRODUCT.ISWEBSTOREFEATURED](../../../source/tables/adempiere.m_product.md) | `CASE bronze."iswebstorefeatured" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISSELFSERVICE` | `boolean` |  | not_null | [ADEMPIERE.M_PRODUCT.ISSELFSERVICE](../../../source/tables/adempiere.m_product.md) | `CASE bronze."isselfservice" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `C_SUBSCRIPTIONTYPE_ID` | `bigint` |  | relationships → ADEMPIERE__C_SUBSCRIPTIONTYPE."C_SUBSCRIPTIONTYPE_ID" | [ADEMPIERE.M_PRODUCT.C_SUBSCRIPTIONTYPE_ID](../../../source/tables/adempiere.m_product.md) | `bronze."c_subscriptiontype_id"` |
| `ISDROPSHIP` | `boolean` |  | not_null | [ADEMPIERE.M_PRODUCT.ISDROPSHIP](../../../source/tables/adempiere.m_product.md) | `CASE bronze."isdropship" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISEXCLUDEAUTODELIVERY` | `boolean` |  | not_null | [ADEMPIERE.M_PRODUCT.ISEXCLUDEAUTODELIVERY](../../../source/tables/adempiere.m_product.md) | `CASE bronze."isexcludeautodelivery" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `GROUP1` | `varchar` |  |  | [ADEMPIERE.M_PRODUCT.GROUP1](../../../source/tables/adempiere.m_product.md) | `bronze."group1"` |
| `GROUP2` | `varchar` |  |  | [ADEMPIERE.M_PRODUCT.GROUP2](../../../source/tables/adempiere.m_product.md) | `bronze."group2"` |
| `ISTOFORMULE` | `boolean` |  |  | [ADEMPIERE.M_PRODUCT.ISTOFORMULE](../../../source/tables/adempiere.m_product.md) | `CASE bronze."istoformule" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `LOWLEVEL` | `bigint` |  | not_null | [ADEMPIERE.M_PRODUCT.LOWLEVEL](../../../source/tables/adempiere.m_product.md) | `bronze."lowlevel"` |
| `UNITSPERPACK` | `bigint` |  | not_null | [ADEMPIERE.M_PRODUCT.UNITSPERPACK](../../../source/tables/adempiere.m_product.md) | `bronze."unitsperpack"` |
| `DISCONTINUEDAT` | `timestamp(6)` |  |  | [ADEMPIERE.M_PRODUCT.DISCONTINUEDAT](../../../source/tables/adempiere.m_product.md) | `bronze."discontinuedat"` |
| `COPYFROM` | `varchar` |  |  | [ADEMPIERE.M_PRODUCT.COPYFROM](../../../source/tables/adempiere.m_product.md) | `bronze."copyfrom"` |
| `M_PRODUCT_UU` | `varchar` |  |  | [ADEMPIERE.M_PRODUCT.M_PRODUCT_UU](../../../source/tables/adempiere.m_product.md) | `bronze."m_product_uu"` |
| `M_PARTTYPE_ID` | `bigint` |  | relationships → ADEMPIERE__M_PARTTYPE."M_PARTTYPE_ID" | [ADEMPIERE.M_PRODUCT.M_PARTTYPE_ID](../../../source/tables/adempiere.m_product.md) | `bronze."m_parttype_id"` |
| `ISKANBAN` | `boolean` |  | not_null | [ADEMPIERE.M_PRODUCT.ISKANBAN](../../../source/tables/adempiere.m_product.md) | `CASE bronze."iskanban" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISMANUFACTURED` | `boolean` |  | not_null | [ADEMPIERE.M_PRODUCT.ISMANUFACTURED](../../../source/tables/adempiere.m_product.md) | `CASE bronze."ismanufactured" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISPHANTOM` | `boolean` |  |  | [ADEMPIERE.M_PRODUCT.ISPHANTOM](../../../source/tables/adempiere.m_product.md) | `CASE bronze."isphantom" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISOWNBOX` | `boolean` |  | not_null | [ADEMPIERE.M_PRODUCT.ISOWNBOX](../../../source/tables/adempiere.m_product.md) | `CASE bronze."isownbox" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CUSTOMSTARIFFNUMBER` | `varchar` |  |  | [ADEMPIERE.M_PRODUCT.CUSTOMSTARIFFNUMBER](../../../source/tables/adempiere.m_product.md) | `bronze."customstariffnumber"` |
| `ISAUTOPRODUCE` | `boolean` |  | not_null | [ADEMPIERE.M_PRODUCT.ISAUTOPRODUCE](../../../source/tables/adempiere.m_product.md) | `CASE bronze."isautoproduce" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `M_PRODUCT_ID` | unique | primary-key | the source's primary key | — |
| `M_PRODUCT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" | foreign-key | foreign key ADCLIENT_MPRODUCT | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | foreign-key | foreign key AD_ORG_MPRODUCT | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `VALUE` | not_null | not-null | the source column is NOT NULL | — |
| `NAME` | not_null | not-null | the source column is NOT NULL | — |
| `C_UOM_ID` | not_null | not-null | the source column is NOT NULL | — |
| `C_UOM_ID` | relationships → ADEMPIERE__C_UOM."C_UOM_ID" | foreign-key | foreign key CUOM_MPRODUCT | — |
| `SALESREP_ID` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | foreign-key | foreign key SALESREP_MPRODUCT | — |
| `ISSUMMARY` | not_null | not-null | the source column is NOT NULL | — |
| `ISSTOCKED` | not_null | not-null | the source column is NOT NULL | — |
| `ISPURCHASED` | not_null | not-null | the source column is NOT NULL | — |
| `ISSOLD` | not_null | not-null | the source column is NOT NULL | — |
| `ISBOM` | not_null | not-null | the source column is NOT NULL | — |
| `ISINVOICEPRINTDETAILS` | not_null | not-null | the source column is NOT NULL | — |
| `ISPICKLISTPRINTDETAILS` | not_null | not-null | the source column is NOT NULL | — |
| `ISVERIFIED` | not_null | not-null | the source column is NOT NULL | — |
| `C_REVENUERECOGNITION_ID` | relationships → ADEMPIERE__C_REVENUERECOGNITION."C_REVENUERECOGNITION_ID" | foreign-key | foreign key CREVRECOGNITION_MPRODUCT | — |
| `M_PRODUCT_CATEGORY_ID` | not_null | not-null | the source column is NOT NULL | — |
| `M_PRODUCT_CATEGORY_ID` | relationships → ADEMPIERE__M_PRODUCT_CATEGORY."M_PRODUCT_CATEGORY_ID" | foreign-key | foreign key MPRODUCT_MPRODUCTCATEGORY | — |
| `C_TAXCATEGORY_ID` | not_null | not-null | the source column is NOT NULL | — |
| `C_TAXCATEGORY_ID` | relationships → ADEMPIERE__C_TAXCATEGORY."C_TAXCATEGORY_ID" | foreign-key | foreign key CTAXCATEGORY_MPRODUCT | — |
| `S_RESOURCE_ID` | relationships → ADEMPIERE__S_RESOURCE."S_RESOURCE_ID" | foreign-key | foreign key SRESOURCE_MPRODUCT | — |
| `S_EXPENSETYPE_ID` | relationships → ADEMPIERE__S_EXPENSETYPE."S_EXPENSETYPE_ID" | foreign-key | foreign key SEXPENSETYPE_MPRODUCT | — |
| `PRODUCTTYPE` | not_null | not-null | the source column is NOT NULL | — |
| `PRODUCTTYPE` | accepted_values ['A', 'E', 'I', 'O', 'R', 'S'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `R_MAILTEXT_ID` | relationships → ADEMPIERE__R_MAILTEXT."R_MAILTEXT_ID" | foreign-key | foreign key RMAILTEXT_MPRODUCT | — |
| `M_ATTRIBUTESET_ID` | relationships → ADEMPIERE__M_ATTRIBUTESET."M_ATTRIBUTESET_ID" | foreign-key | foreign key MATTRIBUTESET_MPRODUCT | — |
| `M_ATTRIBUTESETINSTANCE_ID` | relationships → ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID" | foreign-key | foreign key MATTRSETINST_MPRODUCT | — |
| `M_FREIGHTCATEGORY_ID` | relationships → ADEMPIERE__M_FREIGHTCATEGORY."M_FREIGHTCATEGORY_ID" | foreign-key | foreign key MFREIGHTCATEGORY_MPRODUCT | — |
| `M_LOCATOR_ID` | relationships → ADEMPIERE__M_LOCATOR."M_LOCATOR_ID" | foreign-key | foreign key MLOCATOR_MPRODUCT | — |
| `ISWEBSTOREFEATURED` | not_null | not-null | the source column is NOT NULL | — |
| `ISSELFSERVICE` | not_null | not-null | the source column is NOT NULL | — |
| `C_SUBSCRIPTIONTYPE_ID` | relationships → ADEMPIERE__C_SUBSCRIPTIONTYPE."C_SUBSCRIPTIONTYPE_ID" | foreign-key | foreign key CSUBSCRIPTIONTYPE_MPRODUCT | — |
| `ISDROPSHIP` | not_null | not-null | the source column is NOT NULL | — |
| `ISEXCLUDEAUTODELIVERY` | not_null | not-null | the source column is NOT NULL | — |
| `LOWLEVEL` | not_null | not-null | the source column is NOT NULL | — |
| `UNITSPERPACK` | not_null | not-null | the source column is NOT NULL | — |
| `M_PARTTYPE_ID` | relationships → ADEMPIERE__M_PARTTYPE."M_PARTTYPE_ID" | foreign-key | foreign key MPARTTYPE_MPRODUCT | — |
| `ISKANBAN` | not_null | not-null | the source column is NOT NULL | — |
| `ISMANUFACTURED` | not_null | not-null | the source column is NOT NULL | — |
| `ISOWNBOX` | not_null | not-null | the source column is NOT NULL | — |
| `ISAUTOPRODUCE` | not_null | not-null | the source column is NOT NULL | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='M_PRODUCT') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'M_PRODUCT') }}
)

select
    "M_PRODUCT_ID",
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
    "DOCUMENTNOTE",
    "HELP",
    "UPC",
    "SKU",
    "C_UOM_ID",
    "SALESREP_ID",
    case "ISSUMMARY" when 'Y' then true when 'N' then false end as "ISSUMMARY",
    case "ISSTOCKED" when 'Y' then true when 'N' then false end as "ISSTOCKED",
    case "ISPURCHASED" when 'Y' then true when 'N' then false end as "ISPURCHASED",
    case "ISSOLD" when 'Y' then true when 'N' then false end as "ISSOLD",
    case "ISBOM" when 'Y' then true when 'N' then false end as "ISBOM",
    case "ISINVOICEPRINTDETAILS" when 'Y' then true when 'N' then false end as "ISINVOICEPRINTDETAILS",
    case "ISPICKLISTPRINTDETAILS" when 'Y' then true when 'N' then false end as "ISPICKLISTPRINTDETAILS",
    case "ISVERIFIED" when 'Y' then true when 'N' then false end as "ISVERIFIED",
    "C_REVENUERECOGNITION_ID",
    "M_PRODUCT_CATEGORY_ID",
    "CLASSIFICATION",
    "VOLUME",
    "WEIGHT",
    "SHELFWIDTH",
    "SHELFHEIGHT",
    "SHELFDEPTH",
    "UNITSPERPALLET",
    "C_TAXCATEGORY_ID",
    "S_RESOURCE_ID",
    case "DISCONTINUED" when 'Y' then true when 'N' then false end as "DISCONTINUED",
    "DISCONTINUEDBY",
    case "PROCESSING" when 'Y' then true when 'N' then false end as "PROCESSING",
    "S_EXPENSETYPE_ID",
    "PRODUCTTYPE",
    "IMAGEURL",
    "DESCRIPTIONURL",
    "GUARANTEEDAYS",
    "R_MAILTEXT_ID",
    "VERSIONNO",
    "M_ATTRIBUTESET_ID",
    "M_ATTRIBUTESETINSTANCE_ID",
    "DOWNLOADURL",
    "M_FREIGHTCATEGORY_ID",
    "M_LOCATOR_ID",
    "GUARANTEEDAYSMIN",
    case "ISWEBSTOREFEATURED" when 'Y' then true when 'N' then false end as "ISWEBSTOREFEATURED",
    case "ISSELFSERVICE" when 'Y' then true when 'N' then false end as "ISSELFSERVICE",
    "C_SUBSCRIPTIONTYPE_ID",
    case "ISDROPSHIP" when 'Y' then true when 'N' then false end as "ISDROPSHIP",
    case "ISEXCLUDEAUTODELIVERY" when 'Y' then true when 'N' then false end as "ISEXCLUDEAUTODELIVERY",
    "GROUP1",
    "GROUP2",
    case "ISTOFORMULE" when 'Y' then true when 'N' then false end as "ISTOFORMULE",
    "LOWLEVEL",
    "UNITSPERPACK",
    "DISCONTINUEDAT",
    "COPYFROM",
    "M_PRODUCT_UU",
    "M_PARTTYPE_ID",
    case "ISKANBAN" when 'Y' then true when 'N' then false end as "ISKANBAN",
    case "ISMANUFACTURED" when 'Y' then true when 'N' then false end as "ISMANUFACTURED",
    case "ISPHANTOM" when 'Y' then true when 'N' then false end as "ISPHANTOM",
    case "ISOWNBOX" when 'Y' then true when 'N' then false end as "ISOWNBOX",
    "CUSTOMSTARIFFNUMBER",
    case "ISAUTOPRODUCE" when 'Y' then true when 'N' then false end as "ISAUTOPRODUCE",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from bronze
```
