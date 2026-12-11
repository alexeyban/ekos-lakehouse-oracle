---
title: "M_SHIPPINGTRANSACTION"
order: 115
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.a394b7
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# M_SHIPPINGTRANSACTION

Area [M](../../../source/data-model/m/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_M_ShippingTransaction`, access level 3 - Client - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `action` | character varying(2) |  | yes | Action |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `boxcount` | numeric(10,0) |  |  | Box Count |  |  |  |
| `c_bp_shippingacct_id` | numeric(10,0) |  |  | Business Partner Shipping Account | [C_BP_SHIPPINGACCT](../../../source/data-model/c/c_bp_shippingacct.md) |  |  |
| `c_bpartner_location_id` | numeric(10,0) |  |  | Partner Location | [C_BPARTNER_LOCATION](../../../source/data-model/c/c_bpartner_location.md) |  |  |
| `c_currency_id` | numeric(10,0) |  |  | Currency | [C_CURRENCY](../../../source/data-model/c/c_currency.md) |  |  |
| `c_order_id` | numeric(10,0) |  |  | Order | [C_ORDER](../../../source/data-model/c/c_order.md) |  |  |
| `c_uom_length_id` | numeric(10,0) |  |  | UOM for Length | [C_UOM](../../../source/data-model/c/c_uom.md) |  |  |
| `c_uom_weight_id` | numeric(10,0) |  |  | UOM for Weight | [C_UOM](../../../source/data-model/c/c_uom.md) |  |  |
| `cashondelivery` | character(1) |  | yes | COD |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `datereceived` | timestamp without time zone |  |  | Date Received |  |  |  |
| `deliveryconfirmation` | character(1) |  | yes | Delivery Confirmation |  |  |  |
| `deliveryconfirmationtype` | character varying(30) |  |  | Delivery Confirmation Type |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `dothazardclassordivision` | character varying(30) |  |  | Dot Hazard Class or Division |  |  |  |
| `dryiceweight` | numeric |  |  | Dry Ice Weight |  |  |  |
| `dutiesshipperaccount` | character varying(40) |  |  | Duties Shipper Account |  |  |  |
| `fob` | character varying(10) |  |  | Freight Terms |  |  |  |
| `freightcharges` | character varying(10) |  |  | Freight Charges |  |  |  |
| `handlingcharge` | numeric |  |  | Handling Charge |  |  |  |
| `height` | numeric |  |  | Height |  |  |  |
| `homedeliverypremiumdate` | timestamp without time zone |  |  | Date |  |  |  |
| `homedeliverypremiumphone` | character varying(30) |  |  | Phone Number |  |  |  |
| `homedeliverypremiumtype` | character varying(30) |  |  | Home Delivery Premium Type |  |  |  |
| `insurance` | character(1) |  |  | Insurance |  |  |  |
| `insuredamount` | numeric |  |  | Insured Amount |  |  |  |
| `isaccessible` | character(1) |  | yes | Accessible |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `isaddedhandling` | character(1) |  | yes | Added Handling |  |  |  |
| `iscargoaircraftonly` | character(1) |  | yes | Cargo Aircraft Only |  |  |  |
| `isdryice` | character(1) |  | yes | Dry Ice |  |  |  |
| `isdutiable` | character(1) |  | yes | Dutiable |  |  |  |
| `isfuturedayshipment` | character(1) |  | yes | Future Day Shipment |  |  |  |
| `ishazmat` | character(1) |  | yes | Hazardous Materials |  |  |  |
| `isholdatlocation` | character(1) |  | yes | Hold At Location |  |  |  |
| `isignorezipnotfound` | character(1) |  | yes | Ignore Zip Not Found |  |  |  |
| `isignorezipstatenotmatch` | character(1) |  | yes | Ignore Zip State Not Match |  |  |  |
| `isresidential` | character(1) |  | yes | Residential |  |  |  |
| `issaturdaydelivery` | character(1) |  | yes | Saturday Delivery |  |  |  |
| `issaturdaypickup` | character(1) |  | yes | Saturday Pickup |  |  |  |
| `isverbalconfirmation` | character(1) |  | yes | Verbal Confirmation |  |  |  |
| `latestpickuptime` | timestamp without time zone |  |  | Latest Pickup Time |  |  |  |
| `length` | numeric |  |  | Length |  |  |  |
| `m_inout_id` | numeric(10,0) |  |  | Shipment/Receipt | [M_INOUT](../../../source/data-model/m/m_inout.md) |  |  |
| `m_package_id` | numeric(10,0) |  |  | Package | [M_PACKAGE](../../../source/data-model/m/m_package.md) |  |  |
| `m_shipper_id` | numeric(10,0) |  | yes | Shipper | [M_SHIPPER](../../../source/data-model/m/m_shipper.md) |  |  |
| `m_shipperlabels_id` | numeric(10,0) |  |  | Shipper Labels | [M_SHIPPERLABELS](../../../source/data-model/m/m_shipperlabels.md) |  |  |
| `m_shipperpackaging_id` | numeric(10,0) |  |  | Shipper Packaging | [M_SHIPPERPACKAGING](../../../source/data-model/m/m_shipperpackaging.md) |  |  |
| `m_shipperpickuptypes_id` | numeric(10,0) |  |  | Shipper Pickup Types | [M_SHIPPERPICKUPTYPES](../../../source/data-model/m/m_shipperpickuptypes.md) |  |  |
| `m_shippingprocessor_id` | numeric(10,0) |  |  | Shipping Processor | [M_SHIPPINGPROCESSOR](../../../source/data-model/m/m_shippingprocessor.md) |  |  |
| `m_shippingtransaction_id` | numeric(10,0) | PK | yes | Shipping Transaction |  |  |  |
| `m_shippingtransaction_uu` | character varying(36) |  |  | M_ShippingTransaction_UU |  |  |  |
| `notificationmessage` | character varying(255) |  |  | Notification Message |  |  |  |
| `notificationtype` | character varying(2) |  |  | Notification Type |  |  |  |
| `paymentrule` | character(1) |  |  | Payment Rule |  |  |  |
| `price` | numeric |  |  | Price |  |  |  |
| `priceactual` | numeric |  |  | Unit Price |  |  |  |
| `processed` | character(1) |  | yes | Processed |  |  |  |
| `rateinquirymessage` | character varying(2000) |  |  |  |  |  |  |
| `receivedinfo` | character varying(255) |  |  | Info Received |  |  |  |
| `shipdate` | timestamp without time zone |  |  | Ship Date |  |  |  |
| `shipperaccount` | character varying(40) |  |  | Shipper Account Number |  |  |  |
| `shippingrespmessage` | character varying(2000) |  |  | Response Message |  |  |  |
| `surcharges` | numeric |  |  | Surcharges |  |  |  |
| `trackinginfo` | character varying(255) |  |  | Tracking Info |  |  |  |
| `trackingno` | character varying(255) |  |  | Tracking No |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `weight` | numeric |  |  | Weight |  |  |  |
| `width` | numeric |  |  | Width |  |  |  |
| `isalternatereturnaddress` | character(1) |  | yes | Alternate Return Address |  |  |  |
| `returnbpartner_id` | numeric(10,0) |  |  | Return Partner | [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) |  |  |
| `returnlocation_id` | numeric(10,0) |  |  | Return Location | [C_BPARTNER_LOCATION](../../../source/data-model/c/c_bpartner_location.md) |  |  |
| `returnuser_id` | numeric(10,0) |  |  | Return User/Contact | [AD_USER](../../../source/data-model/ad/ad_user.md) |  |  |
| `codamount` | numeric |  |  | COD Amount |  |  |  |
| `customsvalue` | numeric |  |  | Customs Value |  |  |  |
| `freightamt` | numeric |  |  | Freight Amount |  |  |  |
| `salesrep_id` | numeric(10,0) |  |  | Sales Representative | [AD_USER](../../../source/data-model/ad/ad_user.md) |  |  |
| `m_warehouse_id` | numeric(10,0) |  |  | Warehouse | [M_WAREHOUSE](../../../source/data-model/m/m_warehouse.md) |  |  |
| `c_bpartner_id` | numeric(10,0) |  |  | Business Partner | [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) |  |  |
| `ad_user_id` | numeric(10,0) |  |  | User/Contact | [AD_USER](../../../source/data-model/ad/ad_user.md) |  |  |
| `poreference` | character varying(30) |  |  | Order Reference |  |  |  |
| `c_invoice_id` | numeric(10,0) |  |  | Invoice | [C_INVOICE](../../../source/data-model/c/c_invoice.md) |  |  |
| `bill_location_id` | numeric(10,0) |  |  | Invoice Location | [C_BPARTNER_LOCATION](../../../source/data-model/c/c_bpartner_location.md) |  |  |
| `ispriviledgedrate` | character(1) |  | yes | Privileged Rate |  |  |  |
| `holdaddress_id` | numeric(10,0) |  |  | Hold Address | [C_BPARTNER_LOCATION](../../../source/data-model/c/c_bpartner_location.md) |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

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

| table | columns | on delete |
|---|---|---|
| [AD_USER](../../../source/data-model/ad/ad_user.md) | m_shippingtransaction.ad_user_id → ad_user.ad_user_id | NO ACTION |
| [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) | m_shippingtransaction.c_bpartner_id → c_bpartner.c_bpartner_id | NO ACTION |
| [C_BPARTNER_LOCATION](../../../source/data-model/c/c_bpartner_location.md) | m_shippingtransaction.bill_location_id → c_bpartner_location.c_bpartner_location_id | NO ACTION |
| [C_BP_SHIPPINGACCT](../../../source/data-model/c/c_bp_shippingacct.md) | m_shippingtransaction.c_bp_shippingacct_id → c_bp_shippingacct.c_bp_shippingacct_id | NO ACTION |
| [C_CURRENCY](../../../source/data-model/c/c_currency.md) | m_shippingtransaction.c_currency_id → c_currency.c_currency_id | NO ACTION |
| [C_INVOICE](../../../source/data-model/c/c_invoice.md) | m_shippingtransaction.c_invoice_id → c_invoice.c_invoice_id | NO ACTION |
| [C_ORDER](../../../source/data-model/c/c_order.md) | m_shippingtransaction.c_order_id → c_order.c_order_id | NO ACTION |
| [C_UOM](../../../source/data-model/c/c_uom.md) | m_shippingtransaction.c_uom_length_id → c_uom.c_uom_id | NO ACTION |
| [M_INOUT](../../../source/data-model/m/m_inout.md) | m_shippingtransaction.m_inout_id → m_inout.m_inout_id | NO ACTION |
| [M_PACKAGE](../../../source/data-model/m/m_package.md) | m_shippingtransaction.m_package_id → m_package.m_package_id | NO ACTION |
| [M_SHIPPER](../../../source/data-model/m/m_shipper.md) | m_shippingtransaction.m_shipper_id → m_shipper.m_shipper_id | NO ACTION |
| [M_SHIPPERLABELS](../../../source/data-model/m/m_shipperlabels.md) | m_shippingtransaction.m_shipperlabels_id → m_shipperlabels.m_shipperlabels_id | NO ACTION |
| [M_SHIPPERPACKAGING](../../../source/data-model/m/m_shipperpackaging.md) | m_shippingtransaction.m_shipperpackaging_id → m_shipperpackaging.m_shipperpackaging_id | NO ACTION |
| [M_SHIPPERPICKUPTYPES](../../../source/data-model/m/m_shipperpickuptypes.md) | m_shippingtransaction.m_shipperpickuptypes_id → m_shipperpickuptypes.m_shipperpickuptypes_id | NO ACTION |
| [M_SHIPPINGPROCESSOR](../../../source/data-model/m/m_shippingprocessor.md) | m_shippingtransaction.m_shippingprocessor_id → m_shippingprocessor.m_shippingprocessor_id | NO ACTION |
| [M_WAREHOUSE](../../../source/data-model/m/m_warehouse.md) | m_shippingtransaction.m_warehouse_id → m_warehouse.m_warehouse_id | NO ACTION |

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

## Notes

<!-- ekos:manual id="table.m_shippingtransaction.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
