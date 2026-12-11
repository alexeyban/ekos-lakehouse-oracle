---
title: "Logical model — X"
order: 1
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-LOG
purpose: "Entities, attributes, relationships and cardinality of the source, independent of the engine."
owner: "Data Architect"
status: generated
version: 1.c0a9a2
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# Logical model — X

Entities of area **X** with their attributes and relationships, independent of the engine: a logical type instead of the engine's, no indexes. The columns every table carries are on the [logical model](../../source/logical-model.md) page, not repeated here.

```mermaid
erDiagram
  X_COMMODITYSHIPMENT {
    text CountryOfManufacture
    text ExportLicenseNum
    text HarmonizedCode
    identifier M_Product_ID
    identifier X_CommodityShipment_ID PK
    text X_CommodityShipment_UU
  }
  X_DEPOSITBATCH {
    identifier C_BankAccount_ID
    identifier C_DocType_ID
    text CreateFrom
    timestamp DateDeposit
    timestamp DateDoc
    amount DepositAmt
    text DocStatus
    text DocumentNo
    text Processed
    text Processing
    identifier X_DepositBatch_ID PK
    text X_DepositBatch_UU
  }
  X_DEPOSITBATCHLINE {
    identifier C_Payment_ID
    number Line
    amount PayAmt
    text Processed
    text Processing
    identifier X_DepositBatch_ID
    identifier X_DepositBatchLine_ID PK
    text X_DepositBatchLine_UU
  }
  X_ONLINETRXHISTORY {
    identifier AD_Table_ID
    flag IsError
    identifier Record_ID
    text TextMsg
    identifier X_OnlineTrxHistory_ID PK
    text X_OnlineTrxHistory_UU
  }
  X_SHIPPER {
    flag IsInternational
    flag IsOnline
    flag IsResidential
    flag IsSaturdayDelivery
    text ShippingServiceCode
    text TrackingURL
    identifier X_Shipper_ID PK
    text X_Shipper_UU
    identifier X_ShippingProcessor_ID
  }
  X_SHIPPERLABELS {
    number Height
    flag IsDefault
    text LabelPrintMethod
    text Value
    number Width
    identifier X_Shipper_ID
    identifier X_ShipperLabels_ID PK
    text X_ShipperLabels_UU
  }
  X_SHIPPERPACKAGING {
    flag IsDefault
    text Value
    number Weight
    identifier X_Shipper_ID
    identifier X_ShipperPackaging_ID PK
    text X_ShipperPackaging_UU
  }
  X_SHIPPERPICKUPTYPES {
    flag IsDefault
    text Value
    identifier X_Shipper_ID
    identifier X_ShipperPickupTypes_ID PK
    text X_ShipperPickupTypes_UU
  }
  X_SHIPPINGPROCESSOR {
    text HostAddress
    number HostPort
    text ProxyAddress
    text ProxyLogon
    text ProxyPassword
    number ProxyPort
    text ServicePath
    text ShippingProcessorClass
    identifier X_ShippingProcessor_ID PK
    text X_ShippingProcessor_UU
  }
```
