---
title: "C_ORDER"
order: 111
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.40986a
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# C_ORDER

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_Order`, access level 1 - Org.

## Columns

92 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `c_order_id` | Order | numeric(10,0) | PK | yes |  | Order |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) | → [AD_ORG](../../../source/data-model/ad/ad_org.md) | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `issotrx` | Sales Transaction | character(1) |  | yes | `Y` yes, `N` no | This is a Sales Transaction; default `'Y'::bpchar` |
| `documentno` | Document No | character varying(30) |  | yes |  | Document sequence number of the document |
| `docstatus` | Document Status | character(2) |  | yes | `??` Unknown, `AP` Approved, `CL` Closed, [9 more](#codes) | The current status of the document |
| `docaction` | Document Action | character(2) |  | yes | `--` &lt;None&gt;, `AP` Approve, `CL` Close, [11 more](#codes) | The targeted status of the document |
| `processing` | Process Now | character(1) |  |  | `Y` yes, `N` no | Process Now |
| `processed` | Processed | character(1) |  | yes | `Y` yes, `N` no | The document has been processed; default `'N'::bpchar` |
| `c_doctype_id` | Document Type | numeric(10,0) | → [C_DOCTYPE](../../../source/data-model/c/c_doctype.md) | yes |  | Document type or rules |
| `c_doctypetarget_id` | Target Document Type | numeric(10,0) | → [C_DOCTYPE](../../../source/data-model/c/c_doctype.md) (code) | yes |  | Target document type for conversing documents |
| `description` | Description | character varying(255) |  |  |  | Optional short description of the record |
| `isapproved` | Approved | character(1) |  | yes | `Y` yes, `N` no | Indicates if this document requires approval; default `'N'::bpchar` |
| `iscreditapproved` | Credit Approved | character(1) |  | yes | `Y` yes, `N` no | Credit  has been approved; default `'N'::bpchar` |
| `isdelivered` | Delivered | character(1) |  | yes | `Y` yes, `N` no | Delivered; default `'N'::bpchar` |
| `isinvoiced` | Invoiced | character(1) |  | yes | `Y` yes, `N` no | Is this invoiced?; default `'N'::bpchar` |
| `isprinted` | Printed | character(1) |  | yes | `Y` yes, `N` no | Indicates if this document / line is printed; default `'N'::bpchar` |
| `istransferred` | Transferred | character(1) |  | yes | `Y` yes, `N` no | Transferred to General Ledger (i.e. accounted); default `'N'::bpchar` |
| `isselected` | Selected | character(1) |  | yes | `Y` yes, `N` no | Selected; default `'N'::bpchar` |
| `salesrep_id` | Sales Representative | numeric(10,0) | → [AD_USER](../../../source/data-model/ad/ad_user.md) (code) |  |  | Sales Representative or Company Agent |
| `dateordered` | Date Ordered | timestamp without time zone |  | yes |  | Date of Order |
| `datepromised` | Date Promised | timestamp without time zone |  |  |  | Date Order was promised |
| `dateprinted` | Date Printed | timestamp without time zone |  |  |  | Date the document was printed. |
| `dateacct` | Account Date | timestamp without time zone |  | yes |  | Accounting Date |
| `c_bpartner_id` | Business Partner | numeric(10,0) | → [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) | yes |  | Identifies a Business Partner |
| `c_bpartner_location_id` | Partner Location | numeric(10,0) | → [C_BPARTNER_LOCATION](../../../source/data-model/c/c_bpartner_location.md) | yes |  | Identifies the (ship to) address for this Business Partner |
| `poreference` | Order Reference | character varying(20) |  |  |  | Transaction Reference Number (Sales Order, Purchase Order) of your Business Partner |
| `isdiscountprinted` | Discount Printed | character(1) |  | yes | `Y` yes, `N` no | Print Discount on Invoice and Order; default `'Y'::bpchar` |
| `c_currency_id` | Currency | numeric(10,0) | → [C_CURRENCY](../../../source/data-model/c/c_currency.md) | yes |  | The Currency for this record |
| `paymentrule` | Payment Rule | character(1) |  | yes | `B` Cash, `D` Direct Debit, `K` Credit Card, [4 more](#codes) | How you pay the invoice |
| `c_paymentterm_id` | Payment Term | numeric(10,0) | → [C_PAYMENTTERM](../../../source/data-model/c/c_paymentterm.md) | yes |  | The terms of Payment (timing, discount) |
| `invoicerule` | Invoice Rule | character(1) |  | yes | `D` After Delivery, `I` Immediate, `O` After Order delivered, [1 more](#codes) | Frequency and method of invoicing |
| `deliveryrule` | Delivery Rule | character(1) |  | yes | `A` Availability, `F` Force, `L` Complete Line, [3 more](#codes) | Defines the timing of Delivery |
| `freightcostrule` | Freight Cost Rule | character(1) |  | yes | `C` Calculated, `F` Fix price, `I` Freight included, [2 more](#codes) | Method for charging Freight |
| `freightamt` | Freight Amount | numeric |  |  |  | Freight Amount; default `0` |
| `deliveryviarule` | Delivery Via | character(1) |  | yes | `D` Delivery, `P` Pickup, `S` Shipper | How the order will be delivered |
| `m_shipper_id` | Shipper | numeric(10,0) | → [M_SHIPPER](../../../source/data-model/m/m_shipper.md) |  |  | Method or manner of product delivery |
| `c_charge_id` | Charge | numeric(10,0) | → [C_CHARGE](../../../source/data-model/c/c_charge.md) |  |  | Additional document charges |
| `chargeamt` | Charge amount | numeric |  |  |  | Charge Amount; default `0` |
| `priorityrule` | Priority | character(1) |  | yes | `1` Urgent, `3` High, `5` Medium, [2 more](#codes) | Priority of a document |
| `totallines` | Total Lines | numeric |  | yes |  | Total of all document lines; default `0` |
| `grandtotal` | Grand Total | numeric |  | yes |  | Total amount of document; default `0` |
| `m_warehouse_id` | Warehouse | numeric(10,0) | → [M_WAREHOUSE](../../../source/data-model/m/m_warehouse.md) | yes |  | Storage Warehouse and Service Point |
| `m_pricelist_id` | Price List | numeric(10,0) | → [M_PRICELIST](../../../source/data-model/m/m_pricelist.md) | yes |  | Unique identifier of a Price List |
| `istaxincluded` | Price includes Tax | character(1) |  | yes | `Y` yes, `N` no | Tax is included in the price; default `'N'::bpchar` |
| `c_campaign_id` | Campaign | numeric(10,0) | → [C_CAMPAIGN](../../../source/data-model/c/c_campaign.md) |  |  | Marketing Campaign |
| `c_project_id` | Project | numeric(10,0) | → [C_PROJECT](../../../source/data-model/c/c_project.md) |  |  | Financial Project |
| `c_activity_id` | Activity | numeric(10,0) | → [C_ACTIVITY](../../../source/data-model/c/c_activity.md) |  |  | Business Activity |
| `posted` | Posted | character(1) |  | yes | `Y` yes, `N` no | Posting status; default `'N'::bpchar` |
| `c_payment_id` | Payment | numeric(10,0) | → [C_PAYMENT](../../../source/data-model/c/c_payment.md) |  |  | Payment identifier |
| `c_cashline_id` | Cash Journal Line | numeric(10,0) | → [C_CASHLINE](../../../source/data-model/c/c_cashline.md) |  |  | Cash Journal Line |
| `sendemail` | Send EMail | character(1) |  | yes | `Y` yes, `N` no | Enable sending Document EMail; named like personal data (email) but a yes/no flag; default `'N'::bpchar` |
| `ad_user_id` | User/Contact | numeric(10,0) | → [AD_USER](../../../source/data-model/ad/ad_user.md) |  |  | User within the system - Internal or Business Partner Contact |
| `copyfrom` | Copy From | character(1) |  |  |  | Copy From Record |
| `isselfservice` | Self-Service | character(1) |  | yes | `Y` yes, `N` no | This is a Self-Service entry or this entry can be changed via Self-Service; default `'N'::bpchar` |
| `ad_orgtrx_id` | Trx Organization | numeric(10,0) |  |  |  | Performing or initiating organization |
| `user1_id` | User Element List 1 | numeric(10,0) | → [C_ELEMENTVALUE](../../../source/data-model/c/c_elementvalue.md) (code) |  |  | User defined list element #1 |
| `user2_id` | User Element List 2 | numeric(10,0) | → [C_ELEMENTVALUE](../../../source/data-model/c/c_elementvalue.md) |  |  | User defined list element #2 |
| `c_conversiontype_id` | Currency Type | numeric(10,0) | → [C_CONVERSIONTYPE](../../../source/data-model/c/c_conversiontype.md) |  |  | Currency Conversion Rate Type |
| `bill_bpartner_id` | Invoice Partner | numeric(10,0) | → [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) (code) |  |  | Business Partner to be invoiced |
| `bill_location_id` | Invoice Location | numeric(10,0) | → [C_BPARTNER_LOCATION](../../../source/data-model/c/c_bpartner_location.md) (code) |  |  | Business Partner Location for invoicing |
| `bill_user_id` | Invoice Contact | numeric(10,0) | → [AD_USER](../../../source/data-model/ad/ad_user.md) (code) |  |  | Business Partner Contact for invoicing |
| `pay_bpartner_id` | Payment BPartner | numeric(10,0) |  |  |  | Business Partner responsible for the payment |
| `pay_location_id` | Payment Location | numeric(10,0) |  |  |  | Location of the Business Partner responsible for the payment |
| `ref_order_id` | Referenced Order | numeric(10,0) | → [C_ORDER](../../../source/data-model/c/c_order.md) |  |  | Reference to corresponding Sales/Purchase Order |
| `isdropship` | Drop Shipment | character(1) |  | yes | `Y` yes, `N` no | Drop Shipments are sent directly to the Drop Shipment Location; default `'N'::bpchar` |
| `volume` | Volume | numeric |  |  |  | Volume of a product |
| `weight` | Weight | numeric |  |  |  | Weight of a product |
| `ordertype` |  | character varying(510) |  |  |  |  |
| `c_pos_id` | POS Terminal | numeric(10,0) | → [C_POS](../../../source/data-model/c/c_pos.md) |  |  | Point of Sales Terminal |
| `amounttendered` | Amount Tendered | numeric(22,2) |  |  |  | Amount Tendered |
| `amountrefunded` | Amount Refunded | numeric(22,2) |  |  |  | Amount Refunded |
| `link_order_id` | Linked Order | numeric(10,0) | → [C_ORDER](../../../source/data-model/c/c_order.md) (code) |  |  | This field links a sales order to the purchase order that is generated from it. |
| `m_freightcategory_id` | Freight Category | numeric(10,0) | → [M_FREIGHTCATEGORY](../../../source/data-model/m/m_freightcategory.md) |  |  | Category of the Freight; default `NULL::numeric` |
| `dropship_bpartner_id` | Drop Ship Business Partner | numeric(10,0) | → [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) (code) |  |  | Business Partner to ship to |
| `dropship_location_id` | Drop Shipment Location | numeric(10,0) | → [C_BPARTNER_LOCATION](../../../source/data-model/c/c_bpartner_location.md) (code) |  |  | Business Partner Location for shipping to |
| `dropship_user_id` | Drop Shipment Contact | numeric(10,0) | → [AD_USER](../../../source/data-model/ad/ad_user.md) (code) |  |  | Business Partner Contact for drop shipment |
| `promotioncode` | Promotion Code | character varying(30) |  |  |  | User entered promotion code at sales time |
| `c_ordersource_id` | Order Source | numeric(10,0) | → [C_ORDERSOURCE](../../../source/data-model/c/c_ordersource.md) |  |  | Order Source |
| `processedon` | Processed On | numeric |  |  |  | The date+time (expressed in decimal format) when the document has been processed |
| `ispayschedulevalid` | Pay Schedule valid | character(1) |  | yes | `Y` yes, `N` no | Is the Payment Schedule is valid; default `'N'::bpchar` |
| `c_cashplanline_id` | Cash Plan Line | numeric(10,0) | → [C_CASHPLANLINE](../../../source/data-model/c/c_cashplanline.md) |  |  | Cash Plan Line; default `NULL::numeric` |
| `c_order_uu` | C_Order_UU | character varying(36) |  |  |  | C_Order_UU; default `NULL::character varying` |
| `shippingrateinquiry` | Rate Inquiry | character(1) |  |  |  | Rate Inquiry; default `NULL::bpchar` |
| `ispriviledgedrate` | Privileged Rate | character(1) |  | yes | `Y` yes, `N` no | Privileged Rate; default `'N'::bpchar` |
| `c_opportunity_id` | Sales Opportunity | numeric(10,0) | → [C_OPPORTUNITY](../../../source/data-model/c/c_opportunity.md) |  |  | Sales Opportunity; default `NULL::numeric` |
| `quotationorder_id` | Quotation | numeric(10,0) | → [C_ORDER](../../../source/data-model/c/c_order.md) (code) |  |  | Quotation used for generating this order; default `NULL::numeric` |

## Check constraints

| name | expression |
|---|---|
| `c_order.c_order_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_order.c_order_isapproved_check` | `isapproved = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_order.c_order_iscreditapproved_check` | `iscreditapproved = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_order.c_order_isdelivered_check` | `isdelivered = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_order.c_order_isdiscountprinted_check` | `isdiscountprinted = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_order.c_order_isinvoiced_check` | `isinvoiced = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_order.c_order_ispayschedulevalid_check` | `ispayschedulevalid = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_order.c_order_isprinted_check` | `isprinted = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_order.c_order_ispriviledgedrate_check` | `ispriviledgedrate = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_order.c_order_isselected_check` | `isselected = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_order.c_order_issotrx_check` | `issotrx = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_order.c_order_istaxincluded_check` | `istaxincluded = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_order.c_order_istransferred_check` | `istransferred = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_order.c_order_processed_check` | `processed = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

on delete: NO ACTION (all 24 rows).

| table | columns |
|---|---|
| [AD_ORG](../../../source/data-model/ad/ad_org.md) | c_order.ad_org_id → ad_org.ad_org_id |
| [AD_USER](../../../source/data-model/ad/ad_user.md) | c_order.ad_user_id → ad_user.ad_user_id |
| [C_ACTIVITY](../../../source/data-model/c/c_activity.md) | c_order.c_activity_id → c_activity.c_activity_id |
| [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) | c_order.c_bpartner_id → c_bpartner.c_bpartner_id |
| [C_BPARTNER_LOCATION](../../../source/data-model/c/c_bpartner_location.md) | c_order.c_bpartner_location_id → c_bpartner_location.c_bpartner_location_id |
| [C_CAMPAIGN](../../../source/data-model/c/c_campaign.md) | c_order.c_campaign_id → c_campaign.c_campaign_id |
| [C_CASHLINE](../../../source/data-model/c/c_cashline.md) | c_order.c_cashline_id → c_cashline.c_cashline_id |
| [C_CASHPLANLINE](../../../source/data-model/c/c_cashplanline.md) | c_order.c_cashplanline_id → c_cashplanline.c_cashplanline_id |
| [C_CHARGE](../../../source/data-model/c/c_charge.md) | c_order.c_charge_id → c_charge.c_charge_id |
| [C_CONVERSIONTYPE](../../../source/data-model/c/c_conversiontype.md) | c_order.c_conversiontype_id → c_conversiontype.c_conversiontype_id |
| [C_CURRENCY](../../../source/data-model/c/c_currency.md) | c_order.c_currency_id → c_currency.c_currency_id |
| [C_DOCTYPE](../../../source/data-model/c/c_doctype.md) | c_order.c_doctype_id → c_doctype.c_doctype_id |
| [C_ELEMENTVALUE](../../../source/data-model/c/c_elementvalue.md) | c_order.user2_id → c_elementvalue.c_elementvalue_id |
| [C_OPPORTUNITY](../../../source/data-model/c/c_opportunity.md) | c_order.c_opportunity_id → c_opportunity.c_opportunity_id |
| [C_ORDER](../../../source/data-model/c/c_order.md) | c_order.ref_order_id → c_order.c_order_id |
| [C_ORDERSOURCE](../../../source/data-model/c/c_ordersource.md) | c_order.c_ordersource_id → c_ordersource.c_ordersource_id |
| [C_PAYMENT](../../../source/data-model/c/c_payment.md) | c_order.c_payment_id → c_payment.c_payment_id |
| [C_PAYMENTTERM](../../../source/data-model/c/c_paymentterm.md) | c_order.c_paymentterm_id → c_paymentterm.c_paymentterm_id |
| [C_POS](../../../source/data-model/c/c_pos.md) | c_order.c_pos_id → c_pos.c_pos_id |
| [C_PROJECT](../../../source/data-model/c/c_project.md) | c_order.c_project_id → c_project.c_project_id |
| [M_FREIGHTCATEGORY](../../../source/data-model/m/m_freightcategory.md) | c_order.m_freightcategory_id → m_freightcategory.m_freightcategory_id |
| [M_PRICELIST](../../../source/data-model/m/m_pricelist.md) | c_order.m_pricelist_id → m_pricelist.m_pricelist_id |
| [M_SHIPPER](../../../source/data-model/m/m_shipper.md) | c_order.m_shipper_id → m_shipper.m_shipper_id |
| [M_WAREHOUSE](../../../source/data-model/m/m_warehouse.md) | c_order.m_warehouse_id → m_warehouse.m_warehouse_id |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [B_BUYERFUNDS](../../../source/data-model/b/b_buyerfunds.md) | b_buyerfunds.c_order_id → c_order.c_order_id | NO ACTION |
| [B_SELLERFUNDS](../../../source/data-model/b/b_sellerfunds.md) | b_sellerfunds.c_order_id → c_order.c_order_id | NO ACTION |
| [C_ALLOCATIONLINE](../../../source/data-model/c/c_allocationline.md) | c_allocationline.c_order_id → c_order.c_order_id | NO ACTION |
| [C_INVOICE](../../../source/data-model/c/c_invoice.md) | c_invoice.c_order_id → c_order.c_order_id | NO ACTION |
| [C_OPPORTUNITY](../../../source/data-model/c/c_opportunity.md) | c_opportunity.c_order_id → c_order.c_order_id | NO ACTION |
| [C_ORDER](../../../source/data-model/c/c_order.md) | c_order.ref_order_id → c_order.c_order_id | NO ACTION |
| [C_ORDERLANDEDCOST](../../../source/data-model/c/c_orderlandedcost.md) | c_orderlandedcost.c_order_id → c_order.c_order_id | NO ACTION |
| [C_ORDERLINE](../../../source/data-model/c/c_orderline.md) | c_orderline.c_order_id → c_order.c_order_id | NO ACTION |
| [C_ORDERPAYSCHEDULE](../../../source/data-model/c/c_orderpayschedule.md) | c_orderpayschedule.c_order_id → c_order.c_order_id | NO ACTION |
| [C_ORDERTAX](../../../source/data-model/c/c_ordertax.md) | c_ordertax.c_order_id → c_order.c_order_id | CASCADE |
| [C_PAYMENT](../../../source/data-model/c/c_payment.md) | c_payment.c_order_id → c_order.c_order_id | NO ACTION |
| [C_PAYMENTTRANSACTION](../../../source/data-model/c/c_paymenttransaction.md) | c_paymenttransaction.c_order_id → c_order.c_order_id | NO ACTION |
| [C_POSPAYMENT](../../../source/data-model/c/c_pospayment.md) | c_pospayment.c_order_id → c_order.c_order_id | NO ACTION |
| [C_PROJECTLINE](../../../source/data-model/c/c_projectline.md) | c_projectline.c_order_id → c_order.c_order_id | NO ACTION |
| [C_PROJECTPHASE](../../../source/data-model/c/c_projectphase.md) | c_projectphase.c_order_id → c_order.c_order_id | NO ACTION |
| [C_RECURRING](../../../source/data-model/c/c_recurring.md) | c_recurring.c_order_id → c_order.c_order_id | NO ACTION |
| [C_RECURRING_RUN](../../../source/data-model/c/c_recurring_run.md) | c_recurring_run.c_order_id → c_order.c_order_id | NO ACTION |
| [C_RFQ](../../../source/data-model/c/c_rfq.md) | c_rfq.c_order_id → c_order.c_order_id | NO ACTION |
| [C_RFQRESPONSE](../../../source/data-model/c/c_rfqresponse.md) | c_rfqresponse.c_order_id → c_order.c_order_id | NO ACTION |
| [DD_ORDER](../../../source/data-model/dd/dd_order.md) | dd_order.c_order_id → c_order.c_order_id | NO ACTION |
| `I_ORDER` | i_order.c_order_id → c_order.c_order_id | SET NULL |
| [M_INOUT](../../../source/data-model/m/m_inout.md) | m_inout.c_order_id → c_order.c_order_id | NO ACTION |
| [M_RMA](../../../source/data-model/m/m_rma.md) | m_rma.c_order_id → c_order.c_order_id | NO ACTION |
| [M_SHIPPINGTRANSACTION](../../../source/data-model/m/m_shippingtransaction.md) | m_shippingtransaction.c_order_id → c_order.c_order_id | NO ACTION |
| [PP_MRP](../../../source/data-model/pp/pp_mrp.md) | pp_mrp.c_order_id → c_order.c_order_id | NO ACTION |
| [R_REQUEST](../../../source/data-model/r/r_request.md) | r_request.c_order_id → c_order.c_order_id | NO ACTION |
| [R_REQUESTACTION](../../../source/data-model/r/r_requestaction.md) | r_requestaction.c_order_id → c_order.c_order_id | NO ACTION |

```mermaid
erDiagram
  AD_ORG ||--o{ C_ORDER : ""
  AD_USER ||--o{ C_ORDER : ""
  C_ACTIVITY ||--o{ C_ORDER : ""
  C_BPARTNER ||--o{ C_ORDER : ""
  C_BPARTNER_LOCATION ||--o{ C_ORDER : ""
  C_CAMPAIGN ||--o{ C_ORDER : ""
  C_CASHLINE ||--o{ C_ORDER : ""
  C_CASHPLANLINE ||--o{ C_ORDER : ""
  C_CHARGE ||--o{ C_ORDER : ""
  C_CONVERSIONTYPE ||--o{ C_ORDER : ""
  C_CURRENCY ||--o{ C_ORDER : ""
  C_DOCTYPE ||--o{ C_ORDER : ""
  C_ELEMENTVALUE ||--o{ C_ORDER : ""
  C_OPPORTUNITY ||--o{ C_ORDER : ""
  C_ORDER ||--o{ B_BUYERFUNDS : ""
  C_ORDER ||--o{ B_SELLERFUNDS : ""
  C_ORDER ||--o{ C_ALLOCATIONLINE : ""
  C_ORDER ||--o{ C_INVOICE : ""
  C_ORDER ||--o{ C_OPPORTUNITY : ""
  C_ORDER ||--o{ C_ORDER : ""
  C_ORDER ||--o{ C_ORDERLANDEDCOST : ""
  C_ORDER ||--o{ C_ORDERLINE : ""
  C_ORDER ||--o{ C_ORDERPAYSCHEDULE : ""
  C_ORDER ||--o{ C_ORDERTAX : ""
  C_ORDER ||--o{ C_PAYMENT : ""
  C_ORDER ||--o{ C_PAYMENTTRANSACTION : ""
  C_ORDER ||--o{ C_POSPAYMENT : ""
  C_ORDERSOURCE ||--o{ C_ORDER : ""
  C_PAYMENT ||--o{ C_ORDER : ""
  C_PAYMENTTERM ||--o{ C_ORDER : ""
  C_POS ||--o{ C_ORDER : ""
  C_PROJECT ||--o{ C_ORDER : ""
```

18 more neighbour(s) not drawn.

## Codes

The values the application's code names for 8 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `DELIVERYRULE` | `A` | Availability |
| `DELIVERYRULE` | `F` | Force |
| `DELIVERYRULE` | `L` | Complete Line |
| `DELIVERYRULE` | `M` | Manual |
| `DELIVERYRULE` | `O` | Complete Order |
| `DELIVERYRULE` | `R` | After Payment |
| `DELIVERYVIARULE` | `D` | Delivery |
| `DELIVERYVIARULE` | `P` | Pickup |
| `DELIVERYVIARULE` | `S` | Shipper |
| `DOCACTION` | `--` | &lt;None&gt; |
| `DOCACTION` | `AP` | Approve |
| `DOCACTION` | `CL` | Close |
| `DOCACTION` | `CO` | Complete |
| `DOCACTION` | `IN` | Invalidate |
| `DOCACTION` | `PO` | Post |
| `DOCACTION` | `PR` | Prepare |
| `DOCACTION` | `RA` | Reverse - Accrual |
| `DOCACTION` | `RC` | Reverse - Correct |
| `DOCACTION` | `RE` | Re-activate |
| `DOCACTION` | `RJ` | Reject |
| `DOCACTION` | `VO` | Void |
| `DOCACTION` | `WC` | Wait Complete |
| `DOCACTION` | `XL` | Unlock |
| `DOCSTATUS` | `??` | Unknown |
| `DOCSTATUS` | `AP` | Approved |
| `DOCSTATUS` | `CL` | Closed |
| `DOCSTATUS` | `CO` | Completed |
| `DOCSTATUS` | `DR` | Drafted |
| `DOCSTATUS` | `IN` | Invalid |
| `DOCSTATUS` | `IP` | In Progress |
| `DOCSTATUS` | `NA` | Not Approved |
| `DOCSTATUS` | `RE` | Reversed |
| `DOCSTATUS` | `VO` | Voided |
| `DOCSTATUS` | `WC` | Waiting Confirmation |
| `DOCSTATUS` | `WP` | Waiting Payment |
| `FREIGHTCOSTRULE` | `C` | Calculated |
| `FREIGHTCOSTRULE` | `F` | Fix price |
| `FREIGHTCOSTRULE` | `I` | Freight included |
| `FREIGHTCOSTRULE` | `L` | Line |
| `FREIGHTCOSTRULE` | `U` | Customer Account |
| `INVOICERULE` | `D` | After Delivery |
| `INVOICERULE` | `I` | Immediate |
| `INVOICERULE` | `O` | After Order delivered |
| `INVOICERULE` | `S` | Customer Schedule after Delivery |
| `PAYMENTRULE` | `B` | Cash |
| `PAYMENTRULE` | `D` | Direct Debit |
| `PAYMENTRULE` | `K` | Credit Card |
| `PAYMENTRULE` | `M` | Mixed POS Payment |
| `PAYMENTRULE` | `P` | On Credit |
| `PAYMENTRULE` | `S` | Check |
| `PAYMENTRULE` | `T` | Direct Deposit |
| `PRIORITYRULE` | `1` | Urgent |
| `PRIORITYRULE` | `3` | High |
| `PRIORITYRULE` | `5` | Medium |
| `PRIORITYRULE` | `7` | Low |
| `PRIORITYRULE` | `9` | Minor |

## How it changes

- updates: **raw_sql_skips_updated**
- deletes: **deleted_by_app**
- change log: **unknown**
- evidence: 5 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared |
|---|---|---|
| component | `org.adempiere.base` | read, update |
| component | `org.adempiere.base.callout` | read |
| component | `org.adempiere.base.process` | read |
| component | `org.adempiere.ui` | read |
| component | `org.adempiere.ui.zk` | read |
| routine | `C_ORDER_HEADER_V` | read |
| routine | `C_ORDER_HEADER_VT` | read |
| routine | `M_INOUT_CANDIDATE_V` | read |
| routine | `c_invoice_candidate_v` | read |
| routine | `c_invoice_createfrom_v` | read |
| routine | `c_order_header_v` | read |
| routine | `c_order_header_vt` | read |
| routine | `c_order_linetax_v` | read |
| routine | `c_order_linetax_vt` | read |
| routine | [documentNo](../../../source/logic/documentno.md) | read |
| routine | `m_inout_candidate_v` | read |
| routine | `m_inout_createfrom_v` | read |
| routine | `rv_commissionrundetail` | read |
| routine | `rv_orderdetail` | read |
| routine | `rv_unposted` | read |
| routine | `rv_unprocessed` | read |

## Schema history

129 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2024-05-14T13:59 | iD13 | `add_constraint` |  | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_constraint` |  | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_column` | C_Department_ID | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_constraint` |  | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_column` | C_Department_ID | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_constraint` |  | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_column` | C_CostCenter_ID | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_column` | C_CostCenter_ID | IDEMPIERE-5598 |
| 2023-06-21T18:41 | iD10 | `add_constraint` |  | IDEMPIERE-5747 |
| 2023-06-21T18:41 | iD10 | `drop_constraint` |  | IDEMPIERE-5747 |
| 2023-06-21T18:41 | iD10 | `add_constraint` |  | IDEMPIERE-5747 |
| 2023-06-21T18:41 | iD10 | `drop_constraint` |  | IDEMPIERE-5747 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2022-08-11T15:53 | i9 | `modify_column` | IsApproved | IDEMPIERE-5372 |

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `model_column_missing` | `columns.C_CostCenter_ID` | unexplained |
| `model_column_missing` | `columns.C_Department_ID` | unexplained |
| `mandatory_but_nullable` | `columns.DatePromised.nullable` | unexplained |
| `mandatory_but_nullable` | `columns.FreightAmt.nullable` | unexplained |
| `mandatory_but_nullable` | `columns.SalesRep_ID.nullable` | unexplained |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.c_order.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
