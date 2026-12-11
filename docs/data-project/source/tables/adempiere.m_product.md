---
title: "ADEMPIERE.M_PRODUCT"
order: 773
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.0f9d84
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.M_PRODUCT

<!-- ekos:manual id="source-adempiere.m_product" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `M_PRODUCT_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_CLIENT.AD_CLIENT_ID](../../source/tables/adempiere.ad_client.md) |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_ORG.AD_ORG_ID](../../source/tables/adempiere.ad_org.md) |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `VALUE` | `VARCHAR2(510 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 10 | `NAME` | `VARCHAR2(255 CHAR)` | NOT NULL | yes |  |  |  |  |  |
| 11 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 12 | `DOCUMENTNOTE` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  | Order/Invoice/.. additional note |
| 13 | `HELP` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 14 | `UPC` | `VARCHAR2(30 CHAR)` | null |  |  |  |  |  |  |
| 15 | `SKU` | `VARCHAR2(30 CHAR)` | null |  |  |  |  |  |  |
| 16 | `C_UOM_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.C_UOM.C_UOM_ID](../../source/tables/adempiere.c_uom.md) |  |  |  |
| 17 | `SALESREP_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.AD_USER.AD_USER_ID](../../source/tables/adempiere.ad_user.md) |  |  |  |
| 18 | `ISSUMMARY` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 19 | `ISSTOCKED` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 20 | `ISPURCHASED` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 21 | `ISSOLD` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 22 | `ISBOM` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 23 | `ISINVOICEPRINTDETAILS` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 24 | `ISPICKLISTPRINTDETAILS` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 25 | `ISVERIFIED` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 26 | `C_REVENUERECOGNITION_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.C_REVENUERECOGNITION.C_REVENUERECOGNITION_ID](../../source/tables/adempiere.c_revenuerecognition.md) |  |  |  |
| 27 | `M_PRODUCT_CATEGORY_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.M_PRODUCT_CATEGORY.M_PRODUCT_CATEGORY_ID](../../source/tables/adempiere.m_product_category.md) |  |  |  |
| 28 | `CLASSIFICATION` | `VARCHAR2(12 CHAR)` | null | yes |  |  |  |  | ABC Classification |
| 29 | `VOLUME` | `NUMBER` | null | yes |  |  |  |  |  |
| 30 | `WEIGHT` | `NUMBER` | null | yes |  |  |  |  |  |
| 31 | `SHELFWIDTH` | `NUMBER(10,0)` | null |  |  |  |  |  |  |
| 32 | `SHELFHEIGHT` | `NUMBER` | null | yes |  |  |  |  |  |
| 33 | `SHELFDEPTH` | `NUMBER(10,0)` | null |  |  |  |  |  |  |
| 34 | `UNITSPERPALLET` | `NUMBER` | null | yes |  |  |  |  |  |
| 35 | `C_TAXCATEGORY_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.C_TAXCATEGORY.C_TAXCATEGORY_ID](../../source/tables/adempiere.c_taxcategory.md) |  |  |  |
| 36 | `S_RESOURCE_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.S_RESOURCE.S_RESOURCE_ID](../../source/tables/adempiere.s_resource.md) |  |  |  |
| 37 | `DISCONTINUED` | `CHAR(1)` | null | yes |  |  |  |  |  |
| 38 | `DISCONTINUEDBY` | `DATE` | null |  |  |  |  |  |  |
| 39 | `PROCESSING` | `CHAR(1)` | null |  |  |  |  |  |  |
| 40 | `S_EXPENSETYPE_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.S_EXPENSETYPE.S_EXPENSETYPE_ID](../../source/tables/adempiere.s_expensetype.md) |  |  |  |
| 41 | `PRODUCTTYPE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 42 | `IMAGEURL` | `VARCHAR2(120 CHAR)` | null |  |  |  |  |  |  |
| 43 | `DESCRIPTIONURL` | `VARCHAR2(120 CHAR)` | null |  |  |  |  |  |  |
| 44 | `GUARANTEEDAYS` | `NUMBER(10,0)` | null |  |  |  |  |  |  |
| 45 | `R_MAILTEXT_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.R_MAILTEXT.R_MAILTEXT_ID](../../source/tables/adempiere.r_mailtext.md) |  |  |  |
| 46 | `VERSIONNO` | `VARCHAR2(20 CHAR)` | null |  |  |  |  |  |  |
| 47 | `M_ATTRIBUTESET_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.M_ATTRIBUTESET.M_ATTRIBUTESET_ID](../../source/tables/adempiere.m_attributeset.md) |  |  |  |
| 48 | `M_ATTRIBUTESETINSTANCE_ID` | `NUMBER(10,0)` | null | yes |  | [ADEMPIERE.M_ATTRIBUTESETINSTANCE.M_ATTRIBUTESETINSTANCE_ID](../../source/tables/adempiere.m_attributesetinstance.md) |  |  |  |
| 49 | `DOWNLOADURL` | `VARCHAR2(120 CHAR)` | null |  |  |  |  |  |  |
| 50 | `M_FREIGHTCATEGORY_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.M_FREIGHTCATEGORY.M_FREIGHTCATEGORY_ID](../../source/tables/adempiere.m_freightcategory.md) |  |  |  |
| 51 | `M_LOCATOR_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.M_LOCATOR.M_LOCATOR_ID](../../source/tables/adempiere.m_locator.md) |  |  |  |
| 52 | `GUARANTEEDAYSMIN` | `NUMBER(10,0)` | null |  |  |  |  |  |  |
| 53 | `ISWEBSTOREFEATURED` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 54 | `ISSELFSERVICE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 55 | `C_SUBSCRIPTIONTYPE_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.C_SUBSCRIPTIONTYPE.C_SUBSCRIPTIONTYPE_ID](../../source/tables/adempiere.c_subscriptiontype.md) |  |  |  |
| 56 | `ISDROPSHIP` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 57 | `ISEXCLUDEAUTODELIVERY` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 58 | `GROUP1` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 59 | `GROUP2` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 60 | `ISTOFORMULE` | `CHAR(1)` | null |  |  |  |  |  |  |
| 61 | `LOWLEVEL` | `NUMBER(10,0)` | NOT NULL | yes |  |  |  |  |  |
| 62 | `UNITSPERPACK` | `NUMBER(10,0)` | NOT NULL | yes |  |  |  |  |  |
| 63 | `DISCONTINUEDAT` | `DATE` | null | yes |  |  |  |  |  |
| 64 | `COPYFROM` | `CHAR(1)` | null | yes |  |  |  |  |  |
| 65 | `M_PRODUCT_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |
| 66 | `M_PARTTYPE_ID` | `NUMBER(10,0)` | null | yes |  | [ADEMPIERE.M_PARTTYPE.M_PARTTYPE_ID](../../source/tables/adempiere.m_parttype.md) |  |  |  |
| 67 | `ISKANBAN` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 68 | `ISMANUFACTURED` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 69 | `ISPHANTOM` | `CHAR(1)` | null | yes |  |  |  |  |  |
| 70 | `ISOWNBOX` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 71 | `CUSTOMSTARIFFNUMBER` | `VARCHAR2(20 CHAR)` | null | yes |  |  |  |  |  |
| 72 | `ISAUTOPRODUCE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_CLIENT](../../source/tables/adempiere.ad_client.md) | AD_CLIENT_ID → AD_CLIENT_ID | ADCLIENT_MPRODUCT |
| → references | [ADEMPIERE.AD_ORG](../../source/tables/adempiere.ad_org.md) | AD_ORG_ID → AD_ORG_ID | AD_ORG_MPRODUCT |
| → references | [ADEMPIERE.C_REVENUERECOGNITION](../../source/tables/adempiere.c_revenuerecognition.md) | C_REVENUERECOGNITION_ID → C_REVENUERECOGNITION_ID | CREVRECOGNITION_MPRODUCT |
| → references | [ADEMPIERE.C_SUBSCRIPTIONTYPE](../../source/tables/adempiere.c_subscriptiontype.md) | C_SUBSCRIPTIONTYPE_ID → C_SUBSCRIPTIONTYPE_ID | CSUBSCRIPTIONTYPE_MPRODUCT |
| → references | [ADEMPIERE.C_TAXCATEGORY](../../source/tables/adempiere.c_taxcategory.md) | C_TAXCATEGORY_ID → C_TAXCATEGORY_ID | CTAXCATEGORY_MPRODUCT |
| → references | [ADEMPIERE.C_UOM](../../source/tables/adempiere.c_uom.md) | C_UOM_ID → C_UOM_ID | CUOM_MPRODUCT |
| → references | [ADEMPIERE.M_ATTRIBUTESET](../../source/tables/adempiere.m_attributeset.md) | M_ATTRIBUTESET_ID → M_ATTRIBUTESET_ID | MATTRIBUTESET_MPRODUCT |
| → references | [ADEMPIERE.M_ATTRIBUTESETINSTANCE](../../source/tables/adempiere.m_attributesetinstance.md) | M_ATTRIBUTESETINSTANCE_ID → M_ATTRIBUTESETINSTANCE_ID | MATTRSETINST_MPRODUCT |
| → references | [ADEMPIERE.M_FREIGHTCATEGORY](../../source/tables/adempiere.m_freightcategory.md) | M_FREIGHTCATEGORY_ID → M_FREIGHTCATEGORY_ID | MFREIGHTCATEGORY_MPRODUCT |
| → references | [ADEMPIERE.M_LOCATOR](../../source/tables/adempiere.m_locator.md) | M_LOCATOR_ID → M_LOCATOR_ID | MLOCATOR_MPRODUCT |
| → references | [ADEMPIERE.M_PARTTYPE](../../source/tables/adempiere.m_parttype.md) | M_PARTTYPE_ID → M_PARTTYPE_ID | MPARTTYPE_MPRODUCT |
| → references | [ADEMPIERE.M_PRODUCT_CATEGORY](../../source/tables/adempiere.m_product_category.md) | M_PRODUCT_CATEGORY_ID → M_PRODUCT_CATEGORY_ID | MPRODUCT_MPRODUCTCATEGORY |
| → references | [ADEMPIERE.R_MAILTEXT](../../source/tables/adempiere.r_mailtext.md) | R_MAILTEXT_ID → R_MAILTEXT_ID | RMAILTEXT_MPRODUCT |
| → references | [ADEMPIERE.AD_USER](../../source/tables/adempiere.ad_user.md) | SALESREP_ID → AD_USER_ID | SALESREP_MPRODUCT |
| → references | [ADEMPIERE.S_EXPENSETYPE](../../source/tables/adempiere.s_expensetype.md) | S_EXPENSETYPE_ID → S_EXPENSETYPE_ID | SEXPENSETYPE_MPRODUCT |
| → references | [ADEMPIERE.S_RESOURCE](../../source/tables/adempiere.s_resource.md) | S_RESOURCE_ID → S_RESOURCE_ID | SRESOURCE_MPRODUCT |
| ← referenced by | [ADEMPIERE.AD_CLIENTINFO](../../source/tables/adempiere.ad_clientinfo.md) | M_PRODUCTFREIGHT_ID → M_PRODUCT_ID | MPRODUCTFREIGHT_ADCLIENTINFO |
| ← referenced by | [ADEMPIERE.A_ASSET](../../source/tables/adempiere.a_asset.md) | M_PRODUCT_ID → M_PRODUCT_ID | MPRODUCT_AASSET |
| ← referenced by | [ADEMPIERE.A_ASSET_ADDITION](../../source/tables/adempiere.a_asset_addition.md) | M_PRODUCT_ID → M_PRODUCT_ID | MPRODUCT_AASSETADDITION |
| ← referenced by | [ADEMPIERE.A_ASSET_PRODUCT](../../source/tables/adempiere.a_asset_product.md) | M_PRODUCT_ID → M_PRODUCT_ID | MPRODUCT_AASSETPRODUCT |
| ← referenced by | [ADEMPIERE.A_REGISTRATION](../../source/tables/adempiere.a_registration.md) | M_PRODUCT_ID → M_PRODUCT_ID | MPRODUCT_AREGISTRATION |
| ← referenced by | [ADEMPIERE.A_REGISTRATIONPRODUCT](../../source/tables/adempiere.a_registrationproduct.md) | M_PRODUCT_ID → M_PRODUCT_ID | MPRODUCT_AREGPRODUCT |
| ← referenced by | [ADEMPIERE.B_TOPICTYPE](../../source/tables/adempiere.b_topictype.md) | M_PRODUCT_ID → M_PRODUCT_ID | MPRODUCT_BTOPICTYPE |
| ← referenced by | [ADEMPIERE.B_TOPICTYPE](../../source/tables/adempiere.b_topictype.md) | M_PRODUCTMEMBER_ID → M_PRODUCT_ID | MPRODUCT_BTOPICTYPEMEMBER |
| ← referenced by | [ADEMPIERE.C_ACCTSCHEMA_ELEMENT](../../source/tables/adempiere.c_acctschema_element.md) | M_PRODUCT_ID → M_PRODUCT_ID | MPRODUCT_CASCHEMAELEMENT |
| ← referenced by | [ADEMPIERE.C_BPARTNER_PRODUCT](../../source/tables/adempiere.c_bpartner_product.md) | M_PRODUCT_ID → M_PRODUCT_ID | MPRODUCT_CBPPRODUCT |
| ← referenced by | [ADEMPIERE.C_CASHPLANLINE](../../source/tables/adempiere.c_cashplanline.md) | M_PRODUCT_ID → M_PRODUCT_ID | MPRODUCT_CCASHPLANLINE |
| ← referenced by | [ADEMPIERE.C_COMMISSION](../../source/tables/adempiere.c_commission.md) | M_PRODUCT_ID → M_PRODUCT_ID | MPRODUCT_CCOMMISSION |
| ← referenced by | [ADEMPIERE.C_COMMISSIONLINE](../../source/tables/adempiere.c_commissionline.md) | M_PRODUCT_ID → M_PRODUCT_ID | MPRODUCT_CCOMMISSIONLINE |
| ← referenced by | [ADEMPIERE.C_INVOICELINE](../../source/tables/adempiere.c_invoiceline.md) | M_PRODUCT_ID → M_PRODUCT_ID | MPRODUCT_CINVOICELINE |
| ← referenced by | [ADEMPIERE.C_LANDEDCOST](../../source/tables/adempiere.c_landedcost.md) | M_PRODUCT_ID → M_PRODUCT_ID | MPRODUCT_CLANDEDCOST |
| ← referenced by | [ADEMPIERE.C_LANDEDCOSTALLOCATION](../../source/tables/adempiere.c_landedcostallocation.md) | M_PRODUCT_ID → M_PRODUCT_ID | MPRODUCT_CLANDEDCOSTALLOC |
| ← referenced by | [ADEMPIERE.C_ORDERLINE](../../source/tables/adempiere.c_orderline.md) | M_PRODUCT_ID → M_PRODUCT_ID | MPRODUCT_CORDERLINE |
| ← referenced by | [ADEMPIERE.C_PHASE](../../source/tables/adempiere.c_phase.md) | M_PRODUCT_ID → M_PRODUCT_ID | MPRODUCT_CPHASE |
| ← referenced by | [ADEMPIERE.C_POSKEY](../../source/tables/adempiere.c_poskey.md) | M_PRODUCT_ID → M_PRODUCT_ID | MPRODUCT_CPOSKEY |
| ← referenced by | [ADEMPIERE.C_PROJECTISSUE](../../source/tables/adempiere.c_projectissue.md) | M_PRODUCT_ID → M_PRODUCT_ID | MPRODUCT_CPROJECTISSUE |
| ← referenced by | [ADEMPIERE.C_PROJECTLINE](../../source/tables/adempiere.c_projectline.md) | M_PRODUCT_ID → M_PRODUCT_ID | MPRODUCT_CPROJECTLINE |
| ← referenced by | [ADEMPIERE.C_PROJECTPHASE](../../source/tables/adempiere.c_projectphase.md) | M_PRODUCT_ID → M_PRODUCT_ID | MPRODUCT_CPROJECTPHASE |
| ← referenced by | [ADEMPIERE.C_PROJECTTASK](../../source/tables/adempiere.c_projecttask.md) | M_PRODUCT_ID → M_PRODUCT_ID | MPRODUCT_CPROJECTTASK |
| ← referenced by | [ADEMPIERE.C_RFQLINE](../../source/tables/adempiere.c_rfqline.md) | M_PRODUCT_ID → M_PRODUCT_ID | MPRODUCT_CRFQLINE |
| ← referenced by | [ADEMPIERE.C_RFQ_TOPICSUBSCRIBERONLY](../../source/tables/adempiere.c_rfq_topicsubscriberonly.md) | M_PRODUCT_ID → M_PRODUCT_ID | MPRODUCT_CRFQTSUBONLY |
| ← referenced by | [ADEMPIERE.C_SERVICELEVEL](../../source/tables/adempiere.c_servicelevel.md) | M_PRODUCT_ID → M_PRODUCT_ID | MPRODUCT_CSERVICELEVEL |
| ← referenced by | [ADEMPIERE.C_SUBSCRIPTION](../../source/tables/adempiere.c_subscription.md) | M_PRODUCT_ID → M_PRODUCT_ID | MPRODUCT_CSUBSCRIPTION |
| ← referenced by | [ADEMPIERE.C_TASK](../../source/tables/adempiere.c_task.md) | M_PRODUCT_ID → M_PRODUCT_ID | MPRODUCT_CTASK |
| ← referenced by | [ADEMPIERE.C_TAXDEFINITION](../../source/tables/adempiere.c_taxdefinition.md) | M_PRODUCT_ID → M_PRODUCT_ID | MPRODUCT_CTAXDEFINITION |
| ← referenced by | [ADEMPIERE.C_UOM_CONVERSION](../../source/tables/adempiere.c_uom_conversion.md) | M_PRODUCT_ID → M_PRODUCT_ID | MPRODUCT_CUOMCONVERSION |
| ← referenced by | [ADEMPIERE.C_VALIDCOMBINATION](../../source/tables/adempiere.c_validcombination.md) | M_PRODUCT_ID → M_PRODUCT_ID | MPRODUCT_VC |
| ← referenced by | [ADEMPIERE.DD_ORDERLINE](../../source/tables/adempiere.dd_orderline.md) | M_PRODUCT_ID → M_PRODUCT_ID | MPRODUCT_DDORDERLINE |
| ← referenced by | [ADEMPIERE.FACT_ACCT](../../source/tables/adempiere.fact_acct.md) | M_PRODUCT_ID → M_PRODUCT_ID | M_PRODUCT_FACT_ACCT |
| ← referenced by | [ADEMPIERE.FACT_ACCT_SUMMARY](../../source/tables/adempiere.fact_acct_summary.md) | M_PRODUCT_ID → M_PRODUCT_ID | MPRODUCT_FACTACCTSUMMARY |
| ← referenced by | [ADEMPIERE.GL_DISTRIBUTION](../../source/tables/adempiere.gl_distribution.md) | M_PRODUCT_ID → M_PRODUCT_ID | MPRODUCT_GLDIST |
| ← referenced by | [ADEMPIERE.GL_DISTRIBUTIONLINE](../../source/tables/adempiere.gl_distributionline.md) | M_PRODUCT_ID → M_PRODUCT_ID | MPRODUCT_GLDISTLINE |
| ← referenced by | [ADEMPIERE.GL_JOURNALLINE](../../source/tables/adempiere.gl_journalline.md) | M_PRODUCT_ID → M_PRODUCT_ID | MPRODUCT_GLJOURNALLINE |
| ← referenced by | [ADEMPIERE.M_BOM](../../source/tables/adempiere.m_bom.md) | M_PRODUCT_ID → M_PRODUCT_ID | MPRODUCT_MBOM |
| ← referenced by | [ADEMPIERE.M_BOMALTERNATIVE](../../source/tables/adempiere.m_bomalternative.md) | M_PRODUCT_ID → M_PRODUCT_ID | MPRODUCT_MBOMALTERNATIVE |
| ← referenced by | [ADEMPIERE.M_BOMPRODUCT](../../source/tables/adempiere.m_bomproduct.md) | M_PRODUCTBOM_ID → M_PRODUCT_ID | MPRODUCT_MBOMPRODUCT |
| ← referenced by | [ADEMPIERE.M_BP_PRICE](../../source/tables/adempiere.m_bp_price.md) | M_PRODUCT_ID → M_PRODUCT_ID | MPRODUCT_MBPPRICE |
| ← referenced by | [ADEMPIERE.M_COMMODITYSHIPMENT](../../source/tables/adempiere.m_commodityshipment.md) | M_PRODUCT_ID → M_PRODUCT_ID | MPRODUCT_MCOMMODITYSHIPMENT |
| ← referenced by | [ADEMPIERE.M_COST](../../source/tables/adempiere.m_cost.md) | M_PRODUCT_ID → M_PRODUCT_ID | MPRODUCT_MCOST |
| ← referenced by | [ADEMPIERE.M_COSTDETAIL](../../source/tables/adempiere.m_costdetail.md) | M_PRODUCT_ID → M_PRODUCT_ID | MPRODUCT_MCOSTDETAIL |
| ← referenced by | [ADEMPIERE.M_COSTHISTORY](../../source/tables/adempiere.m_costhistory.md) | M_PRODUCT_ID → M_PRODUCT_ID | MPRODUCT_MCOSTHISTORY |
| ← referenced by | [ADEMPIERE.M_COSTQUEUE](../../source/tables/adempiere.m_costqueue.md) | M_PRODUCT_ID → M_PRODUCT_ID | MPRODUCT_MCOSTQUEUE |
| ← referenced by | [ADEMPIERE.M_DEMANDLINE](../../source/tables/adempiere.m_demandline.md) | M_PRODUCT_ID → M_PRODUCT_ID | MPRODUCT_MDEMANDLINE |
| ← referenced by | [ADEMPIERE.M_DISCOUNTSCHEMABREAK](../../source/tables/adempiere.m_discountschemabreak.md) | M_PRODUCT_ID → M_PRODUCT_ID | MPRODUCT_MDISCOUNTSBREAK |
| ← referenced by | [ADEMPIERE.M_DISCOUNTSCHEMALINE](../../source/tables/adempiere.m_discountschemaline.md) | M_PRODUCT_ID → M_PRODUCT_ID | MPRODUCT_MDISCOUNTSLINE |
| ← referenced by | [ADEMPIERE.M_DISTRIBUTIONRUNLINE](../../source/tables/adempiere.m_distributionrunline.md) | M_PRODUCT_ID → M_PRODUCT_ID | MPRODUCT_MDISTRIBUTIONRUN |
| ← referenced by | [ADEMPIERE.M_EDI](../../source/tables/adempiere.m_edi.md) | M_PRODUCT_ID → M_PRODUCT_ID | MPRODUCT_MEDI |
| ← referenced by | [ADEMPIERE.M_FORECASTLINE](../../source/tables/adempiere.m_forecastline.md) | M_PRODUCT_ID → M_PRODUCT_ID | MPRODUCT_MFORECASTLINE |
| ← referenced by | [ADEMPIERE.M_INOUTLINE](../../source/tables/adempiere.m_inoutline.md) | M_PRODUCT_ID → M_PRODUCT_ID | MPRODUCT_MINOUTLINE |
| ← referenced by | [ADEMPIERE.M_INVENTORYLINE](../../source/tables/adempiere.m_inventoryline.md) | M_PRODUCT_ID → M_PRODUCT_ID | MPRODUCT_MINVENTORYLINE |
| ← referenced by | [ADEMPIERE.M_LOT](../../source/tables/adempiere.m_lot.md) | M_PRODUCT_ID → M_PRODUCT_ID | MPRODUCT_MLOT |
| ← referenced by | [ADEMPIERE.M_MATCHINV](../../source/tables/adempiere.m_matchinv.md) | M_PRODUCT_ID → M_PRODUCT_ID | MPRODUCT_MMATCHINV |
| ← referenced by | [ADEMPIERE.M_MATCHPO](../../source/tables/adempiere.m_matchpo.md) | M_PRODUCT_ID → M_PRODUCT_ID | MPRODUCT_MMATCHPO |
| ← referenced by | [ADEMPIERE.M_MOVEMENTLINE](../../source/tables/adempiere.m_movementline.md) | M_PRODUCT_ID → M_PRODUCT_ID | MPRODUCT_MMOVEMENTLINE |
| ← referenced by | [ADEMPIERE.M_PACKAGELINE](../../source/tables/adempiere.m_packageline.md) | M_PRODUCT_ID → M_PRODUCT_ID | MPRODUCT_MPACKAGELINE |
| ← referenced by | [ADEMPIERE.M_PRODUCTDOWNLOAD](../../source/tables/adempiere.m_productdownload.md) | M_PRODUCT_ID → M_PRODUCT_ID | MPRODUCT_MPRODUCTDOWNLOAD |
| ← referenced by | [ADEMPIERE.M_PRODUCTION](../../source/tables/adempiere.m_production.md) | M_PRODUCT_ID → M_PRODUCT_ID | MPRODUCT_MPRODUCTION |
| ← referenced by | [ADEMPIERE.M_PRODUCTIONLINE](../../source/tables/adempiere.m_productionline.md) | M_PRODUCT_ID → M_PRODUCT_ID | MPRODUCT_MPRODUCTIONLINE |
| ← referenced by | [ADEMPIERE.M_PRODUCTIONPLAN](../../source/tables/adempiere.m_productionplan.md) | M_PRODUCT_ID → M_PRODUCT_ID | MPRODUCT_MPRODUCTIONPLAN |
| ← referenced by | [ADEMPIERE.M_PRODUCTOPERATION](../../source/tables/adempiere.m_productoperation.md) | M_PRODUCT_ID → M_PRODUCT_ID | MPRODUCT_MPRODUCTOPERATION |
| ← referenced by | [ADEMPIERE.M_PRODUCTPRICE](../../source/tables/adempiere.m_productprice.md) | M_PRODUCT_ID → M_PRODUCT_ID | MPRODUCT_MPRODUCTPRICE |
| ← referenced by | [ADEMPIERE.M_PRODUCTPRICEVENDORBREAK](../../source/tables/adempiere.m_productpricevendorbreak.md) | M_PRODUCT_ID → M_PRODUCT_ID | MPRODUCT_MPRODUCTPRICEVENDORBR |
| ← referenced by | [ADEMPIERE.M_PRODUCT_ACCT](../../source/tables/adempiere.m_product_acct.md) | M_PRODUCT_ID → M_PRODUCT_ID | M_PRODUCT_M_PRODUCT_ACCT |
| ← referenced by | [ADEMPIERE.M_PRODUCT_BOM_OLD](../../source/tables/adempiere.m_product_bom_old.md) | M_PRODUCTBOM_ID → M_PRODUCT_ID | MPRODUCT_BOMPRODUCT |
| ← referenced by | [ADEMPIERE.M_PRODUCT_BOM_OLD](../../source/tables/adempiere.m_product_bom_old.md) | M_PRODUCT_ID → M_PRODUCT_ID | MPRODUCT_MPRODUCTBOM |
| ← referenced by | [ADEMPIERE.M_PRODUCT_PO](../../source/tables/adempiere.m_product_po.md) | M_PRODUCT_ID → M_PRODUCT_ID | M_PRODUCT_PRODUCTPO |
| ← referenced by | [ADEMPIERE.M_PRODUCT_QUALITYTEST](../../source/tables/adempiere.m_product_qualitytest.md) | M_PRODUCT_ID → M_PRODUCT_ID | MPRODUCT_MPRODUCTQUALITYTEST |
| ← referenced by | [ADEMPIERE.M_PRODUCT_TRL](../../source/tables/adempiere.m_product_trl.md) | M_PRODUCT_ID → M_PRODUCT_ID | MPRODUCT_MPRODUCTTRL |
| ← referenced by | [ADEMPIERE.M_PROMOTIONGROUPLINE](../../source/tables/adempiere.m_promotiongroupline.md) | M_PRODUCT_ID → M_PRODUCT_ID | MPRODUCT_MPROMOTIONGROUPLINE |
| ← referenced by | [ADEMPIERE.M_RELATEDPRODUCT](../../source/tables/adempiere.m_relatedproduct.md) | RELATEDPRODUCT_ID → M_PRODUCT_ID | MPRODUCT_MRELATEDPRODUCT |
| ← referenced by | [ADEMPIERE.M_RELATEDPRODUCT](../../source/tables/adempiere.m_relatedproduct.md) | M_PRODUCT_ID → M_PRODUCT_ID | MPRODUCT_MRELATED_PRODUCT |
| ← referenced by | [ADEMPIERE.M_REPLENISH](../../source/tables/adempiere.m_replenish.md) | M_PRODUCT_ID → M_PRODUCT_ID | M_PRODUCT_REPLENISH |
| ← referenced by | [ADEMPIERE.M_REQUISITIONLINE](../../source/tables/adempiere.m_requisitionline.md) | M_PRODUCT_ID → M_PRODUCT_ID | MPRODUCT_MREQUISITIONLINE |
| ← referenced by | [ADEMPIERE.M_RMALINE](../../source/tables/adempiere.m_rmaline.md) | M_PRODUCT_ID → M_PRODUCT_ID | MPRODUCT_MRMALINE |
| ← referenced by | [ADEMPIERE.M_STORAGEONHAND](../../source/tables/adempiere.m_storageonhand.md) | M_PRODUCT_ID → M_PRODUCT_ID | MPRODUCT_MSTORAGEONHAND |
| ← referenced by | [ADEMPIERE.M_STORAGERESERVATION](../../source/tables/adempiere.m_storagereservation.md) | M_PRODUCT_ID → M_PRODUCT_ID | MPRODUCT_MSTORAGERESERVATION |
| ← referenced by | [ADEMPIERE.M_SUBSTITUTE](../../source/tables/adempiere.m_substitute.md) | M_PRODUCT_ID → M_PRODUCT_ID | MPRODUCT_SUBSTITUTE |
| ← referenced by | [ADEMPIERE.M_SUBSTITUTE](../../source/tables/adempiere.m_substitute.md) | SUBSTITUTE_ID → M_PRODUCT_ID | MPRODUCT_SUBSTITUTESUB |
| ← referenced by | [ADEMPIERE.M_TRANSACTION](../../source/tables/adempiere.m_transaction.md) | M_PRODUCT_ID → M_PRODUCT_ID | MPRODUCT_MINVENTORYCOUNT |
| ← referenced by | [ADEMPIERE.M_TRANSACTIONALLOCATION](../../source/tables/adempiere.m_transactionallocation.md) | M_PRODUCT_ID → M_PRODUCT_ID | MPRODUCT_MTRXALLOC |
| ← referenced by | [ADEMPIERE.PA_GOALRESTRICTION](../../source/tables/adempiere.pa_goalrestriction.md) | M_PRODUCT_ID → M_PRODUCT_ID | MPRODUCT_PAGOALRESTRICTION |
| ← referenced by | [ADEMPIERE.PA_REPORTCOLUMN](../../source/tables/adempiere.pa_reportcolumn.md) | M_PRODUCT_ID → M_PRODUCT_ID | MPRODUCT_PAREPORTCOLUMN |
| ← referenced by | [ADEMPIERE.PA_REPORTSOURCE](../../source/tables/adempiere.pa_reportsource.md) | M_PRODUCT_ID → M_PRODUCT_ID | MPRODUCT_PAREPORTSOURCE |
| ← referenced by | [ADEMPIERE.PP_COST_COLLECTOR](../../source/tables/adempiere.pp_cost_collector.md) | M_PRODUCT_ID → M_PRODUCT_ID | MPRODUCT_PPCOSTCOLLECTOR |
| ← referenced by | [ADEMPIERE.PP_MRP](../../source/tables/adempiere.pp_mrp.md) | M_PRODUCT_ID → M_PRODUCT_ID | MPRODUCT_PPMRP |
| ← referenced by | [ADEMPIERE.PP_ORDER](../../source/tables/adempiere.pp_order.md) | M_PRODUCT_ID → M_PRODUCT_ID | MPRODUCT_PPORDER |
| ← referenced by | [ADEMPIERE.PP_ORDER_BOM](../../source/tables/adempiere.pp_order_bom.md) | M_PRODUCT_ID → M_PRODUCT_ID | MPRODUCT_PPORDERBOM |
| ← referenced by | [ADEMPIERE.PP_ORDER_BOMLINE](../../source/tables/adempiere.pp_order_bomline.md) | M_PRODUCT_ID → M_PRODUCT_ID | MPRODUCT_PPORDERBOMLINE |
| ← referenced by | [ADEMPIERE.PP_ORDER_COST](../../source/tables/adempiere.pp_order_cost.md) | M_PRODUCT_ID → M_PRODUCT_ID | MPRODUCT_PPORDERCOST |
| ← referenced by | [ADEMPIERE.PP_ORDER_NODE_PRODUCT](../../source/tables/adempiere.pp_order_node_product.md) | M_PRODUCT_ID → M_PRODUCT_ID | MPRODUCT_PPORDERNODEPRODUCT |
| ← referenced by | [ADEMPIERE.PP_PRODUCT_BOM](../../source/tables/adempiere.pp_product_bom.md) | M_PRODUCT_ID → M_PRODUCT_ID | MPRODUCT_PPPRODUCTBOM |
| ← referenced by | [ADEMPIERE.PP_PRODUCT_BOMLINE](../../source/tables/adempiere.pp_product_bomline.md) | M_PRODUCT_ID → M_PRODUCT_ID | MPRODUCT_PPPRODUCTBOMLINE |
| ← referenced by | [ADEMPIERE.PP_PRODUCT_PLANNING](../../source/tables/adempiere.pp_product_planning.md) | M_PRODUCT_ID → M_PRODUCT_ID | MPRODUCT_PPPRODUCTPLANNING |
| ← referenced by | [ADEMPIERE.PP_WF_NODE_PRODUCT](../../source/tables/adempiere.pp_wf_node_product.md) | M_PRODUCT_ID → M_PRODUCT_ID | MPRODUCT_PPWFNODEPRODUCT |
| ← referenced by | [ADEMPIERE.QM_SPECIFICATION](../../source/tables/adempiere.qm_specification.md) | M_PRODUCT_ID → M_PRODUCT_ID | MPRODUCT_QMSPECIFICATION |
| ← referenced by | [ADEMPIERE.R_CATEGORY](../../source/tables/adempiere.r_category.md) | M_PRODUCT_ID → M_PRODUCT_ID | MPRODUCT_RCATEGORY |
| ← referenced by | [ADEMPIERE.R_REQUEST](../../source/tables/adempiere.r_request.md) | M_PRODUCTSPENT_ID → M_PRODUCT_ID | MPRODUCTSPENT_RREQUEST |
| ← referenced by | [ADEMPIERE.R_REQUEST](../../source/tables/adempiere.r_request.md) | M_PRODUCT_ID → M_PRODUCT_ID | MPRODUCT_RREQUEST |
| ← referenced by | [ADEMPIERE.R_REQUESTACTION](../../source/tables/adempiere.r_requestaction.md) | M_PRODUCTSPENT_ID → M_PRODUCT_ID | MPRODUCTSPENT_RREQUESTACTION |
| ← referenced by | [ADEMPIERE.R_REQUESTACTION](../../source/tables/adempiere.r_requestaction.md) | M_PRODUCT_ID → M_PRODUCT_ID | MPRODUCT_RREQUESTACTION |
| ← referenced by | [ADEMPIERE.R_REQUESTUPDATE](../../source/tables/adempiere.r_requestupdate.md) | M_PRODUCTSPENT_ID → M_PRODUCT_ID | MPRODUCTSPENT_RREQUESTUPDATE |
| ← referenced by | [ADEMPIERE.S_TIMEEXPENSELINE](../../source/tables/adempiere.s_timeexpenseline.md) | M_PRODUCT_ID → M_PRODUCT_ID | MPRODUCT_STIMEEXPENSELINE |
| ← referenced by | [ADEMPIERE.S_TRAINING_CLASS](../../source/tables/adempiere.s_training_class.md) | M_PRODUCT_ID → M_PRODUCT_ID | MPRODUCT_STRAININGCLASS |
| ← referenced by | [ADEMPIERE.W_BASKETLINE](../../source/tables/adempiere.w_basketline.md) | M_PRODUCT_ID → M_PRODUCT_ID | MPRODUCT_WBASKETLINE |

```mermaid
erDiagram
  ADEMPIERE_M_PRODUCT {
    NUMBER M_PRODUCT_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 VALUE
    VARCHAR2 NAME
    VARCHAR2 DESCRIPTION
    VARCHAR2 DOCUMENTNOTE "Order/Invoice/.. additional note"
    VARCHAR2 HELP
    VARCHAR2 UPC
    VARCHAR2 SKU
    NUMBER C_UOM_ID FK
    NUMBER SALESREP_ID FK
    CHAR ISSUMMARY
    CHAR ISSTOCKED
    CHAR ISPURCHASED
    CHAR ISSOLD
    CHAR ISBOM
    CHAR ISINVOICEPRINTDETAILS
    CHAR ISPICKLISTPRINTDETAILS
    CHAR ISVERIFIED
    NUMBER C_REVENUERECOGNITION_ID FK
    NUMBER M_PRODUCT_CATEGORY_ID FK
    VARCHAR2 CLASSIFICATION "ABC Classification"
    NUMBER VOLUME
    NUMBER WEIGHT
    NUMBER SHELFWIDTH
    NUMBER SHELFHEIGHT
    NUMBER SHELFDEPTH
    NUMBER UNITSPERPALLET
    NUMBER C_TAXCATEGORY_ID FK
    NUMBER S_RESOURCE_ID FK
    CHAR DISCONTINUED
    DATE DISCONTINUEDBY
    CHAR PROCESSING
    NUMBER S_EXPENSETYPE_ID FK
    CHAR PRODUCTTYPE
    VARCHAR2 IMAGEURL
    VARCHAR2 DESCRIPTIONURL
    NUMBER GUARANTEEDAYS
    NUMBER R_MAILTEXT_ID FK
    VARCHAR2 VERSIONNO
    NUMBER M_ATTRIBUTESET_ID FK
    NUMBER M_ATTRIBUTESETINSTANCE_ID FK
    VARCHAR2 DOWNLOADURL
    NUMBER M_FREIGHTCATEGORY_ID FK
    NUMBER M_LOCATOR_ID FK
    NUMBER GUARANTEEDAYSMIN
    CHAR ISWEBSTOREFEATURED
    CHAR ISSELFSERVICE
    NUMBER C_SUBSCRIPTIONTYPE_ID FK
    CHAR ISDROPSHIP
    CHAR ISEXCLUDEAUTODELIVERY
    VARCHAR2 GROUP1
    VARCHAR2 GROUP2
    CHAR ISTOFORMULE
    NUMBER LOWLEVEL
    NUMBER UNITSPERPACK
    DATE DISCONTINUEDAT
    CHAR COPYFROM
    VARCHAR2 M_PRODUCT_UU
    NUMBER M_PARTTYPE_ID FK
    CHAR ISKANBAN
    CHAR ISMANUFACTURED
    CHAR ISPHANTOM
    CHAR ISOWNBOX
    VARCHAR2 CUSTOMSTARIFFNUMBER
    CHAR ISAUTOPRODUCE
  }
  ADEMPIERE_AD_CLIENT {
    NUMBER AD_CLIENT_ID PK
    VARCHAR2 AD_LANGUAGE FK
    NUMBER AD_REPLICATIONSTRATEGY_ID FK
    NUMBER AD_PASSWORDRULE_ID FK
  }
  ADEMPIERE_AD_ORG {
    NUMBER AD_ORG_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_REPLICATIONSTRATEGY_ID FK
  }
  ADEMPIERE_C_REVENUERECOGNITION {
    NUMBER C_REVENUERECOGNITION_ID PK
  }
  ADEMPIERE_C_SUBSCRIPTIONTYPE {
    NUMBER C_SUBSCRIPTIONTYPE_ID PK
  }
  ADEMPIERE_C_TAXCATEGORY {
    NUMBER C_TAXCATEGORY_ID PK
  }
  ADEMPIERE_C_UOM {
    NUMBER C_UOM_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
  }
  ADEMPIERE_M_ATTRIBUTESET {
    NUMBER M_ATTRIBUTESET_ID PK
    NUMBER M_SERNOCTL_ID FK
    NUMBER M_LOTCTL_ID FK
  }
  ADEMPIERE_M_ATTRIBUTESETINSTANCE {
    NUMBER M_ATTRIBUTESETINSTANCE_ID PK
    NUMBER M_ATTRIBUTESET_ID FK
    NUMBER M_LOT_ID FK
  }
  ADEMPIERE_M_FREIGHTCATEGORY {
    NUMBER M_FREIGHTCATEGORY_ID PK
  }
  ADEMPIERE_M_LOCATOR {
    NUMBER M_LOCATOR_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER M_WAREHOUSE_ID FK
    NUMBER M_LOCATORTYPE_ID FK
  }
  ADEMPIERE_M_PARTTYPE {
    NUMBER M_PARTTYPE_ID PK
  }
  ADEMPIERE_M_PRODUCT_CATEGORY {
    NUMBER M_PRODUCT_CATEGORY_ID PK
    NUMBER A_ASSET_GROUP_ID FK
    NUMBER AD_PRINTCOLOR_ID FK
    NUMBER M_PRODUCT_CATEGORY_PARENT_ID FK
  }
  ADEMPIERE_R_MAILTEXT {
    NUMBER R_MAILTEXT_ID PK
  }
  ADEMPIERE_AD_USER {
    NUMBER AD_USER_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER SUPERVISOR_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER C_BPARTNER_LOCATION_ID FK
    NUMBER C_GREETING_ID FK
    NUMBER AD_ORGTRX_ID FK
    NUMBER C_JOB_ID FK
    NUMBER C_LOCATION_ID FK
    NUMBER C_CAMPAIGN_ID FK
    NUMBER SALESREP_ID FK
    NUMBER BP_LOCATION_ID FK
    NUMBER R_DEFAULTMAILTEXT_ID FK
    NUMBER AD_IMAGE_ID FK
  }
  ADEMPIERE_S_EXPENSETYPE {
    NUMBER S_EXPENSETYPE_ID PK
    NUMBER C_UOM_ID FK
    NUMBER M_PRODUCT_CATEGORY_ID FK
    NUMBER C_TAXCATEGORY_ID FK
  }
  ADEMPIERE_S_RESOURCE {
    NUMBER S_RESOURCE_ID PK
    NUMBER S_RESOURCETYPE_ID FK
    NUMBER M_WAREHOUSE_ID FK
    NUMBER AD_USER_ID FK
  }
  ADEMPIERE_AD_CLIENTINFO {
    NUMBER AD_CLIENT_ID PK,FK
    NUMBER C_CALENDAR_ID FK
    NUMBER C_ACCTSCHEMA1_ID FK
    NUMBER C_UOM_VOLUME_ID FK
    NUMBER C_UOM_WEIGHT_ID FK
    NUMBER C_UOM_LENGTH_ID FK
    NUMBER C_UOM_TIME_ID FK
    NUMBER AD_TREE_MENU_ID FK
    NUMBER AD_TREE_ORG_ID FK
    NUMBER AD_TREE_BPARTNER_ID FK
    NUMBER AD_TREE_PROJECT_ID FK
    NUMBER AD_TREE_SALESREGION_ID FK
    NUMBER AD_TREE_PRODUCT_ID FK
    NUMBER M_PRODUCTFREIGHT_ID FK
    NUMBER C_BPARTNERCASHTRX_ID FK
    NUMBER AD_TREE_ACTIVITY_ID FK
    NUMBER AD_TREE_CAMPAIGN_ID FK
    NUMBER LOGO_ID FK
    NUMBER LOGOREPORT_ID FK
    NUMBER LOGOWEB_ID FK
    NUMBER AD_STORAGEPROVIDER_ID FK
    NUMBER STORAGEARCHIVE_ID FK
    NUMBER C_CHARGEFREIGHT_ID FK
    NUMBER STORAGEIMAGE_ID FK
  }
  ADEMPIERE_A_ASSET {
    NUMBER A_ASSET_ID PK
    NUMBER A_ASSET_GROUP_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER M_LOCATOR_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER C_BPARTNER_LOCATION_ID FK
    NUMBER C_LOCATION_ID FK
    NUMBER AD_USER_ID FK
    NUMBER M_ATTRIBUTESETINSTANCE_ID FK
    NUMBER C_PROJECT_ID FK
    NUMBER C_BPARTNERSR_ID FK
    NUMBER M_INOUTLINE_ID FK
    NUMBER LEASE_BPARTNER_ID FK
    NUMBER A_PARENT_ASSET_ID FK
    NUMBER A_ASSET_CLASS_ID FK
    NUMBER A_ASSET_TYPE_ID FK
    NUMBER C_ACTIVITY_ID FK
  }
  ADEMPIERE_A_ASSET_ADDITION {
    NUMBER A_ASSET_ADDITION_ID PK
    NUMBER A_ASSET_ID FK
    NUMBER C_INVOICELINE_ID FK
    NUMBER GL_JOURNALBATCH_ID FK
    NUMBER M_INOUTLINE_ID FK
    NUMBER C_INVOICE_ID FK
    NUMBER M_MATCHINV_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER M_ATTRIBUTESETINSTANCE_ID FK
    NUMBER M_LOCATOR_ID FK
    NUMBER C_CURRENCY_ID FK
    NUMBER C_CONVERSIONTYPE_ID FK
    NUMBER I_FIXEDASSET_ID FK
    NUMBER C_PROJECT_ID FK
    NUMBER C_CHARGE_ID FK
    NUMBER C_DOCTYPE_ID FK
  }
  ADEMPIERE_A_ASSET_PRODUCT {
    NUMBER A_ASSET_PRODUCT_ID PK
    NUMBER A_ASSET_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER M_ATTRIBUTESETINSTANCE_ID FK
    NUMBER M_LOCATOR_ID FK
  }
  ADEMPIERE_A_REGISTRATION {
    NUMBER A_REGISTRATION_ID PK
    NUMBER A_ASSET_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER AD_USER_ID FK
  }
  ADEMPIERE_A_REGISTRATIONPRODUCT {
    NUMBER A_REGISTRATIONATTRIBUTE_ID PK,FK
    NUMBER M_PRODUCT_ID PK,FK
  }
  ADEMPIERE_B_TOPICTYPE {
    NUMBER B_TOPICTYPE_ID PK
    NUMBER M_PRICELIST_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER M_PRODUCTMEMBER_ID FK
  }
  ADEMPIERE_C_ACCTSCHEMA_ELEMENT {
    NUMBER C_ACCTSCHEMA_ELEMENT_ID PK
    NUMBER AD_ORG_ID FK
    NUMBER C_ACCTSCHEMA_ID FK
    NUMBER C_ELEMENT_ID FK
    NUMBER AD_CLIENT_ID FK
    NUMBER ORG_ID FK
    NUMBER C_ELEMENTVALUE_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER C_LOCATION_ID FK
    NUMBER C_SALESREGION_ID FK
    NUMBER C_PROJECT_ID FK
    NUMBER C_CAMPAIGN_ID FK
    NUMBER C_ACTIVITY_ID FK
    NUMBER AD_COLUMN_ID FK
  }
  ADEMPIERE_C_BPARTNER_PRODUCT {
    NUMBER C_BPARTNER_ID PK,FK
    NUMBER M_PRODUCT_ID PK,FK
  }
  ADEMPIERE_C_CASHPLANLINE {
    NUMBER AD_ORGTRX_ID FK
    NUMBER C_ACTIVITY_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER C_CAMPAIGN_ID FK
    NUMBER C_CASHPLAN_ID FK
    NUMBER C_CASHPLANLINE_ID PK
    NUMBER C_CHARGE_ID FK
    NUMBER C_PROJECT_ID FK
    NUMBER C_PROJECTPHASE_ID FK
    NUMBER C_PROJECTTASK_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER USER1_ID FK
    NUMBER USER2_ID FK
  }
  ADEMPIERE_C_COMMISSION {
    NUMBER C_COMMISSION_ID PK
    NUMBER C_BPARTNER_ID FK
    NUMBER C_CURRENCY_ID FK
    NUMBER C_CHARGE_ID FK
    NUMBER M_PRODUCT_ID FK
  }
  ADEMPIERE_C_COMMISSIONLINE {
    NUMBER C_COMMISSIONLINE_ID PK
    NUMBER C_COMMISSION_ID FK
    NUMBER ORG_ID FK
    NUMBER M_PRODUCT_CATEGORY_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER C_BP_GROUP_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER C_SALESREGION_ID FK
  }
  ADEMPIERE_C_INVOICELINE {
    NUMBER C_INVOICELINE_ID PK
    NUMBER AD_ORG_ID FK
    NUMBER C_INVOICE_ID FK
    NUMBER C_ORDERLINE_ID FK
    NUMBER M_INOUTLINE_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER C_CHARGE_ID FK
    NUMBER C_UOM_ID FK
    NUMBER C_TAX_ID FK
    NUMBER S_RESOURCEASSIGNMENT_ID FK
    NUMBER A_ASSET_ID FK
    NUMBER M_ATTRIBUTESETINSTANCE_ID FK
    NUMBER REF_INVOICELINE_ID FK
    NUMBER C_PROJECT_ID FK
    NUMBER C_PROJECTPHASE_ID FK
    NUMBER C_PROJECTTASK_ID FK
    NUMBER C_CAMPAIGN_ID FK
    NUMBER C_ACTIVITY_ID FK
    NUMBER USER1_ID FK
    NUMBER USER2_ID FK
    NUMBER AD_ORGTRX_ID FK
    NUMBER M_RMALINE_ID FK
    NUMBER A_ASSET_GROUP_ID FK
    NUMBER C_1099BOX_ID FK
  }
  ADEMPIERE_C_LANDEDCOST {
    NUMBER C_LANDEDCOST_ID PK
    NUMBER C_INVOICELINE_ID FK
    NUMBER M_COSTELEMENT_ID FK
    NUMBER M_INOUTLINE_ID FK
    NUMBER M_INOUT_ID FK
    NUMBER M_PRODUCT_ID FK
  }
  ADEMPIERE_C_LANDEDCOSTALLOCATION {
    NUMBER C_LANDEDCOSTALLOCATION_ID PK
    NUMBER C_INVOICELINE_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER M_ATTRIBUTESETINSTANCE_ID FK
    NUMBER M_COSTELEMENT_ID FK
    NUMBER M_INOUTLINE_ID FK
  }
  ADEMPIERE_C_ORDERLINE {
    NUMBER C_ORDERLINE_ID PK
    NUMBER AD_ORG_ID FK
    NUMBER C_ORDER_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER C_BPARTNER_LOCATION_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER M_WAREHOUSE_ID FK
    NUMBER C_UOM_ID FK
    NUMBER M_SHIPPER_ID FK
    NUMBER C_CURRENCY_ID FK
    NUMBER C_CHARGE_ID FK
    NUMBER C_TAX_ID FK
    NUMBER S_RESOURCEASSIGNMENT_ID FK
    NUMBER REF_ORDERLINE_ID FK
    NUMBER M_ATTRIBUTESETINSTANCE_ID FK
    NUMBER C_PROJECT_ID FK
    NUMBER C_PROJECTPHASE_ID FK
    NUMBER C_PROJECTTASK_ID FK
    NUMBER C_CAMPAIGN_ID FK
    NUMBER C_ACTIVITY_ID FK
    NUMBER USER1_ID FK
    NUMBER USER2_ID FK
    NUMBER AD_ORGTRX_ID FK
    NUMBER LINK_ORDERLINE_ID FK
    NUMBER PP_COST_COLLECTOR_ID FK
    NUMBER M_PROMOTION_ID FK
  }
  ADEMPIERE_C_PHASE {
    NUMBER C_PROJECTTYPE_ID FK
    NUMBER C_PHASE_ID PK
    NUMBER M_PRODUCT_ID FK
  }
  ADEMPIERE_C_POSKEY {
    NUMBER C_POSKEY_ID PK
    NUMBER C_POSKEYLAYOUT_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER AD_PRINTCOLOR_ID FK
    NUMBER SUBKEYLAYOUT_ID FK
    NUMBER AD_IMAGE_ID FK
    NUMBER AD_PRINTFONT_ID FK
  }
  ADEMPIERE_C_PROJECTISSUE {
    NUMBER C_PROJECTISSUE_ID PK
    NUMBER C_PROJECT_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER M_ATTRIBUTESETINSTANCE_ID FK
    NUMBER M_LOCATOR_ID FK
    NUMBER S_TIMEEXPENSELINE_ID FK
    NUMBER M_INOUTLINE_ID FK
    NUMBER REVERSAL_ID FK
  }
  ADEMPIERE_C_PROJECTLINE {
    NUMBER C_PROJECTLINE_ID PK
    NUMBER C_PROJECT_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER M_PRODUCT_CATEGORY_ID FK
    NUMBER C_PROJECTISSUE_ID FK
    NUMBER C_ORDER_ID FK
    NUMBER C_ORDERPO_ID FK
    NUMBER C_PROJECTPHASE_ID FK
    NUMBER C_PROJECTTASK_ID FK
    NUMBER M_PRODUCTION_ID FK
  }
  ADEMPIERE_C_PROJECTPHASE {
    NUMBER C_PROJECT_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER C_ORDER_ID FK
    NUMBER C_PHASE_ID FK
    NUMBER C_PROJECTPHASE_ID PK
  }
  ADEMPIERE_C_PROJECTTASK {
    NUMBER C_PROJECTTASK_ID PK
    NUMBER C_TASK_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER C_PROJECTPHASE_ID FK
  }
  ADEMPIERE_C_RFQLINE {
    NUMBER C_RFQLINE_ID PK
    NUMBER C_RFQ_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER M_ATTRIBUTESETINSTANCE_ID FK
  }
  ADEMPIERE_C_RFQ_TOPICSUBSCRIBERONLY {
    NUMBER C_RFQ_TOPICSUBSCRIBERONLY_ID PK
    NUMBER C_RFQ_TOPICSUBSCRIBER_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER M_PRODUCT_CATEGORY_ID FK
  }
  ADEMPIERE_C_SERVICELEVEL {
    NUMBER C_SERVICELEVEL_ID PK
    NUMBER M_PRODUCT_ID FK
    NUMBER C_REVENUERECOGNITION_PLAN_ID FK
  }
  ADEMPIERE_C_SUBSCRIPTION {
    NUMBER C_SUBSCRIPTION_ID PK
    NUMBER C_BPARTNER_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER C_SUBSCRIPTIONTYPE_ID FK
  }
  ADEMPIERE_C_TASK {
    NUMBER C_TASK_ID PK
    NUMBER C_PHASE_ID FK
    NUMBER M_PRODUCT_ID FK
  }
  ADEMPIERE_C_TAXDEFINITION {
    NUMBER C_BP_GROUP_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER C_TAXBASE_ID FK
    NUMBER C_TAXCATEGORY_ID FK
    NUMBER C_TAXDEFINITION_ID PK
    NUMBER C_TAXGROUP_ID FK
    NUMBER C_TAXTYPE_ID FK
    NUMBER C_TAX_ID FK
    NUMBER M_PRODUCT_CATEGORY_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER AD_ORGTYPE_ID FK
  }
  ADEMPIERE_C_UOM_CONVERSION {
    NUMBER C_UOM_CONVERSION_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER C_UOM_ID FK
    NUMBER C_UOM_TO_ID FK
    NUMBER M_PRODUCT_ID FK
  }
  ADEMPIERE_C_VALIDCOMBINATION {
    NUMBER C_VALIDCOMBINATION_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER C_ACCTSCHEMA_ID FK
    NUMBER ACCOUNT_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER AD_ORGTRX_ID FK
    NUMBER C_LOCFROM_ID FK
    NUMBER C_LOCTO_ID FK
    NUMBER C_SALESREGION_ID FK
    NUMBER C_PROJECT_ID FK
    NUMBER C_CAMPAIGN_ID FK
    NUMBER C_ACTIVITY_ID FK
    NUMBER USER1_ID FK
    NUMBER USER2_ID FK
    NUMBER C_SUBACCT_ID FK
  }
  ADEMPIERE_DD_ORDERLINE {
    NUMBER M_PRODUCT_ID FK
    NUMBER DD_ORDER_ID FK
    NUMBER C_CHARGE_ID FK
    NUMBER C_PROJECT_ID FK
    NUMBER C_UOM_ID FK
    NUMBER DD_ORDERLINE_ID PK
    NUMBER M_ATTRIBUTESETINSTANCETO_ID FK
    NUMBER M_ATTRIBUTESETINSTANCE_ID FK
    NUMBER M_LOCATORTO_ID FK
    NUMBER M_LOCATOR_ID FK
    NUMBER USER1_ID FK
    NUMBER USER2_ID FK
    NUMBER AD_ORGTRX_ID FK
    NUMBER C_ACTIVITY_ID FK
    NUMBER C_CAMPAIGN_ID FK
    NUMBER M_SHIPPER_ID FK
  }
  ADEMPIERE_FACT_ACCT {
    NUMBER FACT_ACCT_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER C_ACCTSCHEMA_ID FK
    NUMBER ACCOUNT_ID FK
    NUMBER C_PERIOD_ID FK
    NUMBER AD_TABLE_ID FK
    NUMBER GL_CATEGORY_ID FK
    NUMBER GL_BUDGET_ID FK
    NUMBER C_TAX_ID FK
    NUMBER M_LOCATOR_ID FK
    NUMBER C_CURRENCY_ID FK
    NUMBER C_UOM_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER AD_ORGTRX_ID FK
    NUMBER C_LOCFROM_ID FK
    NUMBER C_LOCTO_ID FK
    NUMBER C_SALESREGION_ID FK
    NUMBER C_PROJECT_ID FK
    NUMBER C_CAMPAIGN_ID FK
    NUMBER C_ACTIVITY_ID FK
    NUMBER USER1_ID FK
    NUMBER USER2_ID FK
    NUMBER A_ASSET_ID FK
    NUMBER C_SUBACCT_ID FK
    NUMBER C_PROJECTPHASE_ID FK
    NUMBER C_PROJECTTASK_ID FK
  }
  ADEMPIERE_FACT_ACCT_SUMMARY {
    NUMBER AD_ORGTRX_ID FK
    NUMBER ACCOUNT_ID FK
    NUMBER C_ACCTSCHEMA_ID FK
    NUMBER C_ACTIVITY_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER C_CAMPAIGN_ID FK
    NUMBER C_LOCFROM_ID FK
    NUMBER C_LOCTO_ID FK
    NUMBER C_PERIOD_ID FK
    NUMBER C_PROJECTPHASE_ID FK
    NUMBER C_PROJECTTASK_ID FK
    NUMBER C_PROJECT_ID FK
    NUMBER C_SALESREGION_ID FK
    NUMBER C_SUBACCT_ID FK
    NUMBER GL_BUDGET_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER PA_REPORTCUBE_ID FK
    NUMBER USER1_ID FK
    NUMBER USER2_ID FK
  }
  ADEMPIERE_GL_DISTRIBUTION {
    NUMBER GL_DISTRIBUTION_ID PK
    NUMBER AD_ORG_ID FK
    NUMBER C_DOCTYPE_ID FK
    NUMBER C_ACCTSCHEMA_ID FK
    NUMBER ORG_ID FK
    NUMBER ACCOUNT_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER C_PROJECT_ID FK
    NUMBER C_CAMPAIGN_ID FK
    NUMBER C_ACTIVITY_ID FK
    NUMBER C_SALESREGION_ID FK
    NUMBER AD_ORGTRX_ID FK
    NUMBER C_LOCTO_ID FK
    NUMBER C_LOCFROM_ID FK
    NUMBER USER1_ID FK
    NUMBER USER2_ID FK
  }
  ADEMPIERE_GL_DISTRIBUTIONLINE {
    NUMBER GL_DISTRIBUTIONLINE_ID PK
    NUMBER AD_ORG_ID FK
    NUMBER GL_DISTRIBUTION_ID FK
    NUMBER ORG_ID FK
    NUMBER ACCOUNT_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER C_PROJECT_ID FK
    NUMBER C_CAMPAIGN_ID FK
    NUMBER C_ACTIVITY_ID FK
    NUMBER C_SALESREGION_ID FK
    NUMBER AD_ORGTRX_ID FK
    NUMBER C_LOCTO_ID FK
    NUMBER C_LOCFROM_ID FK
    NUMBER USER1_ID FK
    NUMBER USER2_ID FK
  }
  ADEMPIERE_GL_JOURNALLINE {
    NUMBER GL_JOURNALLINE_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER GL_JOURNAL_ID FK
    NUMBER C_CURRENCY_ID FK
    NUMBER C_UOM_ID FK
    NUMBER C_VALIDCOMBINATION_ID FK
    NUMBER C_CONVERSIONTYPE_ID FK
    NUMBER A_ASSET_GROUP_ID FK
    NUMBER A_ASSET_ID FK
    NUMBER AD_ORGTRX_ID FK
    NUMBER ACCOUNT_ID FK
    NUMBER C_ACTIVITY_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER C_CAMPAIGN_ID FK
    NUMBER C_LOCFROM_ID FK
    NUMBER C_LOCTO_ID FK
    NUMBER C_PROJECT_ID FK
    NUMBER C_SALESREGION_ID FK
    NUMBER C_SUBACCT_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER USER1_ID FK
    NUMBER USER2_ID FK
    NUMBER ALIAS_VALIDCOMBINATION_ID FK
  }
  ADEMPIERE_M_BOM {
    NUMBER M_BOM_ID PK
    NUMBER M_PRODUCT_ID FK
    NUMBER M_CHANGENOTICE_ID FK
  }
  ADEMPIERE_M_BOMALTERNATIVE {
    NUMBER M_BOMALTERNATIVE_ID PK
    NUMBER M_PRODUCT_ID FK
  }
  ADEMPIERE_M_BOMPRODUCT {
    NUMBER M_BOMPRODUCT_ID PK
    NUMBER M_BOM_ID FK
    NUMBER M_PRODUCTBOM_ID FK
    NUMBER M_CHANGENOTICE_ID FK
    NUMBER M_ATTRIBUTESETINSTANCE_ID FK
    NUMBER M_BOMALTERNATIVE_ID FK
    NUMBER M_PRODUCTOPERATION_ID FK
  }
  ADEMPIERE_M_BP_PRICE {
    NUMBER M_BP_PRICE_ID PK
    NUMBER C_BPARTNER_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER C_CURRENCY_ID FK
  }
  ADEMPIERE_M_COMMODITYSHIPMENT {
    NUMBER M_PRODUCT_ID FK
    NUMBER M_COMMODITYSHIPMENT_ID PK
    NUMBER COUNTRYOFMANUFACTURE_ID FK
  }
  ADEMPIERE_M_COST {
    NUMBER AD_CLIENT_ID PK,FK
    NUMBER AD_ORG_ID PK,FK
    NUMBER M_PRODUCT_ID PK,FK
    NUMBER M_COSTTYPE_ID PK,FK
    NUMBER C_ACCTSCHEMA_ID PK,FK
    NUMBER M_COSTELEMENT_ID PK,FK
    NUMBER M_ATTRIBUTESETINSTANCE_ID PK,FK
  }
  ADEMPIERE_M_COSTDETAIL {
    NUMBER M_COSTDETAIL_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER C_ACCTSCHEMA_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER M_ATTRIBUTESETINSTANCE_ID FK
    NUMBER M_COSTELEMENT_ID FK
    NUMBER C_ORDERLINE_ID FK
    NUMBER M_INOUTLINE_ID FK
    NUMBER C_INVOICELINE_ID FK
    NUMBER M_MOVEMENTLINE_ID FK
    NUMBER M_INVENTORYLINE_ID FK
    NUMBER M_PRODUCTIONLINE_ID FK
    NUMBER C_PROJECTISSUE_ID FK
    NUMBER PP_COST_COLLECTOR_ID FK
    NUMBER M_MATCHINV_ID FK
  }
  ADEMPIERE_M_COSTHISTORY {
    NUMBER M_ATTRIBUTESETINSTANCE_ID FK
    NUMBER M_COSTDETAIL_ID FK
    NUMBER M_COSTELEMENT_ID FK
    NUMBER M_COSTHISTORY_ID PK
    NUMBER M_COSTTYPE_ID FK
    NUMBER M_PRODUCT_ID FK
  }
  ADEMPIERE_M_COSTQUEUE {
    NUMBER M_COSTQUEUE_ID PK
    NUMBER M_COSTTYPE_ID FK
    NUMBER C_ACCTSCHEMA_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER M_ATTRIBUTESETINSTANCE_ID FK
    NUMBER M_COSTELEMENT_ID FK
  }
  ADEMPIERE_M_DEMANDLINE {
    NUMBER M_DEMANDLINE_ID PK
    NUMBER M_DEMAND_ID FK
    NUMBER C_PERIOD_ID FK
    NUMBER M_PRODUCT_ID FK
  }
  ADEMPIERE_M_DISCOUNTSCHEMABREAK {
    NUMBER M_DISCOUNTSCHEMABREAK_ID PK
    NUMBER M_DISCOUNTSCHEMA_ID FK
    NUMBER M_PRODUCT_CATEGORY_ID FK
    NUMBER M_PRODUCT_ID FK
  }
  ADEMPIERE_M_DISCOUNTSCHEMALINE {
    NUMBER M_DISCOUNTSCHEMALINE_ID PK
    NUMBER M_DISCOUNTSCHEMA_ID FK
    NUMBER M_PRODUCT_CATEGORY_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER C_CONVERSIONTYPE_ID FK
  }
  ADEMPIERE_M_DISTRIBUTIONRUNLINE {
    NUMBER M_DISTRIBUTIONRUNLINE_ID PK
    NUMBER M_DISTRIBUTIONRUN_ID FK
    NUMBER M_DISTRIBUTIONLIST_ID FK
    NUMBER M_PRODUCT_ID FK
  }
  ADEMPIERE_M_EDI {
    NUMBER M_EDI_ID PK
    NUMBER C_BP_EDI_ID FK
    NUMBER M_WAREHOUSE_ID FK
    NUMBER M_PRODUCT_ID FK
  }
  ADEMPIERE_M_FORECASTLINE {
    NUMBER M_FORECASTLINE_ID PK
    NUMBER M_FORECAST_ID FK
    NUMBER C_PERIOD_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER M_WAREHOUSE_ID FK
    NUMBER SALESREP_ID FK
  }
  ADEMPIERE_M_INOUTLINE {
    NUMBER M_INOUTLINE_ID PK
    NUMBER AD_ORG_ID FK
    NUMBER M_INOUT_ID FK
    NUMBER C_ORDERLINE_ID FK
    NUMBER M_LOCATOR_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER C_UOM_ID FK
    NUMBER M_ATTRIBUTESETINSTANCE_ID FK
    NUMBER REF_INOUTLINE_ID FK
    NUMBER C_CHARGE_ID FK
    NUMBER C_PROJECT_ID FK
    NUMBER C_PROJECTPHASE_ID FK
    NUMBER C_PROJECTTASK_ID FK
    NUMBER C_CAMPAIGN_ID FK
    NUMBER C_ACTIVITY_ID FK
    NUMBER USER1_ID FK
    NUMBER USER2_ID FK
    NUMBER AD_ORGTRX_ID FK
    NUMBER M_RMALINE_ID FK
    NUMBER REVERSALLINE_ID FK
  }
  ADEMPIERE_M_INVENTORYLINE {
    NUMBER M_INVENTORYLINE_ID PK
    NUMBER M_INVENTORY_ID FK
    NUMBER M_LOCATOR_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER M_ATTRIBUTESETINSTANCE_ID FK
    NUMBER C_CHARGE_ID FK
    NUMBER REVERSALLINE_ID FK
  }
  ADEMPIERE_M_LOT {
    NUMBER M_LOT_ID PK
    NUMBER M_PRODUCT_ID FK
    NUMBER M_LOTCTL_ID FK
  }
  ADEMPIERE_M_MATCHINV {
    NUMBER M_MATCHINV_ID PK
    NUMBER M_INOUTLINE_ID FK
    NUMBER C_INVOICELINE_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER M_ATTRIBUTESETINSTANCE_ID FK
    NUMBER REVERSAL_ID FK
    NUMBER REF_MATCHINV_ID FK
  }
  ADEMPIERE_M_MATCHPO {
    NUMBER M_MATCHPO_ID PK
    NUMBER C_ORDERLINE_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER M_INOUTLINE_ID FK
    NUMBER C_INVOICELINE_ID FK
    NUMBER M_ATTRIBUTESETINSTANCE_ID FK
    NUMBER REVERSAL_ID FK
    NUMBER REF_MATCHPO_ID FK
  }
  ADEMPIERE_M_MOVEMENTLINE {
    NUMBER M_MOVEMENTLINE_ID PK
    NUMBER M_MOVEMENT_ID FK
    NUMBER M_LOCATOR_ID FK
    NUMBER M_LOCATORTO_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER M_ATTRIBUTESETINSTANCE_ID FK
    NUMBER M_ATTRIBUTESETINSTANCETO_ID FK
    NUMBER DD_ORDERLINE_ID FK
    NUMBER REVERSALLINE_ID FK
  }
  ADEMPIERE_M_PACKAGELINE {
    NUMBER M_PACKAGELINE_ID PK
    NUMBER M_PACKAGE_ID FK
    NUMBER M_INOUTLINE_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER M_PACKAGEMPS_ID FK
  }
  ADEMPIERE_M_PRODUCTDOWNLOAD {
    NUMBER M_PRODUCTDOWNLOAD_ID PK
    NUMBER M_PRODUCT_ID FK
  }
  ADEMPIERE_M_PRODUCTION {
    NUMBER M_PRODUCTION_ID PK
    NUMBER AD_ORG_ID FK
    NUMBER AD_ORGTRX_ID FK
    NUMBER C_PROJECT_ID FK
    NUMBER C_CAMPAIGN_ID FK
    NUMBER C_ACTIVITY_ID FK
    NUMBER USER1_ID FK
    NUMBER USER2_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER M_LOCATOR_ID FK
    NUMBER C_ORDERLINE_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER REVERSAL_ID FK
    NUMBER C_PROJECTPHASE_ID FK
    NUMBER C_PROJECTTASK_ID FK
    NUMBER PP_PRODUCT_BOM_ID FK
    NUMBER M_INOUTLINE_ID FK
    NUMBER C_DOCTYPE_ID FK
  }
  ADEMPIERE_M_PRODUCTIONLINE {
    NUMBER M_PRODUCTIONLINE_ID PK
    NUMBER M_PRODUCTIONPLAN_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER M_LOCATOR_ID FK
    NUMBER M_ATTRIBUTESETINSTANCE_ID FK
    NUMBER M_PRODUCTION_ID FK
  }
  ADEMPIERE_M_PRODUCTIONPLAN {
    NUMBER M_PRODUCTIONPLAN_ID PK
    NUMBER M_PRODUCTION_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER M_LOCATOR_ID FK
  }
  ADEMPIERE_M_PRODUCTOPERATION {
    NUMBER M_PRODUCTOPERATION_ID PK
    NUMBER M_PRODUCT_ID FK
  }
  ADEMPIERE_M_PRODUCTPRICE {
    NUMBER M_PRICELIST_VERSION_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER M_PRODUCTPRICE_ID PK
  }
  ADEMPIERE_M_PRODUCTPRICEVENDORBREAK {
    NUMBER C_BPARTNER_ID FK
    NUMBER M_PRICELIST_VERSION_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER M_PRODUCTPRICEVENDORBREAK_ID PK
  }
  ADEMPIERE_M_PRODUCT_ACCT {
    NUMBER M_PRODUCT_ID PK,FK
    NUMBER C_ACCTSCHEMA_ID PK,FK
    NUMBER P_REVENUE_ACCT FK
    NUMBER P_EXPENSE_ACCT FK
    NUMBER P_ASSET_ACCT FK
    NUMBER P_PURCHASEPRICEVARIANCE_ACCT FK
    NUMBER P_INVOICEPRICEVARIANCE_ACCT FK
    NUMBER P_COGS_ACCT FK
    NUMBER P_TRADEDISCOUNTREC_ACCT FK
    NUMBER P_TRADEDISCOUNTGRANT_ACCT FK
    NUMBER P_INVENTORYCLEARING_ACCT FK
    NUMBER P_COSTADJUSTMENT_ACCT FK
    NUMBER P_WIP_ACCT FK
    NUMBER P_METHODCHANGEVARIANCE_ACCT FK
    NUMBER P_USAGEVARIANCE_ACCT FK
    NUMBER P_RATEVARIANCE_ACCT FK
    NUMBER P_MIXVARIANCE_ACCT FK
    NUMBER P_FLOORSTOCK_ACCT FK
    NUMBER P_COSTOFPRODUCTION_ACCT FK
    NUMBER P_LABOR_ACCT FK
    NUMBER P_BURDEN_ACCT FK
    NUMBER P_OUTSIDEPROCESSING_ACCT FK
    NUMBER P_OVERHEAD_ACCT FK
    NUMBER P_SCRAP_ACCT FK
    NUMBER P_AVERAGECOSTVARIANCE_ACCT FK
    NUMBER P_LANDEDCOSTCLEARING_ACCT FK
  }
  ADEMPIERE_M_PRODUCT_BOM_OLD {
    NUMBER M_PRODUCT_BOM_ID PK
    NUMBER M_PRODUCT_ID FK
    NUMBER M_PRODUCTBOM_ID FK
  }
  ADEMPIERE_M_PRODUCT_PO {
    NUMBER M_PRODUCT_ID PK,FK
    NUMBER C_BPARTNER_ID PK,FK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER C_UOM_ID FK
    NUMBER C_CURRENCY_ID FK
  }
  ADEMPIERE_M_PRODUCT_QUALITYTEST {
    NUMBER M_PRODUCT_QUALITYTEST_ID PK
    NUMBER M_PRODUCT_ID FK
    NUMBER M_QUALITYTEST_ID FK
  }
  ADEMPIERE_M_PRODUCT_TRL {
    NUMBER M_PRODUCT_ID PK,FK
    VARCHAR2 AD_LANGUAGE PK,FK
  }
  ADEMPIERE_M_PROMOTIONGROUPLINE {
    NUMBER M_PRODUCT_ID FK
    NUMBER M_PROMOTIONGROUPLINE_ID PK
    NUMBER M_PROMOTIONGROUP_ID FK
  }
  ADEMPIERE_M_RELATEDPRODUCT {
    NUMBER M_PRODUCT_ID PK,FK
    NUMBER RELATEDPRODUCT_ID PK,FK
    CHAR RELATEDPRODUCTTYPE PK
  }
  ADEMPIERE_M_REPLENISH {
    NUMBER M_PRODUCT_ID PK,FK
    NUMBER M_WAREHOUSE_ID PK,FK
    NUMBER M_WAREHOUSESOURCE_ID FK
    NUMBER M_LOCATOR_ID FK
  }
  ADEMPIERE_M_REQUISITIONLINE {
    NUMBER M_REQUISITIONLINE_ID PK
    NUMBER M_REQUISITION_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER C_ORDERLINE_ID FK
    NUMBER M_ATTRIBUTESETINSTANCE_ID FK
    NUMBER C_CHARGE_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER C_UOM_ID FK
  }
  ADEMPIERE_M_RMALINE {
    NUMBER M_RMALINE_ID PK
    NUMBER M_RMA_ID FK
    NUMBER M_INOUTLINE_ID FK
    NUMBER C_CHARGE_ID FK
    NUMBER REF_RMALINE_ID FK
    NUMBER C_TAX_ID FK
    NUMBER M_PRODUCT_ID FK
  }
  ADEMPIERE_M_STORAGEONHAND {
    NUMBER M_ATTRIBUTESETINSTANCE_ID PK,FK
    NUMBER M_LOCATOR_ID PK,FK
    NUMBER M_PRODUCT_ID PK,FK
    DATE DATEMATERIALPOLICY PK
  }
  ADEMPIERE_M_STORAGERESERVATION {
    CHAR ISSOTRX PK
    NUMBER M_ATTRIBUTESETINSTANCE_ID PK,FK
    NUMBER M_PRODUCT_ID PK,FK
    NUMBER M_WAREHOUSE_ID PK,FK
  }
  ADEMPIERE_M_SUBSTITUTE {
    NUMBER M_PRODUCT_ID PK,FK
    NUMBER SUBSTITUTE_ID PK,FK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
  }
  ADEMPIERE_M_TRANSACTION {
    NUMBER M_TRANSACTION_ID PK
    NUMBER M_LOCATOR_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER M_INVENTORYLINE_ID FK
    NUMBER M_MOVEMENTLINE_ID FK
    NUMBER M_INOUTLINE_ID FK
    NUMBER M_PRODUCTIONLINE_ID FK
    NUMBER C_PROJECTISSUE_ID FK
    NUMBER M_ATTRIBUTESETINSTANCE_ID FK
    NUMBER PP_COST_COLLECTOR_ID FK
  }
  ADEMPIERE_M_TRANSACTIONALLOCATION {
    NUMBER M_TRANSACTION_ID PK,FK
    CHAR ALLOCATIONSTRATEGYTYPE PK
    NUMBER M_PRODUCT_ID FK
    NUMBER M_ATTRIBUTESETINSTANCE_ID FK
    NUMBER M_INOUTLINE_ID FK
    NUMBER M_PRODUCTIONLINE_ID FK
    NUMBER M_INVENTORYLINE_ID FK
    NUMBER OUT_M_TRANSACTION_ID FK
    NUMBER OUT_M_INOUTLINE_ID FK
    NUMBER OUT_M_PRODUCTIONLINE_ID FK
    NUMBER OUT_M_INVENTORYLINE_ID FK
  }
  ADEMPIERE_PA_GOALRESTRICTION {
    NUMBER PA_GOALRESTRICTION_ID PK
    NUMBER AD_ORG_ID FK
    NUMBER PA_GOAL_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER ORG_ID FK
    NUMBER C_BP_GROUP_ID FK
    NUMBER M_PRODUCT_CATEGORY_ID FK
  }
  ADEMPIERE_PA_REPORTCOLUMN {
    NUMBER PA_REPORTCOLUMN_ID PK
    NUMBER PA_REPORTCOLUMNSET_ID FK
    NUMBER GL_BUDGET_ID FK
    NUMBER C_CURRENCY_ID FK
    NUMBER OPER_1_ID FK
    NUMBER OPER_2_ID FK
    NUMBER ORG_ID FK
    NUMBER C_ELEMENTVALUE_ID FK
    NUMBER C_PROJECT_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER C_CAMPAIGN_ID FK
    NUMBER C_LOCATION_ID FK
    NUMBER C_SALESREGION_ID FK
    NUMBER C_ACTIVITY_ID FK
    NUMBER AD_ORGTRX_ID FK
  }
  ADEMPIERE_PA_REPORTSOURCE {
    NUMBER PA_REPORTSOURCE_ID PK
    NUMBER PA_REPORTLINE_ID FK
    NUMBER ORG_ID FK
    NUMBER C_ELEMENTVALUE_ID FK
    NUMBER C_PROJECT_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER C_CAMPAIGN_ID FK
    NUMBER C_LOCATION_ID FK
    NUMBER C_SALESREGION_ID FK
    NUMBER C_ACTIVITY_ID FK
    NUMBER AD_ORGTRX_ID FK
  }
  ADEMPIERE_PP_COST_COLLECTOR {
    NUMBER M_PRODUCT_ID FK
    NUMBER AD_ORGTRX_ID FK
    NUMBER AD_USER_ID FK
    NUMBER C_ACTIVITY_ID FK
    NUMBER C_CAMPAIGN_ID FK
    NUMBER C_DOCTYPETARGET_ID FK
    NUMBER C_DOCTYPE_ID FK
    NUMBER C_PROJECT_ID FK
    NUMBER C_UOM_ID FK
    NUMBER M_ATTRIBUTESETINSTANCE_ID FK
    NUMBER M_LOCATOR_ID FK
    NUMBER M_WAREHOUSE_ID FK
    NUMBER PP_COST_COLLECTOR_ID PK
    NUMBER PP_ORDER_BOMLINE_ID FK
    NUMBER PP_ORDER_ID FK
    NUMBER PP_ORDER_NODE_ID FK
    NUMBER PP_ORDER_WORKFLOW_ID FK
    NUMBER S_RESOURCE_ID FK
    NUMBER USER1_ID FK
    NUMBER USER2_ID FK
    NUMBER REVERSAL_ID FK
  }
  ADEMPIERE_PP_MRP {
    NUMBER C_BPARTNER_ID FK
    NUMBER C_ORDERLINE_ID FK
    NUMBER C_ORDER_ID FK
    NUMBER M_FORECASTLINE_ID FK
    NUMBER M_FORECAST_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER M_REQUISITIONLINE_ID FK
    NUMBER M_REQUISITION_ID FK
    NUMBER M_WAREHOUSE_ID FK
    NUMBER PP_MRP_ID PK
    NUMBER PP_ORDER_BOMLINE_ID FK
    NUMBER PP_ORDER_ID FK
    NUMBER PLANNER_ID FK
    NUMBER S_RESOURCE_ID FK
    NUMBER DD_ORDER_ID FK
    NUMBER DD_ORDERLINE_ID FK
  }
  ADEMPIERE_PP_ORDER {
    NUMBER S_RESOURCE_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER M_WAREHOUSE_ID FK
    NUMBER C_ACTIVITY_ID FK
    NUMBER C_CAMPAIGN_ID FK
    NUMBER C_DOCTYPETARGET_ID FK
    NUMBER C_DOCTYPE_ID FK
    NUMBER C_ORDERLINE_ID FK
    NUMBER C_PROJECT_ID FK
    NUMBER C_UOM_ID FK
    NUMBER M_ATTRIBUTESETINSTANCE_ID FK
    NUMBER PP_ORDER_ID PK
    NUMBER PP_PRODUCT_BOM_ID FK
    NUMBER PLANNER_ID FK
    NUMBER USER1_ID FK
    NUMBER USER2_ID FK
    NUMBER AD_ORGTRX_ID FK
    NUMBER AD_WORKFLOW_ID FK
  }
  ADEMPIERE_PP_ORDER_BOM {
    NUMBER C_UOM_ID FK
    NUMBER M_ATTRIBUTESETINSTANCE_ID FK
    NUMBER M_CHANGENOTICE_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER PP_ORDER_BOM_ID PK
    NUMBER PP_ORDER_ID FK
  }
  ADEMPIERE_PP_ORDER_BOMLINE {
    NUMBER M_PRODUCT_ID FK
    NUMBER C_UOM_ID FK
    NUMBER M_ATTRIBUTESETINSTANCE_ID FK
    NUMBER M_CHANGENOTICE_ID FK
    NUMBER M_LOCATOR_ID FK
    NUMBER M_WAREHOUSE_ID FK
    NUMBER PP_ORDER_BOMLINE_ID PK
    NUMBER PP_ORDER_BOM_ID FK
    NUMBER PP_ORDER_ID FK
    NUMBER AD_USER_ID FK
  }
  ADEMPIERE_PP_ORDER_COST {
    NUMBER AD_WORKFLOW_ID FK
    NUMBER C_ACCTSCHEMA_ID FK
    NUMBER M_ATTRIBUTESETINSTANCE_ID FK
    NUMBER M_COSTELEMENT_ID FK
    NUMBER M_COSTTYPE_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER PP_ORDER_COST_ID PK
    NUMBER PP_ORDER_ID FK
  }
  ADEMPIERE_PP_ORDER_NODE_PRODUCT {
    NUMBER M_PRODUCT_ID FK
    NUMBER PP_ORDER_ID FK
    NUMBER PP_ORDER_NODE_ID FK
    NUMBER PP_ORDER_NODE_PRODUCT_ID PK
    NUMBER PP_ORDER_WORKFLOW_ID FK
  }
  ADEMPIERE_PP_PRODUCT_BOM {
    NUMBER M_CHANGENOTICE_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER PP_PRODUCT_BOM_ID PK
    NUMBER M_ATTRIBUTESETINSTANCE_ID FK
    NUMBER C_UOM_ID FK
  }
  ADEMPIERE_PP_PRODUCT_BOMLINE {
    NUMBER C_UOM_ID FK
    NUMBER M_ATTRIBUTESETINSTANCE_ID FK
    NUMBER M_CHANGENOTICE_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER PP_PRODUCT_BOMLINE_ID PK
    NUMBER PP_PRODUCT_BOM_ID FK
  }
  ADEMPIERE_PP_PRODUCT_PLANNING {
    NUMBER AD_WORKFLOW_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER M_WAREHOUSE_ID FK
    NUMBER PP_PRODUCT_BOM_ID FK
    NUMBER PP_PRODUCT_PLANNING_ID PK
    NUMBER PLANNER_ID FK
    NUMBER S_RESOURCE_ID FK
    NUMBER DD_NETWORKDISTRIBUTION_ID FK
  }
  ADEMPIERE_PP_WF_NODE_PRODUCT {
    VARCHAR2 ENTITYTYPE FK
    NUMBER AD_WF_NODE_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER PP_WF_NODE_PRODUCT_ID PK
  }
  ADEMPIERE_QM_SPECIFICATION {
    NUMBER QM_SPECIFICATION_ID PK
    NUMBER M_PRODUCT_ID FK
    NUMBER PP_PRODUCT_BOM_ID FK
    NUMBER AD_WORKFLOW_ID FK
    NUMBER M_ATTRIBUTESET_ID FK
  }
  ADEMPIERE_R_CATEGORY {
    NUMBER R_CATEGORY_ID PK
    NUMBER M_PRODUCT_ID FK
  }
  ADEMPIERE_R_REQUEST {
    NUMBER R_REQUEST_ID PK
    NUMBER R_REQUESTTYPE_ID FK
    NUMBER R_GROUP_ID FK
    NUMBER R_CATEGORY_ID FK
    NUMBER R_STATUS_ID FK
    NUMBER R_RESOLUTION_ID FK
    NUMBER R_REQUESTRELATED_ID FK
    NUMBER SALESREP_ID FK
    NUMBER AD_ROLE_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER AD_USER_ID FK
    NUMBER C_CAMPAIGN_ID FK
    NUMBER C_ORDER_ID FK
    NUMBER C_INVOICE_ID FK
    NUMBER C_PAYMENT_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER C_PROJECT_ID FK
    NUMBER A_ASSET_ID FK
    NUMBER M_INOUT_ID FK
    NUMBER M_RMA_ID FK
    NUMBER AD_TABLE_ID FK
    NUMBER R_MAILTEXT_ID FK
    NUMBER R_STANDARDRESPONSE_ID FK
    NUMBER M_PRODUCTSPENT_ID FK
    NUMBER C_ACTIVITY_ID FK
    NUMBER C_INVOICEREQUEST_ID FK
    NUMBER M_CHANGEREQUEST_ID FK
    NUMBER M_FIXCHANGENOTICE_ID FK
  }
  ADEMPIERE_R_REQUESTACTION {
    NUMBER R_REQUESTACTION_ID PK
    NUMBER R_REQUEST_ID FK
    NUMBER R_GROUP_ID FK
    NUMBER R_CATEGORY_ID FK
    NUMBER R_STATUS_ID FK
    NUMBER R_RESOLUTION_ID FK
    NUMBER SALESREP_ID FK
    NUMBER AD_ROLE_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER AD_USER_ID FK
    NUMBER C_ORDER_ID FK
    NUMBER C_INVOICE_ID FK
    NUMBER C_PAYMENT_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER C_PROJECT_ID FK
    NUMBER C_ACTIVITY_ID FK
    NUMBER R_REQUESTTYPE_ID FK
    NUMBER A_ASSET_ID FK
    NUMBER M_INOUT_ID FK
    NUMBER M_RMA_ID FK
    NUMBER M_PRODUCTSPENT_ID FK
  }
  ADEMPIERE_R_REQUESTUPDATE {
    NUMBER R_REQUESTUPDATE_ID PK
    NUMBER R_REQUEST_ID FK
    NUMBER M_PRODUCTSPENT_ID FK
  }
  ADEMPIERE_S_TIMEEXPENSELINE {
    NUMBER S_TIMEEXPENSELINE_ID PK
    NUMBER S_TIMEEXPENSE_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER C_CURRENCY_ID FK
    NUMBER S_RESOURCEASSIGNMENT_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER C_PROJECT_ID FK
    NUMBER C_ACTIVITY_ID FK
    NUMBER C_CAMPAIGN_ID FK
    NUMBER C_INVOICELINE_ID FK
    NUMBER C_UOM_ID FK
    NUMBER C_ORDERLINE_ID FK
    NUMBER C_PROJECTPHASE_ID FK
    NUMBER C_PROJECTTASK_ID FK
    NUMBER S_TIMETYPE_ID FK
  }
  ADEMPIERE_S_TRAINING_CLASS {
    NUMBER S_TRAINING_CLASS_ID PK
    NUMBER S_TRAINING_ID FK
    NUMBER M_PRODUCT_ID FK
  }
  ADEMPIERE_W_BASKETLINE {
    NUMBER W_BASKETLINE_ID PK
    NUMBER W_BASKET_ID FK
    NUMBER M_PRODUCT_ID FK
  }
  ADEMPIERE_M_PRODUCT }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_M_PRODUCT }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_M_PRODUCT }o--o| ADEMPIERE_C_REVENUERECOGNITION : "C_REVENUERECOGNITION_ID"
  ADEMPIERE_M_PRODUCT }o--o| ADEMPIERE_C_SUBSCRIPTIONTYPE : "C_SUBSCRIPTIONTYPE_ID"
  ADEMPIERE_M_PRODUCT }o--|| ADEMPIERE_C_TAXCATEGORY : "C_TAXCATEGORY_ID"
  ADEMPIERE_M_PRODUCT }o--|| ADEMPIERE_C_UOM : "C_UOM_ID"
  ADEMPIERE_M_PRODUCT }o--o| ADEMPIERE_M_ATTRIBUTESET : "M_ATTRIBUTESET_ID"
  ADEMPIERE_M_PRODUCT }o--o| ADEMPIERE_M_ATTRIBUTESETINSTANCE : "M_ATTRIBUTESETINSTANCE_ID"
  ADEMPIERE_M_PRODUCT }o--o| ADEMPIERE_M_FREIGHTCATEGORY : "M_FREIGHTCATEGORY_ID"
  ADEMPIERE_M_PRODUCT }o--o| ADEMPIERE_M_LOCATOR : "M_LOCATOR_ID"
  ADEMPIERE_M_PRODUCT }o--o| ADEMPIERE_M_PARTTYPE : "M_PARTTYPE_ID"
  ADEMPIERE_M_PRODUCT }o--|| ADEMPIERE_M_PRODUCT_CATEGORY : "M_PRODUCT_CATEGORY_ID"
  ADEMPIERE_M_PRODUCT }o--o| ADEMPIERE_R_MAILTEXT : "R_MAILTEXT_ID"
  ADEMPIERE_M_PRODUCT }o--o| ADEMPIERE_AD_USER : "SALESREP_ID"
  ADEMPIERE_M_PRODUCT }o--o| ADEMPIERE_S_EXPENSETYPE : "S_EXPENSETYPE_ID"
  ADEMPIERE_M_PRODUCT }o--o| ADEMPIERE_S_RESOURCE : "S_RESOURCE_ID"
  ADEMPIERE_AD_ORG }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_C_UOM }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_C_UOM }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_M_ATTRIBUTESETINSTANCE }o--o| ADEMPIERE_M_ATTRIBUTESET : "M_ATTRIBUTESET_ID"
  ADEMPIERE_M_ATTRIBUTESETINSTANCE }o--o| ADEMPIERE_M_LOT : "M_LOT_ID"
  ADEMPIERE_M_LOCATOR }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_M_LOCATOR }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_M_PRODUCT_CATEGORY }o--o| ADEMPIERE_M_PRODUCT_CATEGORY : "M_PRODUCT_CATEGORY_PARENT_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_ORG : "AD_ORGTRX_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SUPERVISOR_ID"
  ADEMPIERE_AD_USER }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_USER }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_R_MAILTEXT : "R_DEFAULTMAILTEXT_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SALESREP_ID"
  ADEMPIERE_S_EXPENSETYPE }o--|| ADEMPIERE_C_TAXCATEGORY : "C_TAXCATEGORY_ID"
  ADEMPIERE_S_EXPENSETYPE }o--|| ADEMPIERE_C_UOM : "C_UOM_ID"
  ADEMPIERE_S_EXPENSETYPE }o--|| ADEMPIERE_M_PRODUCT_CATEGORY : "M_PRODUCT_CATEGORY_ID"
  ADEMPIERE_S_RESOURCE }o--o| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_AD_CLIENTINFO }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_CLIENTINFO }o--o| ADEMPIERE_C_UOM : "C_UOM_LENGTH_ID"
  ADEMPIERE_AD_CLIENTINFO }o--o| ADEMPIERE_C_UOM : "C_UOM_TIME_ID"
  ADEMPIERE_AD_CLIENTINFO }o--o| ADEMPIERE_C_UOM : "C_UOM_VOLUME_ID"
  ADEMPIERE_AD_CLIENTINFO }o--o| ADEMPIERE_C_UOM : "C_UOM_WEIGHT_ID"
  ADEMPIERE_AD_CLIENTINFO }o--o| ADEMPIERE_M_PRODUCT : "M_PRODUCTFREIGHT_ID"
  ADEMPIERE_A_ASSET }o--o| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_A_ASSET }o--o| ADEMPIERE_A_ASSET : "A_PARENT_ASSET_ID"
  ADEMPIERE_A_ASSET }o--o| ADEMPIERE_M_ATTRIBUTESETINSTANCE : "M_ATTRIBUTESETINSTANCE_ID"
  ADEMPIERE_A_ASSET }o--o| ADEMPIERE_M_INOUTLINE : "M_INOUTLINE_ID"
  ADEMPIERE_A_ASSET }o--o| ADEMPIERE_M_LOCATOR : "M_LOCATOR_ID"
  ADEMPIERE_A_ASSET }o--|| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_A_ASSET_ADDITION }o--|| ADEMPIERE_A_ASSET : "A_ASSET_ID"
  ADEMPIERE_A_ASSET_ADDITION }o--o| ADEMPIERE_C_INVOICELINE : "C_INVOICELINE_ID"
  ADEMPIERE_A_ASSET_ADDITION }o--o| ADEMPIERE_M_ATTRIBUTESETINSTANCE : "M_ATTRIBUTESETINSTANCE_ID"
  ADEMPIERE_A_ASSET_ADDITION }o--o| ADEMPIERE_M_INOUTLINE : "M_INOUTLINE_ID"
  ADEMPIERE_A_ASSET_ADDITION }o--o| ADEMPIERE_M_LOCATOR : "M_LOCATOR_ID"
  ADEMPIERE_A_ASSET_ADDITION }o--o| ADEMPIERE_M_MATCHINV : "M_MATCHINV_ID"
  ADEMPIERE_A_ASSET_ADDITION }o--o| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_A_ASSET_PRODUCT }o--|| ADEMPIERE_A_ASSET : "A_ASSET_ID"
  ADEMPIERE_A_ASSET_PRODUCT }o--|| ADEMPIERE_M_ATTRIBUTESETINSTANCE : "M_ATTRIBUTESETINSTANCE_ID"
  ADEMPIERE_A_ASSET_PRODUCT }o--o| ADEMPIERE_M_LOCATOR : "M_LOCATOR_ID"
  ADEMPIERE_A_ASSET_PRODUCT }o--|| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_A_REGISTRATION }o--o| ADEMPIERE_A_ASSET : "A_ASSET_ID"
  ADEMPIERE_A_REGISTRATION }o--o| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_A_REGISTRATION }o--o| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_A_REGISTRATIONPRODUCT }o--|| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_B_TOPICTYPE }o--|| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_B_TOPICTYPE }o--|| ADEMPIERE_M_PRODUCT : "M_PRODUCTMEMBER_ID"
  ADEMPIERE_C_ACCTSCHEMA_ELEMENT }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_C_ACCTSCHEMA_ELEMENT }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_C_ACCTSCHEMA_ELEMENT }o--o| ADEMPIERE_AD_ORG : "ORG_ID"
  ADEMPIERE_C_ACCTSCHEMA_ELEMENT }o--o| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_C_BPARTNER_PRODUCT }o--|| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_C_CASHPLANLINE }o--o| ADEMPIERE_AD_ORG : "AD_ORGTRX_ID"
  ADEMPIERE_C_CASHPLANLINE }o--o| ADEMPIERE_C_PROJECTPHASE : "C_PROJECTPHASE_ID"
  ADEMPIERE_C_CASHPLANLINE }o--o| ADEMPIERE_C_PROJECTTASK : "C_PROJECTTASK_ID"
  ADEMPIERE_C_CASHPLANLINE }o--o| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_C_COMMISSION }o--o| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_C_COMMISSIONLINE }o--o| ADEMPIERE_AD_ORG : "ORG_ID"
  ADEMPIERE_C_COMMISSIONLINE }o--|| ADEMPIERE_C_COMMISSION : "C_COMMISSION_ID"
  ADEMPIERE_C_COMMISSIONLINE }o--o| ADEMPIERE_M_PRODUCT_CATEGORY : "M_PRODUCT_CATEGORY_ID"
  ADEMPIERE_C_COMMISSIONLINE }o--o| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_C_INVOICELINE }o--o| ADEMPIERE_A_ASSET : "A_ASSET_ID"
  ADEMPIERE_C_INVOICELINE }o--o| ADEMPIERE_AD_ORG : "AD_ORGTRX_ID"
  ADEMPIERE_C_INVOICELINE }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_C_INVOICELINE }o--o| ADEMPIERE_C_INVOICELINE : "REF_INVOICELINE_ID"
  ADEMPIERE_C_INVOICELINE }o--o| ADEMPIERE_C_ORDERLINE : "C_ORDERLINE_ID"
  ADEMPIERE_C_INVOICELINE }o--o| ADEMPIERE_C_PROJECTPHASE : "C_PROJECTPHASE_ID"
  ADEMPIERE_C_INVOICELINE }o--o| ADEMPIERE_C_PROJECTTASK : "C_PROJECTTASK_ID"
  ADEMPIERE_C_INVOICELINE }o--o| ADEMPIERE_C_UOM : "C_UOM_ID"
  ADEMPIERE_C_INVOICELINE }o--o| ADEMPIERE_M_ATTRIBUTESETINSTANCE : "M_ATTRIBUTESETINSTANCE_ID"
  ADEMPIERE_C_INVOICELINE }o--o| ADEMPIERE_M_INOUTLINE : "M_INOUTLINE_ID"
  ADEMPIERE_C_INVOICELINE }o--o| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_C_INVOICELINE }o--o| ADEMPIERE_M_RMALINE : "M_RMALINE_ID"
  ADEMPIERE_C_LANDEDCOST }o--|| ADEMPIERE_C_INVOICELINE : "C_INVOICELINE_ID"
  ADEMPIERE_C_LANDEDCOST }o--o| ADEMPIERE_M_INOUTLINE : "M_INOUTLINE_ID"
  ADEMPIERE_C_LANDEDCOST }o--o| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_C_LANDEDCOSTALLOCATION }o--|| ADEMPIERE_C_INVOICELINE : "C_INVOICELINE_ID"
  ADEMPIERE_C_LANDEDCOSTALLOCATION }o--o| ADEMPIERE_M_ATTRIBUTESETINSTANCE : "M_ATTRIBUTESETINSTANCE_ID"
  ADEMPIERE_C_LANDEDCOSTALLOCATION }o--o| ADEMPIERE_M_INOUTLINE : "M_INOUTLINE_ID"
  ADEMPIERE_C_LANDEDCOSTALLOCATION }o--|| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_C_ORDERLINE }o--o| ADEMPIERE_AD_ORG : "AD_ORGTRX_ID"
  ADEMPIERE_C_ORDERLINE }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_C_ORDERLINE }o--o| ADEMPIERE_C_ORDERLINE : "REF_ORDERLINE_ID"
  ADEMPIERE_C_ORDERLINE }o--o| ADEMPIERE_C_PROJECTPHASE : "C_PROJECTPHASE_ID"
  ADEMPIERE_C_ORDERLINE }o--o| ADEMPIERE_C_PROJECTTASK : "C_PROJECTTASK_ID"
  ADEMPIERE_C_ORDERLINE }o--|| ADEMPIERE_C_UOM : "C_UOM_ID"
  ADEMPIERE_C_ORDERLINE }o--o| ADEMPIERE_C_ORDERLINE : "LINK_ORDERLINE_ID"
  ADEMPIERE_C_ORDERLINE }o--o| ADEMPIERE_M_ATTRIBUTESETINSTANCE : "M_ATTRIBUTESETINSTANCE_ID"
  ADEMPIERE_C_ORDERLINE }o--o| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_C_ORDERLINE }o--o| ADEMPIERE_PP_COST_COLLECTOR : "PP_COST_COLLECTOR_ID"
  ADEMPIERE_C_PHASE }o--o| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_C_POSKEY }o--o| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_C_PROJECTISSUE }o--o| ADEMPIERE_M_ATTRIBUTESETINSTANCE : "M_ATTRIBUTESETINSTANCE_ID"
  ADEMPIERE_C_PROJECTISSUE }o--o| ADEMPIERE_M_INOUTLINE : "M_INOUTLINE_ID"
  ADEMPIERE_C_PROJECTISSUE }o--|| ADEMPIERE_M_LOCATOR : "M_LOCATOR_ID"
  ADEMPIERE_C_PROJECTISSUE }o--|| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_C_PROJECTISSUE }o--o| ADEMPIERE_C_PROJECTISSUE : "REVERSAL_ID"
  ADEMPIERE_C_PROJECTISSUE }o--o| ADEMPIERE_S_TIMEEXPENSELINE : "S_TIMEEXPENSELINE_ID"
  ADEMPIERE_C_PROJECTLINE }o--o| ADEMPIERE_C_PROJECTISSUE : "C_PROJECTISSUE_ID"
  ADEMPIERE_C_PROJECTLINE }o--o| ADEMPIERE_C_PROJECTPHASE : "C_PROJECTPHASE_ID"
  ADEMPIERE_C_PROJECTLINE }o--o| ADEMPIERE_C_PROJECTTASK : "C_PROJECTTASK_ID"
  ADEMPIERE_C_PROJECTLINE }o--o| ADEMPIERE_M_PRODUCT_CATEGORY : "M_PRODUCT_CATEGORY_ID"
  ADEMPIERE_C_PROJECTLINE }o--o| ADEMPIERE_M_PRODUCTION : "M_PRODUCTION_ID"
  ADEMPIERE_C_PROJECTLINE }o--o| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_C_PROJECTPHASE }o--o| ADEMPIERE_C_PHASE : "C_PHASE_ID"
  ADEMPIERE_C_PROJECTPHASE }o--o| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_C_PROJECTTASK }o--|| ADEMPIERE_C_PROJECTPHASE : "C_PROJECTPHASE_ID"
  ADEMPIERE_C_PROJECTTASK }o--o| ADEMPIERE_C_TASK : "C_TASK_ID"
  ADEMPIERE_C_PROJECTTASK }o--o| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_C_RFQLINE }o--o| ADEMPIERE_M_ATTRIBUTESETINSTANCE : "M_ATTRIBUTESETINSTANCE_ID"
  ADEMPIERE_C_RFQLINE }o--o| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_C_RFQ_TOPICSUBSCRIBERONLY }o--o| ADEMPIERE_M_PRODUCT_CATEGORY : "M_PRODUCT_CATEGORY_ID"
  ADEMPIERE_C_RFQ_TOPICSUBSCRIBERONLY }o--o| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_C_SERVICELEVEL }o--|| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_C_SUBSCRIPTION }o--|| ADEMPIERE_C_SUBSCRIPTIONTYPE : "C_SUBSCRIPTIONTYPE_ID"
  ADEMPIERE_C_SUBSCRIPTION }o--|| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_C_TASK }o--|| ADEMPIERE_C_PHASE : "C_PHASE_ID"
  ADEMPIERE_C_TASK }o--o| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_C_TAXDEFINITION }o--o| ADEMPIERE_C_TAXCATEGORY : "C_TAXCATEGORY_ID"
  ADEMPIERE_C_TAXDEFINITION }o--o| ADEMPIERE_M_PRODUCT_CATEGORY : "M_PRODUCT_CATEGORY_ID"
  ADEMPIERE_C_TAXDEFINITION }o--o| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_C_UOM_CONVERSION }o--|| ADEMPIERE_C_UOM : "C_UOM_ID"
  ADEMPIERE_C_UOM_CONVERSION }o--|| ADEMPIERE_C_UOM : "C_UOM_TO_ID"
  ADEMPIERE_C_UOM_CONVERSION }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_C_UOM_CONVERSION }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_C_UOM_CONVERSION }o--o| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_C_VALIDCOMBINATION }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_C_VALIDCOMBINATION }o--o| ADEMPIERE_AD_ORG : "AD_ORGTRX_ID"
  ADEMPIERE_C_VALIDCOMBINATION }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_C_VALIDCOMBINATION }o--o| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_DD_ORDERLINE }o--o| ADEMPIERE_AD_ORG : "AD_ORGTRX_ID"
  ADEMPIERE_DD_ORDERLINE }o--|| ADEMPIERE_C_UOM : "C_UOM_ID"
  ADEMPIERE_DD_ORDERLINE }o--o| ADEMPIERE_M_ATTRIBUTESETINSTANCE : "M_ATTRIBUTESETINSTANCETO_ID"
  ADEMPIERE_DD_ORDERLINE }o--o| ADEMPIERE_M_ATTRIBUTESETINSTANCE : "M_ATTRIBUTESETINSTANCE_ID"
  ADEMPIERE_DD_ORDERLINE }o--|| ADEMPIERE_M_LOCATOR : "M_LOCATORTO_ID"
  ADEMPIERE_DD_ORDERLINE }o--|| ADEMPIERE_M_LOCATOR : "M_LOCATOR_ID"
  ADEMPIERE_DD_ORDERLINE }o--o| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_FACT_ACCT }o--o| ADEMPIERE_A_ASSET : "A_ASSET_ID"
  ADEMPIERE_FACT_ACCT }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_FACT_ACCT }o--o| ADEMPIERE_AD_ORG : "AD_ORGTRX_ID"
  ADEMPIERE_FACT_ACCT }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_FACT_ACCT }o--o| ADEMPIERE_C_PROJECTPHASE : "C_PROJECTPHASE_ID"
  ADEMPIERE_FACT_ACCT }o--o| ADEMPIERE_C_PROJECTTASK : "C_PROJECTTASK_ID"
  ADEMPIERE_FACT_ACCT }o--o| ADEMPIERE_C_UOM : "C_UOM_ID"
  ADEMPIERE_FACT_ACCT }o--o| ADEMPIERE_M_LOCATOR : "M_LOCATOR_ID"
  ADEMPIERE_FACT_ACCT }o--o| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_FACT_ACCT_SUMMARY }o--o| ADEMPIERE_AD_ORG : "AD_ORGTRX_ID"
  ADEMPIERE_FACT_ACCT_SUMMARY }o--o| ADEMPIERE_C_PROJECTPHASE : "C_PROJECTPHASE_ID"
  ADEMPIERE_FACT_ACCT_SUMMARY }o--o| ADEMPIERE_C_PROJECTTASK : "C_PROJECTTASK_ID"
  ADEMPIERE_FACT_ACCT_SUMMARY }o--o| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_GL_DISTRIBUTION }o--o| ADEMPIERE_AD_ORG : "ORG_ID"
  ADEMPIERE_GL_DISTRIBUTION }o--o| ADEMPIERE_AD_ORG : "AD_ORGTRX_ID"
  ADEMPIERE_GL_DISTRIBUTION }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_GL_DISTRIBUTION }o--o| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_GL_DISTRIBUTIONLINE }o--o| ADEMPIERE_AD_ORG : "ORG_ID"
  ADEMPIERE_GL_DISTRIBUTIONLINE }o--o| ADEMPIERE_AD_ORG : "AD_ORGTRX_ID"
  ADEMPIERE_GL_DISTRIBUTIONLINE }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_GL_DISTRIBUTIONLINE }o--|| ADEMPIERE_GL_DISTRIBUTION : "GL_DISTRIBUTION_ID"
  ADEMPIERE_GL_DISTRIBUTIONLINE }o--o| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_GL_JOURNALLINE }o--o| ADEMPIERE_A_ASSET : "A_ASSET_ID"
  ADEMPIERE_GL_JOURNALLINE }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_GL_JOURNALLINE }o--o| ADEMPIERE_AD_ORG : "AD_ORGTRX_ID"
  ADEMPIERE_GL_JOURNALLINE }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_GL_JOURNALLINE }o--o| ADEMPIERE_C_VALIDCOMBINATION : "ALIAS_VALIDCOMBINATION_ID"
  ADEMPIERE_GL_JOURNALLINE }o--o| ADEMPIERE_C_UOM : "C_UOM_ID"
  ADEMPIERE_GL_JOURNALLINE }o--o| ADEMPIERE_C_VALIDCOMBINATION : "C_VALIDCOMBINATION_ID"
  ADEMPIERE_GL_JOURNALLINE }o--o| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_M_BOM }o--|| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_M_BOMALTERNATIVE }o--|| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_M_BOMPRODUCT }o--o| ADEMPIERE_M_ATTRIBUTESETINSTANCE : "M_ATTRIBUTESETINSTANCE_ID"
  ADEMPIERE_M_BOMPRODUCT }o--o| ADEMPIERE_M_BOMALTERNATIVE : "M_BOMALTERNATIVE_ID"
  ADEMPIERE_M_BOMPRODUCT }o--|| ADEMPIERE_M_BOM : "M_BOM_ID"
  ADEMPIERE_M_BOMPRODUCT }o--o| ADEMPIERE_M_PRODUCTOPERATION : "M_PRODUCTOPERATION_ID"
  ADEMPIERE_M_BOMPRODUCT }o--o| ADEMPIERE_M_PRODUCT : "M_PRODUCTBOM_ID"
  ADEMPIERE_M_BP_PRICE }o--|| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_M_COMMODITYSHIPMENT }o--o| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_M_COST }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_M_COST }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_M_COST }o--|| ADEMPIERE_M_ATTRIBUTESETINSTANCE : "M_ATTRIBUTESETINSTANCE_ID"
  ADEMPIERE_M_COST }o--|| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_M_COSTDETAIL }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_M_COSTDETAIL }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_M_COSTDETAIL }o--o| ADEMPIERE_C_ORDERLINE : "C_ORDERLINE_ID"
  ADEMPIERE_M_COSTDETAIL }o--o| ADEMPIERE_C_PROJECTISSUE : "C_PROJECTISSUE_ID"
  ADEMPIERE_M_COSTDETAIL }o--|| ADEMPIERE_M_ATTRIBUTESETINSTANCE : "M_ATTRIBUTESETINSTANCE_ID"
  ADEMPIERE_M_COSTDETAIL }o--o| ADEMPIERE_M_MATCHINV : "M_MATCHINV_ID"
  ADEMPIERE_M_COSTDETAIL }o--o| ADEMPIERE_M_INOUTLINE : "M_INOUTLINE_ID"
  ADEMPIERE_M_COSTDETAIL }o--o| ADEMPIERE_M_INVENTORYLINE : "M_INVENTORYLINE_ID"
  ADEMPIERE_M_COSTDETAIL }o--o| ADEMPIERE_C_INVOICELINE : "C_INVOICELINE_ID"
  ADEMPIERE_M_COSTDETAIL }o--o| ADEMPIERE_M_MOVEMENTLINE : "M_MOVEMENTLINE_ID"
  ADEMPIERE_M_COSTDETAIL }o--o| ADEMPIERE_M_PRODUCTIONLINE : "M_PRODUCTIONLINE_ID"
  ADEMPIERE_M_COSTDETAIL }o--|| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_M_COSTDETAIL }o--o| ADEMPIERE_PP_COST_COLLECTOR : "PP_COST_COLLECTOR_ID"
  ADEMPIERE_M_COSTHISTORY }o--|| ADEMPIERE_M_ATTRIBUTESETINSTANCE : "M_ATTRIBUTESETINSTANCE_ID"
  ADEMPIERE_M_COSTHISTORY }o--|| ADEMPIERE_M_COSTDETAIL : "M_COSTDETAIL_ID"
  ADEMPIERE_M_COSTHISTORY }o--o| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_M_COSTQUEUE }o--|| ADEMPIERE_M_ATTRIBUTESETINSTANCE : "M_ATTRIBUTESETINSTANCE_ID"
  ADEMPIERE_M_COSTQUEUE }o--|| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_M_DEMANDLINE }o--|| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_M_DISCOUNTSCHEMABREAK }o--o| ADEMPIERE_M_PRODUCT_CATEGORY : "M_PRODUCT_CATEGORY_ID"
  ADEMPIERE_M_DISCOUNTSCHEMABREAK }o--o| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_M_DISCOUNTSCHEMALINE }o--o| ADEMPIERE_M_PRODUCT_CATEGORY : "M_PRODUCT_CATEGORY_ID"
  ADEMPIERE_M_DISCOUNTSCHEMALINE }o--o| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_M_DISTRIBUTIONRUNLINE }o--|| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_M_EDI }o--|| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_M_FORECASTLINE }o--|| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_M_FORECASTLINE }o--o| ADEMPIERE_AD_USER : "SALESREP_ID"
  ADEMPIERE_M_INOUTLINE }o--o| ADEMPIERE_AD_ORG : "AD_ORGTRX_ID"
  ADEMPIERE_M_INOUTLINE }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_M_INOUTLINE }o--o| ADEMPIERE_C_ORDERLINE : "C_ORDERLINE_ID"
  ADEMPIERE_M_INOUTLINE }o--o| ADEMPIERE_C_PROJECTTASK : "C_PROJECTTASK_ID"
  ADEMPIERE_M_INOUTLINE }o--|| ADEMPIERE_C_UOM : "C_UOM_ID"
  ADEMPIERE_M_INOUTLINE }o--o| ADEMPIERE_C_PROJECTPHASE : "C_PROJECTPHASE_ID"
  ADEMPIERE_M_INOUTLINE }o--o| ADEMPIERE_M_ATTRIBUTESETINSTANCE : "M_ATTRIBUTESETINSTANCE_ID"
  ADEMPIERE_M_INOUTLINE }o--o| ADEMPIERE_M_INOUTLINE : "REF_INOUTLINE_ID"
  ADEMPIERE_M_INOUTLINE }o--o| ADEMPIERE_M_LOCATOR : "M_LOCATOR_ID"
  ADEMPIERE_M_INOUTLINE }o--o| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_M_INOUTLINE }o--o| ADEMPIERE_M_RMALINE : "M_RMALINE_ID"
  ADEMPIERE_M_INOUTLINE }o--o| ADEMPIERE_M_INOUTLINE : "REVERSALLINE_ID"
  ADEMPIERE_M_INVENTORYLINE }o--o| ADEMPIERE_M_ATTRIBUTESETINSTANCE : "M_ATTRIBUTESETINSTANCE_ID"
  ADEMPIERE_M_INVENTORYLINE }o--o| ADEMPIERE_M_LOCATOR : "M_LOCATOR_ID"
  ADEMPIERE_M_INVENTORYLINE }o--|| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_M_INVENTORYLINE }o--o| ADEMPIERE_M_INVENTORYLINE : "REVERSALLINE_ID"
  ADEMPIERE_M_LOT }o--|| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_M_MATCHINV }o--|| ADEMPIERE_C_INVOICELINE : "C_INVOICELINE_ID"
  ADEMPIERE_M_MATCHINV }o--o| ADEMPIERE_M_ATTRIBUTESETINSTANCE : "M_ATTRIBUTESETINSTANCE_ID"
  ADEMPIERE_M_MATCHINV }o--o| ADEMPIERE_M_INOUTLINE : "M_INOUTLINE_ID"
  ADEMPIERE_M_MATCHINV }o--o| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_M_MATCHINV }o--o| ADEMPIERE_M_MATCHINV : "REF_MATCHINV_ID"
  ADEMPIERE_M_MATCHINV }o--o| ADEMPIERE_M_MATCHINV : "REVERSAL_ID"
  ADEMPIERE_M_MATCHPO }o--o| ADEMPIERE_C_INVOICELINE : "C_INVOICELINE_ID"
  ADEMPIERE_M_MATCHPO }o--|| ADEMPIERE_C_ORDERLINE : "C_ORDERLINE_ID"
  ADEMPIERE_M_MATCHPO }o--o| ADEMPIERE_M_ATTRIBUTESETINSTANCE : "M_ATTRIBUTESETINSTANCE_ID"
  ADEMPIERE_M_MATCHPO }o--o| ADEMPIERE_M_INOUTLINE : "M_INOUTLINE_ID"
  ADEMPIERE_M_MATCHPO }o--o| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_M_MATCHPO }o--o| ADEMPIERE_M_MATCHPO : "REF_MATCHPO_ID"
  ADEMPIERE_M_MATCHPO }o--o| ADEMPIERE_M_MATCHPO : "REVERSAL_ID"
  ADEMPIERE_M_MOVEMENTLINE }o--o| ADEMPIERE_DD_ORDERLINE : "DD_ORDERLINE_ID"
  ADEMPIERE_M_MOVEMENTLINE }o--o| ADEMPIERE_M_ATTRIBUTESETINSTANCE : "M_ATTRIBUTESETINSTANCETO_ID"
  ADEMPIERE_M_MOVEMENTLINE }o--o| ADEMPIERE_M_ATTRIBUTESETINSTANCE : "M_ATTRIBUTESETINSTANCE_ID"
  ADEMPIERE_M_MOVEMENTLINE }o--|| ADEMPIERE_M_LOCATOR : "M_LOCATOR_ID"
  ADEMPIERE_M_MOVEMENTLINE }o--|| ADEMPIERE_M_LOCATOR : "M_LOCATORTO_ID"
  ADEMPIERE_M_MOVEMENTLINE }o--|| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_M_MOVEMENTLINE }o--o| ADEMPIERE_M_MOVEMENTLINE : "REVERSALLINE_ID"
  ADEMPIERE_M_PACKAGELINE }o--|| ADEMPIERE_M_INOUTLINE : "M_INOUTLINE_ID"
  ADEMPIERE_M_PACKAGELINE }o--o| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_M_PRODUCTDOWNLOAD }o--|| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_M_PRODUCTION }o--o| ADEMPIERE_AD_ORG : "AD_ORGTRX_ID"
  ADEMPIERE_M_PRODUCTION }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_M_PRODUCTION }o--o| ADEMPIERE_C_ORDERLINE : "C_ORDERLINE_ID"
  ADEMPIERE_M_PRODUCTION }o--o| ADEMPIERE_C_PROJECTPHASE : "C_PROJECTPHASE_ID"
  ADEMPIERE_M_PRODUCTION }o--o| ADEMPIERE_C_PROJECTTASK : "C_PROJECTTASK_ID"
  ADEMPIERE_M_PRODUCTION }o--o| ADEMPIERE_M_INOUTLINE : "M_INOUTLINE_ID"
  ADEMPIERE_M_PRODUCTION }o--|| ADEMPIERE_M_LOCATOR : "M_LOCATOR_ID"
  ADEMPIERE_M_PRODUCTION }o--|| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_M_PRODUCTION }o--o| ADEMPIERE_PP_PRODUCT_BOM : "PP_PRODUCT_BOM_ID"
  ADEMPIERE_M_PRODUCTION }o--o| ADEMPIERE_M_PRODUCTION : "REVERSAL_ID"
  ADEMPIERE_M_PRODUCTIONLINE }o--o| ADEMPIERE_M_ATTRIBUTESETINSTANCE : "M_ATTRIBUTESETINSTANCE_ID"
  ADEMPIERE_M_PRODUCTIONLINE }o--|| ADEMPIERE_M_LOCATOR : "M_LOCATOR_ID"
  ADEMPIERE_M_PRODUCTIONLINE }o--o| ADEMPIERE_M_PRODUCTIONPLAN : "M_PRODUCTIONPLAN_ID"
  ADEMPIERE_M_PRODUCTIONLINE }o--|| ADEMPIERE_M_PRODUCTION : "M_PRODUCTION_ID"
  ADEMPIERE_M_PRODUCTIONLINE }o--|| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_M_PRODUCTIONPLAN }o--|| ADEMPIERE_M_LOCATOR : "M_LOCATOR_ID"
  ADEMPIERE_M_PRODUCTIONPLAN }o--|| ADEMPIERE_M_PRODUCTION : "M_PRODUCTION_ID"
  ADEMPIERE_M_PRODUCTIONPLAN }o--|| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_M_PRODUCTOPERATION }o--|| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_M_PRODUCTPRICE }o--|| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_M_PRODUCTPRICEVENDORBREAK }o--|| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_M_PRODUCT_ACCT }o--|| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_M_PRODUCT_ACCT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "P_AVERAGECOSTVARIANCE_ACCT"
  ADEMPIERE_M_PRODUCT_ACCT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "P_BURDEN_ACCT"
  ADEMPIERE_M_PRODUCT_ACCT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "P_COSTADJUSTMENT_ACCT"
  ADEMPIERE_M_PRODUCT_ACCT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "P_COSTOFPRODUCTION_ACCT"
  ADEMPIERE_M_PRODUCT_ACCT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "P_FLOORSTOCK_ACCT"
  ADEMPIERE_M_PRODUCT_ACCT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "P_INVENTORYCLEARING_ACCT"
  ADEMPIERE_M_PRODUCT_ACCT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "P_LABOR_ACCT"
  ADEMPIERE_M_PRODUCT_ACCT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "P_LANDEDCOSTCLEARING_ACCT"
  ADEMPIERE_M_PRODUCT_ACCT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "P_METHODCHANGEVARIANCE_ACCT"
  ADEMPIERE_M_PRODUCT_ACCT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "P_MIXVARIANCE_ACCT"
  ADEMPIERE_M_PRODUCT_ACCT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "P_OUTSIDEPROCESSING_ACCT"
  ADEMPIERE_M_PRODUCT_ACCT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "P_OVERHEAD_ACCT"
  ADEMPIERE_M_PRODUCT_ACCT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "P_RATEVARIANCE_ACCT"
  ADEMPIERE_M_PRODUCT_ACCT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "P_SCRAP_ACCT"
  ADEMPIERE_M_PRODUCT_ACCT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "P_USAGEVARIANCE_ACCT"
  ADEMPIERE_M_PRODUCT_ACCT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "P_WIP_ACCT"
  ADEMPIERE_M_PRODUCT_ACCT }o--|| ADEMPIERE_C_VALIDCOMBINATION : "P_ASSET_ACCT"
  ADEMPIERE_M_PRODUCT_ACCT }o--|| ADEMPIERE_C_VALIDCOMBINATION : "P_COGS_ACCT"
  ADEMPIERE_M_PRODUCT_ACCT }o--|| ADEMPIERE_C_VALIDCOMBINATION : "P_EXPENSE_ACCT"
  ADEMPIERE_M_PRODUCT_ACCT }o--|| ADEMPIERE_C_VALIDCOMBINATION : "P_INVOICEPRICEVARIANCE_ACCT"
  ADEMPIERE_M_PRODUCT_ACCT }o--|| ADEMPIERE_C_VALIDCOMBINATION : "P_PURCHASEPRICEVARIANCE_ACCT"
  ADEMPIERE_M_PRODUCT_ACCT }o--|| ADEMPIERE_C_VALIDCOMBINATION : "P_REVENUE_ACCT"
  ADEMPIERE_M_PRODUCT_ACCT }o--|| ADEMPIERE_C_VALIDCOMBINATION : "P_TRADEDISCOUNTGRANT_ACCT"
  ADEMPIERE_M_PRODUCT_ACCT }o--|| ADEMPIERE_C_VALIDCOMBINATION : "P_TRADEDISCOUNTREC_ACCT"
  ADEMPIERE_M_PRODUCT_BOM_OLD }o--|| ADEMPIERE_M_PRODUCT : "M_PRODUCTBOM_ID"
  ADEMPIERE_M_PRODUCT_BOM_OLD }o--|| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_M_PRODUCT_PO }o--o| ADEMPIERE_C_UOM : "C_UOM_ID"
  ADEMPIERE_M_PRODUCT_PO }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_M_PRODUCT_PO }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_M_PRODUCT_PO }o--|| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_M_PRODUCT_QUALITYTEST }o--|| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_M_PRODUCT_TRL }o--|| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_M_PROMOTIONGROUPLINE }o--|| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_M_RELATEDPRODUCT }o--|| ADEMPIERE_M_PRODUCT : "RELATEDPRODUCT_ID"
  ADEMPIERE_M_RELATEDPRODUCT }o--|| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_M_REPLENISH }o--o| ADEMPIERE_M_LOCATOR : "M_LOCATOR_ID"
  ADEMPIERE_M_REPLENISH }o--|| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_M_REQUISITIONLINE }o--o| ADEMPIERE_C_ORDERLINE : "C_ORDERLINE_ID"
  ADEMPIERE_M_REQUISITIONLINE }o--o| ADEMPIERE_C_UOM : "C_UOM_ID"
  ADEMPIERE_M_REQUISITIONLINE }o--o| ADEMPIERE_M_ATTRIBUTESETINSTANCE : "M_ATTRIBUTESETINSTANCE_ID"
  ADEMPIERE_M_REQUISITIONLINE }o--o| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_M_RMALINE }o--o| ADEMPIERE_M_INOUTLINE : "M_INOUTLINE_ID"
  ADEMPIERE_M_RMALINE }o--o| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_M_RMALINE }o--o| ADEMPIERE_M_RMALINE : "REF_RMALINE_ID"
  ADEMPIERE_M_STORAGEONHAND }o--|| ADEMPIERE_M_ATTRIBUTESETINSTANCE : "M_ATTRIBUTESETINSTANCE_ID"
  ADEMPIERE_M_STORAGEONHAND }o--|| ADEMPIERE_M_LOCATOR : "M_LOCATOR_ID"
  ADEMPIERE_M_STORAGEONHAND }o--|| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_M_STORAGERESERVATION }o--|| ADEMPIERE_M_ATTRIBUTESETINSTANCE : "M_ATTRIBUTESETINSTANCE_ID"
  ADEMPIERE_M_STORAGERESERVATION }o--|| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_M_SUBSTITUTE }o--|| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_M_SUBSTITUTE }o--|| ADEMPIERE_M_PRODUCT : "SUBSTITUTE_ID"
  ADEMPIERE_M_SUBSTITUTE }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_M_SUBSTITUTE }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_M_TRANSACTION }o--o| ADEMPIERE_C_PROJECTISSUE : "C_PROJECTISSUE_ID"
  ADEMPIERE_M_TRANSACTION }o--|| ADEMPIERE_M_ATTRIBUTESETINSTANCE : "M_ATTRIBUTESETINSTANCE_ID"
  ADEMPIERE_M_TRANSACTION }o--o| ADEMPIERE_M_INOUTLINE : "M_INOUTLINE_ID"
  ADEMPIERE_M_TRANSACTION }o--o| ADEMPIERE_M_INVENTORYLINE : "M_INVENTORYLINE_ID"
  ADEMPIERE_M_TRANSACTION }o--|| ADEMPIERE_M_LOCATOR : "M_LOCATOR_ID"
  ADEMPIERE_M_TRANSACTION }o--o| ADEMPIERE_M_MOVEMENTLINE : "M_MOVEMENTLINE_ID"
  ADEMPIERE_M_TRANSACTION }o--o| ADEMPIERE_M_PRODUCTIONLINE : "M_PRODUCTIONLINE_ID"
  ADEMPIERE_M_TRANSACTION }o--|| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_M_TRANSACTION }o--o| ADEMPIERE_PP_COST_COLLECTOR : "PP_COST_COLLECTOR_ID"
  ADEMPIERE_M_TRANSACTIONALLOCATION }o--|| ADEMPIERE_M_ATTRIBUTESETINSTANCE : "M_ATTRIBUTESETINSTANCE_ID"
  ADEMPIERE_M_TRANSACTIONALLOCATION }o--o| ADEMPIERE_M_INOUTLINE : "OUT_M_INOUTLINE_ID"
  ADEMPIERE_M_TRANSACTIONALLOCATION }o--o| ADEMPIERE_M_INOUTLINE : "M_INOUTLINE_ID"
  ADEMPIERE_M_TRANSACTIONALLOCATION }o--o| ADEMPIERE_M_INVENTORYLINE : "OUT_M_INVENTORYLINE_ID"
  ADEMPIERE_M_TRANSACTIONALLOCATION }o--o| ADEMPIERE_M_INVENTORYLINE : "M_INVENTORYLINE_ID"
  ADEMPIERE_M_TRANSACTIONALLOCATION }o--o| ADEMPIERE_M_PRODUCTIONLINE : "OUT_M_PRODUCTIONLINE_ID"
  ADEMPIERE_M_TRANSACTIONALLOCATION }o--o| ADEMPIERE_M_PRODUCTIONLINE : "M_PRODUCTIONLINE_ID"
  ADEMPIERE_M_TRANSACTIONALLOCATION }o--|| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_M_TRANSACTIONALLOCATION }o--o| ADEMPIERE_M_TRANSACTION : "OUT_M_TRANSACTION_ID"
  ADEMPIERE_M_TRANSACTIONALLOCATION }o--|| ADEMPIERE_M_TRANSACTION : "M_TRANSACTION_ID"
  ADEMPIERE_PA_GOALRESTRICTION }o--o| ADEMPIERE_AD_ORG : "ORG_ID"
  ADEMPIERE_PA_GOALRESTRICTION }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_PA_GOALRESTRICTION }o--o| ADEMPIERE_M_PRODUCT_CATEGORY : "M_PRODUCT_CATEGORY_ID"
  ADEMPIERE_PA_GOALRESTRICTION }o--o| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_PA_REPORTCOLUMN }o--o| ADEMPIERE_AD_ORG : "AD_ORGTRX_ID"
  ADEMPIERE_PA_REPORTCOLUMN }o--o| ADEMPIERE_AD_ORG : "ORG_ID"
  ADEMPIERE_PA_REPORTCOLUMN }o--o| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_PA_REPORTCOLUMN }o--o| ADEMPIERE_PA_REPORTCOLUMN : "OPER_1_ID"
  ADEMPIERE_PA_REPORTCOLUMN }o--o| ADEMPIERE_PA_REPORTCOLUMN : "OPER_2_ID"
  ADEMPIERE_PA_REPORTSOURCE }o--o| ADEMPIERE_AD_ORG : "AD_ORGTRX_ID"
  ADEMPIERE_PA_REPORTSOURCE }o--o| ADEMPIERE_AD_ORG : "ORG_ID"
  ADEMPIERE_PA_REPORTSOURCE }o--o| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_PP_COST_COLLECTOR }o--o| ADEMPIERE_AD_ORG : "AD_ORGTRX_ID"
  ADEMPIERE_PP_COST_COLLECTOR }o--o| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_PP_COST_COLLECTOR }o--o| ADEMPIERE_C_UOM : "C_UOM_ID"
  ADEMPIERE_PP_COST_COLLECTOR }o--o| ADEMPIERE_M_ATTRIBUTESETINSTANCE : "M_ATTRIBUTESETINSTANCE_ID"
  ADEMPIERE_PP_COST_COLLECTOR }o--|| ADEMPIERE_M_LOCATOR : "M_LOCATOR_ID"
  ADEMPIERE_PP_COST_COLLECTOR }o--|| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_PP_COST_COLLECTOR }o--o| ADEMPIERE_PP_ORDER_BOMLINE : "PP_ORDER_BOMLINE_ID"
  ADEMPIERE_PP_COST_COLLECTOR }o--|| ADEMPIERE_PP_ORDER : "PP_ORDER_ID"
  ADEMPIERE_PP_COST_COLLECTOR }o--o| ADEMPIERE_PP_COST_COLLECTOR : "REVERSAL_ID"
  ADEMPIERE_PP_COST_COLLECTOR }o--|| ADEMPIERE_S_RESOURCE : "S_RESOURCE_ID"
  ADEMPIERE_PP_COST_COLLECTOR }o--o| ADEMPIERE_AD_USER : "USER1_ID"
  ADEMPIERE_PP_COST_COLLECTOR }o--o| ADEMPIERE_AD_USER : "USER2_ID"
  ADEMPIERE_PP_MRP }o--o| ADEMPIERE_C_ORDERLINE : "C_ORDERLINE_ID"
  ADEMPIERE_PP_MRP }o--o| ADEMPIERE_DD_ORDERLINE : "DD_ORDERLINE_ID"
  ADEMPIERE_PP_MRP }o--o| ADEMPIERE_M_FORECASTLINE : "M_FORECASTLINE_ID"
  ADEMPIERE_PP_MRP }o--o| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_PP_MRP }o--o| ADEMPIERE_M_REQUISITIONLINE : "M_REQUISITIONLINE_ID"
  ADEMPIERE_PP_MRP }o--o| ADEMPIERE_AD_USER : "PLANNER_ID"
  ADEMPIERE_PP_MRP }o--o| ADEMPIERE_PP_ORDER_BOMLINE : "PP_ORDER_BOMLINE_ID"
  ADEMPIERE_PP_MRP }o--o| ADEMPIERE_PP_ORDER : "PP_ORDER_ID"
  ADEMPIERE_PP_MRP }o--o| ADEMPIERE_S_RESOURCE : "S_RESOURCE_ID"
  ADEMPIERE_PP_ORDER }o--o| ADEMPIERE_AD_ORG : "AD_ORGTRX_ID"
  ADEMPIERE_PP_ORDER }o--o| ADEMPIERE_C_ORDERLINE : "C_ORDERLINE_ID"
  ADEMPIERE_PP_ORDER }o--|| ADEMPIERE_C_UOM : "C_UOM_ID"
  ADEMPIERE_PP_ORDER }o--o| ADEMPIERE_M_ATTRIBUTESETINSTANCE : "M_ATTRIBUTESETINSTANCE_ID"
  ADEMPIERE_PP_ORDER }o--|| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_PP_ORDER }o--o| ADEMPIERE_AD_USER : "PLANNER_ID"
  ADEMPIERE_PP_ORDER }o--|| ADEMPIERE_PP_PRODUCT_BOM : "PP_PRODUCT_BOM_ID"
  ADEMPIERE_PP_ORDER }o--|| ADEMPIERE_S_RESOURCE : "S_RESOURCE_ID"
  ADEMPIERE_PP_ORDER_BOM }o--|| ADEMPIERE_C_UOM : "C_UOM_ID"
  ADEMPIERE_PP_ORDER_BOM }o--o| ADEMPIERE_M_ATTRIBUTESETINSTANCE : "M_ATTRIBUTESETINSTANCE_ID"
  ADEMPIERE_PP_ORDER_BOM }o--|| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_PP_ORDER_BOM }o--|| ADEMPIERE_PP_ORDER : "PP_ORDER_ID"
  ADEMPIERE_PP_ORDER_BOMLINE }o--o| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_PP_ORDER_BOMLINE }o--|| ADEMPIERE_C_UOM : "C_UOM_ID"
  ADEMPIERE_PP_ORDER_BOMLINE }o--o| ADEMPIERE_M_ATTRIBUTESETINSTANCE : "M_ATTRIBUTESETINSTANCE_ID"
  ADEMPIERE_PP_ORDER_BOMLINE }o--o| ADEMPIERE_M_LOCATOR : "M_LOCATOR_ID"
  ADEMPIERE_PP_ORDER_BOMLINE }o--|| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_PP_ORDER_BOMLINE }o--|| ADEMPIERE_PP_ORDER_BOM : "PP_ORDER_BOM_ID"
  ADEMPIERE_PP_ORDER_BOMLINE }o--|| ADEMPIERE_PP_ORDER : "PP_ORDER_ID"
  ADEMPIERE_PP_ORDER_COST }o--o| ADEMPIERE_M_ATTRIBUTESETINSTANCE : "M_ATTRIBUTESETINSTANCE_ID"
  ADEMPIERE_PP_ORDER_COST }o--|| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_PP_ORDER_COST }o--|| ADEMPIERE_PP_ORDER : "PP_ORDER_ID"
  ADEMPIERE_PP_ORDER_NODE_PRODUCT }o--|| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_PP_ORDER_NODE_PRODUCT }o--|| ADEMPIERE_PP_ORDER : "PP_ORDER_ID"
  ADEMPIERE_PP_PRODUCT_BOM }o--o| ADEMPIERE_C_UOM : "C_UOM_ID"
  ADEMPIERE_PP_PRODUCT_BOM }o--o| ADEMPIERE_M_ATTRIBUTESETINSTANCE : "M_ATTRIBUTESETINSTANCE_ID"
  ADEMPIERE_PP_PRODUCT_BOM }o--|| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_PP_PRODUCT_BOMLINE }o--o| ADEMPIERE_C_UOM : "C_UOM_ID"
  ADEMPIERE_PP_PRODUCT_BOMLINE }o--o| ADEMPIERE_M_ATTRIBUTESETINSTANCE : "M_ATTRIBUTESETINSTANCE_ID"
  ADEMPIERE_PP_PRODUCT_BOMLINE }o--|| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_PP_PRODUCT_BOMLINE }o--|| ADEMPIERE_PP_PRODUCT_BOM : "PP_PRODUCT_BOM_ID"
  ADEMPIERE_PP_PRODUCT_PLANNING }o--|| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_PP_PRODUCT_PLANNING }o--o| ADEMPIERE_AD_USER : "PLANNER_ID"
  ADEMPIERE_PP_PRODUCT_PLANNING }o--o| ADEMPIERE_PP_PRODUCT_BOM : "PP_PRODUCT_BOM_ID"
  ADEMPIERE_PP_PRODUCT_PLANNING }o--o| ADEMPIERE_S_RESOURCE : "S_RESOURCE_ID"
  ADEMPIERE_PP_WF_NODE_PRODUCT }o--|| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_QM_SPECIFICATION }o--|| ADEMPIERE_M_ATTRIBUTESET : "M_ATTRIBUTESET_ID"
  ADEMPIERE_QM_SPECIFICATION }o--|| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_QM_SPECIFICATION }o--o| ADEMPIERE_PP_PRODUCT_BOM : "PP_PRODUCT_BOM_ID"
  ADEMPIERE_R_CATEGORY }o--o| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_R_REQUEST }o--o| ADEMPIERE_A_ASSET : "A_ASSET_ID"
  ADEMPIERE_R_REQUEST }o--|| ADEMPIERE_AD_USER : "SALESREP_ID"
  ADEMPIERE_R_REQUEST }o--o| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_R_REQUEST }o--o| ADEMPIERE_M_PRODUCT : "M_PRODUCTSPENT_ID"
  ADEMPIERE_R_REQUEST }o--o| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_R_REQUEST }o--o| ADEMPIERE_R_CATEGORY : "R_CATEGORY_ID"
  ADEMPIERE_R_REQUEST }o--o| ADEMPIERE_R_MAILTEXT : "R_MAILTEXT_ID"
  ADEMPIERE_R_REQUEST }o--o| ADEMPIERE_R_REQUEST : "R_REQUESTRELATED_ID"
  ADEMPIERE_R_REQUESTACTION }o--o| ADEMPIERE_A_ASSET : "A_ASSET_ID"
  ADEMPIERE_R_REQUESTACTION }o--o| ADEMPIERE_AD_USER : "SALESREP_ID"
  ADEMPIERE_R_REQUESTACTION }o--o| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_R_REQUESTACTION }o--o| ADEMPIERE_M_PRODUCT : "M_PRODUCTSPENT_ID"
  ADEMPIERE_R_REQUESTACTION }o--o| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_R_REQUESTACTION }o--o| ADEMPIERE_R_CATEGORY : "R_CATEGORY_ID"
  ADEMPIERE_R_REQUESTACTION }o--|| ADEMPIERE_R_REQUEST : "R_REQUEST_ID"
  ADEMPIERE_R_REQUESTUPDATE }o--o| ADEMPIERE_M_PRODUCT : "M_PRODUCTSPENT_ID"
  ADEMPIERE_R_REQUESTUPDATE }o--|| ADEMPIERE_R_REQUEST : "R_REQUEST_ID"
  ADEMPIERE_S_TIMEEXPENSELINE }o--o| ADEMPIERE_C_INVOICELINE : "C_INVOICELINE_ID"
  ADEMPIERE_S_TIMEEXPENSELINE }o--o| ADEMPIERE_C_ORDERLINE : "C_ORDERLINE_ID"
  ADEMPIERE_S_TIMEEXPENSELINE }o--o| ADEMPIERE_C_PROJECTPHASE : "C_PROJECTPHASE_ID"
  ADEMPIERE_S_TIMEEXPENSELINE }o--o| ADEMPIERE_C_PROJECTTASK : "C_PROJECTTASK_ID"
  ADEMPIERE_S_TIMEEXPENSELINE }o--o| ADEMPIERE_C_UOM : "C_UOM_ID"
  ADEMPIERE_S_TIMEEXPENSELINE }o--o| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_S_TRAINING_CLASS }o--|| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_W_BASKETLINE }o--o| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.M_PRODUCT` |
| Mode | full |
| Hard deletes | replaced with the table |
| Evidence | about 55 rows |
| Notes | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |

## Downstream

Silver model: [ADEMPIERE__M_PRODUCT](../../target/silver/tables/adempiere__m_product.md) · read by [gold__category_region_sales](../../target/gold/marts/category_region_sales.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `M_PRODUCT_ID` | `ADEMPIERE__M_PRODUCT.M_PRODUCT_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__M_PRODUCT.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__M_PRODUCT.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__M_PRODUCT.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__M_PRODUCT.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__M_PRODUCT.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__M_PRODUCT.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__M_PRODUCT.UPDATEDBY` |  |  |
| `VALUE` | `ADEMPIERE__M_PRODUCT.VALUE` |  |  |
| `NAME` | `ADEMPIERE__M_PRODUCT.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__M_PRODUCT.DESCRIPTION` |  |  |
| `DOCUMENTNOTE` | `ADEMPIERE__M_PRODUCT.DOCUMENTNOTE` |  |  |
| `HELP` | `ADEMPIERE__M_PRODUCT.HELP` |  |  |
| `UPC` | `ADEMPIERE__M_PRODUCT.UPC` |  |  |
| `SKU` | `ADEMPIERE__M_PRODUCT.SKU` |  |  |
| `C_UOM_ID` | `ADEMPIERE__M_PRODUCT.C_UOM_ID` |  |  |
| `SALESREP_ID` | `ADEMPIERE__M_PRODUCT.SALESREP_ID` |  |  |
| `ISSUMMARY` | `ADEMPIERE__M_PRODUCT.ISSUMMARY` |  |  |
| `ISSTOCKED` | `ADEMPIERE__M_PRODUCT.ISSTOCKED` |  |  |
| `ISPURCHASED` | `ADEMPIERE__M_PRODUCT.ISPURCHASED` |  |  |
| `ISSOLD` | `ADEMPIERE__M_PRODUCT.ISSOLD` |  |  |
| `ISBOM` | `ADEMPIERE__M_PRODUCT.ISBOM` |  |  |
| `ISINVOICEPRINTDETAILS` | `ADEMPIERE__M_PRODUCT.ISINVOICEPRINTDETAILS` |  |  |
| `ISPICKLISTPRINTDETAILS` | `ADEMPIERE__M_PRODUCT.ISPICKLISTPRINTDETAILS` |  |  |
| `ISVERIFIED` | `ADEMPIERE__M_PRODUCT.ISVERIFIED` |  |  |
| `C_REVENUERECOGNITION_ID` | `ADEMPIERE__M_PRODUCT.C_REVENUERECOGNITION_ID` |  |  |
| `M_PRODUCT_CATEGORY_ID` | `ADEMPIERE__M_PRODUCT.M_PRODUCT_CATEGORY_ID` |  |  |
| `CLASSIFICATION` | `ADEMPIERE__M_PRODUCT.CLASSIFICATION` |  |  |
| `VOLUME` | `ADEMPIERE__M_PRODUCT.VOLUME` |  |  |
| `WEIGHT` | `ADEMPIERE__M_PRODUCT.WEIGHT` |  |  |
| `SHELFWIDTH` | `ADEMPIERE__M_PRODUCT.SHELFWIDTH` |  |  |
| `SHELFHEIGHT` | `ADEMPIERE__M_PRODUCT.SHELFHEIGHT` |  |  |
| `SHELFDEPTH` | `ADEMPIERE__M_PRODUCT.SHELFDEPTH` |  |  |
| `UNITSPERPALLET` | `ADEMPIERE__M_PRODUCT.UNITSPERPALLET` |  |  |
| `C_TAXCATEGORY_ID` | `ADEMPIERE__M_PRODUCT.C_TAXCATEGORY_ID` |  |  |
| `S_RESOURCE_ID` | `ADEMPIERE__M_PRODUCT.S_RESOURCE_ID` |  |  |
| `DISCONTINUED` | `ADEMPIERE__M_PRODUCT.DISCONTINUED` |  |  |
| `DISCONTINUEDBY` | `ADEMPIERE__M_PRODUCT.DISCONTINUEDBY` |  |  |
| `PROCESSING` | `ADEMPIERE__M_PRODUCT.PROCESSING` |  |  |
| `S_EXPENSETYPE_ID` | `ADEMPIERE__M_PRODUCT.S_EXPENSETYPE_ID` |  |  |
| `PRODUCTTYPE` | `ADEMPIERE__M_PRODUCT.PRODUCTTYPE` |  |  |
| `IMAGEURL` | `ADEMPIERE__M_PRODUCT.IMAGEURL` |  |  |
| `DESCRIPTIONURL` | `ADEMPIERE__M_PRODUCT.DESCRIPTIONURL` |  |  |
| `GUARANTEEDAYS` | `ADEMPIERE__M_PRODUCT.GUARANTEEDAYS` |  |  |
| `R_MAILTEXT_ID` | `ADEMPIERE__M_PRODUCT.R_MAILTEXT_ID` |  |  |
| `VERSIONNO` | `ADEMPIERE__M_PRODUCT.VERSIONNO` |  |  |
| `M_ATTRIBUTESET_ID` | `ADEMPIERE__M_PRODUCT.M_ATTRIBUTESET_ID` |  |  |
| `M_ATTRIBUTESETINSTANCE_ID` | `ADEMPIERE__M_PRODUCT.M_ATTRIBUTESETINSTANCE_ID` |  |  |
| `DOWNLOADURL` | `ADEMPIERE__M_PRODUCT.DOWNLOADURL` |  |  |
| `M_FREIGHTCATEGORY_ID` | `ADEMPIERE__M_PRODUCT.M_FREIGHTCATEGORY_ID` |  |  |
| `M_LOCATOR_ID` | `ADEMPIERE__M_PRODUCT.M_LOCATOR_ID` |  |  |
| `GUARANTEEDAYSMIN` | `ADEMPIERE__M_PRODUCT.GUARANTEEDAYSMIN` |  |  |
| `ISWEBSTOREFEATURED` | `ADEMPIERE__M_PRODUCT.ISWEBSTOREFEATURED` |  |  |
| `ISSELFSERVICE` | `ADEMPIERE__M_PRODUCT.ISSELFSERVICE` |  |  |
| `C_SUBSCRIPTIONTYPE_ID` | `ADEMPIERE__M_PRODUCT.C_SUBSCRIPTIONTYPE_ID` |  |  |
| `ISDROPSHIP` | `ADEMPIERE__M_PRODUCT.ISDROPSHIP` |  |  |
| `ISEXCLUDEAUTODELIVERY` | `ADEMPIERE__M_PRODUCT.ISEXCLUDEAUTODELIVERY` |  |  |
| `GROUP1` | `ADEMPIERE__M_PRODUCT.GROUP1` |  |  |
| `GROUP2` | `ADEMPIERE__M_PRODUCT.GROUP2` |  |  |
| `ISTOFORMULE` | `ADEMPIERE__M_PRODUCT.ISTOFORMULE` |  |  |
| `LOWLEVEL` | `ADEMPIERE__M_PRODUCT.LOWLEVEL` |  |  |
| `UNITSPERPACK` | `ADEMPIERE__M_PRODUCT.UNITSPERPACK` |  |  |
| `DISCONTINUEDAT` | `ADEMPIERE__M_PRODUCT.DISCONTINUEDAT` |  |  |
| `COPYFROM` | `ADEMPIERE__M_PRODUCT.COPYFROM` |  |  |
| `M_PRODUCT_UU` | `ADEMPIERE__M_PRODUCT.M_PRODUCT_UU` |  |  |
| `M_PARTTYPE_ID` | `ADEMPIERE__M_PRODUCT.M_PARTTYPE_ID` |  |  |
| `ISKANBAN` | `ADEMPIERE__M_PRODUCT.ISKANBAN` |  |  |
| `ISMANUFACTURED` | `ADEMPIERE__M_PRODUCT.ISMANUFACTURED` |  |  |
| `ISPHANTOM` | `ADEMPIERE__M_PRODUCT.ISPHANTOM` |  |  |
| `ISOWNBOX` | `ADEMPIERE__M_PRODUCT.ISOWNBOX` |  |  |
| `CUSTOMSTARIFFNUMBER` | `ADEMPIERE__M_PRODUCT.CUSTOMSTARIFFNUMBER` |  |  |
| `ISAUTOPRODUCE` | `ADEMPIERE__M_PRODUCT.ISAUTOPRODUCE` |  |  |
