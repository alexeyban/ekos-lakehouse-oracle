---
title: "M_SHIPPINGTRANSACTION"
order: 115
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.e494e8
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# M_SHIPPINGTRANSACTION

Area [M](../../../source/data-model/m/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_M_ShippingTransaction`, access level 3 - Client - Org.

## Columns

89 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `action` | Action | character varying(2) |  | yes | `PS` Process Shipment, `RI` Rate Inquiry, `VS` Void Shipment | Indicates the Action to be performed |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `boxcount` | Box Count | numeric(10,0) |  |  |  | Box Count; default `1` |
| `c_bp_shippingacct_id` | Business Partner Shipping Account | numeric(10,0) | → [C_BP_SHIPPINGACCT](../../../source/data-model/c/c_bp_shippingacct.md) |  |  | Business Partner Shipping Account; default `NULL::numeric` |
| `c_bpartner_location_id` | Partner Location | numeric(10,0) | → [C_BPARTNER_LOCATION](../../../source/data-model/c/c_bpartner_location.md) (code) |  |  | Identifies the (ship to) address for this Business Partner; default `NULL::numeric` |
| `c_currency_id` | Currency | numeric(10,0) | → [C_CURRENCY](../../../source/data-model/c/c_currency.md) |  |  | The Currency for this record; default `NULL::numeric` |
| `c_order_id` | Order | numeric(10,0) | → [C_ORDER](../../../source/data-model/c/c_order.md) |  |  | Order; default `NULL::numeric` |
| `c_uom_length_id` | UOM for Length | numeric(10,0) | → [C_UOM](../../../source/data-model/c/c_uom.md) |  |  | Standard Unit of Measure for Length; default `NULL::numeric` |
| `c_uom_weight_id` | UOM for Weight | numeric(10,0) | → [C_UOM](../../../source/data-model/c/c_uom.md) (code) |  |  | Standard Unit of Measure for Weight; default `NULL::numeric` |
| `cashondelivery` | COD | character(1) |  | yes | `Y` yes, `N` no | COD; default `'N'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `statement_timestamp()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `datereceived` | Date Received | timestamp without time zone |  |  |  | Date a product was received |
| `deliveryconfirmation` | Delivery Confirmation | character(1) |  | yes | `Y` yes, `N` no | EMail Delivery confirmation; default `'N'::bpchar` |
| `deliveryconfirmationtype` | Delivery Confirmation Type | character varying(30) |  |  | `ADULT` Adult, `DIRECT` Direct, `INDIRECT` Indirect, [1 more](#codes) | Delivery Confirmation Type; default `NULL::character varying` |
| `description` | Description | character varying(255) |  |  |  | Optional short description of the record; default `NULL::character varying` |
| `dothazardclassordivision` | Dot Hazard Class or Division | character varying(30) |  |  | `1` Class 1 - Explosives, `2` Class 2 - Gases, `2.1` 2.1 - Flammable Gas, [15 more](#codes) | Dot Hazard Class or Division; default `NULL::character varying` |
| `dryiceweight` | Dry Ice Weight | numeric |  |  |  | Dry Ice Weight |
| `dutiesshipperaccount` | Duties Shipper Account | character varying(40) |  |  |  | Duties Shipper Account; default `NULL::character varying` |
| `fob` | Freight Terms | character varying(10) |  |  | `A_DFOBO` FOB Origin, `B_EXW` Ex Works, `CFR` CFR - Cost and Freight, [13 more](#codes) | Freight Terms; default `NULL::character varying` |
| `freightcharges` | Freight Charges | character varying(10) |  |  | `A_Col` Collect, `B_3P` 3rd Party, `C_Con` Consignee, [2 more](#codes) | Freight Charges; default `NULL::character varying` |
| `handlingcharge` | Handling Charge | numeric |  |  |  | Handling Charge |
| `height` | Height | numeric |  |  |  | Height |
| `homedeliverypremiumdate` | Date | timestamp without time zone |  |  |  | Date |
| `homedeliverypremiumphone` | Phone Number | character varying(30) |  |  |  | Phone Number; ⚠️ may hold personal data (phone); default `NULL::character varying` |
| `homedeliverypremiumtype` | Home Delivery Premium Type | character varying(30) |  |  | `APPOINTMENT` Appointment, `DATE_CERTAIN` Date Certain, `EVENING` Evening | Home Delivery Premium Type; default `NULL::character varying` |
| `insurance` | Insurance | character(1) |  |  | `1` Insure, `2` Do Not Insure | Insurance; default `NULL::bpchar` |
| `insuredamount` | Insured Amount | numeric |  |  |  | Insured Amount |
| `isaccessible` | Accessible | character(1) |  | yes | `Y` yes, `N` no | Accessible; default `'N'::bpchar` |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `isaddedhandling` | Added Handling | character(1) |  | yes | `Y` yes, `N` no | Added Handling; default `'N'::bpchar` |
| `iscargoaircraftonly` | Cargo Aircraft Only | character(1) |  | yes | `Y` yes, `N` no | Cargo Aircraft Only; default `'N'::bpchar` |
| `isdryice` | Dry Ice | character(1) |  | yes | `Y` yes, `N` no | Dry Ice; default `'N'::bpchar` |
| `isdutiable` | Dutiable | character(1) |  | yes | `Y` yes, `N` no | Dutiable; default `'N'::bpchar` |
| `isfuturedayshipment` | Future Day Shipment | character(1) |  | yes | `Y` yes, `N` no | Future Day Shipment; default `'N'::bpchar` |
| `ishazmat` | Hazardous Materials | character(1) |  | yes | `Y` yes, `N` no | Hazardous Materials; default `'N'::bpchar` |
| `isholdatlocation` | Hold At Location | character(1) |  | yes | `Y` yes, `N` no | Hold At Location; default `'N'::bpchar` |
| `isignorezipnotfound` | Ignore Zip Not Found | character(1) |  | yes | `Y` yes, `N` no | Ignore Zip Not Found; default `'N'::bpchar` |
| `isignorezipstatenotmatch` | Ignore Zip State Not Match | character(1) |  | yes | `Y` yes, `N` no | Ignore Zip State Not Match; default `'N'::bpchar` |
| `isresidential` | Residential | character(1) |  | yes | `Y` yes, `N` no | Residential; default `'Y'::bpchar` |
| `issaturdaydelivery` | Saturday Delivery | character(1) |  | yes | `Y` yes, `N` no | Saturday Delivery; default `'N'::bpchar` |
| `issaturdaypickup` | Saturday Pickup | character(1) |  | yes | `Y` yes, `N` no | Saturday Pickup; default `'N'::bpchar` |
| `isverbalconfirmation` | Verbal Confirmation | character(1) |  | yes | `Y` yes, `N` no | Verbal Confirmation; default `'N'::bpchar` |
| `latestpickuptime` | Latest Pickup Time | timestamp without time zone |  |  |  | Latest Pickup Time |
| `length` | Length | numeric |  |  |  | Length |
| `m_inout_id` | Shipment/Receipt | numeric(10,0) | → [M_INOUT](../../../source/data-model/m/m_inout.md) |  |  | Material Shipment Document; default `NULL::numeric` |
| `m_package_id` | Package | numeric(10,0) | → [M_PACKAGE](../../../source/data-model/m/m_package.md) |  |  | Shipment Package; default `NULL::numeric` |
| `m_shipper_id` | Shipper | numeric(10,0) | → [M_SHIPPER](../../../source/data-model/m/m_shipper.md) | yes |  | Method or manner of product delivery |
| `m_shipperlabels_id` | Shipper Labels | numeric(10,0) | → [M_SHIPPERLABELS](../../../source/data-model/m/m_shipperlabels.md) |  |  | Shipper Labels; default `NULL::numeric` |
| `m_shipperpackaging_id` | Shipper Packaging | numeric(10,0) | → [M_SHIPPERPACKAGING](../../../source/data-model/m/m_shipperpackaging.md) |  |  | Shipper Packaging; default `NULL::numeric` |
| `m_shipperpickuptypes_id` | Shipper Pickup Types | numeric(10,0) | → [M_SHIPPERPICKUPTYPES](../../../source/data-model/m/m_shipperpickuptypes.md) |  |  | Shipper Pickup Types; default `NULL::numeric` |
| `m_shippingprocessor_id` | Shipping Processor | numeric(10,0) | → [M_SHIPPINGPROCESSOR](../../../source/data-model/m/m_shippingprocessor.md) |  |  | Shipping Processor; default `NULL::numeric` |
| `m_shippingtransaction_id` | Shipping Transaction | numeric(10,0) | PK | yes |  | Shipping Transaction |
| `m_shippingtransaction_uu` | M_ShippingTransaction_UU | character varying(36) |  |  |  | M_ShippingTransaction_UU; default `NULL::character varying` |
| `notificationmessage` | Notification Message | character varying(255) |  |  |  | Notification Message; default `NULL::character varying` |
| `notificationtype` | Notification Type | character varying(2) |  |  | `RE` Recipient, `RS` Recipient / Sender, `SE` Sender | Type of Notifications; default `NULL::character varying` |
| `paymentrule` | Payment Rule | character(1) |  |  | `B` Cash, `D` Direct Debit, `K` Credit Card, [4 more](#codes) | How you pay the invoice; default `NULL::bpchar` |
| `price` | Price | numeric |  |  |  | Price |
| `priceactual` | Unit Price | numeric |  |  |  | Actual Price |
| `processed` | Processed | character(1) |  | yes | `Y` yes, `N` no | The document has been processed; default `'N'::bpchar` |
| `rateinquirymessage` |  | character varying(2000) |  |  |  | default `NULL::character varying` |
| `receivedinfo` | Info Received | character varying(255) |  |  |  | Information of the receipt of the package (acknowledgement); default `NULL::character varying` |
| `shipdate` | Ship Date | timestamp without time zone |  |  |  | Shipment Date/Time |
| `shipperaccount` | Shipper Account Number | character varying(40) |  |  |  | Shipper Account Number; default `NULL::character varying` |
| `shippingrespmessage` | Response Message | character varying(2000) |  |  |  | Response Message; default `NULL::character varying` |
| `surcharges` | Surcharges | numeric |  |  |  | Surcharges |
| `trackinginfo` | Tracking Info | character varying(255) |  |  |  | Tracking Info; default `NULL::character varying` |
| `trackingno` | Tracking No | character varying(255) |  |  |  | Number to track the shipment; default `NULL::character varying` |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `statement_timestamp()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `weight` | Weight | numeric |  |  |  | Weight of a product |
| `width` | Width | numeric |  |  |  | Width |
| `isalternatereturnaddress` | Alternate Return Address | character(1) |  | yes | `Y` yes, `N` no | Alternate Return Address; named like personal data (postal address) but a yes/no flag; default `'N'::bpchar` |
| `returnbpartner_id` | Return Partner | numeric(10,0) | → [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) (code) |  |  | Return Partner; default `NULL::numeric` |
| `returnlocation_id` | Return Location | numeric(10,0) | → [C_BPARTNER_LOCATION](../../../source/data-model/c/c_bpartner_location.md) (code) |  |  | Return Location; default `NULL::numeric` |
| `returnuser_id` | Return User/Contact | numeric(10,0) | → [AD_USER](../../../source/data-model/ad/ad_user.md) (code) |  |  | Return User/Contact; default `NULL::numeric` |
| `codamount` | COD Amount | numeric |  |  |  | COD Amount |
| `customsvalue` | Customs Value | numeric |  |  |  | Customs Value |
| `freightamt` | Freight Amount | numeric |  |  |  | Freight Amount |
| `salesrep_id` | Sales Representative | numeric(10,0) | → [AD_USER](../../../source/data-model/ad/ad_user.md) (code) |  |  | Sales Representative or Company Agent; default `NULL::numeric` |
| `m_warehouse_id` | Warehouse | numeric(10,0) | → [M_WAREHOUSE](../../../source/data-model/m/m_warehouse.md) |  |  | Storage Warehouse and Service Point; default `NULL::numeric` |
| `c_bpartner_id` | Business Partner | numeric(10,0) | → [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) |  |  | Identifies a Business Partner; default `NULL::numeric` |
| `ad_user_id` | User/Contact | numeric(10,0) | → [AD_USER](../../../source/data-model/ad/ad_user.md) |  |  | User within the system - Internal or Business Partner Contact; default `NULL::numeric` |
| `poreference` | Order Reference | character varying(30) |  |  |  | Transaction Reference Number (Sales Order, Purchase Order) of your Business Partner; default `NULL::character varying` |
| `c_invoice_id` | Invoice | numeric(10,0) | → [C_INVOICE](../../../source/data-model/c/c_invoice.md) |  |  | Invoice Identifier; default `NULL::numeric` |
| `bill_location_id` | Invoice Location | numeric(10,0) | → [C_BPARTNER_LOCATION](../../../source/data-model/c/c_bpartner_location.md) |  |  | Business Partner Location for invoicing; default `NULL::numeric` |
| `ispriviledgedrate` | Privileged Rate | character(1) |  | yes | `Y` yes, `N` no | Privileged Rate; default `'N'::bpchar` |
| `holdaddress_id` | Hold Address | numeric(10,0) | → [C_BPARTNER_LOCATION](../../../source/data-model/c/c_bpartner_location.md) (code) |  |  | Hold Address; ⚠️ may hold personal data (postal address); default `NULL::numeric` |

## Check constraints

| name | expression |
|---|---|
| `m_shippingtransaction.m_shippingtransaction_cashondelivery_check` | `cashondelivery = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `m_shippingtransaction.m_shippingtransaction_deliveryconfirmation_check` | `deliveryconfirmation = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `m_shippingtransaction.m_shippingtransaction_isaccessible_check` | `isaccessible = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `m_shippingtransaction.m_shippingtransaction_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `m_shippingtransaction.m_shippingtransaction_isaddedhandling_check` | `isaddedhandling = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `m_shippingtransaction.m_shippingtransaction_isalternatereturnaddress_check` | `isalternatereturnaddress = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `m_shippingtransaction.m_shippingtransaction_iscargoaircraftonly_check` | `iscargoaircraftonly = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `m_shippingtransaction.m_shippingtransaction_isdryice_check` | `isdryice = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `m_shippingtransaction.m_shippingtransaction_isdutiable_check` | `isdutiable = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `m_shippingtransaction.m_shippingtransaction_isfuturedayshipment_check` | `isfuturedayshipment = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `m_shippingtransaction.m_shippingtransaction_ishazmat_check` | `ishazmat = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `m_shippingtransaction.m_shippingtransaction_isholdatlocation_check` | `isholdatlocation = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `m_shippingtransaction.m_shippingtransaction_isignorezipnotfound_check` | `isignorezipnotfound = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `m_shippingtransaction.m_shippingtransaction_isignorezipstatenotmatch_check` | `isignorezipstatenotmatch = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `m_shippingtransaction.m_shippingtransaction_ispriviledgedrate_check` | `ispriviledgedrate = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `m_shippingtransaction.m_shippingtransaction_isresidential_check` | `isresidential = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `m_shippingtransaction.m_shippingtransaction_issaturdaydelivery_check` | `issaturdaydelivery = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `m_shippingtransaction.m_shippingtransaction_issaturdaypickup_check` | `issaturdaypickup = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `m_shippingtransaction.m_shippingtransaction_isverbalconfirmation_check` | `isverbalconfirmation = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `m_shippingtransaction.m_shippingtransaction_processed_check` | `processed = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

on delete: NO ACTION (all 16 rows).

| table | columns |
|---|---|
| [AD_USER](../../../source/data-model/ad/ad_user.md) | m_shippingtransaction.ad_user_id → ad_user.ad_user_id |
| [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) | m_shippingtransaction.c_bpartner_id → c_bpartner.c_bpartner_id |
| [C_BPARTNER_LOCATION](../../../source/data-model/c/c_bpartner_location.md) | m_shippingtransaction.bill_location_id → c_bpartner_location.c_bpartner_location_id |
| [C_BP_SHIPPINGACCT](../../../source/data-model/c/c_bp_shippingacct.md) | m_shippingtransaction.c_bp_shippingacct_id → c_bp_shippingacct.c_bp_shippingacct_id |
| [C_CURRENCY](../../../source/data-model/c/c_currency.md) | m_shippingtransaction.c_currency_id → c_currency.c_currency_id |
| [C_INVOICE](../../../source/data-model/c/c_invoice.md) | m_shippingtransaction.c_invoice_id → c_invoice.c_invoice_id |
| [C_ORDER](../../../source/data-model/c/c_order.md) | m_shippingtransaction.c_order_id → c_order.c_order_id |
| [C_UOM](../../../source/data-model/c/c_uom.md) | m_shippingtransaction.c_uom_length_id → c_uom.c_uom_id |
| [M_INOUT](../../../source/data-model/m/m_inout.md) | m_shippingtransaction.m_inout_id → m_inout.m_inout_id |
| [M_PACKAGE](../../../source/data-model/m/m_package.md) | m_shippingtransaction.m_package_id → m_package.m_package_id |
| [M_SHIPPER](../../../source/data-model/m/m_shipper.md) | m_shippingtransaction.m_shipper_id → m_shipper.m_shipper_id |
| [M_SHIPPERLABELS](../../../source/data-model/m/m_shipperlabels.md) | m_shippingtransaction.m_shipperlabels_id → m_shipperlabels.m_shipperlabels_id |
| [M_SHIPPERPACKAGING](../../../source/data-model/m/m_shipperpackaging.md) | m_shippingtransaction.m_shipperpackaging_id → m_shipperpackaging.m_shipperpackaging_id |
| [M_SHIPPERPICKUPTYPES](../../../source/data-model/m/m_shipperpickuptypes.md) | m_shippingtransaction.m_shipperpickuptypes_id → m_shipperpickuptypes.m_shipperpickuptypes_id |
| [M_SHIPPINGPROCESSOR](../../../source/data-model/m/m_shippingprocessor.md) | m_shippingtransaction.m_shippingprocessor_id → m_shippingprocessor.m_shippingprocessor_id |
| [M_WAREHOUSE](../../../source/data-model/m/m_warehouse.md) | m_shippingtransaction.m_warehouse_id → m_warehouse.m_warehouse_id |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [M_SHIPPINGTRANSACTIONLINE](../../../source/data-model/m/m_shippingtransactionline.md) | m_shippingtransactionline.m_shippingtransaction_id → m_shippingtransaction.m_shippingtransaction_id | NO ACTION |

```mermaid
erDiagram
  AD_USER ||--o{ M_SHIPPINGTRANSACTION : ""
  C_BPARTNER ||--o{ M_SHIPPINGTRANSACTION : ""
  C_BPARTNER_LOCATION ||--o{ M_SHIPPINGTRANSACTION : ""
  C_BP_SHIPPINGACCT ||--o{ M_SHIPPINGTRANSACTION : ""
  C_CURRENCY ||--o{ M_SHIPPINGTRANSACTION : ""
  C_INVOICE ||--o{ M_SHIPPINGTRANSACTION : ""
  C_ORDER ||--o{ M_SHIPPINGTRANSACTION : ""
  C_UOM ||--o{ M_SHIPPINGTRANSACTION : ""
  M_INOUT ||--o{ M_SHIPPINGTRANSACTION : ""
  M_PACKAGE ||--o{ M_SHIPPINGTRANSACTION : ""
  M_SHIPPER ||--o{ M_SHIPPINGTRANSACTION : ""
  M_SHIPPERLABELS ||--o{ M_SHIPPINGTRANSACTION : ""
  M_SHIPPERPACKAGING ||--o{ M_SHIPPINGTRANSACTION : ""
  M_SHIPPERPICKUPTYPES ||--o{ M_SHIPPINGTRANSACTION : ""
  M_SHIPPINGPROCESSOR ||--o{ M_SHIPPINGTRANSACTION : ""
  M_SHIPPINGTRANSACTION ||--o{ M_SHIPPINGTRANSACTIONLINE : ""
  M_WAREHOUSE ||--o{ M_SHIPPINGTRANSACTION : ""
```

## Codes

The values the application's code names for 9 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `ACTION` | `PS` | Process Shipment |
| `ACTION` | `RI` | Rate Inquiry |
| `ACTION` | `VS` | Void Shipment |
| `DELIVERYCONFIRMATIONTYPE` | `ADULT` | Adult |
| `DELIVERYCONFIRMATIONTYPE` | `DIRECT` | Direct |
| `DELIVERYCONFIRMATIONTYPE` | `INDIRECT` | Indirect |
| `DELIVERYCONFIRMATIONTYPE` | `SERVICE_DEFAULT` | Service Default |
| `DOTHAZARDCLASSORDIVISION` | `1` | Class 1 - Explosives |
| `DOTHAZARDCLASSORDIVISION` | `2` | Class 2 - Gases |
| `DOTHAZARDCLASSORDIVISION` | `2.1` | 2.1 - Flammable Gas |
| `DOTHAZARDCLASSORDIVISION` | `2.2` | 2.2 - Nonflammable Gas |
| `DOTHAZARDCLASSORDIVISION` | `3` | Class 3 - Flammable Liquids |
| `DOTHAZARDCLASSORDIVISION` | `4` | Class 4 |
| `DOTHAZARDCLASSORDIVISION` | `4.1` | 4.1 - Flammable Solids |
| `DOTHAZARDCLASSORDIVISION` | `4.2` | 4.2 - Spontaneous Combustibles |
| `DOTHAZARDCLASSORDIVISION` | `4.3` | 4.3 - Dangerous When Wet |
| `DOTHAZARDCLASSORDIVISION` | `5` | Class 5 - Oxidizing Substances and Organic Peroxides |
| `DOTHAZARDCLASSORDIVISION` | `5.1` | 5.1 - Oxidizers |
| `DOTHAZARDCLASSORDIVISION` | `5.2` | 5.2 - Organic Peroxides |
| `DOTHAZARDCLASSORDIVISION` | `6` | Class 6 - Toxic (Poisonous) and Infectious Substances |
| `DOTHAZARDCLASSORDIVISION` | `6.1` | 6.1 - Toxic Substances |
| `DOTHAZARDCLASSORDIVISION` | `6.2` | 6.2 - Infectious Substances |
| `DOTHAZARDCLASSORDIVISION` | `7` | Class 7 - Radioactive Material |
| `DOTHAZARDCLASSORDIVISION` | `8` | Class 8 - Corrosives |
| `DOTHAZARDCLASSORDIVISION` | `9` | Class 9 - Miscellaneous Dangerous Goods |
| `FOB` | `A_DFOBO` | FOB Origin |
| `FOB` | `B_EXW` | Ex Works |
| `FOB` | `CFR` | CFR - Cost and Freight |
| `FOB` | `CIF` | CIF - Cost, Insurance, and Freight (FedEx) |
| `FOB` | `CIP` | CIP - Carriage and Insurance Paid To (FedEx) |
| `FOB` | `CPT` | CPT - Carriage Paid To |
| `FOB` | `DAF` | DAF - Delivered at Frontier |
| `FOB` | `DDP` | DDP - Delivered Duty Paid (FedEx) |
| `FOB` | `DDU` | DDU - Delivered Duty Unpaid (FedEx) |
| `FOB` | `DEQ` | DEQ - Delivered Ex Quay |
| `FOB` | `DES` | DES - Delivered Ex Ship |
| `FOB` | `DFOBD` | Domestic FOB Destination |
| `FOB` | `EXW` | EXW - Ex Works (FedEx) |
| `FOB` | `FAS` | FAS - Free Alongside Ship |
| `FOB` | `FCA` | FCA - Free Carrier (FedEx) |
| `FOB` | `FOB` | FOB - Free on Board (FedEx) |
| `FREIGHTCHARGES` | `A_Col` | Collect |
| `FREIGHTCHARGES` | `B_3P` | 3rd Party |
| `FREIGHTCHARGES` | `C_Con` | Consignee |
| `FREIGHTCHARGES` | `D_PP` | Prepaid |
| `FREIGHTCHARGES` | `E_PPB` | Prepaid and Bill |
| `HOMEDELIVERYPREMIUMTYPE` | `APPOINTMENT` | Appointment |
| `HOMEDELIVERYPREMIUMTYPE` | `DATE_CERTAIN` | Date Certain |
| `HOMEDELIVERYPREMIUMTYPE` | `EVENING` | Evening |
| `INSURANCE` | `1` | Insure |
| `INSURANCE` | `2` | Do Not Insure |
| `NOTIFICATIONTYPE` | `RE` | Recipient |
| `NOTIFICATIONTYPE` | `RS` | Recipient / Sender |
| `NOTIFICATIONTYPE` | `SE` | Sender |
| `PAYMENTRULE` | `B` | Cash |
| `PAYMENTRULE` | `D` | Direct Debit |
| `PAYMENTRULE` | `K` | Credit Card |
| `PAYMENTRULE` | `M` | Mixed POS Payment |
| `PAYMENTRULE` | `P` | On Credit |
| `PAYMENTRULE` | `S` | Check |
| `PAYMENTRULE` | `T` | Direct Deposit |

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Schema history

153 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_8_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_4_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_8_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NOTIFICATIONMESSAGE | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_17_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_4_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | DOTHAZARDCLASSORDIVISION | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_18_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | TRACKINGINFO | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_12_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_13_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | HOMEDELIVERYPREMIUMPHONE | IDEMPIERE-3862 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.m_shippingtransaction.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
