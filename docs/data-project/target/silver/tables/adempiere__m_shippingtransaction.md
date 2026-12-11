---
title: "ADEMPIERE__M_SHIPPINGTRANSACTION"
order: 919
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.bd189f
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__M_SHIPPINGTRANSACTION

|  |  |
|---|---|
| Source | [ADEMPIERE.M_SHIPPINGTRANSACTION](../../../source/tables/adempiere.m_shippingtransaction.md) |
| Bronze | `bronze_idem_ADEMPIERE.M_SHIPPINGTRANSACTION` |
| Relation | `silver_ADEMPIERE.M_SHIPPINGTRANSACTION` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__M_SHIPPINGTRANSACTION.sql` |
| Materialized | table |
| Key | M_SHIPPINGTRANSACTION_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `ACTION` | `varchar` |  | not_null, accepted_values ['PS', 'RI', 'VS'] | [ADEMPIERE.M_SHIPPINGTRANSACTION.ACTION](../../../source/tables/adempiere.m_shippingtransaction.md) | `latest."action"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.M_SHIPPINGTRANSACTION.AD_CLIENT_ID](../../../source/tables/adempiere.m_shippingtransaction.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.M_SHIPPINGTRANSACTION.AD_ORG_ID](../../../source/tables/adempiere.m_shippingtransaction.md) | `latest."ad_org_id"` |
| `BOXCOUNT` | `bigint` |  |  | [ADEMPIERE.M_SHIPPINGTRANSACTION.BOXCOUNT](../../../source/tables/adempiere.m_shippingtransaction.md) | `latest."boxcount"` |
| `C_BP_SHIPPINGACCT_ID` | `bigint` |  | relationships → ADEMPIERE__C_BP_SHIPPINGACCT."C_BP_SHIPPINGACCT_ID" | [ADEMPIERE.M_SHIPPINGTRANSACTION.C_BP_SHIPPINGACCT_ID](../../../source/tables/adempiere.m_shippingtransaction.md) | `latest."c_bp_shippingacct_id"` |
| `C_BPARTNER_LOCATION_ID` | `bigint` |  | relationships → ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID" | [ADEMPIERE.M_SHIPPINGTRANSACTION.C_BPARTNER_LOCATION_ID](../../../source/tables/adempiere.m_shippingtransaction.md) | `latest."c_bpartner_location_id"` |
| `C_CURRENCY_ID` | `bigint` |  | relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID" | [ADEMPIERE.M_SHIPPINGTRANSACTION.C_CURRENCY_ID](../../../source/tables/adempiere.m_shippingtransaction.md) | `latest."c_currency_id"` |
| `C_ORDER_ID` | `bigint` |  | relationships → ADEMPIERE__C_ORDER."C_ORDER_ID" | [ADEMPIERE.M_SHIPPINGTRANSACTION.C_ORDER_ID](../../../source/tables/adempiere.m_shippingtransaction.md) | `latest."c_order_id"` |
| `C_UOM_LENGTH_ID` | `bigint` |  | relationships → ADEMPIERE__C_UOM."C_UOM_ID" | [ADEMPIERE.M_SHIPPINGTRANSACTION.C_UOM_LENGTH_ID](../../../source/tables/adempiere.m_shippingtransaction.md) | `latest."c_uom_length_id"` |
| `C_UOM_WEIGHT_ID` | `bigint` |  | relationships → ADEMPIERE__C_UOM."C_UOM_ID" | [ADEMPIERE.M_SHIPPINGTRANSACTION.C_UOM_WEIGHT_ID](../../../source/tables/adempiere.m_shippingtransaction.md) | `latest."c_uom_weight_id"` |
| `CASHONDELIVERY` | `boolean` |  | not_null | [ADEMPIERE.M_SHIPPINGTRANSACTION.CASHONDELIVERY](../../../source/tables/adempiere.m_shippingtransaction.md) | `CASE latest."cashondelivery" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.M_SHIPPINGTRANSACTION.CREATED](../../../source/tables/adempiere.m_shippingtransaction.md) | `latest."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.M_SHIPPINGTRANSACTION.CREATEDBY](../../../source/tables/adempiere.m_shippingtransaction.md) | `latest."createdby"` |
| `DATERECEIVED` | `timestamp(6)` |  |  | [ADEMPIERE.M_SHIPPINGTRANSACTION.DATERECEIVED](../../../source/tables/adempiere.m_shippingtransaction.md) | `latest."datereceived"` |
| `DELIVERYCONFIRMATION` | `boolean` |  | not_null | [ADEMPIERE.M_SHIPPINGTRANSACTION.DELIVERYCONFIRMATION](../../../source/tables/adempiere.m_shippingtransaction.md) | `CASE latest."deliveryconfirmation" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `DELIVERYCONFIRMATIONTYPE` | `varchar` |  | accepted_values ['ADULT', 'DIRECT', 'INDIRECT', 'SERVICE_DEFAULT'] | [ADEMPIERE.M_SHIPPINGTRANSACTION.DELIVERYCONFIRMATIONTYPE](../../../source/tables/adempiere.m_shippingtransaction.md) | `latest."deliveryconfirmationtype"` |
| `DESCRIPTION` | `varchar` |  |  | [ADEMPIERE.M_SHIPPINGTRANSACTION.DESCRIPTION](../../../source/tables/adempiere.m_shippingtransaction.md) | `latest."description"` |
| `DOTHAZARDCLASSORDIVISION` | `varchar` |  | accepted_values ['1', '2', '2.1', '2.2', '3', '4', '4.1', '4.2', '4.3', '5', '5.1', '5.2', '6', '6.1', '6.2', '7', '8', '9'] | [ADEMPIERE.M_SHIPPINGTRANSACTION.DOTHAZARDCLASSORDIVISION](../../../source/tables/adempiere.m_shippingtransaction.md) | `latest."dothazardclassordivision"` |
| `DRYICEWEIGHT` | `decimal(38,10)` |  |  | [ADEMPIERE.M_SHIPPINGTRANSACTION.DRYICEWEIGHT](../../../source/tables/adempiere.m_shippingtransaction.md) | `latest."dryiceweight"` |
| `DUTIESSHIPPERACCOUNT` | `varchar` |  |  | [ADEMPIERE.M_SHIPPINGTRANSACTION.DUTIESSHIPPERACCOUNT](../../../source/tables/adempiere.m_shippingtransaction.md) | `latest."dutiesshipperaccount"` |
| `FOB` | `varchar` |  | accepted_values ['A_DFOBO', 'B_EXW', 'CFR', 'CIF', 'CIP', 'CPT', 'DAF', 'DDP', 'DDU', 'DEQ', 'DES', 'DFOBD', 'EXW', 'FAS', 'FCA', 'FOB'] | [ADEMPIERE.M_SHIPPINGTRANSACTION.FOB](../../../source/tables/adempiere.m_shippingtransaction.md) | `latest."fob"` |
| `FREIGHTCHARGES` | `varchar` |  | accepted_values ['A_Col', 'B_3P', 'C_Con', 'D_PP', 'E_PPB'] | [ADEMPIERE.M_SHIPPINGTRANSACTION.FREIGHTCHARGES](../../../source/tables/adempiere.m_shippingtransaction.md) | `latest."freightcharges"` |
| `HANDLINGCHARGE` | `decimal(38,10)` |  |  | [ADEMPIERE.M_SHIPPINGTRANSACTION.HANDLINGCHARGE](../../../source/tables/adempiere.m_shippingtransaction.md) | `latest."handlingcharge"` |
| `HEIGHT` | `decimal(38,10)` |  |  | [ADEMPIERE.M_SHIPPINGTRANSACTION.HEIGHT](../../../source/tables/adempiere.m_shippingtransaction.md) | `latest."height"` |
| `HOMEDELIVERYPREMIUMDATE` | `timestamp(6)` |  |  | [ADEMPIERE.M_SHIPPINGTRANSACTION.HOMEDELIVERYPREMIUMDATE](../../../source/tables/adempiere.m_shippingtransaction.md) | `latest."homedeliverypremiumdate"` |
| `HOMEDELIVERYPREMIUMPHONE` | `varchar` |  |  | [ADEMPIERE.M_SHIPPINGTRANSACTION.HOMEDELIVERYPREMIUMPHONE](../../../source/tables/adempiere.m_shippingtransaction.md) | `latest."homedeliverypremiumphone"` |
| `HOMEDELIVERYPREMIUMTYPE` | `varchar` |  | accepted_values ['APPOINTMENT', 'DATE_CERTAIN', 'EVENING'] | [ADEMPIERE.M_SHIPPINGTRANSACTION.HOMEDELIVERYPREMIUMTYPE](../../../source/tables/adempiere.m_shippingtransaction.md) | `latest."homedeliverypremiumtype"` |
| `INSURANCE` | `varchar` |  | accepted_values ['1', '2'] | [ADEMPIERE.M_SHIPPINGTRANSACTION.INSURANCE](../../../source/tables/adempiere.m_shippingtransaction.md) | `latest."insurance"` |
| `INSUREDAMOUNT` | `decimal(38,10)` |  |  | [ADEMPIERE.M_SHIPPINGTRANSACTION.INSUREDAMOUNT](../../../source/tables/adempiere.m_shippingtransaction.md) | `latest."insuredamount"` |
| `ISACCESSIBLE` | `boolean` |  | not_null | [ADEMPIERE.M_SHIPPINGTRANSACTION.ISACCESSIBLE](../../../source/tables/adempiere.m_shippingtransaction.md) | `CASE latest."isaccessible" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.M_SHIPPINGTRANSACTION.ISACTIVE](../../../source/tables/adempiere.m_shippingtransaction.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISADDEDHANDLING` | `boolean` |  | not_null | [ADEMPIERE.M_SHIPPINGTRANSACTION.ISADDEDHANDLING](../../../source/tables/adempiere.m_shippingtransaction.md) | `CASE latest."isaddedhandling" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISCARGOAIRCRAFTONLY` | `boolean` |  | not_null | [ADEMPIERE.M_SHIPPINGTRANSACTION.ISCARGOAIRCRAFTONLY](../../../source/tables/adempiere.m_shippingtransaction.md) | `CASE latest."iscargoaircraftonly" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISDRYICE` | `boolean` |  | not_null | [ADEMPIERE.M_SHIPPINGTRANSACTION.ISDRYICE](../../../source/tables/adempiere.m_shippingtransaction.md) | `CASE latest."isdryice" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISDUTIABLE` | `boolean` |  | not_null | [ADEMPIERE.M_SHIPPINGTRANSACTION.ISDUTIABLE](../../../source/tables/adempiere.m_shippingtransaction.md) | `CASE latest."isdutiable" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISFUTUREDAYSHIPMENT` | `boolean` |  | not_null | [ADEMPIERE.M_SHIPPINGTRANSACTION.ISFUTUREDAYSHIPMENT](../../../source/tables/adempiere.m_shippingtransaction.md) | `CASE latest."isfuturedayshipment" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISHAZMAT` | `boolean` |  | not_null | [ADEMPIERE.M_SHIPPINGTRANSACTION.ISHAZMAT](../../../source/tables/adempiere.m_shippingtransaction.md) | `CASE latest."ishazmat" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISHOLDATLOCATION` | `boolean` |  | not_null | [ADEMPIERE.M_SHIPPINGTRANSACTION.ISHOLDATLOCATION](../../../source/tables/adempiere.m_shippingtransaction.md) | `CASE latest."isholdatlocation" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISIGNOREZIPNOTFOUND` | `boolean` |  | not_null | [ADEMPIERE.M_SHIPPINGTRANSACTION.ISIGNOREZIPNOTFOUND](../../../source/tables/adempiere.m_shippingtransaction.md) | `CASE latest."isignorezipnotfound" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISIGNOREZIPSTATENOTMATCH` | `boolean` |  | not_null | [ADEMPIERE.M_SHIPPINGTRANSACTION.ISIGNOREZIPSTATENOTMATCH](../../../source/tables/adempiere.m_shippingtransaction.md) | `CASE latest."isignorezipstatenotmatch" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISRESIDENTIAL` | `boolean` |  | not_null | [ADEMPIERE.M_SHIPPINGTRANSACTION.ISRESIDENTIAL](../../../source/tables/adempiere.m_shippingtransaction.md) | `CASE latest."isresidential" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISSATURDAYDELIVERY` | `boolean` |  | not_null | [ADEMPIERE.M_SHIPPINGTRANSACTION.ISSATURDAYDELIVERY](../../../source/tables/adempiere.m_shippingtransaction.md) | `CASE latest."issaturdaydelivery" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISSATURDAYPICKUP` | `boolean` |  | not_null | [ADEMPIERE.M_SHIPPINGTRANSACTION.ISSATURDAYPICKUP](../../../source/tables/adempiere.m_shippingtransaction.md) | `CASE latest."issaturdaypickup" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISVERBALCONFIRMATION` | `boolean` |  | not_null | [ADEMPIERE.M_SHIPPINGTRANSACTION.ISVERBALCONFIRMATION](../../../source/tables/adempiere.m_shippingtransaction.md) | `CASE latest."isverbalconfirmation" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `LATESTPICKUPTIME` | `timestamp(6)` |  |  | [ADEMPIERE.M_SHIPPINGTRANSACTION.LATESTPICKUPTIME](../../../source/tables/adempiere.m_shippingtransaction.md) | `latest."latestpickuptime"` |
| `LENGTH` | `decimal(38,10)` |  |  | [ADEMPIERE.M_SHIPPINGTRANSACTION.LENGTH](../../../source/tables/adempiere.m_shippingtransaction.md) | `latest."length"` |
| `M_INOUT_ID` | `bigint` |  | relationships → ADEMPIERE__M_INOUT."M_INOUT_ID" | [ADEMPIERE.M_SHIPPINGTRANSACTION.M_INOUT_ID](../../../source/tables/adempiere.m_shippingtransaction.md) | `latest."m_inout_id"` |
| `M_PACKAGE_ID` | `bigint` |  | relationships → ADEMPIERE__M_PACKAGE."M_PACKAGE_ID" | [ADEMPIERE.M_SHIPPINGTRANSACTION.M_PACKAGE_ID](../../../source/tables/adempiere.m_shippingtransaction.md) | `latest."m_package_id"` |
| `M_SHIPPER_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__M_SHIPPER."M_SHIPPER_ID" | [ADEMPIERE.M_SHIPPINGTRANSACTION.M_SHIPPER_ID](../../../source/tables/adempiere.m_shippingtransaction.md) | `latest."m_shipper_id"` |
| `M_SHIPPERLABELS_ID` | `bigint` |  | relationships → ADEMPIERE__M_SHIPPERLABELS."M_SHIPPERLABELS_ID" | [ADEMPIERE.M_SHIPPINGTRANSACTION.M_SHIPPERLABELS_ID](../../../source/tables/adempiere.m_shippingtransaction.md) | `latest."m_shipperlabels_id"` |
| `M_SHIPPERPACKAGING_ID` | `bigint` |  | relationships → ADEMPIERE__M_SHIPPERPACKAGING."M_SHIPPERPACKAGING_ID" | [ADEMPIERE.M_SHIPPINGTRANSACTION.M_SHIPPERPACKAGING_ID](../../../source/tables/adempiere.m_shippingtransaction.md) | `latest."m_shipperpackaging_id"` |
| `M_SHIPPERPICKUPTYPES_ID` | `bigint` |  | relationships → ADEMPIERE__M_SHIPPERPICKUPTYPES."M_SHIPPERPICKUPTYPES_ID" | [ADEMPIERE.M_SHIPPINGTRANSACTION.M_SHIPPERPICKUPTYPES_ID](../../../source/tables/adempiere.m_shippingtransaction.md) | `latest."m_shipperpickuptypes_id"` |
| `M_SHIPPINGPROCESSOR_ID` | `bigint` |  | relationships → ADEMPIERE__M_SHIPPINGPROCESSOR."M_SHIPPINGPROCESSOR_ID" | [ADEMPIERE.M_SHIPPINGTRANSACTION.M_SHIPPINGPROCESSOR_ID](../../../source/tables/adempiere.m_shippingtransaction.md) | `latest."m_shippingprocessor_id"` |
| `M_SHIPPINGTRANSACTION_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.M_SHIPPINGTRANSACTION.M_SHIPPINGTRANSACTION_ID](../../../source/tables/adempiere.m_shippingtransaction.md) | `latest."m_shippingtransaction_id"` |
| `M_SHIPPINGTRANSACTION_UU` | `varchar` |  |  | [ADEMPIERE.M_SHIPPINGTRANSACTION.M_SHIPPINGTRANSACTION_UU](../../../source/tables/adempiere.m_shippingtransaction.md) | `latest."m_shippingtransaction_uu"` |
| `NOTIFICATIONMESSAGE` | `varchar` |  |  | [ADEMPIERE.M_SHIPPINGTRANSACTION.NOTIFICATIONMESSAGE](../../../source/tables/adempiere.m_shippingtransaction.md) | `latest."notificationmessage"` |
| `NOTIFICATIONTYPE` | `varchar` |  | accepted_values ['RE', 'RS', 'SE'] | [ADEMPIERE.M_SHIPPINGTRANSACTION.NOTIFICATIONTYPE](../../../source/tables/adempiere.m_shippingtransaction.md) | `latest."notificationtype"` |
| `PAYMENTRULE` | `varchar` |  | accepted_values ['B', 'D', 'K', 'M', 'P', 'S', 'T'] | [ADEMPIERE.M_SHIPPINGTRANSACTION.PAYMENTRULE](../../../source/tables/adempiere.m_shippingtransaction.md) | `latest."paymentrule"` |
| `PRICE` | `decimal(38,10)` |  |  | [ADEMPIERE.M_SHIPPINGTRANSACTION.PRICE](../../../source/tables/adempiere.m_shippingtransaction.md) | `latest."price"` |
| `PRICEACTUAL` | `decimal(38,10)` |  |  | [ADEMPIERE.M_SHIPPINGTRANSACTION.PRICEACTUAL](../../../source/tables/adempiere.m_shippingtransaction.md) | `latest."priceactual"` |
| `PROCESSED` | `boolean` |  | not_null | [ADEMPIERE.M_SHIPPINGTRANSACTION.PROCESSED](../../../source/tables/adempiere.m_shippingtransaction.md) | `CASE latest."processed" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `RATEINQUIRYMESSAGE` | `varchar` |  |  | [ADEMPIERE.M_SHIPPINGTRANSACTION.RATEINQUIRYMESSAGE](../../../source/tables/adempiere.m_shippingtransaction.md) | `latest."rateinquirymessage"` |
| `RECEIVEDINFO` | `varchar` |  |  | [ADEMPIERE.M_SHIPPINGTRANSACTION.RECEIVEDINFO](../../../source/tables/adempiere.m_shippingtransaction.md) | `latest."receivedinfo"` |
| `SHIPDATE` | `timestamp(6)` |  |  | [ADEMPIERE.M_SHIPPINGTRANSACTION.SHIPDATE](../../../source/tables/adempiere.m_shippingtransaction.md) | `latest."shipdate"` |
| `SHIPPERACCOUNT` | `varchar` |  |  | [ADEMPIERE.M_SHIPPINGTRANSACTION.SHIPPERACCOUNT](../../../source/tables/adempiere.m_shippingtransaction.md) | `latest."shipperaccount"` |
| `SHIPPINGRESPMESSAGE` | `varchar` |  |  | [ADEMPIERE.M_SHIPPINGTRANSACTION.SHIPPINGRESPMESSAGE](../../../source/tables/adempiere.m_shippingtransaction.md) | `latest."shippingrespmessage"` |
| `SURCHARGES` | `decimal(38,10)` |  |  | [ADEMPIERE.M_SHIPPINGTRANSACTION.SURCHARGES](../../../source/tables/adempiere.m_shippingtransaction.md) | `latest."surcharges"` |
| `TRACKINGINFO` | `varchar` |  |  | [ADEMPIERE.M_SHIPPINGTRANSACTION.TRACKINGINFO](../../../source/tables/adempiere.m_shippingtransaction.md) | `latest."trackinginfo"` |
| `TRACKINGNO` | `varchar` |  |  | [ADEMPIERE.M_SHIPPINGTRANSACTION.TRACKINGNO](../../../source/tables/adempiere.m_shippingtransaction.md) | `latest."trackingno"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.M_SHIPPINGTRANSACTION.UPDATED](../../../source/tables/adempiere.m_shippingtransaction.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.M_SHIPPINGTRANSACTION.UPDATEDBY](../../../source/tables/adempiere.m_shippingtransaction.md) | `latest."updatedby"` |
| `WEIGHT` | `decimal(38,10)` |  |  | [ADEMPIERE.M_SHIPPINGTRANSACTION.WEIGHT](../../../source/tables/adempiere.m_shippingtransaction.md) | `latest."weight"` |
| `WIDTH` | `decimal(38,10)` |  |  | [ADEMPIERE.M_SHIPPINGTRANSACTION.WIDTH](../../../source/tables/adempiere.m_shippingtransaction.md) | `latest."width"` |
| `ISALTERNATERETURNADDRESS` | `boolean` |  | not_null | [ADEMPIERE.M_SHIPPINGTRANSACTION.ISALTERNATERETURNADDRESS](../../../source/tables/adempiere.m_shippingtransaction.md) | `CASE latest."isalternatereturnaddress" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `RETURNBPARTNER_ID` | `bigint` |  | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | [ADEMPIERE.M_SHIPPINGTRANSACTION.RETURNBPARTNER_ID](../../../source/tables/adempiere.m_shippingtransaction.md) | `latest."returnbpartner_id"` |
| `RETURNLOCATION_ID` | `bigint` |  | relationships → ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID" | [ADEMPIERE.M_SHIPPINGTRANSACTION.RETURNLOCATION_ID](../../../source/tables/adempiere.m_shippingtransaction.md) | `latest."returnlocation_id"` |
| `RETURNUSER_ID` | `bigint` |  | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | [ADEMPIERE.M_SHIPPINGTRANSACTION.RETURNUSER_ID](../../../source/tables/adempiere.m_shippingtransaction.md) | `latest."returnuser_id"` |
| `CODAMOUNT` | `decimal(38,10)` |  |  | [ADEMPIERE.M_SHIPPINGTRANSACTION.CODAMOUNT](../../../source/tables/adempiere.m_shippingtransaction.md) | `latest."codamount"` |
| `CUSTOMSVALUE` | `decimal(38,10)` |  |  | [ADEMPIERE.M_SHIPPINGTRANSACTION.CUSTOMSVALUE](../../../source/tables/adempiere.m_shippingtransaction.md) | `latest."customsvalue"` |
| `FREIGHTAMT` | `decimal(38,10)` |  |  | [ADEMPIERE.M_SHIPPINGTRANSACTION.FREIGHTAMT](../../../source/tables/adempiere.m_shippingtransaction.md) | `latest."freightamt"` |
| `SALESREP_ID` | `bigint` |  | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | [ADEMPIERE.M_SHIPPINGTRANSACTION.SALESREP_ID](../../../source/tables/adempiere.m_shippingtransaction.md) | `latest."salesrep_id"` |
| `M_WAREHOUSE_ID` | `bigint` |  | relationships → ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID" | [ADEMPIERE.M_SHIPPINGTRANSACTION.M_WAREHOUSE_ID](../../../source/tables/adempiere.m_shippingtransaction.md) | `latest."m_warehouse_id"` |
| `C_BPARTNER_ID` | `bigint` |  | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | [ADEMPIERE.M_SHIPPINGTRANSACTION.C_BPARTNER_ID](../../../source/tables/adempiere.m_shippingtransaction.md) | `latest."c_bpartner_id"` |
| `AD_USER_ID` | `bigint` |  | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | [ADEMPIERE.M_SHIPPINGTRANSACTION.AD_USER_ID](../../../source/tables/adempiere.m_shippingtransaction.md) | `latest."ad_user_id"` |
| `POREFERENCE` | `varchar` |  |  | [ADEMPIERE.M_SHIPPINGTRANSACTION.POREFERENCE](../../../source/tables/adempiere.m_shippingtransaction.md) | `latest."poreference"` |
| `C_INVOICE_ID` | `bigint` |  | relationships → ADEMPIERE__C_INVOICE."C_INVOICE_ID" | [ADEMPIERE.M_SHIPPINGTRANSACTION.C_INVOICE_ID](../../../source/tables/adempiere.m_shippingtransaction.md) | `latest."c_invoice_id"` |
| `BILL_LOCATION_ID` | `bigint` |  | relationships → ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID" | [ADEMPIERE.M_SHIPPINGTRANSACTION.BILL_LOCATION_ID](../../../source/tables/adempiere.m_shippingtransaction.md) | `latest."bill_location_id"` |
| `ISPRIVILEDGEDRATE` | `boolean` |  | not_null | [ADEMPIERE.M_SHIPPINGTRANSACTION.ISPRIVILEDGEDRATE](../../../source/tables/adempiere.m_shippingtransaction.md) | `CASE latest."ispriviledgedrate" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `HOLDADDRESS_ID` | `bigint` |  | relationships → ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID" | [ADEMPIERE.M_SHIPPINGTRANSACTION.HOLDADDRESS_ID](../../../source/tables/adempiere.m_shippingtransaction.md) | `latest."holdaddress_id"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `ACTION` | not_null | not-null | the source column is NOT NULL | — |
| `ACTION` | accepted_values ['PS', 'RI', 'VS'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `C_BP_SHIPPINGACCT_ID` | relationships → ADEMPIERE__C_BP_SHIPPINGACCT."C_BP_SHIPPINGACCT_ID" | foreign-key | foreign key CBPSHIPPINGACCT_MSHIPPINGTRANS | — |
| `C_BPARTNER_LOCATION_ID` | relationships → ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID" | foreign-key | foreign key CBPARTNERLOCATION_MSHIPPINGTRA | — |
| `C_CURRENCY_ID` | relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID" | foreign-key | foreign key CCURRENCY_MSHIPPINGTRANSACTION | — |
| `C_ORDER_ID` | relationships → ADEMPIERE__C_ORDER."C_ORDER_ID" | foreign-key | foreign key CORDER_MSHIPPINGTRANSACTION | — |
| `C_UOM_LENGTH_ID` | relationships → ADEMPIERE__C_UOM."C_UOM_ID" | foreign-key | foreign key CUOMLENGTH_MSHIPPINGTRANSACTIO | — |
| `C_UOM_WEIGHT_ID` | relationships → ADEMPIERE__C_UOM."C_UOM_ID" | foreign-key | foreign key CUOMWEIGHT_MSHIPPINGTRANSACTIO | — |
| `CASHONDELIVERY` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `DELIVERYCONFIRMATION` | not_null | not-null | the source column is NOT NULL | — |
| `DELIVERYCONFIRMATIONTYPE` | accepted_values ['ADULT', 'DIRECT', 'INDIRECT', 'SERVICE_DEFAULT'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `DOTHAZARDCLASSORDIVISION` | accepted_values ['1', '2', '2.1', '2.2', '3', '4', '4.1', '4.2', '4.3', '5', '5.1', '5.2', '6', '6.1', '6.2', '7', '8', '9'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `FOB` | accepted_values ['A_DFOBO', 'B_EXW', 'CFR', 'CIF', 'CIP', 'CPT', 'DAF', 'DDP', 'DDU', 'DEQ', 'DES', 'DFOBD', 'EXW', 'FAS', 'FCA', 'FOB'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `FREIGHTCHARGES` | accepted_values ['A_Col', 'B_3P', 'C_Con', 'D_PP', 'E_PPB'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `HOMEDELIVERYPREMIUMTYPE` | accepted_values ['APPOINTMENT', 'DATE_CERTAIN', 'EVENING'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `INSURANCE` | accepted_values ['1', '2'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `ISACCESSIBLE` | not_null | not-null | the source column is NOT NULL | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `ISADDEDHANDLING` | not_null | not-null | the source column is NOT NULL | — |
| `ISCARGOAIRCRAFTONLY` | not_null | not-null | the source column is NOT NULL | — |
| `ISDRYICE` | not_null | not-null | the source column is NOT NULL | — |
| `ISDUTIABLE` | not_null | not-null | the source column is NOT NULL | — |
| `ISFUTUREDAYSHIPMENT` | not_null | not-null | the source column is NOT NULL | — |
| `ISHAZMAT` | not_null | not-null | the source column is NOT NULL | — |
| `ISHOLDATLOCATION` | not_null | not-null | the source column is NOT NULL | — |
| `ISIGNOREZIPNOTFOUND` | not_null | not-null | the source column is NOT NULL | — |
| `ISIGNOREZIPSTATENOTMATCH` | not_null | not-null | the source column is NOT NULL | — |
| `ISRESIDENTIAL` | not_null | not-null | the source column is NOT NULL | — |
| `ISSATURDAYDELIVERY` | not_null | not-null | the source column is NOT NULL | — |
| `ISSATURDAYPICKUP` | not_null | not-null | the source column is NOT NULL | — |
| `ISVERBALCONFIRMATION` | not_null | not-null | the source column is NOT NULL | — |
| `M_INOUT_ID` | relationships → ADEMPIERE__M_INOUT."M_INOUT_ID" | foreign-key | foreign key MINOUT_MSHIPPINGTRANSACTION | — |
| `M_PACKAGE_ID` | relationships → ADEMPIERE__M_PACKAGE."M_PACKAGE_ID" | foreign-key | foreign key MPACKAGE_MSHIPPINGTRANSACTION | — |
| `M_SHIPPER_ID` | not_null | not-null | the source column is NOT NULL | — |
| `M_SHIPPER_ID` | relationships → ADEMPIERE__M_SHIPPER."M_SHIPPER_ID" | foreign-key | foreign key MSHIPPER_MSHIPPINGTRANSACTION | — |
| `M_SHIPPERLABELS_ID` | relationships → ADEMPIERE__M_SHIPPERLABELS."M_SHIPPERLABELS_ID" | foreign-key | foreign key MSHIPPERLABELS_MSHIPPINGTRANSA | — |
| `M_SHIPPERPACKAGING_ID` | relationships → ADEMPIERE__M_SHIPPERPACKAGING."M_SHIPPERPACKAGING_ID" | foreign-key | foreign key MSHIPPERPACKAGING_MSHIPPINGTRA | — |
| `M_SHIPPERPICKUPTYPES_ID` | relationships → ADEMPIERE__M_SHIPPERPICKUPTYPES."M_SHIPPERPICKUPTYPES_ID" | foreign-key | foreign key MSHIPPERPICKUPTYPES_MSHIPPINGT | — |
| `M_SHIPPINGPROCESSOR_ID` | relationships → ADEMPIERE__M_SHIPPINGPROCESSOR."M_SHIPPINGPROCESSOR_ID" | foreign-key | foreign key MSHIPPINGPROCESSOR_MSHIPPINGTR | — |
| `M_SHIPPINGTRANSACTION_ID` | unique | primary-key | the source's primary key | — |
| `M_SHIPPINGTRANSACTION_ID` | not_null | not-null | the source column is NOT NULL | — |
| `NOTIFICATIONTYPE` | accepted_values ['RE', 'RS', 'SE'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `PAYMENTRULE` | accepted_values ['B', 'D', 'K', 'M', 'P', 'S', 'T'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `PROCESSED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `ISALTERNATERETURNADDRESS` | not_null | not-null | the source column is NOT NULL | — |
| `RETURNBPARTNER_ID` | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | foreign-key | foreign key RETURNBPARTNER_MSHIPPINGTRANSA | — |
| `RETURNLOCATION_ID` | relationships → ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID" | foreign-key | foreign key RETURNLOCATION_MSHIPPINGTRANSA | — |
| `RETURNUSER_ID` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | foreign-key | foreign key RETURNUSER_MSHIPPINGTRANSACTIO | — |
| `SALESREP_ID` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | foreign-key | foreign key SALESREP_MSHIPPINGTRANSACTION | — |
| `M_WAREHOUSE_ID` | relationships → ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID" | foreign-key | foreign key MWAREHOUSE_MSHIPPINGTRANSACTIO | — |
| `C_BPARTNER_ID` | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | foreign-key | foreign key CBPARTNER_MSHIPPINGTRANSACTION | — |
| `AD_USER_ID` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | foreign-key | foreign key ADUSER_MSHIPPINGTRANSACTION | — |
| `C_INVOICE_ID` | relationships → ADEMPIERE__C_INVOICE."C_INVOICE_ID" | foreign-key | foreign key CINVOICE_MSHIPPINGTRANSACTION | — |
| `BILL_LOCATION_ID` | relationships → ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID" | foreign-key | foreign key BILLLOCATION_MSHIPPINGTRANSACT | — |
| `ISPRIVILEDGEDRATE` | not_null | not-null | the source column is NOT NULL | — |
| `HOLDADDRESS_ID` | relationships → ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID" | foreign-key | foreign key HOLDADDRESS_MSHIPPINGTRANSACTI | — |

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
