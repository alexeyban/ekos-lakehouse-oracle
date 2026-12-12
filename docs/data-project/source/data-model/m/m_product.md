---
title: "M_PRODUCT"
order: 69
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.de3f62
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# M_PRODUCT

Area [M](../../../source/data-model/m/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_M_Product`, access level 3 - Client - Org.

## Columns

72 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `m_product_id` | Product | numeric(10,0) | PK | yes |  | Product, Service, Item |
| `ad_client_id` | Tenant | numeric(10,0) | → [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) | → [AD_ORG](../../../source/data-model/ad/ad_org.md) | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `value` | Search Key | character varying(510) |  | yes |  | Search key for the record in the format required - must be unique |
| `name` | Name | character varying(255) |  | yes |  | Alphanumeric identifier of the entity |
| `description` | Description | character varying(255) |  |  |  | Optional short description of the record |
| `documentnote` | Document Note | character varying(2000) |  |  |  | Additional information for a Document |
| `help` | Comment/Help | character varying(2000) |  |  |  | Comment or Hint |
| `upc` | UPC/EAN | character varying(30) |  |  |  | Bar Code (Universal Product Code or its superset European Article Number) |
| `sku` | SKU | character varying(30) |  |  |  | Stock Keeping Unit |
| `c_uom_id` | UOM | numeric(10,0) | → [C_UOM](../../../source/data-model/c/c_uom.md) | yes |  | Unit of Measure |
| `salesrep_id` | Sales Representative | numeric(10,0) | → [AD_USER](../../../source/data-model/ad/ad_user.md) |  |  | Sales Representative or Company Agent |
| `issummary` | Summary Level | character(1) |  | yes | `Y` yes, `N` no | This is a summary entity; default `'N'::bpchar` |
| `isstocked` | Stocked | character(1) |  | yes | `Y` yes, `N` no | Organization stocks this product; default `'Y'::bpchar` |
| `ispurchased` | Purchased | character(1) |  | yes | `Y` yes, `N` no | Organization purchases this product; default `'Y'::bpchar` |
| `issold` | Sold | character(1) |  | yes | `Y` yes, `N` no | Organization sells this product; default `'Y'::bpchar` |
| `isbom` | Bill of Materials | character(1) |  | yes | `Y` yes, `N` no | Bill of Materials; default `'N'::bpchar` |
| `isinvoiceprintdetails` | Print detail records on invoice | character(1) |  | yes | `Y` yes, `N` no | Print detail BOM elements on the invoice; default `'N'::bpchar` |
| `ispicklistprintdetails` | Print detail records on pick list | character(1) |  | yes | `Y` yes, `N` no | Print detail BOM elements on the pick list; default `'N'::bpchar` |
| `isverified` | Verified | character(1) |  | yes | `Y` yes, `N` no | The BOM configuration has been verified; default `'N'::bpchar` |
| `c_revenuerecognition_id` | Revenue Recognition | numeric(10,0) | → [C_REVENUERECOGNITION](../../../source/data-model/c/c_revenuerecognition.md) |  |  | Method for recording revenue |
| `m_product_category_id` | Product Category | numeric(10,0) | → [M_PRODUCT_CATEGORY](../../../source/data-model/m/m_product_category.md) | yes |  | Category of a Product |
| `classification` | Classification | character varying(12) |  |  |  | Classification for grouping |
| `volume` | Volume | numeric |  |  |  | Volume of a product; default `0` |
| `weight` | Weight | numeric |  |  |  | Weight of a product; default `0` |
| `shelfwidth` | Shelf Width | numeric(10,0) |  |  |  | Shelf width required |
| `shelfheight` | Shelf Height | numeric |  |  |  | Shelf height required |
| `shelfdepth` | Shelf Depth | numeric(10,0) |  |  |  | Shelf depth required |
| `unitsperpallet` | Units Per Pallet | numeric |  |  |  | Units Per Pallet |
| `c_taxcategory_id` | Tax Category | numeric(10,0) | → [C_TAXCATEGORY](../../../source/data-model/c/c_taxcategory.md) | yes |  | Tax Category |
| `s_resource_id` | Resource | numeric(10,0) | → [S_RESOURCE](../../../source/data-model/s/s_resource.md) |  |  | Resource |
| `discontinued` | Discontinued | character(1) |  |  | `Y` yes, `N` no | This product is no longer available; default `'N'::bpchar` |
| `discontinuedby` |  | timestamp without time zone |  |  |  |  |
| `processing` | Process Now | character(1) |  |  | `Y` yes, `N` no | Process Now |
| `s_expensetype_id` | Expense Type | numeric(10,0) | → [S_EXPENSETYPE](../../../source/data-model/s/s_expensetype.md) |  |  | Expense report type |
| `producttype` | Product Type | character(1) |  | yes | `A` Asset, `E` Expense type, `I` Item, [3 more](#codes) | Type of product; default `'I'::bpchar` |
| `imageurl` | Image URL | character varying(120) |  |  |  | URL of  image |
| `descriptionurl` | Description URL | character varying(120) |  |  |  | URL for the description |
| `guaranteedays` | Guarantee Days | numeric(10,0) |  |  |  | Number of days the product is guaranteed or available |
| `r_mailtext_id` | Mail Template | numeric(10,0) | → [R_MAILTEXT](../../../source/data-model/r/r_mailtext.md) |  |  | Text templates for mailings |
| `versionno` | Version No | character varying(20) |  |  |  | Version Number |
| `m_attributeset_id` | Attribute Set | numeric(10,0) | → [M_ATTRIBUTESET](../../../source/data-model/m/m_attributeset.md) |  |  | Product Attribute Set |
| `m_attributesetinstance_id` | Attribute Set Instance | numeric(10,0) | → [M_ATTRIBUTESETINSTANCE](../../../source/data-model/m/m_attributesetinstance.md) |  |  | Product Attribute Set Instance; default `0` |
| `downloadurl` |  | character varying(120) |  |  |  |  |
| `m_freightcategory_id` | Freight Category | numeric(10,0) | → [M_FREIGHTCATEGORY](../../../source/data-model/m/m_freightcategory.md) |  |  | Category of the Freight |
| `m_locator_id` | Locator | numeric(10,0) | → [M_LOCATOR](../../../source/data-model/m/m_locator.md) |  |  | Warehouse Locator |
| `guaranteedaysmin` | Min Guarantee Days | numeric(10,0) |  |  |  | Minimum number of guarantee days |
| `iswebstorefeatured` | Featured in Web Store | character(1) |  | yes | `Y` yes, `N` no | If selected, the product is displayed in the initial or any empty search; default `'N'::bpchar` |
| `isselfservice` | Self-Service | character(1) |  | yes | `Y` yes, `N` no | This is a Self-Service entry or this entry can be changed via Self-Service; default `'Y'::bpchar` |
| `c_subscriptiontype_id` | Subscription Type | numeric(10,0) | → [C_SUBSCRIPTIONTYPE](../../../source/data-model/c/c_subscriptiontype.md) |  |  | Type of subscription |
| `isdropship` | Drop Shipment | character(1) |  | yes | `Y` yes, `N` no | Drop Shipments are sent directly to the Drop Shipment Location; default `'N'::bpchar` |
| `isexcludeautodelivery` | Exclude Auto Delivery | character(1) |  | yes | `Y` yes, `N` no | Exclude from automatic Delivery; default `'N'::bpchar` |
| `group1` | Group1 | character varying(255) |  |  |  | Group1 |
| `group2` | Group2 | character varying(255) |  |  |  | Group2 |
| `istoformule` |  | character(1) |  |  |  |  |
| `lowlevel` | Low Level | numeric(10,0) |  | yes |  | The Low Level is used to calculate the material plan and determines if a net requirement should be exploited; default `(0)::numeric` |
| `unitsperpack` | Units Per Pack | numeric(10,0) |  | yes |  | The Units Per Pack indicates the no of units of a product packed together.; default `1` |
| `discontinuedat` | Discontinued At | timestamp without time zone |  |  |  | Discontinued At indicates Date when product was discontinued |
| `copyfrom` | Copy From | character(1) |  |  |  | Copy From Record; default `NULL::bpchar` |
| `m_product_uu` | M_Product_UU | character varying(36) |  |  |  | M_Product_UU; default `NULL::character varying` |
| `m_parttype_id` | Part Type | numeric(10,0) | → [M_PARTTYPE](../../../source/data-model/m/m_parttype.md) |  |  | Part Type; default `NULL::numeric` |
| `iskanban` | Kanban controlled | character(1) |  | yes | `Y` yes, `N` no | This part is Kanban controlled; default `'N'::bpchar` |
| `ismanufactured` | Manufactured | character(1) |  | yes | `Y` yes, `N` no | This product is manufactured; default `'N'::bpchar` |
| `isphantom` | Phantom | character(1) |  |  | `Y` yes, `N` no | Phantom Component; default `'N'::bpchar` |
| `isownbox` | Own Box | character(1) |  | yes | `Y` yes, `N` no | Own Box; default `'N'::bpchar` |
| `customstariffnumber` | Customs Tariff Number | character varying(20) |  |  |  | Customs Tariff Number, usually the HS-Code |
| `isautoproduce` | Auto Produce | character(1) |  | yes | `Y` yes, `N` no | Auto create production to fulfill shipment; default `'N'::bpchar` |

## Check constraints

| name | expression |
|---|---|
| `m_product.m_product_discontinued_check` | `discontinued = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `m_product.m_product_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `m_product.m_product_isautoproduce_check` | `isautoproduce = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `m_product.m_product_isbom_check` | `isbom = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `m_product.m_product_isinvoiceprintdetails_check` | `isinvoiceprintdetails = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `m_product.m_product_iskanban_check` | `iskanban = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `m_product.m_product_ismanufactured_check` | `ismanufactured = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `m_product.m_product_isownbox_check` | `isownbox = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `m_product.m_product_ispicklistprintdetails_check` | `ispicklistprintdetails = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `m_product.m_product_ispurchased_check` | `ispurchased = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `m_product.m_product_issold_check` | `issold = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `m_product.m_product_isstocked_check` | `isstocked = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `m_product.m_product_istoformule_check` | `istoformule = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `m_product.m_product_isverified_check` | `isverified = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | m_product.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [AD_ORG](../../../source/data-model/ad/ad_org.md) | m_product.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [AD_USER](../../../source/data-model/ad/ad_user.md) | m_product.salesrep_id → ad_user.ad_user_id | NO ACTION |
| [C_REVENUERECOGNITION](../../../source/data-model/c/c_revenuerecognition.md) | m_product.c_revenuerecognition_id → c_revenuerecognition.c_revenuerecognition_id | NO ACTION |
| [C_SUBSCRIPTIONTYPE](../../../source/data-model/c/c_subscriptiontype.md) | m_product.c_subscriptiontype_id → c_subscriptiontype.c_subscriptiontype_id | NO ACTION |
| [C_TAXCATEGORY](../../../source/data-model/c/c_taxcategory.md) | m_product.c_taxcategory_id → c_taxcategory.c_taxcategory_id | NO ACTION |
| [C_UOM](../../../source/data-model/c/c_uom.md) | m_product.c_uom_id → c_uom.c_uom_id | NO ACTION |
| [M_ATTRIBUTESET](../../../source/data-model/m/m_attributeset.md) | m_product.m_attributeset_id → m_attributeset.m_attributeset_id | CASCADE |
| [M_ATTRIBUTESETINSTANCE](../../../source/data-model/m/m_attributesetinstance.md) | m_product.m_attributesetinstance_id → m_attributesetinstance.m_attributesetinstance_id | NO ACTION |
| [M_FREIGHTCATEGORY](../../../source/data-model/m/m_freightcategory.md) | m_product.m_freightcategory_id → m_freightcategory.m_freightcategory_id | NO ACTION |
| [M_LOCATOR](../../../source/data-model/m/m_locator.md) | m_product.m_locator_id → m_locator.m_locator_id | NO ACTION |
| [M_PARTTYPE](../../../source/data-model/m/m_parttype.md) | m_product.m_parttype_id → m_parttype.m_parttype_id | NO ACTION |
| [M_PRODUCT_CATEGORY](../../../source/data-model/m/m_product_category.md) | m_product.m_product_category_id → m_product_category.m_product_category_id | NO ACTION |
| [R_MAILTEXT](../../../source/data-model/r/r_mailtext.md) | m_product.r_mailtext_id → r_mailtext.r_mailtext_id | NO ACTION |
| [S_EXPENSETYPE](../../../source/data-model/s/s_expensetype.md) | m_product.s_expensetype_id → s_expensetype.s_expensetype_id | NO ACTION |
| [S_RESOURCE](../../../source/data-model/s/s_resource.md) | m_product.s_resource_id → s_resource.s_resource_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [AD_CLIENTINFO](../../../source/data-model/ad/ad_clientinfo.md) | ad_clientinfo.m_productfreight_id → m_product.m_product_id | NO ACTION |
| [A_ASSET](../../../source/data-model/a/a_asset.md) | a_asset.m_product_id → m_product.m_product_id | NO ACTION |
| [A_ASSET_ADDITION](../../../source/data-model/a/a_asset_addition.md) | a_asset_addition.m_product_id → m_product.m_product_id | NO ACTION |
| [A_ASSET_PRODUCT](../../../source/data-model/a/a_asset_product.md) | a_asset_product.m_product_id → m_product.m_product_id | NO ACTION |
| [A_REGISTRATION](../../../source/data-model/a/a_registration.md) | a_registration.m_product_id → m_product.m_product_id | NO ACTION |
| [A_REGISTRATIONPRODUCT](../../../source/data-model/a/a_registrationproduct.md) | a_registrationproduct.m_product_id → m_product.m_product_id | NO ACTION |
| [B_TOPICTYPE](../../../source/data-model/b/b_topictype.md) | b_topictype.m_product_id → m_product.m_product_id | NO ACTION |
| [C_ACCTSCHEMA_ELEMENT](../../../source/data-model/c/c_acctschema_element.md) | c_acctschema_element.m_product_id → m_product.m_product_id | NO ACTION |
| [C_BPARTNER_PRODUCT](../../../source/data-model/c/c_bpartner_product.md) | c_bpartner_product.m_product_id → m_product.m_product_id | CASCADE |
| [C_CASHPLANLINE](../../../source/data-model/c/c_cashplanline.md) | c_cashplanline.m_product_id → m_product.m_product_id | NO ACTION |
| [C_COMMISSION](../../../source/data-model/c/c_commission.md) | c_commission.m_product_id → m_product.m_product_id | NO ACTION |
| [C_COMMISSIONLINE](../../../source/data-model/c/c_commissionline.md) | c_commissionline.m_product_id → m_product.m_product_id | NO ACTION |
| [C_INVOICELINE](../../../source/data-model/c/c_invoiceline.md) | c_invoiceline.m_product_id → m_product.m_product_id | NO ACTION |
| [C_LANDEDCOST](../../../source/data-model/c/c_landedcost.md) | c_landedcost.m_product_id → m_product.m_product_id | NO ACTION |
| [C_LANDEDCOSTALLOCATION](../../../source/data-model/c/c_landedcostallocation.md) | c_landedcostallocation.m_product_id → m_product.m_product_id | NO ACTION |
| [C_ORDERLINE](../../../source/data-model/c/c_orderline.md) | c_orderline.m_product_id → m_product.m_product_id | NO ACTION |
| [C_PHASE](../../../source/data-model/c/c_phase.md) | c_phase.m_product_id → m_product.m_product_id | NO ACTION |
| [C_POSKEY](../../../source/data-model/c/c_poskey.md) | c_poskey.m_product_id → m_product.m_product_id | NO ACTION |
| [C_PROJECTISSUE](../../../source/data-model/c/c_projectissue.md) | c_projectissue.m_product_id → m_product.m_product_id | NO ACTION |
| [C_PROJECTLINE](../../../source/data-model/c/c_projectline.md) | c_projectline.m_product_id → m_product.m_product_id | NO ACTION |
| [C_PROJECTPHASE](../../../source/data-model/c/c_projectphase.md) | c_projectphase.m_product_id → m_product.m_product_id | NO ACTION |
| [C_PROJECTTASK](../../../source/data-model/c/c_projecttask.md) | c_projecttask.m_product_id → m_product.m_product_id | NO ACTION |
| [C_RFQLINE](../../../source/data-model/c/c_rfqline.md) | c_rfqline.m_product_id → m_product.m_product_id | NO ACTION |
| [C_RFQ_TOPICSUBSCRIBERONLY](../../../source/data-model/c/c_rfq_topicsubscriberonly.md) | c_rfq_topicsubscriberonly.m_product_id → m_product.m_product_id | NO ACTION |
| [C_SERVICELEVEL](../../../source/data-model/c/c_servicelevel.md) | c_servicelevel.m_product_id → m_product.m_product_id | NO ACTION |
| [C_SUBSCRIPTION](../../../source/data-model/c/c_subscription.md) | c_subscription.m_product_id → m_product.m_product_id | NO ACTION |
| [C_TASK](../../../source/data-model/c/c_task.md) | c_task.m_product_id → m_product.m_product_id | NO ACTION |
| [C_TAXDEFINITION](../../../source/data-model/c/c_taxdefinition.md) | c_taxdefinition.m_product_id → m_product.m_product_id | NO ACTION |
| [C_UOM_CONVERSION](../../../source/data-model/c/c_uom_conversion.md) | c_uom_conversion.m_product_id → m_product.m_product_id | NO ACTION |
| [C_VALIDCOMBINATION](../../../source/data-model/c/c_validcombination.md) | c_validcombination.m_product_id → m_product.m_product_id | NO ACTION |
| [DD_ORDERLINE](../../../source/data-model/dd/dd_orderline.md) | dd_orderline.m_product_id → m_product.m_product_id | NO ACTION |
| [FACT_ACCT](../../../source/data-model/fact/fact_acct.md) | fact_acct.m_product_id → m_product.m_product_id | NO ACTION |
| [FACT_ACCT_SUMMARY](../../../source/data-model/fact/fact_acct_summary.md) | fact_acct_summary.m_product_id → m_product.m_product_id | NO ACTION |
| [GL_DISTRIBUTION](../../../source/data-model/gl/gl_distribution.md) | gl_distribution.m_product_id → m_product.m_product_id | NO ACTION |
| [GL_DISTRIBUTIONLINE](../../../source/data-model/gl/gl_distributionline.md) | gl_distributionline.m_product_id → m_product.m_product_id | NO ACTION |
| [GL_JOURNALLINE](../../../source/data-model/gl/gl_journalline.md) | gl_journalline.m_product_id → m_product.m_product_id | NO ACTION |
| `I_ASSET` | i_asset.m_product_id → m_product.m_product_id | NO ACTION |
| `I_FAJOURNAL` | i_fajournal.m_product_id → m_product.m_product_id | NO ACTION |
| `I_FIXEDASSET` | i_fixedasset.m_product_id → m_product.m_product_id | NO ACTION |
| `I_GLJOURNAL` | i_gljournal.m_product_id → m_product.m_product_id | SET NULL |
| `I_INVENTORY` | i_inventory.m_product_id → m_product.m_product_id | SET NULL |
| `I_INVOICE` | i_invoice.m_product_id → m_product.m_product_id | SET NULL |
| `I_MOVEMENT` | i_movement.m_product_id → m_product.m_product_id | NO ACTION |
| `I_ORDER` | i_order.m_product_id → m_product.m_product_id | SET NULL |
| `I_PRICELIST` | i_pricelist.m_product_id → m_product.m_product_id | NO ACTION |
| `I_PRODUCT` | i_product.m_product_id → m_product.m_product_id | SET NULL |
| `I_PRODUCTPLANNING` | i_productplanning.m_product_id → m_product.m_product_id | NO ACTION |
| [M_BOM](../../../source/data-model/m/m_bom.md) | m_bom.m_product_id → m_product.m_product_id | CASCADE |
| [M_BOMALTERNATIVE](../../../source/data-model/m/m_bomalternative.md) | m_bomalternative.m_product_id → m_product.m_product_id | CASCADE |
| [M_BOMPRODUCT](../../../source/data-model/m/m_bomproduct.md) | m_bomproduct.m_productbom_id → m_product.m_product_id | NO ACTION |
| [M_BP_PRICE](../../../source/data-model/m/m_bp_price.md) | m_bp_price.m_product_id → m_product.m_product_id | NO ACTION |
| [M_COMMODITYSHIPMENT](../../../source/data-model/m/m_commodityshipment.md) | m_commodityshipment.m_product_id → m_product.m_product_id | NO ACTION |
| [M_COST](../../../source/data-model/m/m_cost.md) | m_cost.m_product_id → m_product.m_product_id | NO ACTION |
| [M_COSTDETAIL](../../../source/data-model/m/m_costdetail.md) | m_costdetail.m_product_id → m_product.m_product_id | NO ACTION |
| [M_COSTHISTORY](../../../source/data-model/m/m_costhistory.md) | m_costhistory.m_product_id → m_product.m_product_id | NO ACTION |
| [M_COSTQUEUE](../../../source/data-model/m/m_costqueue.md) | m_costqueue.m_product_id → m_product.m_product_id | NO ACTION |
| [M_DEMANDLINE](../../../source/data-model/m/m_demandline.md) | m_demandline.m_product_id → m_product.m_product_id | CASCADE |
| [M_DISCOUNTSCHEMABREAK](../../../source/data-model/m/m_discountschemabreak.md) | m_discountschemabreak.m_product_id → m_product.m_product_id | NO ACTION |
| [M_DISCOUNTSCHEMALINE](../../../source/data-model/m/m_discountschemaline.md) | m_discountschemaline.m_product_id → m_product.m_product_id | SET NULL |
| [M_DISTRIBUTIONRUNLINE](../../../source/data-model/m/m_distributionrunline.md) | m_distributionrunline.m_product_id → m_product.m_product_id | NO ACTION |
| [M_EDI](../../../source/data-model/m/m_edi.md) | m_edi.m_product_id → m_product.m_product_id | NO ACTION |
| [M_FORECASTLINE](../../../source/data-model/m/m_forecastline.md) | m_forecastline.m_product_id → m_product.m_product_id | CASCADE |
| [M_INOUTLINE](../../../source/data-model/m/m_inoutline.md) | m_inoutline.m_product_id → m_product.m_product_id | NO ACTION |
| [M_INVENTORYLINE](../../../source/data-model/m/m_inventoryline.md) | m_inventoryline.m_product_id → m_product.m_product_id | NO ACTION |
| [M_LOT](../../../source/data-model/m/m_lot.md) | m_lot.m_product_id → m_product.m_product_id | NO ACTION |
| [M_MATCHINV](../../../source/data-model/m/m_matchinv.md) | m_matchinv.m_product_id → m_product.m_product_id | NO ACTION |
| [M_MATCHPO](../../../source/data-model/m/m_matchpo.md) | m_matchpo.m_product_id → m_product.m_product_id | NO ACTION |
| [M_MOVEMENTLINE](../../../source/data-model/m/m_movementline.md) | m_movementline.m_product_id → m_product.m_product_id | NO ACTION |
| [M_PACKAGELINE](../../../source/data-model/m/m_packageline.md) | m_packageline.m_product_id → m_product.m_product_id | NO ACTION |
| [M_PRODUCTDOWNLOAD](../../../source/data-model/m/m_productdownload.md) | m_productdownload.m_product_id → m_product.m_product_id | NO ACTION |
| [M_PRODUCTION](../../../source/data-model/m/m_production.md) | m_production.m_product_id → m_product.m_product_id | NO ACTION |
| [M_PRODUCTIONLINE](../../../source/data-model/m/m_productionline.md) | m_productionline.m_product_id → m_product.m_product_id | NO ACTION |
| [M_PRODUCTIONPLAN](../../../source/data-model/m/m_productionplan.md) | m_productionplan.m_product_id → m_product.m_product_id | NO ACTION |
| [M_PRODUCTOPERATION](../../../source/data-model/m/m_productoperation.md) | m_productoperation.m_product_id → m_product.m_product_id | CASCADE |
| [M_PRODUCTPRICE](../../../source/data-model/m/m_productprice.md) | m_productprice.m_product_id → m_product.m_product_id | CASCADE |
| [M_PRODUCTPRICEVENDORBREAK](../../../source/data-model/m/m_productpricevendorbreak.md) | m_productpricevendorbreak.m_product_id → m_product.m_product_id | NO ACTION |
| [M_PRODUCT_ACCT](../../../source/data-model/m/m_product_acct.md) | m_product_acct.m_product_id → m_product.m_product_id | CASCADE |
| [M_PRODUCT_BOM_OLD](../../../source/data-model/m/m_product_bom_old.md) | m_product_bom_old.m_productbom_id → m_product.m_product_id | NO ACTION |
| [M_PRODUCT_PO](../../../source/data-model/m/m_product_po.md) | m_product_po.m_product_id → m_product.m_product_id | CASCADE |
| [M_PRODUCT_QUALITYTEST](../../../source/data-model/m/m_product_qualitytest.md) | m_product_qualitytest.m_product_id → m_product.m_product_id | NO ACTION |
| [M_PRODUCT_TRL](../../../source/data-model/m/m_product_trl.md) | m_product_trl.m_product_id → m_product.m_product_id | CASCADE |
| [M_PROMOTIONGROUPLINE](../../../source/data-model/m/m_promotiongroupline.md) | m_promotiongroupline.m_product_id → m_product.m_product_id | NO ACTION |
| [M_RELATEDPRODUCT](../../../source/data-model/m/m_relatedproduct.md) | m_relatedproduct.m_product_id → m_product.m_product_id | CASCADE |
| [M_REPLENISH](../../../source/data-model/m/m_replenish.md) | m_replenish.m_product_id → m_product.m_product_id | CASCADE |
| [M_REQUISITIONLINE](../../../source/data-model/m/m_requisitionline.md) | m_requisitionline.m_product_id → m_product.m_product_id | NO ACTION |
| [M_RMALINE](../../../source/data-model/m/m_rmaline.md) | m_rmaline.m_product_id → m_product.m_product_id | NO ACTION |
| [M_STORAGEONHAND](../../../source/data-model/m/m_storageonhand.md) | m_storageonhand.m_product_id → m_product.m_product_id | NO ACTION |
| [M_STORAGERESERVATION](../../../source/data-model/m/m_storagereservation.md) | m_storagereservation.m_product_id → m_product.m_product_id | NO ACTION |
| `M_STORAGERESERVATIONLOG` | m_storagereservationlog.m_product_id → m_product.m_product_id | NO ACTION |
| [M_SUBSTITUTE](../../../source/data-model/m/m_substitute.md) | m_substitute.m_product_id → m_product.m_product_id | CASCADE |
| [M_TRANSACTION](../../../source/data-model/m/m_transaction.md) | m_transaction.m_product_id → m_product.m_product_id | NO ACTION |
| [M_TRANSACTIONALLOCATION](../../../source/data-model/m/m_transactionallocation.md) | m_transactionallocation.m_product_id → m_product.m_product_id | NO ACTION |
| [PA_GOALRESTRICTION](../../../source/data-model/pa/pa_goalrestriction.md) | pa_goalrestriction.m_product_id → m_product.m_product_id | NO ACTION |
| [PA_REPORTCOLUMN](../../../source/data-model/pa/pa_reportcolumn.md) | pa_reportcolumn.m_product_id → m_product.m_product_id | NO ACTION |
| [PA_REPORTSOURCE](../../../source/data-model/pa/pa_reportsource.md) | pa_reportsource.m_product_id → m_product.m_product_id | NO ACTION |
| [PP_COST_COLLECTOR](../../../source/data-model/pp/pp_cost_collector.md) | pp_cost_collector.m_product_id → m_product.m_product_id | NO ACTION |
| [PP_MRP](../../../source/data-model/pp/pp_mrp.md) | pp_mrp.m_product_id → m_product.m_product_id | NO ACTION |
| [PP_ORDER](../../../source/data-model/pp/pp_order.md) | pp_order.m_product_id → m_product.m_product_id | NO ACTION |
| [PP_ORDER_BOM](../../../source/data-model/pp/pp_order_bom.md) | pp_order_bom.m_product_id → m_product.m_product_id | NO ACTION |
| [PP_ORDER_BOMLINE](../../../source/data-model/pp/pp_order_bomline.md) | pp_order_bomline.m_product_id → m_product.m_product_id | NO ACTION |
| [PP_ORDER_COST](../../../source/data-model/pp/pp_order_cost.md) | pp_order_cost.m_product_id → m_product.m_product_id | NO ACTION |
| [PP_ORDER_NODE_PRODUCT](../../../source/data-model/pp/pp_order_node_product.md) | pp_order_node_product.m_product_id → m_product.m_product_id | NO ACTION |
| [PP_PRODUCT_BOM](../../../source/data-model/pp/pp_product_bom.md) | pp_product_bom.m_product_id → m_product.m_product_id | NO ACTION |
| [PP_PRODUCT_BOMLINE](../../../source/data-model/pp/pp_product_bomline.md) | pp_product_bomline.m_product_id → m_product.m_product_id | NO ACTION |
| [PP_PRODUCT_PLANNING](../../../source/data-model/pp/pp_product_planning.md) | pp_product_planning.m_product_id → m_product.m_product_id | NO ACTION |
| [PP_WF_NODE_PRODUCT](../../../source/data-model/pp/pp_wf_node_product.md) | pp_wf_node_product.m_product_id → m_product.m_product_id | NO ACTION |
| [QM_SPECIFICATION](../../../source/data-model/qm/qm_specification.md) | qm_specification.m_product_id → m_product.m_product_id | NO ACTION |
| [R_CATEGORY](../../../source/data-model/r/r_category.md) | r_category.m_product_id → m_product.m_product_id | NO ACTION |
| [R_REQUEST](../../../source/data-model/r/r_request.md) | r_request.m_product_id → m_product.m_product_id | NO ACTION |
| [R_REQUESTACTION](../../../source/data-model/r/r_requestaction.md) | r_requestaction.m_product_id → m_product.m_product_id | NO ACTION |
| [R_REQUESTUPDATE](../../../source/data-model/r/r_requestupdate.md) | r_requestupdate.m_productspent_id → m_product.m_product_id | NO ACTION |
| [S_TIMEEXPENSELINE](../../../source/data-model/s/s_timeexpenseline.md) | s_timeexpenseline.m_product_id → m_product.m_product_id | NO ACTION |
| [S_TRAINING_CLASS](../../../source/data-model/s/s_training_class.md) | s_training_class.m_product_id → m_product.m_product_id | NO ACTION |
| `T_DISTRIBUTIONRUNDETAIL` | t_distributionrundetail.m_product_id → m_product.m_product_id | CASCADE |
| `T_INVENTORYVALUE` | t_inventoryvalue.m_product_id → m_product.m_product_id | CASCADE |
| `T_REPLENISH` | t_replenish.m_product_id → m_product.m_product_id | CASCADE |
| `T_TRANSACTION` | t_transaction.m_product_id → m_product.m_product_id | CASCADE |
| [W_BASKETLINE](../../../source/data-model/w/w_basketline.md) | w_basketline.m_product_id → m_product.m_product_id | NO ACTION |

```mermaid
erDiagram
  AD_CLIENT ||--o{ M_PRODUCT : ""
  AD_ORG ||--o{ M_PRODUCT : ""
  AD_USER ||--o{ M_PRODUCT : ""
  C_REVENUERECOGNITION ||--o{ M_PRODUCT : ""
  M_PRODUCT ||--o{ AD_CLIENTINFO : ""
  M_PRODUCT ||--o{ A_ASSET : ""
  M_PRODUCT ||--o{ A_ASSET_ADDITION : ""
  M_PRODUCT ||--o{ A_ASSET_PRODUCT : ""
  M_PRODUCT ||--o{ A_REGISTRATION : ""
  M_PRODUCT ||--o{ A_REGISTRATIONPRODUCT : ""
  M_PRODUCT ||--o{ B_TOPICTYPE : ""
  M_PRODUCT ||--o{ C_ACCTSCHEMA_ELEMENT : ""
  M_PRODUCT ||--o{ C_BPARTNER_PRODUCT : ""
  M_PRODUCT ||--o{ C_CASHPLANLINE : ""
  M_PRODUCT ||--o{ C_COMMISSION : ""
  M_PRODUCT ||--o{ C_COMMISSIONLINE : ""
  M_PRODUCT ||--o{ C_INVOICELINE : ""
  M_PRODUCT ||--o{ C_LANDEDCOST : ""
  M_PRODUCT ||--o{ C_LANDEDCOSTALLOCATION : ""
  M_PRODUCT ||--o{ C_ORDERLINE : ""
  M_PRODUCT ||--o{ C_PHASE : ""
  M_PRODUCT ||--o{ C_POSKEY : ""
  M_PRODUCT ||--o{ C_PROJECTISSUE : ""
  M_PRODUCT ||--o{ C_PROJECTLINE : ""
  M_PRODUCT ||--o{ C_PROJECTPHASE : ""
  M_PRODUCT ||--o{ C_PROJECTTASK : ""
  M_PRODUCT ||--o{ C_RFQLINE : ""
  M_PRODUCT ||--o{ C_RFQ_TOPICSUBSCRIBERONLY : ""
  M_PRODUCT ||--o{ C_SERVICELEVEL : ""
```

105 more neighbour(s) not drawn.

## Codes

The values the application's code names for 1 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `PRODUCTTYPE` | `A` | Asset |
| `PRODUCTTYPE` | `E` | Expense type |
| `PRODUCTTYPE` | `I` | Item |
| `PRODUCTTYPE` | `O` | Online |
| `PRODUCTTYPE` | `R` | Resource |
| `PRODUCTTYPE` | `S` | Service |

## How it changes

- updates: **raw_sql_skips_updated**
- deletes: **deleted_by_app, deleted_by_cascade**
- change log: **unknown**
- evidence: 6 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared |
|---|---|---|
| component | `org.adempiere.base` | read, update |
| component | `org.adempiere.base.process` | read, update |
| component | `org.adempiere.base.callout` | read |
| component | `org.adempiere.ui` | read |
| component | `org.adempiere.ui.zk` | read |
| routine | [BOMPRICELIMIT](../../../source/logic/bompricelimit.md) | read |
| routine | [BOMPRICELIST](../../../source/logic/bompricelist.md) | read |
| routine | [BOMPRICESTD](../../../source/logic/bompricestd.md) | read |
| routine | [BOMQTYONHAND](../../../source/logic/bomqtyonhand.md) | read |
| routine | [BOMQTYONHANDFORRESERVATION](../../../source/logic/bomqtyonhandforreservation.md) | read |
| routine | [BOMQTYORDERED](../../../source/logic/bomqtyordered.md) | read |
| routine | [BOMQTYRESERVED](../../../source/logic/bomqtyreserved.md) | read |
| routine | [BOMQtyOnHand](../../../source/logic/bomqtyonhand.md) | read |
| routine | [BOMQtyOnHandForReservation](../../../source/logic/bomqtyonhandforreservation.md) | read |
| routine | [Bomqtyonhand](../../../source/logic/bomqtyonhand.md) | read |
| routine | [BomqtyonhandASI](../../../source/logic/bomqtyonhandasi.md) | read |
| routine | [Bomqtyordered](../../../source/logic/bomqtyordered.md) | read |
| routine | [BomqtyorderedASI](../../../source/logic/bomqtyorderedasi.md) | read |
| routine | [Bomqtyreserved](../../../source/logic/bomqtyreserved.md) | read |
| routine | [BomqtyreservedASI](../../../source/logic/bomqtyreservedasi.md) | read |
| routine | `M_INOUT_CANDIDATE_V` | read |
| routine | [M_Product_Delete](../../../source/logic/m_product_delete.md) | read |
| routine | [bompricelimit](../../../source/logic/bompricelimit.md) | read |
| routine | [bompricelist](../../../source/logic/bompricelist.md) | read |
| routine | [bompricestd](../../../source/logic/bompricestd.md) | read |
| routine | [bomqtyonhand](../../../source/logic/bomqtyonhand.md) | read |
| routine | [bomqtyordered](../../../source/logic/bomqtyordered.md) | read |
| routine | [bomqtyreserved](../../../source/logic/bomqtyreserved.md) | read |
| routine | `c_invoice_createfrom_v` | read |
| routine | `c_invoice_linetax_v` | read |
| routine | `c_invoice_linetax_vt` | read |
| routine | `c_order_linetax_v` | read |
| routine | `c_order_linetax_vt` | read |
| routine | `c_project_details_v` | read |
| routine | `c_project_details_vt` | read |
| routine | `c_rfqresponseline_v` | read |
| routine | `c_rfqresponseline_vt` | read |
| routine | `m_inout_candidate_v` | read |
| routine | `m_inout_createfrom_v` | read |
| routine | `m_inout_line_v` | read |
| routine | `m_inout_line_vt` | read |
| routine | `m_inout_lineconfirm_v` | read |
| routine | `m_inout_lineconfirm_vt` | read |
| routine | `m_movement_candidate_v` | read |
| routine | `m_packagelines_avail_v` | read |
| routine | `m_product_stock_v` | read |
| routine | `m_product_substituterelated_v` | read |
| routine | [prodqtyordered](../../../source/logic/prodqtyordered.md) | read |
| routine | [prodqtyreserved](../../../source/logic/prodqtyreserved.md) | read |
| routine | `rv_c_invoiceline` | read |
| routine | `rv_cost` | read |
| routine | `rv_costdetail` | read |
| routine | `rv_costsummary` | read |
| routine | `rv_fact_acct` | read |
| routine | `rv_fact_adaxa` | read |
| routine | `rv_m_forecast` | read |
| routine | `rv_m_product_whereused_v` | read |
| routine | `rv_m_transaction` | read |
| routine | `rv_pp_mrp` | read |
| routine | `rv_pp_order` | read |
| routine | `rv_pp_order_receipt_issue` | read |
| routine | `rv_pp_order_storage` | read |
| routine | `rv_storage` | read |
| routine | `rv_storage_per_product` | read |
| routine | `rv_transaction` | read |
| routine | `rv_warehouseprice` | read |
| routine | `x_packagelineweight` | read |

## Schema history

94 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2026-02-10T14:28 | iD12 | `add_column` | IsBOMPriceOverride | IDEMPIERE-6845 |
| 2026-02-10T14:28 | iD12 | `add_column` | IsBOMPriceOverride | IDEMPIERE-6845 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2022-03-26T18:37 | iD10 | `modify_column` | Value | IDEMPIERE-4550 |
| 2022-03-26T18:37 | iD10 | `modify_column` | Value | IDEMPIERE-4550 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `model_column_missing` | `columns.IsBOMPriceOverride` | unexplained |
| `mandatory_but_nullable` | `columns.IsPhantom.nullable` | unexplained |
| `mandatory_but_nullable` | `columns.M_AttributeSetInstance_ID.nullable` | unexplained |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.m_product.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
