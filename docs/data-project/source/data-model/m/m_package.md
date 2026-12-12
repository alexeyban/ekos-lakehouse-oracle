---
title: "M_PACKAGE"
order: 60
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.5599f8
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# M_PACKAGE

Area [M](../../../source/data-model/m/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_M_Package`, access level 1 - Org.

## Columns

72 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `m_package_id` | Package | numeric(10,0) | PK | yes |  | Shipment Package |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `documentno` | Document No | character varying(30) |  | yes |  | Document sequence number of the document |
| `m_inout_id` | Shipment/Receipt | numeric(10,0) | → [M_INOUT](../../../source/data-model/m/m_inout.md) | yes |  | Material Shipment Document |
| `description` | Description | character varying(255) |  |  |  | Optional short description of the record |
| `m_shipper_id` | Shipper | numeric(10,0) | → [M_SHIPPER](../../../source/data-model/m/m_shipper.md) | yes |  | Method or manner of product delivery |
| `trackinginfo` | Tracking Info | character varying(255) |  |  |  | Tracking Info |
| `datereceived` | Date Received | timestamp without time zone |  |  |  | Date a product was received |
| `receivedinfo` | Info Received | character varying(255) |  |  |  | Information of the receipt of the package (acknowledgement) |
| `shipdate` | Ship Date | timestamp without time zone |  |  |  | Shipment Date/Time |
| `m_package_uu` | M_Package_UU | character varying(36) |  |  |  | M_Package_UU; default `NULL::character varying` |
| `boxcount` | Box Count | numeric(10,0) |  |  |  | Box Count; default `(1)::numeric` |
| `cashondelivery` | COD | character(1) |  | yes | `Y` yes, `N` no | COD; default `'N'::bpchar` |
| `c_bpartner_location_id` | Partner Location | numeric(10,0) | → [C_BPARTNER_LOCATION](../../../source/data-model/c/c_bpartner_location.md) |  |  | Identifies the (ship to) address for this Business Partner; default `NULL::numeric` |
| `c_currency_id` | Currency | numeric(10,0) | → [C_CURRENCY](../../../source/data-model/c/c_currency.md) |  |  | The Currency for this record; default `NULL::numeric` |
| `c_uom_length_id` | UOM for Length | numeric(10,0) | → [C_UOM](../../../source/data-model/c/c_uom.md) |  |  | Standard Unit of Measure for Length; default `NULL::numeric` |
| `c_uom_weight_id` | UOM for Weight | numeric(10,0) | → [C_UOM](../../../source/data-model/c/c_uom.md) (code) |  |  | Standard Unit of Measure for Weight; default `NULL::numeric` |
| `deliveryconfirmation` | Delivery Confirmation | character(1) |  | yes | `Y` yes, `N` no | EMail Delivery confirmation; default `'N'::bpchar` |
| `dothazardclassordivision` | Dot Hazard Class or Division | character varying(30) |  |  | `1` Class 1 - Explosives, `2` Class 2 - Gases, `2.1` 2.1 - Flammable Gas, [15 more](#codes) | Dot Hazard Class or Division; default `NULL::character varying` |
| `handlingcharge` | Handling Charge | numeric |  |  |  | Handling Charge |
| `height` | Height | numeric |  |  |  | Height |
| `homedeliverypremiumdate` | Date | timestamp without time zone |  |  |  | Date |
| `homedeliverypremiumtype` | Home Delivery Premium Type | character varying(30) |  |  | `APPOINTMENT` Appointment, `DATE_CERTAIN` Date Certain, `EVENING` Evening | Home Delivery Premium Type; default `NULL::character varying` |
| `insuredamount` | Insured Amount | numeric |  |  |  | Insured Amount |
| `isaccessible` | Accessible | character(1) |  | yes | `Y` yes, `N` no | Accessible; default `'N'::bpchar` |
| `iscargoaircraftonly` | Cargo Aircraft Only | character(1) |  | yes | `Y` yes, `N` no | Cargo Aircraft Only; default `'N'::bpchar` |
| `isdryice` | Dry Ice | character(1) |  | yes | `Y` yes, `N` no | Dry Ice; default `'N'::bpchar` |
| `isdutiable` | Dutiable | character(1) |  | yes | `Y` yes, `N` no | Dutiable; default `'N'::bpchar` |
| `isfuturedayshipment` | Future Day Shipment | character(1) |  | yes | `Y` yes, `N` no | Future Day Shipment; default `'N'::bpchar` |
| `ishazmat` | Hazardous Materials | character(1) |  | yes | `Y` yes, `N` no | Hazardous Materials; default `'N'::bpchar` |
| `isholdatlocation` | Hold At Location | character(1) |  | yes | `Y` yes, `N` no | Hold At Location; default `'N'::bpchar` |
| `isignorezipnotfound` | Ignore Zip Not Found | character(1) |  | yes | `Y` yes, `N` no | Ignore Zip Not Found; default `'N'::bpchar` |
| `isignorezipstatenotmatch` | Ignore Zip State Not Match | character(1) |  | yes | `Y` yes, `N` no | Ignore Zip State Not Match; default `'N'::bpchar` |
| `isresidential` | Residential | character(1) |  | yes | `Y` yes, `N` no | Residential; default `'Y'::bpchar` |
| `labelprint` | Label Print | character(1) |  |  |  | Label Print; default `NULL::bpchar` |
| `latestpickuptime` | Latest Pickup Time | timestamp without time zone |  |  |  | Latest Pickup Time |
| `length` | Length | numeric |  |  |  | Length |
| `notificationtype` | Notification Type | character varying(2) |  |  | `RE` Recipient, `RS` Recipient / Sender, `SE` Sender | Type of Notifications; default `NULL::character varying` |
| `oprocessing` | Online Processing | character(1) |  |  |  | This payment can be processed online; default `NULL::bpchar` |
| `price` | Price | numeric |  |  |  | Price |
| `priceactual` | Unit Price | numeric |  |  |  | Actual Price |
| `processed` | Processed | character(1) |  | yes | `Y` yes, `N` no | The document has been processed; default `'N'::bpchar` |
| `rateinquirymessage` | Rate Inquiry Message | character varying(2000) |  |  |  | Rate Inquiry Message; default `NULL::character varying` |
| `issaturdaydelivery` | Saturday Delivery | character(1) |  | yes | `Y` yes, `N` no | Saturday Delivery; default `'N'::bpchar` |
| `issaturdaypickup` | Saturday Pickup | character(1) |  | yes | `Y` yes, `N` no | Saturday Pickup; default `'N'::bpchar` |
| `shippingrateinquiry` | Rate Inquiry | character(1) |  |  |  | Rate Inquiry; default `NULL::bpchar` |
| `shippingrespmessage` | Response Message | character varying(2000) |  |  |  | Response Message; default `NULL::character varying` |
| `surcharges` | Surcharges | numeric |  |  |  | Surcharges |
| `trackingno` | Tracking No | character varying(255) |  |  |  | Number to track the shipment; default `NULL::character varying` |
| `voidit` | Void It | character(1) |  |  |  | Void It; default `NULL::bpchar` |
| `weight` | Weight | numeric |  |  |  | Weight of a product |
| `width` | Width | numeric |  |  |  | Width |
| `c_bp_shippingacct_id` | Business Partner Shipping Account | numeric(10,0) | → [C_BP_SHIPPINGACCT](../../../source/data-model/c/c_bp_shippingacct.md) |  |  | Business Partner Shipping Account; default `NULL::numeric` |
| `dutiesshipperaccount` | Duties Shipper Account | character varying(40) |  |  |  | Duties Shipper Account; default `NULL::character varying` |
| `m_shipperlabels_id` | Shipper Labels | numeric(10,0) | → [M_SHIPPERLABELS](../../../source/data-model/m/m_shipperlabels.md) |  |  | Shipper Labels; default `NULL::numeric` |
| `m_shipperpackaging_id` | Shipper Packaging | numeric(10,0) | → [M_SHIPPERPACKAGING](../../../source/data-model/m/m_shipperpackaging.md) |  |  | Shipper Packaging; default `NULL::numeric` |
| `m_shipperpickuptypes_id` | Shipper Pickup Types | numeric(10,0) | → [M_SHIPPERPICKUPTYPES](../../../source/data-model/m/m_shipperpickuptypes.md) |  |  | Shipper Pickup Types; default `NULL::numeric` |
| `shipperaccount` | Shipper Account Number | character varying(40) |  |  |  | Shipper Account Number; default `NULL::character varying` |
| `homedeliverypremiumphone` | Phone Number | character varying(30) |  |  |  | Phone Number; ⚠️ may hold personal data (phone); default `NULL::character varying` |
| `dryiceweight` | Dry Ice Weight | numeric |  |  |  | Dry Ice Weight |
| `notificationmessage` | Notification Message | character varying(255) |  |  |  | Notification Message; default `NULL::character varying` |
| `isverbalconfirmation` | Verbal Confirmation | character(1) |  | yes | `Y` yes, `N` no | Verbal Confirmation; default `'N'::bpchar` |
| `isaddedhandling` | Added Handling | character(1) |  | yes | `Y` yes, `N` no | Added Handling; default `'N'::bpchar` |
| `paymentrule` | Payment Rule | character(1) |  |  | `B` Cash, `D` Direct Debit, `K` Credit Card, [4 more](#codes) | How you pay the invoice; default `NULL::bpchar` |
| `deliveryconfirmationtype` | Delivery Confirmation Type | character varying(30) |  |  | `ADULT` Adult, `DIRECT` Direct, `INDIRECT` Indirect, [1 more](#codes) | Delivery Confirmation Type; default `NULL::character varying` |
| `holdaddress_id` | Hold Address | numeric(10,0) | → [C_BPARTNER_LOCATION](../../../source/data-model/c/c_bpartner_location.md) (code) |  |  | Hold Address; ⚠️ may hold personal data (postal address); default `NULL::numeric` |

## Check constraints

| name | expression |
|---|---|
| `m_package.m_package_cashondelivery_check` | `cashondelivery = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `m_package.m_package_deliveryconfirmation_check` | `deliveryconfirmation = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `m_package.m_package_isaccessible_check` | `isaccessible = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `m_package.m_package_isaddedhandling_check` | `isaddedhandling = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `m_package.m_package_iscargoaircraftonly_check` | `iscargoaircraftonly = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `m_package.m_package_isdryice_check` | `isdryice = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `m_package.m_package_isdutiable_check` | `isdutiable = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `m_package.m_package_isfuturedayshipment_check` | `isfuturedayshipment = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `m_package.m_package_ishazmat_check` | `ishazmat = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `m_package.m_package_isholdatlocation_check` | `isholdatlocation = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `m_package.m_package_isignorezipnotfound_check` | `isignorezipnotfound = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `m_package.m_package_isignorezipstatenotmatch_check` | `isignorezipstatenotmatch = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `m_package.m_package_isresidential_check` | `isresidential = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `m_package.m_package_issaturdaydelivery_check` | `issaturdaydelivery = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `m_package.m_package_issaturdaypickup_check` | `issaturdaypickup = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `m_package.m_package_isverbalconfirmation_check` | `isverbalconfirmation = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `m_package.m_package_processed_check` | `processed = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

on delete: NO ACTION (all 9 rows).

| table | columns |
|---|---|
| [C_BPARTNER_LOCATION](../../../source/data-model/c/c_bpartner_location.md) | m_package.c_bpartner_location_id → c_bpartner_location.c_bpartner_location_id |
| [C_BP_SHIPPINGACCT](../../../source/data-model/c/c_bp_shippingacct.md) | m_package.c_bp_shippingacct_id → c_bp_shippingacct.c_bp_shippingacct_id |
| [C_CURRENCY](../../../source/data-model/c/c_currency.md) | m_package.c_currency_id → c_currency.c_currency_id |
| [C_UOM](../../../source/data-model/c/c_uom.md) | m_package.c_uom_length_id → c_uom.c_uom_id |
| [M_INOUT](../../../source/data-model/m/m_inout.md) | m_package.m_inout_id → m_inout.m_inout_id |
| [M_SHIPPER](../../../source/data-model/m/m_shipper.md) | m_package.m_shipper_id → m_shipper.m_shipper_id |
| [M_SHIPPERLABELS](../../../source/data-model/m/m_shipperlabels.md) | m_package.m_shipperlabels_id → m_shipperlabels.m_shipperlabels_id |
| [M_SHIPPERPACKAGING](../../../source/data-model/m/m_shipperpackaging.md) | m_package.m_shipperpackaging_id → m_shipperpackaging.m_shipperpackaging_id |
| [M_SHIPPERPICKUPTYPES](../../../source/data-model/m/m_shipperpickuptypes.md) | m_package.m_shipperpickuptypes_id → m_shipperpickuptypes.m_shipperpickuptypes_id |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [M_PACKAGELINE](../../../source/data-model/m/m_packageline.md) | m_packageline.m_package_id → m_package.m_package_id | NO ACTION |
| [M_PACKAGEMPS](../../../source/data-model/m/m_packagemps.md) | m_packagemps.m_package_id → m_package.m_package_id | NO ACTION |
| [M_SHIPPINGTRANSACTION](../../../source/data-model/m/m_shippingtransaction.md) | m_shippingtransaction.m_package_id → m_package.m_package_id | NO ACTION |

```mermaid
erDiagram
  C_BPARTNER_LOCATION ||--o{ M_PACKAGE : ""
  C_BP_SHIPPINGACCT ||--o{ M_PACKAGE : ""
  C_CURRENCY ||--o{ M_PACKAGE : ""
  C_UOM ||--o{ M_PACKAGE : ""
  M_INOUT ||--o{ M_PACKAGE : ""
  M_PACKAGE ||--o{ M_PACKAGELINE : ""
  M_PACKAGE ||--o{ M_PACKAGEMPS : ""
  M_PACKAGE ||--o{ M_SHIPPINGTRANSACTION : ""
  M_SHIPPER ||--o{ M_PACKAGE : ""
  M_SHIPPERLABELS ||--o{ M_PACKAGE : ""
  M_SHIPPERPACKAGING ||--o{ M_PACKAGE : ""
  M_SHIPPERPICKUPTYPES ||--o{ M_PACKAGE : ""
```

## Codes

The values the application's code names for 8 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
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

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| routine | `m_packagelines_avail_v` | read |  |  |

## Schema history

194 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_14_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_13_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_16_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_12_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | DOCUMENTNO | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_13_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_8_tmp | IDEMPIERE-3862 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.m_package.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
