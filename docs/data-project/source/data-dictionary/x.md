---
title: "Data dictionary — X"
order: 1
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-DICT
purpose: "Every source column with its business name, meaning and allowed values."
owner: "Data Steward"
status: generated
version: 1.b86106
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# Data dictionary — X

Every column of area **X**. Allowed values come from code lists, the application model's yes/no columns, check constraints and references; no value is ever read from a row.

| table | column | type | nullable | logical type | business name | description | allowed values |
|---|---|---|---|---|---|---|---|
| [X_COMMODITYSHIPMENT](../../source/data-model/x/x_commodityshipment.md) | `AD_Client_ID` | NUMERIC(10) | no | identifier |  |  |  |
| [X_COMMODITYSHIPMENT](../../source/data-model/x/x_commodityshipment.md) | `AD_Org_ID` | NUMERIC(10) | no | identifier |  |  |  |
| [X_COMMODITYSHIPMENT](../../source/data-model/x/x_commodityshipment.md) | `CountryOfManufacture` | VARCHAR(10) | no | text |  |  |  |
| [X_COMMODITYSHIPMENT](../../source/data-model/x/x_commodityshipment.md) | `Created` | TIMESTAMP | no | timestamp |  |  |  |
| [X_COMMODITYSHIPMENT](../../source/data-model/x/x_commodityshipment.md) | `CreatedBy` | NUMERIC(10) | no | number |  |  |  |
| [X_COMMODITYSHIPMENT](../../source/data-model/x/x_commodityshipment.md) | `Description` | VARCHAR(255) | yes | text |  |  |  |
| [X_COMMODITYSHIPMENT](../../source/data-model/x/x_commodityshipment.md) | `ExportLicenseNum` | VARCHAR(30) | yes | text |  |  |  |
| [X_COMMODITYSHIPMENT](../../source/data-model/x/x_commodityshipment.md) | `HarmonizedCode` | VARCHAR(30) | no | text |  |  |  |
| [X_COMMODITYSHIPMENT](../../source/data-model/x/x_commodityshipment.md) | `IsActive` | CHAR(1) | no | flag |  |  | check `IsActive IN ('Y', 'N')` |
| [X_COMMODITYSHIPMENT](../../source/data-model/x/x_commodityshipment.md) | `M_Product_ID` | NUMERIC(10) | yes | identifier |  |  |  |
| [X_COMMODITYSHIPMENT](../../source/data-model/x/x_commodityshipment.md) | `Updated` | TIMESTAMP | no | timestamp |  |  |  |
| [X_COMMODITYSHIPMENT](../../source/data-model/x/x_commodityshipment.md) | `UpdatedBy` | NUMERIC(10) | no | number |  |  |  |
| [X_COMMODITYSHIPMENT](../../source/data-model/x/x_commodityshipment.md) | `X_CommodityShipment_ID` | NUMERIC(10) | no | identifier |  |  |  |
| [X_COMMODITYSHIPMENT](../../source/data-model/x/x_commodityshipment.md) | `X_CommodityShipment_UU` | VARCHAR(36) | yes | text |  |  |  |
| [X_DEPOSITBATCH](../../source/data-model/x/x_depositbatch.md) | `AD_Client_ID` | NUMERIC(10) | no | identifier |  |  |  |
| [X_DEPOSITBATCH](../../source/data-model/x/x_depositbatch.md) | `AD_Org_ID` | NUMERIC(10) | no | identifier |  |  |  |
| [X_DEPOSITBATCH](../../source/data-model/x/x_depositbatch.md) | `C_BankAccount_ID` | NUMERIC(10) | no | identifier |  |  |  |
| [X_DEPOSITBATCH](../../source/data-model/x/x_depositbatch.md) | `C_DocType_ID` | NUMERIC(10) | no | identifier |  |  |  |
| [X_DEPOSITBATCH](../../source/data-model/x/x_depositbatch.md) | `Created` | TIMESTAMP | no | timestamp |  |  |  |
| [X_DEPOSITBATCH](../../source/data-model/x/x_depositbatch.md) | `CreatedBy` | NUMERIC(10) | no | number |  |  |  |
| [X_DEPOSITBATCH](../../source/data-model/x/x_depositbatch.md) | `CreateFrom` | CHAR(1) | yes | text |  |  |  |
| [X_DEPOSITBATCH](../../source/data-model/x/x_depositbatch.md) | `DateDeposit` | TIMESTAMP | no | timestamp |  |  |  |
| [X_DEPOSITBATCH](../../source/data-model/x/x_depositbatch.md) | `DateDoc` | TIMESTAMP | no | timestamp |  |  |  |
| [X_DEPOSITBATCH](../../source/data-model/x/x_depositbatch.md) | `DepositAmt` | NUMERIC | no | amount |  |  |  |
| [X_DEPOSITBATCH](../../source/data-model/x/x_depositbatch.md) | `Description` | VARCHAR(255) | yes | text |  |  |  |
| [X_DEPOSITBATCH](../../source/data-model/x/x_depositbatch.md) | `DocStatus` | VARCHAR(2) | no | text |  |  |  |
| [X_DEPOSITBATCH](../../source/data-model/x/x_depositbatch.md) | `DocumentNo` | VARCHAR(30) | no | text |  |  |  |
| [X_DEPOSITBATCH](../../source/data-model/x/x_depositbatch.md) | `IsActive` | CHAR(1) | no | flag |  |  | check `IsActive IN ('Y', 'N')` |
| [X_DEPOSITBATCH](../../source/data-model/x/x_depositbatch.md) | `Processed` | CHAR(1) | no | text |  |  | check `Processed IN ('Y', 'N')` |
| [X_DEPOSITBATCH](../../source/data-model/x/x_depositbatch.md) | `Processing` | CHAR(1) | yes | text |  |  |  |
| [X_DEPOSITBATCH](../../source/data-model/x/x_depositbatch.md) | `Updated` | TIMESTAMP | no | timestamp |  |  |  |
| [X_DEPOSITBATCH](../../source/data-model/x/x_depositbatch.md) | `UpdatedBy` | NUMERIC(10) | no | number |  |  |  |
| [X_DEPOSITBATCH](../../source/data-model/x/x_depositbatch.md) | `X_DepositBatch_ID` | NUMERIC(10) | no | identifier |  |  |  |
| [X_DEPOSITBATCH](../../source/data-model/x/x_depositbatch.md) | `X_DepositBatch_UU` | VARCHAR(36) | yes | text |  |  |  |
| [X_DEPOSITBATCHLINE](../../source/data-model/x/x_depositbatchline.md) | `AD_Client_ID` | NUMERIC(10) | no | identifier |  |  |  |
| [X_DEPOSITBATCHLINE](../../source/data-model/x/x_depositbatchline.md) | `AD_Org_ID` | NUMERIC(10) | no | identifier |  |  |  |
| [X_DEPOSITBATCHLINE](../../source/data-model/x/x_depositbatchline.md) | `C_Payment_ID` | NUMERIC(10) | no | identifier |  |  |  |
| [X_DEPOSITBATCHLINE](../../source/data-model/x/x_depositbatchline.md) | `Created` | TIMESTAMP | no | timestamp |  |  |  |
| [X_DEPOSITBATCHLINE](../../source/data-model/x/x_depositbatchline.md) | `CreatedBy` | NUMERIC(10) | no | number |  |  |  |
| [X_DEPOSITBATCHLINE](../../source/data-model/x/x_depositbatchline.md) | `IsActive` | CHAR(1) | no | flag |  |  | check `IsActive IN ('Y', 'N')` |
| [X_DEPOSITBATCHLINE](../../source/data-model/x/x_depositbatchline.md) | `Line` | NUMERIC(10) | no | number |  |  |  |
| [X_DEPOSITBATCHLINE](../../source/data-model/x/x_depositbatchline.md) | `PayAmt` | NUMERIC | no | amount |  |  |  |
| [X_DEPOSITBATCHLINE](../../source/data-model/x/x_depositbatchline.md) | `Processed` | CHAR(1) | no | text |  |  | check `Processed IN ('Y', 'N')` |
| [X_DEPOSITBATCHLINE](../../source/data-model/x/x_depositbatchline.md) | `Processing` | CHAR(1) | no | text |  |  | check `Processing IN ('Y', 'N')` |
| [X_DEPOSITBATCHLINE](../../source/data-model/x/x_depositbatchline.md) | `Updated` | TIMESTAMP | no | timestamp |  |  |  |
| [X_DEPOSITBATCHLINE](../../source/data-model/x/x_depositbatchline.md) | `UpdatedBy` | NUMERIC(10) | no | number |  |  |  |
| [X_DEPOSITBATCHLINE](../../source/data-model/x/x_depositbatchline.md) | `X_DepositBatch_ID` | NUMERIC(10) | no | identifier |  |  |  |
| [X_DEPOSITBATCHLINE](../../source/data-model/x/x_depositbatchline.md) | `X_DepositBatchLine_ID` | NUMERIC(10) | no | identifier |  |  |  |
| [X_DEPOSITBATCHLINE](../../source/data-model/x/x_depositbatchline.md) | `X_DepositBatchLine_UU` | VARCHAR(36) | yes | text |  |  |  |
| [X_ONLINETRXHISTORY](../../source/data-model/x/x_onlinetrxhistory.md) | `AD_Client_ID` | NUMERIC(10) | no | identifier |  |  |  |
| [X_ONLINETRXHISTORY](../../source/data-model/x/x_onlinetrxhistory.md) | `AD_Org_ID` | NUMERIC(10) | no | identifier |  |  |  |
| [X_ONLINETRXHISTORY](../../source/data-model/x/x_onlinetrxhistory.md) | `AD_Table_ID` | NUMERIC(10) | no | identifier |  |  |  |
| [X_ONLINETRXHISTORY](../../source/data-model/x/x_onlinetrxhistory.md) | `Created` | TIMESTAMP | no | timestamp |  |  |  |
| [X_ONLINETRXHISTORY](../../source/data-model/x/x_onlinetrxhistory.md) | `CreatedBy` | NUMERIC(10) | no | number |  |  |  |
| [X_ONLINETRXHISTORY](../../source/data-model/x/x_onlinetrxhistory.md) | `IsActive` | CHAR(1) | no | flag |  |  | check `IsActive IN ('Y', 'N')` |
| [X_ONLINETRXHISTORY](../../source/data-model/x/x_onlinetrxhistory.md) | `IsError` | CHAR(1) | no | flag |  |  | check `IsError IN ('Y', 'N')` |
| [X_ONLINETRXHISTORY](../../source/data-model/x/x_onlinetrxhistory.md) | `Record_ID` | NUMERIC(10) | no | identifier |  |  |  |
| [X_ONLINETRXHISTORY](../../source/data-model/x/x_onlinetrxhistory.md) | `TextMsg` | VARCHAR(2000) | yes | text |  |  |  |
| [X_ONLINETRXHISTORY](../../source/data-model/x/x_onlinetrxhistory.md) | `Updated` | TIMESTAMP | no | timestamp |  |  |  |
| [X_ONLINETRXHISTORY](../../source/data-model/x/x_onlinetrxhistory.md) | `UpdatedBy` | NUMERIC(10) | no | number |  |  |  |
| [X_ONLINETRXHISTORY](../../source/data-model/x/x_onlinetrxhistory.md) | `X_OnlineTrxHistory_ID` | NUMERIC(10) | no | identifier |  |  |  |
| [X_ONLINETRXHISTORY](../../source/data-model/x/x_onlinetrxhistory.md) | `X_OnlineTrxHistory_UU` | VARCHAR(36) | yes | text |  |  |  |
| [X_SHIPPER](../../source/data-model/x/x_shipper.md) | `AD_Client_ID` | NUMERIC(10) | no | identifier |  |  |  |
| [X_SHIPPER](../../source/data-model/x/x_shipper.md) | `AD_Org_ID` | NUMERIC(10) | no | identifier |  |  |  |
| [X_SHIPPER](../../source/data-model/x/x_shipper.md) | `Created` | TIMESTAMP | no | timestamp |  |  |  |
| [X_SHIPPER](../../source/data-model/x/x_shipper.md) | `CreatedBy` | NUMERIC(10) | no | number |  |  |  |
| [X_SHIPPER](../../source/data-model/x/x_shipper.md) | `Description` | VARCHAR(255) | yes | text |  |  |  |
| [X_SHIPPER](../../source/data-model/x/x_shipper.md) | `IsActive` | CHAR(1) | no | flag |  |  | check `IsActive IN ('Y', 'N')` |
| [X_SHIPPER](../../source/data-model/x/x_shipper.md) | `IsInternational` | CHAR(1) | no | flag |  |  | check `IsInternational IN ('Y', 'N')` |
| [X_SHIPPER](../../source/data-model/x/x_shipper.md) | `IsOnline` | CHAR(1) | no | flag |  |  | check `IsOnline IN ('Y', 'N')` |
| [X_SHIPPER](../../source/data-model/x/x_shipper.md) | `IsResidential` | CHAR(1) | no | flag |  |  | check `IsResidential IN ('Y', 'N')` |
| [X_SHIPPER](../../source/data-model/x/x_shipper.md) | `IsSaturdayDelivery` | CHAR(1) | no | flag |  |  | check `IsSaturdayDelivery IN ('Y', 'N')` |
| [X_SHIPPER](../../source/data-model/x/x_shipper.md) | `Name` | VARCHAR(60) | no | text |  |  |  |
| [X_SHIPPER](../../source/data-model/x/x_shipper.md) | `ShippingServiceCode` | VARCHAR(40) | yes | text |  |  |  |
| [X_SHIPPER](../../source/data-model/x/x_shipper.md) | `TrackingURL` | VARCHAR(120) | yes | text |  |  |  |
| [X_SHIPPER](../../source/data-model/x/x_shipper.md) | `Updated` | TIMESTAMP | no | timestamp |  |  |  |
| [X_SHIPPER](../../source/data-model/x/x_shipper.md) | `UpdatedBy` | NUMERIC(10) | no | number |  |  |  |
| [X_SHIPPER](../../source/data-model/x/x_shipper.md) | `X_Shipper_ID` | NUMERIC(10) | no | identifier |  |  |  |
| [X_SHIPPER](../../source/data-model/x/x_shipper.md) | `X_Shipper_UU` | VARCHAR(36) | yes | text |  |  |  |
| [X_SHIPPER](../../source/data-model/x/x_shipper.md) | `X_ShippingProcessor_ID` | NUMERIC(10) | yes | identifier |  |  |  |
| [X_SHIPPERLABELS](../../source/data-model/x/x_shipperlabels.md) | `AD_Client_ID` | NUMERIC(10) | no | identifier |  |  |  |
| [X_SHIPPERLABELS](../../source/data-model/x/x_shipperlabels.md) | `AD_Org_ID` | NUMERIC(10) | no | identifier |  |  |  |
| [X_SHIPPERLABELS](../../source/data-model/x/x_shipperlabels.md) | `Created` | TIMESTAMP | no | timestamp |  |  |  |
| [X_SHIPPERLABELS](../../source/data-model/x/x_shipperlabels.md) | `CreatedBy` | NUMERIC(10) | no | number |  |  |  |
| [X_SHIPPERLABELS](../../source/data-model/x/x_shipperlabels.md) | `Description` | VARCHAR(255) | yes | text |  |  |  |
| [X_SHIPPERLABELS](../../source/data-model/x/x_shipperlabels.md) | `Height` | NUMERIC | yes | number |  |  |  |
| [X_SHIPPERLABELS](../../source/data-model/x/x_shipperlabels.md) | `IsActive` | CHAR(1) | no | flag |  |  | check `IsActive IN ('Y', 'N')` |
| [X_SHIPPERLABELS](../../source/data-model/x/x_shipperlabels.md) | `IsDefault` | CHAR(1) | no | flag |  |  | check `IsDefault IN ('Y', 'N')` |
| [X_SHIPPERLABELS](../../source/data-model/x/x_shipperlabels.md) | `LabelPrintMethod` | CHAR(1) | yes | text |  |  |  |
| [X_SHIPPERLABELS](../../source/data-model/x/x_shipperlabels.md) | `Name` | VARCHAR(60) | no | text |  |  |  |
| [X_SHIPPERLABELS](../../source/data-model/x/x_shipperlabels.md) | `Updated` | TIMESTAMP | no | timestamp |  |  |  |
| [X_SHIPPERLABELS](../../source/data-model/x/x_shipperlabels.md) | `UpdatedBy` | NUMERIC(10) | no | number |  |  |  |
| [X_SHIPPERLABELS](../../source/data-model/x/x_shipperlabels.md) | `Value` | VARCHAR(40) | no | text |  |  |  |
| [X_SHIPPERLABELS](../../source/data-model/x/x_shipperlabels.md) | `Width` | NUMERIC | yes | number |  |  |  |
| [X_SHIPPERLABELS](../../source/data-model/x/x_shipperlabels.md) | `X_Shipper_ID` | NUMERIC(10) | no | identifier |  |  |  |
| [X_SHIPPERLABELS](../../source/data-model/x/x_shipperlabels.md) | `X_ShipperLabels_ID` | NUMERIC(10) | no | identifier |  |  |  |
| [X_SHIPPERLABELS](../../source/data-model/x/x_shipperlabels.md) | `X_ShipperLabels_UU` | VARCHAR(36) | yes | text |  |  |  |
| [X_SHIPPERPACKAGING](../../source/data-model/x/x_shipperpackaging.md) | `AD_Client_ID` | NUMERIC(10) | no | identifier |  |  |  |
| [X_SHIPPERPACKAGING](../../source/data-model/x/x_shipperpackaging.md) | `AD_Org_ID` | NUMERIC(10) | no | identifier |  |  |  |
| [X_SHIPPERPACKAGING](../../source/data-model/x/x_shipperpackaging.md) | `Created` | TIMESTAMP | no | timestamp |  |  |  |
| [X_SHIPPERPACKAGING](../../source/data-model/x/x_shipperpackaging.md) | `CreatedBy` | NUMERIC(10) | no | number |  |  |  |
| [X_SHIPPERPACKAGING](../../source/data-model/x/x_shipperpackaging.md) | `Description` | VARCHAR(255) | yes | text |  |  |  |
| [X_SHIPPERPACKAGING](../../source/data-model/x/x_shipperpackaging.md) | `IsActive` | CHAR(1) | no | flag |  |  | check `IsActive IN ('Y', 'N')` |
| [X_SHIPPERPACKAGING](../../source/data-model/x/x_shipperpackaging.md) | `IsDefault` | CHAR(1) | no | flag |  |  | check `IsDefault IN ('Y', 'N')` |
| [X_SHIPPERPACKAGING](../../source/data-model/x/x_shipperpackaging.md) | `Name` | VARCHAR(60) | no | text |  |  |  |
| [X_SHIPPERPACKAGING](../../source/data-model/x/x_shipperpackaging.md) | `Updated` | TIMESTAMP | no | timestamp |  |  |  |
| [X_SHIPPERPACKAGING](../../source/data-model/x/x_shipperpackaging.md) | `UpdatedBy` | NUMERIC(10) | no | number |  |  |  |
| [X_SHIPPERPACKAGING](../../source/data-model/x/x_shipperpackaging.md) | `Value` | VARCHAR(40) | no | text |  |  |  |
| [X_SHIPPERPACKAGING](../../source/data-model/x/x_shipperpackaging.md) | `Weight` | NUMERIC | yes | number |  |  |  |
| [X_SHIPPERPACKAGING](../../source/data-model/x/x_shipperpackaging.md) | `X_Shipper_ID` | NUMERIC(10) | no | identifier |  |  |  |
| [X_SHIPPERPACKAGING](../../source/data-model/x/x_shipperpackaging.md) | `X_ShipperPackaging_ID` | NUMERIC(10) | no | identifier |  |  |  |
| [X_SHIPPERPACKAGING](../../source/data-model/x/x_shipperpackaging.md) | `X_ShipperPackaging_UU` | VARCHAR(36) | yes | text |  |  |  |
| [X_SHIPPERPICKUPTYPES](../../source/data-model/x/x_shipperpickuptypes.md) | `AD_Client_ID` | NUMERIC(10) | no | identifier |  |  |  |
| [X_SHIPPERPICKUPTYPES](../../source/data-model/x/x_shipperpickuptypes.md) | `AD_Org_ID` | NUMERIC(10) | no | identifier |  |  |  |
| [X_SHIPPERPICKUPTYPES](../../source/data-model/x/x_shipperpickuptypes.md) | `Created` | TIMESTAMP | no | timestamp |  |  |  |
| [X_SHIPPERPICKUPTYPES](../../source/data-model/x/x_shipperpickuptypes.md) | `CreatedBy` | NUMERIC(10) | no | number |  |  |  |
| [X_SHIPPERPICKUPTYPES](../../source/data-model/x/x_shipperpickuptypes.md) | `Description` | VARCHAR(255) | yes | text |  |  |  |
| [X_SHIPPERPICKUPTYPES](../../source/data-model/x/x_shipperpickuptypes.md) | `IsActive` | CHAR(1) | no | flag |  |  | check `IsActive IN ('Y', 'N')` |
| [X_SHIPPERPICKUPTYPES](../../source/data-model/x/x_shipperpickuptypes.md) | `IsDefault` | CHAR(1) | no | flag |  |  | check `IsDefault IN ('Y', 'N')` |
| [X_SHIPPERPICKUPTYPES](../../source/data-model/x/x_shipperpickuptypes.md) | `Name` | VARCHAR(60) | no | text |  |  |  |
| [X_SHIPPERPICKUPTYPES](../../source/data-model/x/x_shipperpickuptypes.md) | `Updated` | TIMESTAMP | no | timestamp |  |  |  |
| [X_SHIPPERPICKUPTYPES](../../source/data-model/x/x_shipperpickuptypes.md) | `UpdatedBy` | NUMERIC(10) | no | number |  |  |  |
| [X_SHIPPERPICKUPTYPES](../../source/data-model/x/x_shipperpickuptypes.md) | `Value` | VARCHAR(40) | no | text |  |  |  |
| [X_SHIPPERPICKUPTYPES](../../source/data-model/x/x_shipperpickuptypes.md) | `X_Shipper_ID` | NUMERIC(10) | no | identifier |  |  |  |
| [X_SHIPPERPICKUPTYPES](../../source/data-model/x/x_shipperpickuptypes.md) | `X_ShipperPickupTypes_ID` | NUMERIC(10) | no | identifier |  |  |  |
| [X_SHIPPERPICKUPTYPES](../../source/data-model/x/x_shipperpickuptypes.md) | `X_ShipperPickupTypes_UU` | VARCHAR(36) | yes | text |  |  |  |
| [X_SHIPPINGPROCESSOR](../../source/data-model/x/x_shippingprocessor.md) | `AD_Client_ID` | NUMERIC(10) | no | identifier |  |  |  |
| [X_SHIPPINGPROCESSOR](../../source/data-model/x/x_shippingprocessor.md) | `AD_Org_ID` | NUMERIC(10) | no | identifier |  |  |  |
| [X_SHIPPINGPROCESSOR](../../source/data-model/x/x_shippingprocessor.md) | `Created` | TIMESTAMP | no | timestamp |  |  |  |
| [X_SHIPPINGPROCESSOR](../../source/data-model/x/x_shippingprocessor.md) | `CreatedBy` | NUMERIC(10) | no | number |  |  |  |
| [X_SHIPPINGPROCESSOR](../../source/data-model/x/x_shippingprocessor.md) | `Description` | VARCHAR(255) | yes | text |  |  |  |
| [X_SHIPPINGPROCESSOR](../../source/data-model/x/x_shippingprocessor.md) | `HostAddress` | VARCHAR(60) | no | text |  |  |  |
| [X_SHIPPINGPROCESSOR](../../source/data-model/x/x_shippingprocessor.md) | `HostPort` | NUMERIC(10) | no | number |  |  |  |
| [X_SHIPPINGPROCESSOR](../../source/data-model/x/x_shippingprocessor.md) | `IsActive` | CHAR(1) | no | flag |  |  | check `IsActive IN ('Y', 'N')` |
| [X_SHIPPINGPROCESSOR](../../source/data-model/x/x_shippingprocessor.md) | `Name` | VARCHAR(60) | no | text |  |  |  |
| [X_SHIPPINGPROCESSOR](../../source/data-model/x/x_shippingprocessor.md) | `ProxyAddress` | VARCHAR(60) | yes | text |  |  |  |
| [X_SHIPPINGPROCESSOR](../../source/data-model/x/x_shippingprocessor.md) | `ProxyLogon` | VARCHAR(60) | yes | text |  |  |  |
| [X_SHIPPINGPROCESSOR](../../source/data-model/x/x_shippingprocessor.md) | `ProxyPassword` | VARCHAR(60) | yes | text |  |  |  |
| [X_SHIPPINGPROCESSOR](../../source/data-model/x/x_shippingprocessor.md) | `ProxyPort` | NUMERIC(10) | yes | number |  |  |  |
| [X_SHIPPINGPROCESSOR](../../source/data-model/x/x_shippingprocessor.md) | `ServicePath` | VARCHAR(60) | yes | text |  |  |  |
| [X_SHIPPINGPROCESSOR](../../source/data-model/x/x_shippingprocessor.md) | `ShippingProcessorClass` | VARCHAR(60) | yes | text |  |  |  |
| [X_SHIPPINGPROCESSOR](../../source/data-model/x/x_shippingprocessor.md) | `Updated` | TIMESTAMP | no | timestamp |  |  |  |
| [X_SHIPPINGPROCESSOR](../../source/data-model/x/x_shippingprocessor.md) | `UpdatedBy` | NUMERIC(10) | no | number |  |  |  |
| [X_SHIPPINGPROCESSOR](../../source/data-model/x/x_shippingprocessor.md) | `X_ShippingProcessor_ID` | NUMERIC(10) | no | identifier |  |  |  |
| [X_SHIPPINGPROCESSOR](../../source/data-model/x/x_shippingprocessor.md) | `X_ShippingProcessor_UU` | VARCHAR(36) | yes | text |  |  |  |
