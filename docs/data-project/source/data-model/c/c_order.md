---
title: "C_ORDER"
order: 111
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.6eb4b5
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# C_ORDER

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_Order`, access level 1 - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `c_order_id` | numeric(10,0) | PK | yes | Order |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `issotrx` | character(1) |  | yes | Sales Transaction |  |  |  |
| `documentno` | character varying(30) |  | yes | Document No |  |  |  |
| `docstatus` | character(2) |  | yes | Document Status |  |  |  |
| `docaction` | character(2) |  | yes | Document Action |  |  |  |
| `processing` | character(1) |  |  | Process Now |  |  |  |
| `processed` | character(1) |  | yes | Processed |  |  |  |
| `c_doctype_id` | numeric(10,0) |  | yes | Document Type | [C_DOCTYPE](../../../source/data-model/c/c_doctype.md) |  |  |
| `c_doctypetarget_id` | numeric(10,0) |  | yes | Target Document Type | [C_DOCTYPE](../../../source/data-model/c/c_doctype.md) |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `isapproved` | character(1) |  | yes | Approved |  |  |  |
| `iscreditapproved` | character(1) |  | yes | Credit Approved |  |  |  |
| `isdelivered` | character(1) |  | yes | Delivered |  |  |  |
| `isinvoiced` | character(1) |  | yes | Invoiced |  |  |  |
| `isprinted` | character(1) |  | yes | Printed |  |  |  |
| `istransferred` | character(1) |  | yes | Transferred |  |  |  |
| `isselected` | character(1) |  | yes | Selected |  |  |  |
| `salesrep_id` | numeric(10,0) |  |  | Sales Representative | [AD_USER](../../../source/data-model/ad/ad_user.md) |  |  |
| `dateordered` | timestamp without time zone |  | yes | Date Ordered |  |  |  |
| `datepromised` | timestamp without time zone |  |  | Date Promised |  |  |  |
| `dateprinted` | timestamp without time zone |  |  | Date Printed |  |  |  |
| `dateacct` | timestamp without time zone |  | yes | Account Date |  |  |  |
| `c_bpartner_id` | numeric(10,0) |  | yes | Business Partner | [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) |  |  |
| `c_bpartner_location_id` | numeric(10,0) |  | yes | Partner Location | [C_BPARTNER_LOCATION](../../../source/data-model/c/c_bpartner_location.md) |  |  |
| `poreference` | character varying(20) |  |  | Order Reference |  |  |  |
| `isdiscountprinted` | character(1) |  | yes | Discount Printed |  |  |  |
| `c_currency_id` | numeric(10,0) |  | yes | Currency | [C_CURRENCY](../../../source/data-model/c/c_currency.md) |  |  |
| `paymentrule` | character(1) |  | yes | Payment Rule |  |  |  |
| `c_paymentterm_id` | numeric(10,0) |  | yes | Payment Term | [C_PAYMENTTERM](../../../source/data-model/c/c_paymentterm.md) |  |  |
| `invoicerule` | character(1) |  | yes | Invoice Rule |  |  |  |
| `deliveryrule` | character(1) |  | yes | Delivery Rule |  |  |  |
| `freightcostrule` | character(1) |  | yes | Freight Cost Rule |  |  |  |
| `freightamt` | numeric |  |  | Freight Amount |  |  |  |
| `deliveryviarule` | character(1) |  | yes | Delivery Via |  |  |  |
| `m_shipper_id` | numeric(10,0) |  |  | Shipper | [M_SHIPPER](../../../source/data-model/m/m_shipper.md) |  |  |
| `c_charge_id` | numeric(10,0) |  |  | Charge | [C_CHARGE](../../../source/data-model/c/c_charge.md) |  |  |
| `chargeamt` | numeric |  |  | Charge amount |  |  |  |
| `priorityrule` | character(1) |  | yes | Priority |  |  |  |
| `totallines` | numeric |  | yes | Total Lines |  |  |  |
| `grandtotal` | numeric |  | yes | Grand Total |  |  |  |
| `m_warehouse_id` | numeric(10,0) |  | yes | Warehouse | [M_WAREHOUSE](../../../source/data-model/m/m_warehouse.md) |  |  |
| `m_pricelist_id` | numeric(10,0) |  | yes | Price List | [M_PRICELIST](../../../source/data-model/m/m_pricelist.md) |  |  |
| `istaxincluded` | character(1) |  | yes | Price includes Tax |  |  |  |
| `c_campaign_id` | numeric(10,0) |  |  | Campaign | [C_CAMPAIGN](../../../source/data-model/c/c_campaign.md) |  |  |
| `c_project_id` | numeric(10,0) |  |  | Project | [C_PROJECT](../../../source/data-model/c/c_project.md) |  |  |
| `c_activity_id` | numeric(10,0) |  |  | Activity | [C_ACTIVITY](../../../source/data-model/c/c_activity.md) |  |  |
| `posted` | character(1) |  | yes | Posted |  |  |  |
| `c_payment_id` | numeric(10,0) |  |  | Payment | [C_PAYMENT](../../../source/data-model/c/c_payment.md) |  |  |
| `c_cashline_id` | numeric(10,0) |  |  | Cash Journal Line | [C_CASHLINE](../../../source/data-model/c/c_cashline.md) |  |  |
| `sendemail` | character(1) |  | yes | Send EMail |  |  |  |
| `ad_user_id` | numeric(10,0) |  |  | User/Contact | [AD_USER](../../../source/data-model/ad/ad_user.md) |  |  |
| `copyfrom` | character(1) |  |  | Copy From |  |  |  |
| `isselfservice` | character(1) |  | yes | Self-Service |  |  |  |
| `ad_orgtrx_id` | numeric(10,0) |  |  | Trx Organization |  |  |  |
| `user1_id` | numeric(10,0) |  |  | User Element List 1 | [C_ELEMENTVALUE](../../../source/data-model/c/c_elementvalue.md) |  |  |
| `user2_id` | numeric(10,0) |  |  | User Element List 2 | [C_ELEMENTVALUE](../../../source/data-model/c/c_elementvalue.md) |  |  |
| `c_conversiontype_id` | numeric(10,0) |  |  | Currency Type | [C_CONVERSIONTYPE](../../../source/data-model/c/c_conversiontype.md) |  |  |
| `bill_bpartner_id` | numeric(10,0) |  |  | Invoice Partner | [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) |  |  |
| `bill_location_id` | numeric(10,0) |  |  | Invoice Location | [C_BPARTNER_LOCATION](../../../source/data-model/c/c_bpartner_location.md) |  |  |
| `bill_user_id` | numeric(10,0) |  |  | Invoice Contact | [AD_USER](../../../source/data-model/ad/ad_user.md) |  |  |
| `pay_bpartner_id` | numeric(10,0) |  |  | Payment BPartner |  |  |  |
| `pay_location_id` | numeric(10,0) |  |  | Payment Location |  |  |  |
| `ref_order_id` | numeric(10,0) |  |  | Referenced Order | [C_ORDER](../../../source/data-model/c/c_order.md) |  |  |
| `isdropship` | character(1) |  | yes | Drop Shipment |  |  |  |
| `volume` | numeric |  |  | Volume |  |  |  |
| `weight` | numeric |  |  | Weight |  |  |  |
| `ordertype` | character varying(510) |  |  |  |  |  |  |
| `c_pos_id` | numeric(10,0) |  |  | POS Terminal | [C_POS](../../../source/data-model/c/c_pos.md) |  |  |
| `amounttendered` | numeric(22,2) |  |  | Amount Tendered |  |  |  |
| `amountrefunded` | numeric(22,2) |  |  | Amount Refunded |  |  |  |
| `link_order_id` | numeric(10,0) |  |  | Linked Order | [C_ORDER](../../../source/data-model/c/c_order.md) |  |  |
| `m_freightcategory_id` | numeric(10,0) |  |  | Freight Category | [M_FREIGHTCATEGORY](../../../source/data-model/m/m_freightcategory.md) |  |  |
| `dropship_bpartner_id` | numeric(10,0) |  |  | Drop Ship Business Partner | [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) |  |  |
| `dropship_location_id` | numeric(10,0) |  |  | Drop Shipment Location | [C_BPARTNER_LOCATION](../../../source/data-model/c/c_bpartner_location.md) |  |  |
| `dropship_user_id` | numeric(10,0) |  |  | Drop Shipment Contact | [AD_USER](../../../source/data-model/ad/ad_user.md) |  |  |
| `promotioncode` | character varying(30) |  |  | Promotion Code |  |  |  |
| `c_ordersource_id` | numeric(10,0) |  |  | Order Source | [C_ORDERSOURCE](../../../source/data-model/c/c_ordersource.md) |  |  |
| `processedon` | numeric |  |  | Processed On |  |  |  |
| `ispayschedulevalid` | character(1) |  | yes | Pay Schedule valid |  |  |  |
| `c_cashplanline_id` | numeric(10,0) |  |  | Cash Plan Line | [C_CASHPLANLINE](../../../source/data-model/c/c_cashplanline.md) |  |  |
| `c_order_uu` | character varying(36) |  |  | C_Order_UU |  |  |  |
| `shippingrateinquiry` | character(1) |  |  | Rate Inquiry |  |  |  |
| `ispriviledgedrate` | character(1) |  | yes | Privileged Rate |  |  |  |
| `c_opportunity_id` | numeric(10,0) |  |  | Sales Opportunity | [C_OPPORTUNITY](../../../source/data-model/c/c_opportunity.md) |  |  |
| `quotationorder_id` | numeric(10,0) |  |  | Quotation | [C_ORDER](../../../source/data-model/c/c_order.md) |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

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

| table | columns | on delete |
|---|---|---|
| [AD_ORG](../../../source/data-model/ad/ad_org.md) | c_order.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [AD_USER](../../../source/data-model/ad/ad_user.md) | c_order.ad_user_id → ad_user.ad_user_id | NO ACTION |
| [C_ACTIVITY](../../../source/data-model/c/c_activity.md) | c_order.c_activity_id → c_activity.c_activity_id | NO ACTION |
| [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) | c_order.c_bpartner_id → c_bpartner.c_bpartner_id | NO ACTION |
| [C_BPARTNER_LOCATION](../../../source/data-model/c/c_bpartner_location.md) | c_order.c_bpartner_location_id → c_bpartner_location.c_bpartner_location_id | NO ACTION |
| [C_CAMPAIGN](../../../source/data-model/c/c_campaign.md) | c_order.c_campaign_id → c_campaign.c_campaign_id | NO ACTION |
| [C_CASHLINE](../../../source/data-model/c/c_cashline.md) | c_order.c_cashline_id → c_cashline.c_cashline_id | NO ACTION |
| [C_CASHPLANLINE](../../../source/data-model/c/c_cashplanline.md) | c_order.c_cashplanline_id → c_cashplanline.c_cashplanline_id | NO ACTION |
| [C_CHARGE](../../../source/data-model/c/c_charge.md) | c_order.c_charge_id → c_charge.c_charge_id | NO ACTION |
| [C_CONVERSIONTYPE](../../../source/data-model/c/c_conversiontype.md) | c_order.c_conversiontype_id → c_conversiontype.c_conversiontype_id | NO ACTION |
| [C_CURRENCY](../../../source/data-model/c/c_currency.md) | c_order.c_currency_id → c_currency.c_currency_id | NO ACTION |
| [C_DOCTYPE](../../../source/data-model/c/c_doctype.md) | c_order.c_doctype_id → c_doctype.c_doctype_id | NO ACTION |
| [C_ELEMENTVALUE](../../../source/data-model/c/c_elementvalue.md) | c_order.user2_id → c_elementvalue.c_elementvalue_id | NO ACTION |
| [C_OPPORTUNITY](../../../source/data-model/c/c_opportunity.md) | c_order.c_opportunity_id → c_opportunity.c_opportunity_id | NO ACTION |
| [C_ORDER](../../../source/data-model/c/c_order.md) | c_order.ref_order_id → c_order.c_order_id | NO ACTION |
| [C_ORDERSOURCE](../../../source/data-model/c/c_ordersource.md) | c_order.c_ordersource_id → c_ordersource.c_ordersource_id | NO ACTION |
| [C_PAYMENT](../../../source/data-model/c/c_payment.md) | c_order.c_payment_id → c_payment.c_payment_id | NO ACTION |
| [C_PAYMENTTERM](../../../source/data-model/c/c_paymentterm.md) | c_order.c_paymentterm_id → c_paymentterm.c_paymentterm_id | NO ACTION |
| [C_POS](../../../source/data-model/c/c_pos.md) | c_order.c_pos_id → c_pos.c_pos_id | NO ACTION |
| [C_PROJECT](../../../source/data-model/c/c_project.md) | c_order.c_project_id → c_project.c_project_id | NO ACTION |
| [M_FREIGHTCATEGORY](../../../source/data-model/m/m_freightcategory.md) | c_order.m_freightcategory_id → m_freightcategory.m_freightcategory_id | NO ACTION |
| [M_PRICELIST](../../../source/data-model/m/m_pricelist.md) | c_order.m_pricelist_id → m_pricelist.m_pricelist_id | NO ACTION |
| [M_SHIPPER](../../../source/data-model/m/m_shipper.md) | c_order.m_shipper_id → m_shipper.m_shipper_id | NO ACTION |
| [M_WAREHOUSE](../../../source/data-model/m/m_warehouse.md) | c_order.m_warehouse_id → m_warehouse.m_warehouse_id | NO ACTION |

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

## How it changes

- updates: **raw_sql_skips_updated**
- deletes: **deleted_by_app**
- change log: **unknown**
- evidence: 5 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base` | read, update |  |  |
| component | `org.adempiere.base.callout` | read |  |  |
| component | `org.adempiere.base.process` | read |  |  |
| component | `org.adempiere.ui` | read |  |  |
| component | `org.adempiere.ui.zk` | read |  |  |
| routine | `C_ORDER_HEADER_V` | read |  |  |
| routine | `C_ORDER_HEADER_VT` | read |  |  |
| routine | `M_INOUT_CANDIDATE_V` | read |  |  |
| routine | `c_invoice_candidate_v` | read |  |  |
| routine | `c_invoice_createfrom_v` | read |  |  |
| routine | `c_order_header_v` | read |  |  |
| routine | `c_order_header_vt` | read |  |  |
| routine | `c_order_linetax_v` | read |  |  |
| routine | `c_order_linetax_vt` | read |  |  |
| routine | [documentNo](../../../source/logic/documentno.md) | read |  |  |
| routine | `m_inout_candidate_v` | read |  |  |
| routine | `m_inout_createfrom_v` | read |  |  |
| routine | `rv_commissionrundetail` | read |  |  |
| routine | `rv_orderdetail` | read |  |  |
| routine | `rv_unposted` | read |  |  |
| routine | `rv_unprocessed` | read |  |  |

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

## Notes

<!-- ekos:manual id="table.c_order.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
