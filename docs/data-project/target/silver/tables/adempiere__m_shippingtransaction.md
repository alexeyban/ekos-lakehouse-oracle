---
title: "ADEMPIERE__M_SHIPPINGTRANSACTION"
order: 919
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.d341cd
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__M_SHIPPINGTRANSACTION

The silver table `silver_ADEMPIERE.M_SHIPPINGTRANSACTION` holds the source table `ADEMPIERE.M_SHIPPINGTRANSACTION` cleaned and typed for use: 89 column(s) checked by 62 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.M_SHIPPINGTRANSACTION](../../../source/data-model/m/m_shippingtransaction.md) |
| Bronze | `bronze_idem_ADEMPIERE.M_SHIPPINGTRANSACTION` |
| Relation | `silver_ADEMPIERE.M_SHIPPINGTRANSACTION` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__M_SHIPPINGTRANSACTION.sql` |
| Materialized | table |
| Key | M_SHIPPINGTRANSACTION_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `ACTION` | `varchar` | not_null, accepted values `PS` Process Shipment, `RI` Rate Inquiry, `VS` Void Shipment | [ADEMPIERE.M_SHIPPINGTRANSACTION.ACTION](../../../source/data-model/m/m_shippingtransaction.md) | `latest."action"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.M_SHIPPINGTRANSACTION.AD_CLIENT_ID](../../../source/data-model/m/m_shippingtransaction.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.M_SHIPPINGTRANSACTION.AD_ORG_ID](../../../source/data-model/m/m_shippingtransaction.md) | `latest."ad_org_id"` |
| `BOXCOUNT` | `bigint` |  | [ADEMPIERE.M_SHIPPINGTRANSACTION.BOXCOUNT](../../../source/data-model/m/m_shippingtransaction.md) | `latest."boxcount"` |
| `C_BP_SHIPPINGACCT_ID` | `bigint` | relationships → ADEMPIERE__C_BP_SHIPPINGACCT."C_BP_SHIPPINGACCT_ID" | [ADEMPIERE.M_SHIPPINGTRANSACTION.C_BP_SHIPPINGACCT_ID](../../../source/data-model/m/m_shippingtransaction.md) | `latest."c_bp_shippingacct_id"` |
| `C_BPARTNER_LOCATION_ID` | `bigint` | relationships → ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID" | [ADEMPIERE.M_SHIPPINGTRANSACTION.C_BPARTNER_LOCATION_ID](../../../source/data-model/m/m_shippingtransaction.md) | `latest."c_bpartner_location_id"` |
| `C_CURRENCY_ID` | `bigint` | relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID" | [ADEMPIERE.M_SHIPPINGTRANSACTION.C_CURRENCY_ID](../../../source/data-model/m/m_shippingtransaction.md) | `latest."c_currency_id"` |
| `C_ORDER_ID` | `bigint` | relationships → ADEMPIERE__C_ORDER."C_ORDER_ID" | [ADEMPIERE.M_SHIPPINGTRANSACTION.C_ORDER_ID](../../../source/data-model/m/m_shippingtransaction.md) | `latest."c_order_id"` |
| `C_UOM_LENGTH_ID` | `bigint` | relationships → ADEMPIERE__C_UOM."C_UOM_ID" | [ADEMPIERE.M_SHIPPINGTRANSACTION.C_UOM_LENGTH_ID](../../../source/data-model/m/m_shippingtransaction.md) | `latest."c_uom_length_id"` |
| `C_UOM_WEIGHT_ID` | `bigint` | relationships → ADEMPIERE__C_UOM."C_UOM_ID" | [ADEMPIERE.M_SHIPPINGTRANSACTION.C_UOM_WEIGHT_ID](../../../source/data-model/m/m_shippingtransaction.md) | `latest."c_uom_weight_id"` |
| `CASHONDELIVERY` | `boolean` | not_null | [ADEMPIERE.M_SHIPPINGTRANSACTION.CASHONDELIVERY](../../../source/data-model/m/m_shippingtransaction.md) | `CASE latest."cashondelivery" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.M_SHIPPINGTRANSACTION.CREATED](../../../source/data-model/m/m_shippingtransaction.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.M_SHIPPINGTRANSACTION.CREATEDBY](../../../source/data-model/m/m_shippingtransaction.md) | `latest."createdby"` |
| `DATERECEIVED` | `timestamp(6)` |  | [ADEMPIERE.M_SHIPPINGTRANSACTION.DATERECEIVED](../../../source/data-model/m/m_shippingtransaction.md) | `latest."datereceived"` |
| `DELIVERYCONFIRMATION` | `boolean` | not_null | [ADEMPIERE.M_SHIPPINGTRANSACTION.DELIVERYCONFIRMATION](../../../source/data-model/m/m_shippingtransaction.md) | `CASE latest."deliveryconfirmation" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `DELIVERYCONFIRMATIONTYPE` | `varchar` | accepted values `ADULT` Adult, `DIRECT` Direct, `INDIRECT` Indirect, `SERVICE_DEFAULT` Service Default | [ADEMPIERE.M_SHIPPINGTRANSACTION.DELIVERYCONFIRMATIONTYPE](../../../source/data-model/m/m_shippingtransaction.md) | `latest."deliveryconfirmationtype"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.M_SHIPPINGTRANSACTION.DESCRIPTION](../../../source/data-model/m/m_shippingtransaction.md) | `latest."description"` |
| `DOTHAZARDCLASSORDIVISION` | `varchar` | accepted values `1` Class 1 - Explosives, `2` Class 2 - Gases, `2.1` 2.1 - Flammable Gas, `2.2` 2.2 - Nonflammable Gas, `3` Class 3 - Flammable Liquids, `4` Class 4, `4.1` 4.1 - Flammable Solids, `4.2` 4.2 - Spontaneous Combustibles, `4.3` 4.3 - Dangerous When Wet, `5` Class 5 - Oxidizing Substances and Organic Peroxides, `5.1` 5.1 - Oxidizers, `5.2` 5.2 - Organic Peroxides, `6` Class 6 - Toxic (Poisonous) and Infectious Substances, `6.1` 6.1 - Toxic Substances, `6.2` 6.2 - Infectious Substances, `7` Class 7 - Radioactive Material, `8` Class 8 - Corrosives, `9` Class 9 - Miscellaneous Dangerous Goods | [ADEMPIERE.M_SHIPPINGTRANSACTION.DOTHAZARDCLASSORDIVISION](../../../source/data-model/m/m_shippingtransaction.md) | `latest."dothazardclassordivision"` |
| `DRYICEWEIGHT` | `decimal(38,10)` |  | [ADEMPIERE.M_SHIPPINGTRANSACTION.DRYICEWEIGHT](../../../source/data-model/m/m_shippingtransaction.md) | `latest."dryiceweight"` |
| `DUTIESSHIPPERACCOUNT` | `varchar` |  | [ADEMPIERE.M_SHIPPINGTRANSACTION.DUTIESSHIPPERACCOUNT](../../../source/data-model/m/m_shippingtransaction.md) | `latest."dutiesshipperaccount"` |
| `FOB` | `varchar` | accepted values `A_DFOBO` FOB Origin, `B_EXW` Ex Works, `CFR` CFR - Cost and Freight, `CIF` CIF - Cost, Insurance, and Freight (FedEx), `CIP` CIP - Carriage and Insurance Paid To (FedEx), `CPT` CPT - Carriage Paid To, `DAF` DAF - Delivered at Frontier, `DDP` DDP - Delivered Duty Paid (FedEx), `DDU` DDU - Delivered Duty Unpaid (FedEx), `DEQ` DEQ - Delivered Ex Quay, `DES` DES - Delivered Ex Ship, `DFOBD` Domestic FOB Destination, `EXW` EXW - Ex Works (FedEx), `FAS` FAS - Free Alongside Ship, `FCA` FCA - Free Carrier (FedEx), `FOB` FOB - Free on Board (FedEx) | [ADEMPIERE.M_SHIPPINGTRANSACTION.FOB](../../../source/data-model/m/m_shippingtransaction.md) | `latest."fob"` |
| `FREIGHTCHARGES` | `varchar` | accepted values `A_Col` Collect, `B_3P` 3rd Party, `C_Con` Consignee, `D_PP` Prepaid, `E_PPB` Prepaid and Bill | [ADEMPIERE.M_SHIPPINGTRANSACTION.FREIGHTCHARGES](../../../source/data-model/m/m_shippingtransaction.md) | `latest."freightcharges"` |
| `HANDLINGCHARGE` | `decimal(38,10)` |  | [ADEMPIERE.M_SHIPPINGTRANSACTION.HANDLINGCHARGE](../../../source/data-model/m/m_shippingtransaction.md) | `latest."handlingcharge"` |
| `HEIGHT` | `decimal(38,10)` |  | [ADEMPIERE.M_SHIPPINGTRANSACTION.HEIGHT](../../../source/data-model/m/m_shippingtransaction.md) | `latest."height"` |
| `HOMEDELIVERYPREMIUMDATE` | `timestamp(6)` |  | [ADEMPIERE.M_SHIPPINGTRANSACTION.HOMEDELIVERYPREMIUMDATE](../../../source/data-model/m/m_shippingtransaction.md) | `latest."homedeliverypremiumdate"` |
| `HOMEDELIVERYPREMIUMPHONE` | `varchar` |  | [ADEMPIERE.M_SHIPPINGTRANSACTION.HOMEDELIVERYPREMIUMPHONE](../../../source/data-model/m/m_shippingtransaction.md) | `latest."homedeliverypremiumphone"` |
| `HOMEDELIVERYPREMIUMTYPE` | `varchar` | accepted values `APPOINTMENT` Appointment, `DATE_CERTAIN` Date Certain, `EVENING` Evening | [ADEMPIERE.M_SHIPPINGTRANSACTION.HOMEDELIVERYPREMIUMTYPE](../../../source/data-model/m/m_shippingtransaction.md) | `latest."homedeliverypremiumtype"` |
| `INSURANCE` | `varchar` | accepted values `1` Insure, `2` Do Not Insure | [ADEMPIERE.M_SHIPPINGTRANSACTION.INSURANCE](../../../source/data-model/m/m_shippingtransaction.md) | `latest."insurance"` |
| `INSUREDAMOUNT` | `decimal(38,10)` |  | [ADEMPIERE.M_SHIPPINGTRANSACTION.INSUREDAMOUNT](../../../source/data-model/m/m_shippingtransaction.md) | `latest."insuredamount"` |
| `ISACCESSIBLE` | `boolean` | not_null | [ADEMPIERE.M_SHIPPINGTRANSACTION.ISACCESSIBLE](../../../source/data-model/m/m_shippingtransaction.md) | `CASE latest."isaccessible" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.M_SHIPPINGTRANSACTION.ISACTIVE](../../../source/data-model/m/m_shippingtransaction.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISADDEDHANDLING` | `boolean` | not_null | [ADEMPIERE.M_SHIPPINGTRANSACTION.ISADDEDHANDLING](../../../source/data-model/m/m_shippingtransaction.md) | `CASE latest."isaddedhandling" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISCARGOAIRCRAFTONLY` | `boolean` | not_null | [ADEMPIERE.M_SHIPPINGTRANSACTION.ISCARGOAIRCRAFTONLY](../../../source/data-model/m/m_shippingtransaction.md) | `CASE latest."iscargoaircraftonly" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISDRYICE` | `boolean` | not_null | [ADEMPIERE.M_SHIPPINGTRANSACTION.ISDRYICE](../../../source/data-model/m/m_shippingtransaction.md) | `CASE latest."isdryice" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISDUTIABLE` | `boolean` | not_null | [ADEMPIERE.M_SHIPPINGTRANSACTION.ISDUTIABLE](../../../source/data-model/m/m_shippingtransaction.md) | `CASE latest."isdutiable" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISFUTUREDAYSHIPMENT` | `boolean` | not_null | [ADEMPIERE.M_SHIPPINGTRANSACTION.ISFUTUREDAYSHIPMENT](../../../source/data-model/m/m_shippingtransaction.md) | `CASE latest."isfuturedayshipment" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISHAZMAT` | `boolean` | not_null | [ADEMPIERE.M_SHIPPINGTRANSACTION.ISHAZMAT](../../../source/data-model/m/m_shippingtransaction.md) | `CASE latest."ishazmat" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISHOLDATLOCATION` | `boolean` | not_null | [ADEMPIERE.M_SHIPPINGTRANSACTION.ISHOLDATLOCATION](../../../source/data-model/m/m_shippingtransaction.md) | `CASE latest."isholdatlocation" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISIGNOREZIPNOTFOUND` | `boolean` | not_null | [ADEMPIERE.M_SHIPPINGTRANSACTION.ISIGNOREZIPNOTFOUND](../../../source/data-model/m/m_shippingtransaction.md) | `CASE latest."isignorezipnotfound" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISIGNOREZIPSTATENOTMATCH` | `boolean` | not_null | [ADEMPIERE.M_SHIPPINGTRANSACTION.ISIGNOREZIPSTATENOTMATCH](../../../source/data-model/m/m_shippingtransaction.md) | `CASE latest."isignorezipstatenotmatch" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISRESIDENTIAL` | `boolean` | not_null | [ADEMPIERE.M_SHIPPINGTRANSACTION.ISRESIDENTIAL](../../../source/data-model/m/m_shippingtransaction.md) | `CASE latest."isresidential" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISSATURDAYDELIVERY` | `boolean` | not_null | [ADEMPIERE.M_SHIPPINGTRANSACTION.ISSATURDAYDELIVERY](../../../source/data-model/m/m_shippingtransaction.md) | `CASE latest."issaturdaydelivery" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISSATURDAYPICKUP` | `boolean` | not_null | [ADEMPIERE.M_SHIPPINGTRANSACTION.ISSATURDAYPICKUP](../../../source/data-model/m/m_shippingtransaction.md) | `CASE latest."issaturdaypickup" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISVERBALCONFIRMATION` | `boolean` | not_null | [ADEMPIERE.M_SHIPPINGTRANSACTION.ISVERBALCONFIRMATION](../../../source/data-model/m/m_shippingtransaction.md) | `CASE latest."isverbalconfirmation" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `LATESTPICKUPTIME` | `timestamp(6)` |  | [ADEMPIERE.M_SHIPPINGTRANSACTION.LATESTPICKUPTIME](../../../source/data-model/m/m_shippingtransaction.md) | `latest."latestpickuptime"` |
| `LENGTH` | `decimal(38,10)` |  | [ADEMPIERE.M_SHIPPINGTRANSACTION.LENGTH](../../../source/data-model/m/m_shippingtransaction.md) | `latest."length"` |
| `M_INOUT_ID` | `bigint` | relationships → ADEMPIERE__M_INOUT."M_INOUT_ID" | [ADEMPIERE.M_SHIPPINGTRANSACTION.M_INOUT_ID](../../../source/data-model/m/m_shippingtransaction.md) | `latest."m_inout_id"` |
| `M_PACKAGE_ID` | `bigint` | relationships → ADEMPIERE__M_PACKAGE."M_PACKAGE_ID" | [ADEMPIERE.M_SHIPPINGTRANSACTION.M_PACKAGE_ID](../../../source/data-model/m/m_shippingtransaction.md) | `latest."m_package_id"` |
| `M_SHIPPER_ID` | `bigint` | not_null, relationships → ADEMPIERE__M_SHIPPER."M_SHIPPER_ID" | [ADEMPIERE.M_SHIPPINGTRANSACTION.M_SHIPPER_ID](../../../source/data-model/m/m_shippingtransaction.md) | `latest."m_shipper_id"` |
| `M_SHIPPERLABELS_ID` | `bigint` | relationships → ADEMPIERE__M_SHIPPERLABELS."M_SHIPPERLABELS_ID" | [ADEMPIERE.M_SHIPPINGTRANSACTION.M_SHIPPERLABELS_ID](../../../source/data-model/m/m_shippingtransaction.md) | `latest."m_shipperlabels_id"` |
| `M_SHIPPERPACKAGING_ID` | `bigint` | relationships → ADEMPIERE__M_SHIPPERPACKAGING."M_SHIPPERPACKAGING_ID" | [ADEMPIERE.M_SHIPPINGTRANSACTION.M_SHIPPERPACKAGING_ID](../../../source/data-model/m/m_shippingtransaction.md) | `latest."m_shipperpackaging_id"` |
| `M_SHIPPERPICKUPTYPES_ID` | `bigint` | relationships → ADEMPIERE__M_SHIPPERPICKUPTYPES."M_SHIPPERPICKUPTYPES_ID" | [ADEMPIERE.M_SHIPPINGTRANSACTION.M_SHIPPERPICKUPTYPES_ID](../../../source/data-model/m/m_shippingtransaction.md) | `latest."m_shipperpickuptypes_id"` |
| `M_SHIPPINGPROCESSOR_ID` | `bigint` | relationships → ADEMPIERE__M_SHIPPINGPROCESSOR."M_SHIPPINGPROCESSOR_ID" | [ADEMPIERE.M_SHIPPINGTRANSACTION.M_SHIPPINGPROCESSOR_ID](../../../source/data-model/m/m_shippingtransaction.md) | `latest."m_shippingprocessor_id"` |
| `M_SHIPPINGTRANSACTION_ID` | `bigint` | unique, not_null | [ADEMPIERE.M_SHIPPINGTRANSACTION.M_SHIPPINGTRANSACTION_ID](../../../source/data-model/m/m_shippingtransaction.md) | `latest."m_shippingtransaction_id"` |
| `M_SHIPPINGTRANSACTION_UU` | `varchar` |  | [ADEMPIERE.M_SHIPPINGTRANSACTION.M_SHIPPINGTRANSACTION_UU](../../../source/data-model/m/m_shippingtransaction.md) | `latest."m_shippingtransaction_uu"` |
| `NOTIFICATIONMESSAGE` | `varchar` |  | [ADEMPIERE.M_SHIPPINGTRANSACTION.NOTIFICATIONMESSAGE](../../../source/data-model/m/m_shippingtransaction.md) | `latest."notificationmessage"` |
| `NOTIFICATIONTYPE` | `varchar` | accepted values `RE` Recipient, `RS` Recipient / Sender, `SE` Sender | [ADEMPIERE.M_SHIPPINGTRANSACTION.NOTIFICATIONTYPE](../../../source/data-model/m/m_shippingtransaction.md) | `latest."notificationtype"` |
| `PAYMENTRULE` | `varchar` | accepted values `B` Cash, `D` Direct Debit, `K` Credit Card, `M` Mixed POS Payment, `P` On Credit, `S` Check, `T` Direct Deposit | [ADEMPIERE.M_SHIPPINGTRANSACTION.PAYMENTRULE](../../../source/data-model/m/m_shippingtransaction.md) | `latest."paymentrule"` |
| `PRICE` | `decimal(38,10)` |  | [ADEMPIERE.M_SHIPPINGTRANSACTION.PRICE](../../../source/data-model/m/m_shippingtransaction.md) | `latest."price"` |
| `PRICEACTUAL` | `decimal(38,10)` |  | [ADEMPIERE.M_SHIPPINGTRANSACTION.PRICEACTUAL](../../../source/data-model/m/m_shippingtransaction.md) | `latest."priceactual"` |
| `PROCESSED` | `boolean` | not_null | [ADEMPIERE.M_SHIPPINGTRANSACTION.PROCESSED](../../../source/data-model/m/m_shippingtransaction.md) | `CASE latest."processed" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `RATEINQUIRYMESSAGE` | `varchar` |  | [ADEMPIERE.M_SHIPPINGTRANSACTION.RATEINQUIRYMESSAGE](../../../source/data-model/m/m_shippingtransaction.md) | `latest."rateinquirymessage"` |
| `RECEIVEDINFO` | `varchar` |  | [ADEMPIERE.M_SHIPPINGTRANSACTION.RECEIVEDINFO](../../../source/data-model/m/m_shippingtransaction.md) | `latest."receivedinfo"` |
| `SHIPDATE` | `timestamp(6)` |  | [ADEMPIERE.M_SHIPPINGTRANSACTION.SHIPDATE](../../../source/data-model/m/m_shippingtransaction.md) | `latest."shipdate"` |
| `SHIPPERACCOUNT` | `varchar` |  | [ADEMPIERE.M_SHIPPINGTRANSACTION.SHIPPERACCOUNT](../../../source/data-model/m/m_shippingtransaction.md) | `latest."shipperaccount"` |
| `SHIPPINGRESPMESSAGE` | `varchar` |  | [ADEMPIERE.M_SHIPPINGTRANSACTION.SHIPPINGRESPMESSAGE](../../../source/data-model/m/m_shippingtransaction.md) | `latest."shippingrespmessage"` |
| `SURCHARGES` | `decimal(38,10)` |  | [ADEMPIERE.M_SHIPPINGTRANSACTION.SURCHARGES](../../../source/data-model/m/m_shippingtransaction.md) | `latest."surcharges"` |
| `TRACKINGINFO` | `varchar` |  | [ADEMPIERE.M_SHIPPINGTRANSACTION.TRACKINGINFO](../../../source/data-model/m/m_shippingtransaction.md) | `latest."trackinginfo"` |
| `TRACKINGNO` | `varchar` |  | [ADEMPIERE.M_SHIPPINGTRANSACTION.TRACKINGNO](../../../source/data-model/m/m_shippingtransaction.md) | `latest."trackingno"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.M_SHIPPINGTRANSACTION.UPDATED](../../../source/data-model/m/m_shippingtransaction.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.M_SHIPPINGTRANSACTION.UPDATEDBY](../../../source/data-model/m/m_shippingtransaction.md) | `latest."updatedby"` |
| `WEIGHT` | `decimal(38,10)` |  | [ADEMPIERE.M_SHIPPINGTRANSACTION.WEIGHT](../../../source/data-model/m/m_shippingtransaction.md) | `latest."weight"` |
| `WIDTH` | `decimal(38,10)` |  | [ADEMPIERE.M_SHIPPINGTRANSACTION.WIDTH](../../../source/data-model/m/m_shippingtransaction.md) | `latest."width"` |
| `ISALTERNATERETURNADDRESS` | `boolean` | not_null | [ADEMPIERE.M_SHIPPINGTRANSACTION.ISALTERNATERETURNADDRESS](../../../source/data-model/m/m_shippingtransaction.md) | `CASE latest."isalternatereturnaddress" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `RETURNBPARTNER_ID` | `bigint` | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | [ADEMPIERE.M_SHIPPINGTRANSACTION.RETURNBPARTNER_ID](../../../source/data-model/m/m_shippingtransaction.md) | `latest."returnbpartner_id"` |
| `RETURNLOCATION_ID` | `bigint` | relationships → ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID" | [ADEMPIERE.M_SHIPPINGTRANSACTION.RETURNLOCATION_ID](../../../source/data-model/m/m_shippingtransaction.md) | `latest."returnlocation_id"` |
| `RETURNUSER_ID` | `bigint` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | [ADEMPIERE.M_SHIPPINGTRANSACTION.RETURNUSER_ID](../../../source/data-model/m/m_shippingtransaction.md) | `latest."returnuser_id"` |
| `CODAMOUNT` | `decimal(38,10)` |  | [ADEMPIERE.M_SHIPPINGTRANSACTION.CODAMOUNT](../../../source/data-model/m/m_shippingtransaction.md) | `latest."codamount"` |
| `CUSTOMSVALUE` | `decimal(38,10)` |  | [ADEMPIERE.M_SHIPPINGTRANSACTION.CUSTOMSVALUE](../../../source/data-model/m/m_shippingtransaction.md) | `latest."customsvalue"` |
| `FREIGHTAMT` | `decimal(38,10)` |  | [ADEMPIERE.M_SHIPPINGTRANSACTION.FREIGHTAMT](../../../source/data-model/m/m_shippingtransaction.md) | `latest."freightamt"` |
| `SALESREP_ID` | `bigint` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | [ADEMPIERE.M_SHIPPINGTRANSACTION.SALESREP_ID](../../../source/data-model/m/m_shippingtransaction.md) | `latest."salesrep_id"` |
| `M_WAREHOUSE_ID` | `bigint` | relationships → ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID" | [ADEMPIERE.M_SHIPPINGTRANSACTION.M_WAREHOUSE_ID](../../../source/data-model/m/m_shippingtransaction.md) | `latest."m_warehouse_id"` |
| `C_BPARTNER_ID` | `bigint` | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | [ADEMPIERE.M_SHIPPINGTRANSACTION.C_BPARTNER_ID](../../../source/data-model/m/m_shippingtransaction.md) | `latest."c_bpartner_id"` |
| `AD_USER_ID` | `bigint` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | [ADEMPIERE.M_SHIPPINGTRANSACTION.AD_USER_ID](../../../source/data-model/m/m_shippingtransaction.md) | `latest."ad_user_id"` |
| `POREFERENCE` | `varchar` |  | [ADEMPIERE.M_SHIPPINGTRANSACTION.POREFERENCE](../../../source/data-model/m/m_shippingtransaction.md) | `latest."poreference"` |
| `C_INVOICE_ID` | `bigint` | relationships → ADEMPIERE__C_INVOICE."C_INVOICE_ID" | [ADEMPIERE.M_SHIPPINGTRANSACTION.C_INVOICE_ID](../../../source/data-model/m/m_shippingtransaction.md) | `latest."c_invoice_id"` |
| `BILL_LOCATION_ID` | `bigint` | relationships → ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID" | [ADEMPIERE.M_SHIPPINGTRANSACTION.BILL_LOCATION_ID](../../../source/data-model/m/m_shippingtransaction.md) | `latest."bill_location_id"` |
| `ISPRIVILEDGEDRATE` | `boolean` | not_null | [ADEMPIERE.M_SHIPPINGTRANSACTION.ISPRIVILEDGEDRATE](../../../source/data-model/m/m_shippingtransaction.md) | `CASE latest."ispriviledgedrate" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `HOLDADDRESS_ID` | `bigint` | relationships → ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID" | [ADEMPIERE.M_SHIPPINGTRANSACTION.HOLDADDRESS_ID](../../../source/data-model/m/m_shippingtransaction.md) | `latest."holdaddress_id"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `ACTION` | not_null | not-null | the source column is NOT NULL |
| `ACTION` | accepted values `PS` Process Shipment, `RI` Rate Inquiry, `VS` Void Shipment | code-list | the application model's list (code-declared; the dictionary can add values) |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `C_BP_SHIPPINGACCT_ID` | relationships → ADEMPIERE__C_BP_SHIPPINGACCT."C_BP_SHIPPINGACCT_ID" | foreign-key | foreign key CBPSHIPPINGACCT_MSHIPPINGTRANS |
| `C_BPARTNER_LOCATION_ID` | relationships → ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID" | foreign-key | foreign key CBPARTNERLOCATION_MSHIPPINGTRA |
| `C_CURRENCY_ID` | relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID" | foreign-key | foreign key CCURRENCY_MSHIPPINGTRANSACTION |
| `C_ORDER_ID` | relationships → ADEMPIERE__C_ORDER."C_ORDER_ID" | foreign-key | foreign key CORDER_MSHIPPINGTRANSACTION |
| `C_UOM_LENGTH_ID` | relationships → ADEMPIERE__C_UOM."C_UOM_ID" | foreign-key | foreign key CUOMLENGTH_MSHIPPINGTRANSACTIO |
| `C_UOM_WEIGHT_ID` | relationships → ADEMPIERE__C_UOM."C_UOM_ID" | foreign-key | foreign key CUOMWEIGHT_MSHIPPINGTRANSACTIO |
| `CASHONDELIVERY` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `DELIVERYCONFIRMATION` | not_null | not-null | the source column is NOT NULL |
| `DELIVERYCONFIRMATIONTYPE` | accepted values `ADULT` Adult, `DIRECT` Direct, `INDIRECT` Indirect, `SERVICE_DEFAULT` Service Default | code-list | the application model's list (code-declared; the dictionary can add values) |
| `DOTHAZARDCLASSORDIVISION` | accepted values `1` Class 1 - Explosives, `2` Class 2 - Gases, `2.1` 2.1 - Flammable Gas, `2.2` 2.2 - Nonflammable Gas, `3` Class 3 - Flammable Liquids, `4` Class 4, `4.1` 4.1 - Flammable Solids, `4.2` 4.2 - Spontaneous Combustibles, `4.3` 4.3 - Dangerous When Wet, `5` Class 5 - Oxidizing Substances and Organic Peroxides, `5.1` 5.1 - Oxidizers, `5.2` 5.2 - Organic Peroxides, `6` Class 6 - Toxic (Poisonous) and Infectious Substances, `6.1` 6.1 - Toxic Substances, `6.2` 6.2 - Infectious Substances, `7` Class 7 - Radioactive Material, `8` Class 8 - Corrosives, `9` Class 9 - Miscellaneous Dangerous Goods | code-list | the application model's list (code-declared; the dictionary can add values) |
| `FOB` | accepted values `A_DFOBO` FOB Origin, `B_EXW` Ex Works, `CFR` CFR - Cost and Freight, `CIF` CIF - Cost, Insurance, and Freight (FedEx), `CIP` CIP - Carriage and Insurance Paid To (FedEx), `CPT` CPT - Carriage Paid To, `DAF` DAF - Delivered at Frontier, `DDP` DDP - Delivered Duty Paid (FedEx), `DDU` DDU - Delivered Duty Unpaid (FedEx), `DEQ` DEQ - Delivered Ex Quay, `DES` DES - Delivered Ex Ship, `DFOBD` Domestic FOB Destination, `EXW` EXW - Ex Works (FedEx), `FAS` FAS - Free Alongside Ship, `FCA` FCA - Free Carrier (FedEx), `FOB` FOB - Free on Board (FedEx) | code-list | the application model's list (code-declared; the dictionary can add values) |
| `FREIGHTCHARGES` | accepted values `A_Col` Collect, `B_3P` 3rd Party, `C_Con` Consignee, `D_PP` Prepaid, `E_PPB` Prepaid and Bill | code-list | the application model's list (code-declared; the dictionary can add values) |
| `HOMEDELIVERYPREMIUMTYPE` | accepted values `APPOINTMENT` Appointment, `DATE_CERTAIN` Date Certain, `EVENING` Evening | code-list | the application model's list (code-declared; the dictionary can add values) |
| `INSURANCE` | accepted values `1` Insure, `2` Do Not Insure | code-list | the application model's list (code-declared; the dictionary can add values) |
| `ISACCESSIBLE` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `ISADDEDHANDLING` | not_null | not-null | the source column is NOT NULL |
| `ISCARGOAIRCRAFTONLY` | not_null | not-null | the source column is NOT NULL |
| `ISDRYICE` | not_null | not-null | the source column is NOT NULL |
| `ISDUTIABLE` | not_null | not-null | the source column is NOT NULL |
| `ISFUTUREDAYSHIPMENT` | not_null | not-null | the source column is NOT NULL |
| `ISHAZMAT` | not_null | not-null | the source column is NOT NULL |
| `ISHOLDATLOCATION` | not_null | not-null | the source column is NOT NULL |
| `ISIGNOREZIPNOTFOUND` | not_null | not-null | the source column is NOT NULL |
| `ISIGNOREZIPSTATENOTMATCH` | not_null | not-null | the source column is NOT NULL |
| `ISRESIDENTIAL` | not_null | not-null | the source column is NOT NULL |
| `ISSATURDAYDELIVERY` | not_null | not-null | the source column is NOT NULL |
| `ISSATURDAYPICKUP` | not_null | not-null | the source column is NOT NULL |
| `ISVERBALCONFIRMATION` | not_null | not-null | the source column is NOT NULL |
| `M_INOUT_ID` | relationships → ADEMPIERE__M_INOUT."M_INOUT_ID" | foreign-key | foreign key MINOUT_MSHIPPINGTRANSACTION |
| `M_PACKAGE_ID` | relationships → ADEMPIERE__M_PACKAGE."M_PACKAGE_ID" | foreign-key | foreign key MPACKAGE_MSHIPPINGTRANSACTION |
| `M_SHIPPER_ID` | not_null | not-null | the source column is NOT NULL |
| `M_SHIPPER_ID` | relationships → ADEMPIERE__M_SHIPPER."M_SHIPPER_ID" | foreign-key | foreign key MSHIPPER_MSHIPPINGTRANSACTION |
| `M_SHIPPERLABELS_ID` | relationships → ADEMPIERE__M_SHIPPERLABELS."M_SHIPPERLABELS_ID" | foreign-key | foreign key MSHIPPERLABELS_MSHIPPINGTRANSA |
| `M_SHIPPERPACKAGING_ID` | relationships → ADEMPIERE__M_SHIPPERPACKAGING."M_SHIPPERPACKAGING_ID" | foreign-key | foreign key MSHIPPERPACKAGING_MSHIPPINGTRA |
| `M_SHIPPERPICKUPTYPES_ID` | relationships → ADEMPIERE__M_SHIPPERPICKUPTYPES."M_SHIPPERPICKUPTYPES_ID" | foreign-key | foreign key MSHIPPERPICKUPTYPES_MSHIPPINGT |
| `M_SHIPPINGPROCESSOR_ID` | relationships → ADEMPIERE__M_SHIPPINGPROCESSOR."M_SHIPPINGPROCESSOR_ID" | foreign-key | foreign key MSHIPPINGPROCESSOR_MSHIPPINGTR |
| `M_SHIPPINGTRANSACTION_ID` | unique | primary-key | the source's primary key |
| `M_SHIPPINGTRANSACTION_ID` | not_null | not-null | the source column is NOT NULL |
| `NOTIFICATIONTYPE` | accepted values `RE` Recipient, `RS` Recipient / Sender, `SE` Sender | code-list | the application model's list (code-declared; the dictionary can add values) |
| `PAYMENTRULE` | accepted values `B` Cash, `D` Direct Debit, `K` Credit Card, `M` Mixed POS Payment, `P` On Credit, `S` Check, `T` Direct Deposit | code-list | the application model's list (code-declared; the dictionary can add values) |
| `PROCESSED` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `ISALTERNATERETURNADDRESS` | not_null | not-null | the source column is NOT NULL |
| `RETURNBPARTNER_ID` | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | foreign-key | foreign key RETURNBPARTNER_MSHIPPINGTRANSA |
| `RETURNLOCATION_ID` | relationships → ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID" | foreign-key | foreign key RETURNLOCATION_MSHIPPINGTRANSA |
| `RETURNUSER_ID` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | foreign-key | foreign key RETURNUSER_MSHIPPINGTRANSACTIO |
| `SALESREP_ID` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | foreign-key | foreign key SALESREP_MSHIPPINGTRANSACTION |
| `M_WAREHOUSE_ID` | relationships → ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID" | foreign-key | foreign key MWAREHOUSE_MSHIPPINGTRANSACTIO |
| `C_BPARTNER_ID` | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | foreign-key | foreign key CBPARTNER_MSHIPPINGTRANSACTION |
| `AD_USER_ID` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | foreign-key | foreign key ADUSER_MSHIPPINGTRANSACTION |
| `C_INVOICE_ID` | relationships → ADEMPIERE__C_INVOICE."C_INVOICE_ID" | foreign-key | foreign key CINVOICE_MSHIPPINGTRANSACTION |
| `BILL_LOCATION_ID` | relationships → ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID" | foreign-key | foreign key BILLLOCATION_MSHIPPINGTRANSACT |
| `ISPRIVILEDGEDRATE` | not_null | not-null | the source column is NOT NULL |
| `HOLDADDRESS_ID` | relationships → ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID" | foreign-key | foreign key HOLDADDRESS_MSHIPPINGTRANSACTI |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='M_SHIPPINGTRANSACTION') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'M_SHIPPINGTRANSACTION') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "M_SHIPPINGTRANSACTION_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "ACTION",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    "BOXCOUNT",
    "C_BP_SHIPPINGACCT_ID",
    "C_BPARTNER_LOCATION_ID",
    "C_CURRENCY_ID",
    "C_ORDER_ID",
    "C_UOM_LENGTH_ID",
    "C_UOM_WEIGHT_ID",
    case "CASHONDELIVERY" when 'Y' then true when 'N' then false end as "CASHONDELIVERY",
    "CREATED",
    "CREATEDBY",
    "DATERECEIVED",
    case "DELIVERYCONFIRMATION" when 'Y' then true when 'N' then false end as "DELIVERYCONFIRMATION",
    "DELIVERYCONFIRMATIONTYPE",
    "DESCRIPTION",
    "DOTHAZARDCLASSORDIVISION",
    "DRYICEWEIGHT",
    "DUTIESSHIPPERACCOUNT",
    "FOB",
    "FREIGHTCHARGES",
    "HANDLINGCHARGE",
    "HEIGHT",
    "HOMEDELIVERYPREMIUMDATE",
    "HOMEDELIVERYPREMIUMPHONE",
    "HOMEDELIVERYPREMIUMTYPE",
    "INSURANCE",
    "INSUREDAMOUNT",
    case "ISACCESSIBLE" when 'Y' then true when 'N' then false end as "ISACCESSIBLE",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    case "ISADDEDHANDLING" when 'Y' then true when 'N' then false end as "ISADDEDHANDLING",
    case "ISCARGOAIRCRAFTONLY" when 'Y' then true when 'N' then false end as "ISCARGOAIRCRAFTONLY",
    case "ISDRYICE" when 'Y' then true when 'N' then false end as "ISDRYICE",
    case "ISDUTIABLE" when 'Y' then true when 'N' then false end as "ISDUTIABLE",
    case "ISFUTUREDAYSHIPMENT" when 'Y' then true when 'N' then false end as "ISFUTUREDAYSHIPMENT",
    case "ISHAZMAT" when 'Y' then true when 'N' then false end as "ISHAZMAT",
    case "ISHOLDATLOCATION" when 'Y' then true when 'N' then false end as "ISHOLDATLOCATION",
    case "ISIGNOREZIPNOTFOUND" when 'Y' then true when 'N' then false end as "ISIGNOREZIPNOTFOUND",
    case "ISIGNOREZIPSTATENOTMATCH" when 'Y' then true when 'N' then false end as "ISIGNOREZIPSTATENOTMATCH",
    case "ISRESIDENTIAL" when 'Y' then true when 'N' then false end as "ISRESIDENTIAL",
    case "ISSATURDAYDELIVERY" when 'Y' then true when 'N' then false end as "ISSATURDAYDELIVERY",
    case "ISSATURDAYPICKUP" when 'Y' then true when 'N' then false end as "ISSATURDAYPICKUP",
    case "ISVERBALCONFIRMATION" when 'Y' then true when 'N' then false end as "ISVERBALCONFIRMATION",
    "LATESTPICKUPTIME",
    "LENGTH",
    "M_INOUT_ID",
    "M_PACKAGE_ID",
    "M_SHIPPER_ID",
    "M_SHIPPERLABELS_ID",
    "M_SHIPPERPACKAGING_ID",
    "M_SHIPPERPICKUPTYPES_ID",
    "M_SHIPPINGPROCESSOR_ID",
    "M_SHIPPINGTRANSACTION_ID",
    "M_SHIPPINGTRANSACTION_UU",
    "NOTIFICATIONMESSAGE",
    "NOTIFICATIONTYPE",
    "PAYMENTRULE",
    "PRICE",
    "PRICEACTUAL",
    case "PROCESSED" when 'Y' then true when 'N' then false end as "PROCESSED",
    "RATEINQUIRYMESSAGE",
    "RECEIVEDINFO",
    "SHIPDATE",
    "SHIPPERACCOUNT",
    "SHIPPINGRESPMESSAGE",
    "SURCHARGES",
    "TRACKINGINFO",
    "TRACKINGNO",
    "UPDATED",
    "UPDATEDBY",
    "WEIGHT",
    "WIDTH",
    case "ISALTERNATERETURNADDRESS" when 'Y' then true when 'N' then false end as "ISALTERNATERETURNADDRESS",
    "RETURNBPARTNER_ID",
    "RETURNLOCATION_ID",
    "RETURNUSER_ID",
    "CODAMOUNT",
    "CUSTOMSVALUE",
    "FREIGHTAMT",
    "SALESREP_ID",
    "M_WAREHOUSE_ID",
    "C_BPARTNER_ID",
    "AD_USER_ID",
    "POREFERENCE",
    "C_INVOICE_ID",
    "BILL_LOCATION_ID",
    case "ISPRIVILEDGEDRATE" when 'Y' then true when 'N' then false end as "ISPRIVILEDGEDRATE",
    "HOLDADDRESS_ID",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
