---
title: "Area M"
order: 16
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.b88d23
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# Area M

124 table(s), 123 in scope.

```mermaid
erDiagram
  M_ATTRIBUTESET ||--o{ M_ATTRIBUTESETINSTANCE : ""
  M_ATTRIBUTESET ||--o{ M_PRODUCT : ""
  M_ATTRIBUTESETINSTANCE ||--o{ M_BOMPRODUCT : ""
  M_ATTRIBUTESETINSTANCE ||--o{ M_COSTDETAIL : ""
  M_ATTRIBUTESETINSTANCE ||--o{ M_COSTHISTORY : ""
  M_ATTRIBUTESETINSTANCE ||--o{ M_INOUTLINE : ""
  M_ATTRIBUTESETINSTANCE ||--o{ M_INVENTORYLINE : ""
  M_ATTRIBUTESETINSTANCE ||--o{ M_MATCHINV : ""
  M_ATTRIBUTESETINSTANCE ||--o{ M_MATCHPO : ""
  M_ATTRIBUTESETINSTANCE ||--o{ M_MOVEMENTLINE : ""
  M_ATTRIBUTESETINSTANCE ||--o{ M_PRODUCT : ""
  M_ATTRIBUTESETINSTANCE ||--o{ M_PRODUCTIONLINE : ""
  M_ATTRIBUTESETINSTANCE ||--o{ M_TRANSACTION : ""
  M_ATTRIBUTESETINSTANCE ||--o{ M_TRANSACTIONALLOCATION : ""
  M_COSTDETAIL ||--o{ M_COSTHISTORY : ""
  M_INOUT ||--o{ M_INOUT : ""
  M_INOUT ||--o{ M_INOUTLINE : ""
  M_INOUT ||--o{ M_PACKAGE : ""
  M_INOUT ||--o{ M_RMA : ""
  M_INOUT ||--o{ M_SHIPPINGTRANSACTION : ""
  M_INOUTLINE ||--o{ M_COSTDETAIL : ""
  M_INOUTLINE ||--o{ M_INOUTLINE : ""
  M_INOUTLINE ||--o{ M_MATCHINV : ""
  M_INOUTLINE ||--o{ M_MATCHPO : ""
  M_INOUTLINE ||--o{ M_PRODUCTION : ""
  M_INOUTLINE ||--o{ M_RMALINE : ""
  M_INOUTLINE ||--o{ M_TRANSACTION : ""
  M_INOUTLINE ||--o{ M_TRANSACTIONALLOCATION : ""
  M_INVENTORY ||--o{ M_INVENTORY : ""
  M_INVENTORY ||--o{ M_INVENTORYLINE : ""
  M_INVENTORYLINE ||--o{ M_COSTDETAIL : ""
  M_INVENTORYLINE ||--o{ M_INVENTORYLINE : ""
  M_INVENTORYLINE ||--o{ M_TRANSACTION : ""
  M_INVENTORYLINE ||--o{ M_TRANSACTIONALLOCATION : ""
  M_LOCATOR ||--o{ M_INOUTLINE : ""
  M_LOCATOR ||--o{ M_INVENTORYLINE : ""
  M_LOCATOR ||--o{ M_MOVEMENTLINE : ""
  M_LOCATOR ||--o{ M_PRODUCT : ""
  M_LOCATOR ||--o{ M_PRODUCTION : ""
  M_LOCATOR ||--o{ M_PRODUCTIONLINE : ""
  M_LOCATOR ||--o{ M_TRANSACTION : ""
  M_LOCATOR ||--o{ M_WAREHOUSE : ""
  M_MATCHINV ||--o{ M_COSTDETAIL : ""
  M_MATCHINV ||--o{ M_MATCHINV : ""
  M_MATCHPO ||--o{ M_MATCHPO : ""
  M_MOVEMENT ||--o{ M_MOVEMENT : ""
  M_MOVEMENT ||--o{ M_MOVEMENTLINE : ""
  M_MOVEMENTLINE ||--o{ M_COSTDETAIL : ""
  M_MOVEMENTLINE ||--o{ M_MOVEMENTLINE : ""
  M_MOVEMENTLINE ||--o{ M_TRANSACTION : ""
  M_PACKAGE ||--o{ M_SHIPPINGTRANSACTION : ""
  M_PRICELIST ||--o{ M_PRICELIST : ""
  M_PRICELIST ||--o{ M_PRICELIST_VERSION : ""
  M_PRICELIST_VERSION ||--o{ M_PRICELIST_VERSION : ""
  M_PRODUCT ||--o{ M_BOMPRODUCT : ""
  M_PRODUCT ||--o{ M_COSTDETAIL : ""
  M_PRODUCT ||--o{ M_COSTHISTORY : ""
  M_PRODUCT ||--o{ M_INOUTLINE : ""
  M_PRODUCT ||--o{ M_INVENTORYLINE : ""
  M_PRODUCT ||--o{ M_MATCHINV : ""
  M_PRODUCT ||--o{ M_MATCHPO : ""
  M_PRODUCT ||--o{ M_MOVEMENTLINE : ""
  M_PRODUCT ||--o{ M_PRODUCTION : ""
  M_PRODUCT ||--o{ M_PRODUCTIONLINE : ""
  M_PRODUCT ||--o{ M_RMALINE : ""
  M_PRODUCT ||--o{ M_TRANSACTION : ""
  M_PRODUCT ||--o{ M_TRANSACTIONALLOCATION : ""
  M_PRODUCTION ||--o{ M_PRODUCTION : ""
  M_PRODUCTION ||--o{ M_PRODUCTIONLINE : ""
  M_PRODUCTIONLINE ||--o{ M_COSTDETAIL : ""
  M_PRODUCTIONLINE ||--o{ M_TRANSACTION : ""
  M_PRODUCTIONLINE ||--o{ M_TRANSACTIONALLOCATION : ""
  M_PRODUCT_CATEGORY ||--o{ M_PRODUCT : ""
  M_PRODUCT_CATEGORY ||--o{ M_PRODUCT_CATEGORY : ""
  M_RMA ||--o{ M_INOUT : ""
  M_RMA ||--o{ M_RMA : ""
  M_RMA ||--o{ M_RMALINE : ""
  M_RMALINE ||--o{ M_INOUTLINE : ""
  M_RMALINE ||--o{ M_RMALINE : ""
  M_SHIPPER ||--o{ M_INOUT : ""
  M_SHIPPER ||--o{ M_MOVEMENT : ""
  M_SHIPPER ||--o{ M_PACKAGE : ""
  M_SHIPPER ||--o{ M_SHIPPINGTRANSACTION : ""
  M_SHIPPERCFG ||--o{ M_SHIPPER : ""
  M_TRANSACTION ||--o{ M_TRANSACTIONALLOCATION : ""
  M_WAREHOUSE ||--o{ M_INOUT : ""
  M_WAREHOUSE ||--o{ M_INVENTORY : ""
  M_WAREHOUSE ||--o{ M_LOCATOR : ""
  M_WAREHOUSE ||--o{ M_MOVEMENT : ""
  M_WAREHOUSE ||--o{ M_SHIPPINGTRANSACTION : ""
  M_WAREHOUSE ||--o{ M_WAREHOUSE : ""
  M_ATTRIBUTE {
  }
```

The diagram shows the 30 most connected tables; 93 more are listed below.

| table | class | scope | rows | description |
|---|---|---|---|---|
| [M_ATTRIBUTE](../../../source/data-model/m/m_attribute.md) | business | in |  |  |
| [M_ATTRIBUTEINSTANCE](../../../source/data-model/m/m_attributeinstance.md) | business | in |  |  |
| [M_ATTRIBUTEINSTANCELINE](../../../source/data-model/m/m_attributeinstanceline.md) | business | in |  |  |
| [M_ATTRIBUTESEARCH](../../../source/data-model/m/m_attributesearch.md) | business | in |  |  |
| [M_ATTRIBUTESET](../../../source/data-model/m/m_attributeset.md) | business | in |  |  |
| [M_ATTRIBUTESETEXCLUDE](../../../source/data-model/m/m_attributesetexclude.md) | business | in |  |  |
| [M_ATTRIBUTESETINSTANCE](../../../source/data-model/m/m_attributesetinstance.md) | business | in |  |  |
| [M_ATTRIBUTEUSE](../../../source/data-model/m/m_attributeuse.md) | business | in |  |  |
| [M_ATTRIBUTEVALUE](../../../source/data-model/m/m_attributevalue.md) | business | in |  |  |
| [M_BOM](../../../source/data-model/m/m_bom.md) | business | in |  |  |
| [M_BOMALTERNATIVE](../../../source/data-model/m/m_bomalternative.md) | business | in |  |  |
| [M_BOMPRODUCT](../../../source/data-model/m/m_bomproduct.md) | business | in |  |  |
| [M_BP_PRICE](../../../source/data-model/m/m_bp_price.md) | business | in |  |  |
| [M_CHANGENOTICE](../../../source/data-model/m/m_changenotice.md) | business | in |  |  |
| [M_CHANGEREQUEST](../../../source/data-model/m/m_changerequest.md) | business | in |  |  |
| [M_COMMODITYSHIPMENT](../../../source/data-model/m/m_commodityshipment.md) | business | in |  |  |
| [M_COST](../../../source/data-model/m/m_cost.md) | business | in |  |  |
| [M_COSTDETAIL](../../../source/data-model/m/m_costdetail.md) | business | in |  |  |
| [M_COSTELEMENT](../../../source/data-model/m/m_costelement.md) | business | in |  |  |
| [M_COSTHISTORY](../../../source/data-model/m/m_costhistory.md) | business | in |  |  |
| [M_COSTQUEUE](../../../source/data-model/m/m_costqueue.md) | business | in |  |  |
| [M_COSTTYPE](../../../source/data-model/m/m_costtype.md) | business | in |  |  |
| [M_DEMAND](../../../source/data-model/m/m_demand.md) | business | in |  |  |
| [M_DEMANDDETAIL](../../../source/data-model/m/m_demanddetail.md) | business | in |  |  |
| [M_DEMANDLINE](../../../source/data-model/m/m_demandline.md) | business | in |  |  |
| [M_DISCOUNTSCHEMA](../../../source/data-model/m/m_discountschema.md) | business | in |  |  |
| [M_DISCOUNTSCHEMABREAK](../../../source/data-model/m/m_discountschemabreak.md) | business | in |  |  |
| [M_DISCOUNTSCHEMALINE](../../../source/data-model/m/m_discountschemaline.md) | business | in |  |  |
| [M_DISTRIBUTIONLIST](../../../source/data-model/m/m_distributionlist.md) | business | in |  |  |
| [M_DISTRIBUTIONLISTLINE](../../../source/data-model/m/m_distributionlistline.md) | business | in |  |  |
| [M_DISTRIBUTIONRUN](../../../source/data-model/m/m_distributionrun.md) | business | in |  |  |
| [M_DISTRIBUTIONRUNLINE](../../../source/data-model/m/m_distributionrunline.md) | business | in |  |  |
| [M_EDI](../../../source/data-model/m/m_edi.md) | business | in |  |  |
| [M_EDI_INFO](../../../source/data-model/m/m_edi_info.md) | business | in |  |  |
| [M_FORECAST](../../../source/data-model/m/m_forecast.md) | business | in |  |  |
| [M_FORECASTLINE](../../../source/data-model/m/m_forecastline.md) | business | in |  |  |
| [M_FREIGHT](../../../source/data-model/m/m_freight.md) | business | in |  |  |
| [M_FREIGHTCATEGORY](../../../source/data-model/m/m_freightcategory.md) | business | in |  |  |
| [M_INOUT](../../../source/data-model/m/m_inout.md) | business | in |  |  |
| [M_INOUTCONFIRM](../../../source/data-model/m/m_inoutconfirm.md) | business | in |  |  |
| [M_INOUTLINE](../../../source/data-model/m/m_inoutline.md) | business | in |  |  |
| [M_INOUTLINECONFIRM](../../../source/data-model/m/m_inoutlineconfirm.md) | business | in |  |  |
| [M_INOUTLINEMA](../../../source/data-model/m/m_inoutlinema.md) | business | in |  |  |
| [M_INVENTORY](../../../source/data-model/m/m_inventory.md) | business | in |  |  |
| [M_INVENTORYLINE](../../../source/data-model/m/m_inventoryline.md) | business | in |  |  |
| [M_INVENTORYLINEMA](../../../source/data-model/m/m_inventorylinema.md) | business | in |  |  |
| [M_LOCATOR](../../../source/data-model/m/m_locator.md) | business | in |  |  |
| [M_LOCATORTYPE](../../../source/data-model/m/m_locatortype.md) | business | in |  |  |
| [M_LOT](../../../source/data-model/m/m_lot.md) | business | in |  |  |
| [M_LOTCTL](../../../source/data-model/m/m_lotctl.md) | business | in |  |  |
| [M_LOTCTLEXCLUDE](../../../source/data-model/m/m_lotctlexclude.md) | business | in |  |  |
| [M_MATCHINV](../../../source/data-model/m/m_matchinv.md) | business | in |  |  |
| [M_MATCHPO](../../../source/data-model/m/m_matchpo.md) | business | in |  |  |
| [M_MOVEMENT](../../../source/data-model/m/m_movement.md) | business | in |  |  |
| [M_MOVEMENTCONFIRM](../../../source/data-model/m/m_movementconfirm.md) | business | in |  |  |
| [M_MOVEMENTLINE](../../../source/data-model/m/m_movementline.md) | business | in |  |  |
| [M_MOVEMENTLINECONFIRM](../../../source/data-model/m/m_movementlineconfirm.md) | business | in |  |  |
| [M_MOVEMENTLINEMA](../../../source/data-model/m/m_movementlinema.md) | business | in |  |  |
| [M_OPERATIONRESOURCE](../../../source/data-model/m/m_operationresource.md) | business | in |  |  |
| [M_PACKAGE](../../../source/data-model/m/m_package.md) | business | in |  |  |
| [M_PACKAGELINE](../../../source/data-model/m/m_packageline.md) | business | in |  |  |
| [M_PACKAGEMPS](../../../source/data-model/m/m_packagemps.md) | business | in |  |  |
| [M_PARTTYPE](../../../source/data-model/m/m_parttype.md) | business | in |  |  |
| [M_PERPETUALINV](../../../source/data-model/m/m_perpetualinv.md) | business | in |  |  |
| [M_PRICELIST](../../../source/data-model/m/m_pricelist.md) | business | in |  |  |
| [M_PRICELIST_TRL](../../../source/data-model/m/m_pricelist_trl.md) | translation | in |  |  |
| [M_PRICELIST_VERSION](../../../source/data-model/m/m_pricelist_version.md) | business | in |  |  |
| [M_PRICELIST_VERSION_TRL](../../../source/data-model/m/m_pricelist_version_trl.md) | translation | in |  |  |
| [M_PRODUCT](../../../source/data-model/m/m_product.md) | business | in |  |  |
| [M_PRODUCTDOWNLOAD](../../../source/data-model/m/m_productdownload.md) | business | in |  |  |
| [M_PRODUCTION](../../../source/data-model/m/m_production.md) | business | in |  |  |
| [M_PRODUCTIONLINE](../../../source/data-model/m/m_productionline.md) | business | in |  |  |
| [M_PRODUCTIONLINEMA](../../../source/data-model/m/m_productionlinema.md) | business | in |  |  |
| [M_PRODUCTIONPLAN](../../../source/data-model/m/m_productionplan.md) | business | in |  |  |
| [M_PRODUCTOPERATION](../../../source/data-model/m/m_productoperation.md) | business | in |  |  |
| [M_PRODUCTPRICE](../../../source/data-model/m/m_productprice.md) | business | in |  |  |
| [M_PRODUCTPRICEVENDORBREAK](../../../source/data-model/m/m_productpricevendorbreak.md) | business | in |  |  |
| [M_PRODUCT_ACCT](../../../source/data-model/m/m_product_acct.md) | business | in |  |  |
| [M_PRODUCT_BOM_OLD](../../../source/data-model/m/m_product_bom_old.md) | business | in |  |  |
| [M_PRODUCT_CATEGORY](../../../source/data-model/m/m_product_category.md) | business | in |  |  |
| [M_PRODUCT_CATEGORY_ACCT](../../../source/data-model/m/m_product_category_acct.md) | business | in |  |  |
| [M_PRODUCT_CATEGORY_TRL](../../../source/data-model/m/m_product_category_trl.md) | translation | in |  |  |
| [M_PRODUCT_PO](../../../source/data-model/m/m_product_po.md) | business | in |  |  |
| [M_PRODUCT_QUALITYTEST](../../../source/data-model/m/m_product_qualitytest.md) | business | in |  |  |
| [M_PRODUCT_TRL](../../../source/data-model/m/m_product_trl.md) | translation | in |  |  |
| [M_PROMOTION](../../../source/data-model/m/m_promotion.md) | business | in |  |  |
| [M_PROMOTIONDISTRIBUTION](../../../source/data-model/m/m_promotiondistribution.md) | business | in |  |  |
| [M_PROMOTIONGROUP](../../../source/data-model/m/m_promotiongroup.md) | business | in |  |  |
| [M_PROMOTIONGROUPLINE](../../../source/data-model/m/m_promotiongroupline.md) | business | in |  |  |
| [M_PROMOTIONLINE](../../../source/data-model/m/m_promotionline.md) | business | in |  |  |
| [M_PROMOTIONPRECONDITION](../../../source/data-model/m/m_promotionprecondition.md) | business | in |  |  |
| [M_PROMOTIONREWARD](../../../source/data-model/m/m_promotionreward.md) | business | in |  |  |
| [M_QUALITYTEST](../../../source/data-model/m/m_qualitytest.md) | business | in |  |  |
| [M_QUALITYTESTRESULT](../../../source/data-model/m/m_qualitytestresult.md) | business | in |  |  |
| [M_RELATEDPRODUCT](../../../source/data-model/m/m_relatedproduct.md) | business | in |  |  |
| [M_REPLENISH](../../../source/data-model/m/m_replenish.md) | business | in |  |  |
| [M_REQUISITION](../../../source/data-model/m/m_requisition.md) | business | in |  |  |
| [M_REQUISITIONLINE](../../../source/data-model/m/m_requisitionline.md) | business | in |  |  |
| [M_RMA](../../../source/data-model/m/m_rma.md) | business | in |  |  |
| [M_RMALINE](../../../source/data-model/m/m_rmaline.md) | business | in |  |  |
| [M_RMATAX](../../../source/data-model/m/m_rmatax.md) | business | in |  |  |
| [M_RMATYPE](../../../source/data-model/m/m_rmatype.md) | business | in |  |  |
| [M_SERNOCTL](../../../source/data-model/m/m_sernoctl.md) | business | in |  |  |
| [M_SERNOCTLEXCLUDE](../../../source/data-model/m/m_sernoctlexclude.md) | business | in |  |  |
| [M_SHIPPER](../../../source/data-model/m/m_shipper.md) | business | in |  |  |
| [M_SHIPPERCFG](../../../source/data-model/m/m_shippercfg.md) | business | in |  |  |
| [M_SHIPPERLABELS](../../../source/data-model/m/m_shipperlabels.md) | business | in |  |  |
| [M_SHIPPERLABELSCFG](../../../source/data-model/m/m_shipperlabelscfg.md) | business | in |  |  |
| [M_SHIPPERPACKAGING](../../../source/data-model/m/m_shipperpackaging.md) | business | in |  |  |
| [M_SHIPPERPACKAGINGCFG](../../../source/data-model/m/m_shipperpackagingcfg.md) | business | in |  |  |
| [M_SHIPPERPICKUPTYPES](../../../source/data-model/m/m_shipperpickuptypes.md) | business | in |  |  |
| [M_SHIPPERPICKUPTYPESCFG](../../../source/data-model/m/m_shipperpickuptypescfg.md) | business | in |  |  |
| [M_SHIPPINGPROCESSOR](../../../source/data-model/m/m_shippingprocessor.md) | business | in |  |  |
| [M_SHIPPINGPROCESSORCFG](../../../source/data-model/m/m_shippingprocessorcfg.md) | business | in |  |  |
| [M_SHIPPINGTRANSACTION](../../../source/data-model/m/m_shippingtransaction.md) | business | in |  |  |
| [M_SHIPPINGTRANSACTIONLINE](../../../source/data-model/m/m_shippingtransactionline.md) | business | in |  |  |
| [M_STORAGEONHAND](../../../source/data-model/m/m_storageonhand.md) | business | in |  |  |
| [M_STORAGERESERVATION](../../../source/data-model/m/m_storagereservation.md) | business | in |  |  |
| `M_STORAGERESERVATIONLOG` | log | out |  |  |
| [M_SUBSTITUTE](../../../source/data-model/m/m_substitute.md) | business | in |  |  |
| [M_TRANSACTION](../../../source/data-model/m/m_transaction.md) | business | in |  |  |
| [M_TRANSACTIONALLOCATION](../../../source/data-model/m/m_transactionallocation.md) | business | in |  |  |
| [M_WAREHOUSE](../../../source/data-model/m/m_warehouse.md) | business | in |  |  |
| [M_WAREHOUSE_ACCT](../../../source/data-model/m/m_warehouse_acct.md) | business | in |  |  |
