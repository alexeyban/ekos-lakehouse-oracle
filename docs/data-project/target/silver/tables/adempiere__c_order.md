---
title: "ADEMPIERE__C_ORDER"
order: 652
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.fb2619
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__C_ORDER

The silver table `silver_ADEMPIERE.C_ORDER` holds the source table `ADEMPIERE.C_ORDER` cleaned and typed for use: 92 column(s) checked by 93 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

Sales & Purchase Order

|  |  |
|---|---|
| Source | [ADEMPIERE.C_ORDER](../../../source/data-model/c/c_order.md) |
| Bronze | `bronze_idem_ADEMPIERE.C_ORDER` |
| Relation | `silver_ADEMPIERE.C_ORDER` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__C_ORDER.sql` |
| Materialized | table |
| Key | C_ORDER_ID |
| Read by | [gold__category_region_sales](../../../target/gold/marts/category_region_sales.md), [gold__orders_per_customer](../../../target/gold/marts/orders_per_customer.md), [gold__sales_by_month](../../../target/gold/marts/sales_by_month.md) |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `C_ORDER_ID` | `bigint` | unique, not_null | [ADEMPIERE.C_ORDER.C_ORDER_ID](../../../source/data-model/c/c_order.md) | `bronze."c_order_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.C_ORDER.AD_CLIENT_ID](../../../source/data-model/c/c_order.md) | `bronze."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | [ADEMPIERE.C_ORDER.AD_ORG_ID](../../../source/data-model/c/c_order.md) | `bronze."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.C_ORDER.ISACTIVE](../../../source/data-model/c/c_order.md) | `CASE bronze."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.C_ORDER.CREATED](../../../source/data-model/c/c_order.md) | `bronze."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.C_ORDER.CREATEDBY](../../../source/data-model/c/c_order.md) | `bronze."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.C_ORDER.UPDATED](../../../source/data-model/c/c_order.md) | `bronze."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.C_ORDER.UPDATEDBY](../../../source/data-model/c/c_order.md) | `bronze."updatedby"` |
| `ISSOTRX` | `boolean` | not_null | [ADEMPIERE.C_ORDER.ISSOTRX](../../../source/data-model/c/c_order.md) | `CASE bronze."issotrx" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `DOCUMENTNO` | `varchar` | not_null | [ADEMPIERE.C_ORDER.DOCUMENTNO](../../../source/data-model/c/c_order.md) | `bronze."documentno"` |
| `DOCSTATUS` | `varchar` | not_null, accepted values `??` Unknown, `AP` Approved, `CL` Closed, `CO` Completed, `DR` Drafted, `IN` Invalid, `IP` In Progress, `NA` Not Approved, `RE` Reversed, `VO` Voided, `WC` Waiting Confirmation, `WP` Waiting Payment | [ADEMPIERE.C_ORDER.DOCSTATUS](../../../source/data-model/c/c_order.md) | `bronze."docstatus"` |
| `DOCACTION` | `varchar` | not_null, accepted values `--` &lt;None&gt;, `AP` Approve, `CL` Close, `CO` Complete, `IN` Invalidate, `PO` Post, `PR` Prepare, `RA` Reverse - Accrual, `RC` Reverse - Correct, `RE` Re-activate, `RJ` Reject, `VO` Void, `WC` Wait Complete, `XL` Unlock | [ADEMPIERE.C_ORDER.DOCACTION](../../../source/data-model/c/c_order.md) | `bronze."docaction"` |
| `PROCESSING` | `boolean` |  | [ADEMPIERE.C_ORDER.PROCESSING](../../../source/data-model/c/c_order.md) | `CASE bronze."processing" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `PROCESSED` | `boolean` | not_null | [ADEMPIERE.C_ORDER.PROCESSED](../../../source/data-model/c/c_order.md) | `CASE bronze."processed" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `C_DOCTYPE_ID` | `bigint` | not_null, relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID" | [ADEMPIERE.C_ORDER.C_DOCTYPE_ID](../../../source/data-model/c/c_order.md) | `bronze."c_doctype_id"` |
| `C_DOCTYPETARGET_ID` | `bigint` | not_null, relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID" | [ADEMPIERE.C_ORDER.C_DOCTYPETARGET_ID](../../../source/data-model/c/c_order.md) | `bronze."c_doctypetarget_id"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.C_ORDER.DESCRIPTION](../../../source/data-model/c/c_order.md) | `bronze."description"` |
| `ISAPPROVED` | `boolean` | not_null | [ADEMPIERE.C_ORDER.ISAPPROVED](../../../source/data-model/c/c_order.md) | `CASE bronze."isapproved" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISCREDITAPPROVED` | `boolean` | not_null | [ADEMPIERE.C_ORDER.ISCREDITAPPROVED](../../../source/data-model/c/c_order.md) | `CASE bronze."iscreditapproved" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISDELIVERED` | `boolean` | not_null | [ADEMPIERE.C_ORDER.ISDELIVERED](../../../source/data-model/c/c_order.md) | `CASE bronze."isdelivered" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISINVOICED` | `boolean` | not_null | [ADEMPIERE.C_ORDER.ISINVOICED](../../../source/data-model/c/c_order.md) | `CASE bronze."isinvoiced" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISPRINTED` | `boolean` | not_null | [ADEMPIERE.C_ORDER.ISPRINTED](../../../source/data-model/c/c_order.md) | `CASE bronze."isprinted" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISTRANSFERRED` | `boolean` | not_null | [ADEMPIERE.C_ORDER.ISTRANSFERRED](../../../source/data-model/c/c_order.md) | `CASE bronze."istransferred" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISSELECTED` | `boolean` | not_null | [ADEMPIERE.C_ORDER.ISSELECTED](../../../source/data-model/c/c_order.md) | `CASE bronze."isselected" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `SALESREP_ID` | `bigint` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | [ADEMPIERE.C_ORDER.SALESREP_ID](../../../source/data-model/c/c_order.md) | `bronze."salesrep_id"` |
| `DATEORDERED` | `timestamp(6)` | not_null | [ADEMPIERE.C_ORDER.DATEORDERED](../../../source/data-model/c/c_order.md) | `bronze."dateordered"` |
| `DATEPROMISED` | `timestamp(6)` |  | [ADEMPIERE.C_ORDER.DATEPROMISED](../../../source/data-model/c/c_order.md) | `bronze."datepromised"` |
| `DATEPRINTED` | `timestamp(6)` |  | [ADEMPIERE.C_ORDER.DATEPRINTED](../../../source/data-model/c/c_order.md) | `bronze."dateprinted"` |
| `DATEACCT` | `timestamp(6)` | not_null | [ADEMPIERE.C_ORDER.DATEACCT](../../../source/data-model/c/c_order.md) | `bronze."dateacct"` |
| `C_BPARTNER_ID` | `bigint` | not_null, relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | [ADEMPIERE.C_ORDER.C_BPARTNER_ID](../../../source/data-model/c/c_order.md) | `bronze."c_bpartner_id"` |
| `C_BPARTNER_LOCATION_ID` | `bigint` | not_null, relationships → ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID" | [ADEMPIERE.C_ORDER.C_BPARTNER_LOCATION_ID](../../../source/data-model/c/c_order.md) | `bronze."c_bpartner_location_id"` |
| `POREFERENCE` | `varchar` |  | [ADEMPIERE.C_ORDER.POREFERENCE](../../../source/data-model/c/c_order.md) | `bronze."poreference"` |
| `ISDISCOUNTPRINTED` | `boolean` | not_null | [ADEMPIERE.C_ORDER.ISDISCOUNTPRINTED](../../../source/data-model/c/c_order.md) | `CASE bronze."isdiscountprinted" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `C_CURRENCY_ID` | `bigint` | not_null, relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID" | [ADEMPIERE.C_ORDER.C_CURRENCY_ID](../../../source/data-model/c/c_order.md) | `bronze."c_currency_id"` |
| `PAYMENTRULE` | `varchar` | not_null, accepted values `B` Cash, `D` Direct Debit, `K` Credit Card, `M` Mixed POS Payment, `P` On Credit, `S` Check, `T` Direct Deposit | [ADEMPIERE.C_ORDER.PAYMENTRULE](../../../source/data-model/c/c_order.md) | `bronze."paymentrule"` |
| `C_PAYMENTTERM_ID` | `bigint` | not_null, relationships → ADEMPIERE__C_PAYMENTTERM."C_PAYMENTTERM_ID" | [ADEMPIERE.C_ORDER.C_PAYMENTTERM_ID](../../../source/data-model/c/c_order.md) | `bronze."c_paymentterm_id"` |
| `INVOICERULE` | `varchar` | not_null, accepted values `D` After Delivery, `I` Immediate, `O` After Order delivered, `S` Customer Schedule after Delivery | [ADEMPIERE.C_ORDER.INVOICERULE](../../../source/data-model/c/c_order.md) | `bronze."invoicerule"` |
| `DELIVERYRULE` | `varchar` | not_null, accepted values `A` Availability, `F` Force, `L` Complete Line, `M` Manual, `O` Complete Order, `R` After Payment | [ADEMPIERE.C_ORDER.DELIVERYRULE](../../../source/data-model/c/c_order.md) | `bronze."deliveryrule"` |
| `FREIGHTCOSTRULE` | `varchar` | not_null, accepted values `C` Calculated, `F` Fix price, `I` Freight included, `L` Line, `U` Customer Account | [ADEMPIERE.C_ORDER.FREIGHTCOSTRULE](../../../source/data-model/c/c_order.md) | `bronze."freightcostrule"` |
| `FREIGHTAMT` | `decimal(38,0)` |  | [ADEMPIERE.C_ORDER.FREIGHTAMT](../../../source/data-model/c/c_order.md) | `bronze."freightamt"` |
| `DELIVERYVIARULE` | `varchar` | not_null, accepted values `D` Delivery, `P` Pickup, `S` Shipper | [ADEMPIERE.C_ORDER.DELIVERYVIARULE](../../../source/data-model/c/c_order.md) | `bronze."deliveryviarule"` |
| `M_SHIPPER_ID` | `bigint` | relationships → ADEMPIERE__M_SHIPPER."M_SHIPPER_ID" | [ADEMPIERE.C_ORDER.M_SHIPPER_ID](../../../source/data-model/c/c_order.md) | `bronze."m_shipper_id"` |
| `C_CHARGE_ID` | `bigint` | relationships → ADEMPIERE__C_CHARGE."C_CHARGE_ID" | [ADEMPIERE.C_ORDER.C_CHARGE_ID](../../../source/data-model/c/c_order.md) | `bronze."c_charge_id"` |
| `CHARGEAMT` | `decimal(38,0)` |  | [ADEMPIERE.C_ORDER.CHARGEAMT](../../../source/data-model/c/c_order.md) | `bronze."chargeamt"` |
| `PRIORITYRULE` | `varchar` | not_null, accepted values `1` Urgent, `3` High, `5` Medium, `7` Low, `9` Minor | [ADEMPIERE.C_ORDER.PRIORITYRULE](../../../source/data-model/c/c_order.md) | `bronze."priorityrule"` |
| `TOTALLINES` | `decimal(38,2)` | not_null | [ADEMPIERE.C_ORDER.TOTALLINES](../../../source/data-model/c/c_order.md) | `bronze."totallines"` |
| `GRANDTOTAL` | `decimal(38,2)` | not_null | [ADEMPIERE.C_ORDER.GRANDTOTAL](../../../source/data-model/c/c_order.md) | `bronze."grandtotal"` |
| `M_WAREHOUSE_ID` | `bigint` | not_null, relationships → ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID" | [ADEMPIERE.C_ORDER.M_WAREHOUSE_ID](../../../source/data-model/c/c_order.md) | `bronze."m_warehouse_id"` |
| `M_PRICELIST_ID` | `bigint` | not_null, relationships → ADEMPIERE__M_PRICELIST."M_PRICELIST_ID" | [ADEMPIERE.C_ORDER.M_PRICELIST_ID](../../../source/data-model/c/c_order.md) | `bronze."m_pricelist_id"` |
| `ISTAXINCLUDED` | `boolean` | not_null | [ADEMPIERE.C_ORDER.ISTAXINCLUDED](../../../source/data-model/c/c_order.md) | `CASE bronze."istaxincluded" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `C_CAMPAIGN_ID` | `bigint` | relationships → ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID" | [ADEMPIERE.C_ORDER.C_CAMPAIGN_ID](../../../source/data-model/c/c_order.md) | `bronze."c_campaign_id"` |
| `C_PROJECT_ID` | `bigint` | relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID" | [ADEMPIERE.C_ORDER.C_PROJECT_ID](../../../source/data-model/c/c_order.md) | `bronze."c_project_id"` |
| `C_ACTIVITY_ID` | `bigint` | relationships → ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID" | [ADEMPIERE.C_ORDER.C_ACTIVITY_ID](../../../source/data-model/c/c_order.md) | `bronze."c_activity_id"` |
| `POSTED` | `boolean` | not_null | [ADEMPIERE.C_ORDER.POSTED](../../../source/data-model/c/c_order.md) | `CASE bronze."posted" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `C_PAYMENT_ID` | `bigint` | relationships → ADEMPIERE__C_PAYMENT."C_PAYMENT_ID" | [ADEMPIERE.C_ORDER.C_PAYMENT_ID](../../../source/data-model/c/c_order.md) | `bronze."c_payment_id"` |
| `C_CASHLINE_ID` | `bigint` | relationships → ADEMPIERE__C_CASHLINE."C_CASHLINE_ID" | [ADEMPIERE.C_ORDER.C_CASHLINE_ID](../../../source/data-model/c/c_order.md) | `bronze."c_cashline_id"` |
| `SENDEMAIL` | `boolean` | not_null | [ADEMPIERE.C_ORDER.SENDEMAIL](../../../source/data-model/c/c_order.md) | `CASE bronze."sendemail" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `AD_USER_ID` | `bigint` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | [ADEMPIERE.C_ORDER.AD_USER_ID](../../../source/data-model/c/c_order.md) | `bronze."ad_user_id"` |
| `COPYFROM` | `varchar` |  | [ADEMPIERE.C_ORDER.COPYFROM](../../../source/data-model/c/c_order.md) | `bronze."copyfrom"` |
| `ISSELFSERVICE` | `boolean` | not_null | [ADEMPIERE.C_ORDER.ISSELFSERVICE](../../../source/data-model/c/c_order.md) | `CASE bronze."isselfservice" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `AD_ORGTRX_ID` | `bigint` | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | [ADEMPIERE.C_ORDER.AD_ORGTRX_ID](../../../source/data-model/c/c_order.md) | `bronze."ad_orgtrx_id"` |
| `USER1_ID` | `bigint` | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID" | [ADEMPIERE.C_ORDER.USER1_ID](../../../source/data-model/c/c_order.md) | `bronze."user1_id"` |
| `USER2_ID` | `bigint` | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID" | [ADEMPIERE.C_ORDER.USER2_ID](../../../source/data-model/c/c_order.md) | `bronze."user2_id"` |
| `C_CONVERSIONTYPE_ID` | `bigint` | relationships → ADEMPIERE__C_CONVERSIONTYPE."C_CONVERSIONTYPE_ID" | [ADEMPIERE.C_ORDER.C_CONVERSIONTYPE_ID](../../../source/data-model/c/c_order.md) | `bronze."c_conversiontype_id"` |
| `BILL_BPARTNER_ID` | `bigint` | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | [ADEMPIERE.C_ORDER.BILL_BPARTNER_ID](../../../source/data-model/c/c_order.md) | `bronze."bill_bpartner_id"` |
| `BILL_LOCATION_ID` | `bigint` | relationships → ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID" | [ADEMPIERE.C_ORDER.BILL_LOCATION_ID](../../../source/data-model/c/c_order.md) | `bronze."bill_location_id"` |
| `BILL_USER_ID` | `bigint` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | [ADEMPIERE.C_ORDER.BILL_USER_ID](../../../source/data-model/c/c_order.md) | `bronze."bill_user_id"` |
| `PAY_BPARTNER_ID` | `bigint` | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | [ADEMPIERE.C_ORDER.PAY_BPARTNER_ID](../../../source/data-model/c/c_order.md) | `bronze."pay_bpartner_id"` |
| `PAY_LOCATION_ID` | `bigint` | relationships → ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID" | [ADEMPIERE.C_ORDER.PAY_LOCATION_ID](../../../source/data-model/c/c_order.md) | `bronze."pay_location_id"` |
| `REF_ORDER_ID` | `bigint` | relationships → ADEMPIERE__C_ORDER."C_ORDER_ID" | [ADEMPIERE.C_ORDER.REF_ORDER_ID](../../../source/data-model/c/c_order.md) | `bronze."ref_order_id"` |
| `ISDROPSHIP` | `boolean` | not_null | [ADEMPIERE.C_ORDER.ISDROPSHIP](../../../source/data-model/c/c_order.md) | `CASE bronze."isdropship" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `VOLUME` | `decimal(38,0)` |  | [ADEMPIERE.C_ORDER.VOLUME](../../../source/data-model/c/c_order.md) | `bronze."volume"` |
| `WEIGHT` | `decimal(38,0)` |  | [ADEMPIERE.C_ORDER.WEIGHT](../../../source/data-model/c/c_order.md) | `bronze."weight"` |
| `ORDERTYPE` | `varchar` |  | [ADEMPIERE.C_ORDER.ORDERTYPE](../../../source/data-model/c/c_order.md) | `bronze."ordertype"` |
| `C_POS_ID` | `bigint` | relationships → ADEMPIERE__C_POS."C_POS_ID" | [ADEMPIERE.C_ORDER.C_POS_ID](../../../source/data-model/c/c_order.md) | `bronze."c_pos_id"` |
| `AMOUNTTENDERED` | `decimal(22,2)` |  | [ADEMPIERE.C_ORDER.AMOUNTTENDERED](../../../source/data-model/c/c_order.md) | `bronze."amounttendered"` |
| `AMOUNTREFUNDED` | `decimal(22,2)` |  | [ADEMPIERE.C_ORDER.AMOUNTREFUNDED](../../../source/data-model/c/c_order.md) | `bronze."amountrefunded"` |
| `LINK_ORDER_ID` | `bigint` | relationships → ADEMPIERE__C_ORDER."C_ORDER_ID" | [ADEMPIERE.C_ORDER.LINK_ORDER_ID](../../../source/data-model/c/c_order.md) | `bronze."link_order_id"` |
| `M_FREIGHTCATEGORY_ID` | `bigint` | relationships → ADEMPIERE__M_FREIGHTCATEGORY."M_FREIGHTCATEGORY_ID" | [ADEMPIERE.C_ORDER.M_FREIGHTCATEGORY_ID](../../../source/data-model/c/c_order.md) | `bronze."m_freightcategory_id"` |
| `DROPSHIP_BPARTNER_ID` | `bigint` | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | [ADEMPIERE.C_ORDER.DROPSHIP_BPARTNER_ID](../../../source/data-model/c/c_order.md) | `bronze."dropship_bpartner_id"` |
| `DROPSHIP_LOCATION_ID` | `bigint` | relationships → ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID" | [ADEMPIERE.C_ORDER.DROPSHIP_LOCATION_ID](../../../source/data-model/c/c_order.md) | `bronze."dropship_location_id"` |
| `DROPSHIP_USER_ID` | `bigint` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | [ADEMPIERE.C_ORDER.DROPSHIP_USER_ID](../../../source/data-model/c/c_order.md) | `bronze."dropship_user_id"` |
| `PROMOTIONCODE` | `varchar` |  | [ADEMPIERE.C_ORDER.PROMOTIONCODE](../../../source/data-model/c/c_order.md) | `bronze."promotioncode"` |
| `C_ORDERSOURCE_ID` | `bigint` | relationships → ADEMPIERE__C_ORDERSOURCE."C_ORDERSOURCE_ID" | [ADEMPIERE.C_ORDER.C_ORDERSOURCE_ID](../../../source/data-model/c/c_order.md) | `bronze."c_ordersource_id"` |
| `PROCESSEDON` | `decimal(38,0)` |  | [ADEMPIERE.C_ORDER.PROCESSEDON](../../../source/data-model/c/c_order.md) | `bronze."processedon"` |
| `ISPAYSCHEDULEVALID` | `boolean` | not_null | [ADEMPIERE.C_ORDER.ISPAYSCHEDULEVALID](../../../source/data-model/c/c_order.md) | `CASE bronze."ispayschedulevalid" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `C_CASHPLANLINE_ID` | `bigint` | relationships → ADEMPIERE__C_CASHPLANLINE."C_CASHPLANLINE_ID" | [ADEMPIERE.C_ORDER.C_CASHPLANLINE_ID](../../../source/data-model/c/c_order.md) | `bronze."c_cashplanline_id"` |
| `C_ORDER_UU` | `varchar` |  | [ADEMPIERE.C_ORDER.C_ORDER_UU](../../../source/data-model/c/c_order.md) | `bronze."c_order_uu"` |
| `SHIPPINGRATEINQUIRY` | `varchar` |  | [ADEMPIERE.C_ORDER.SHIPPINGRATEINQUIRY](../../../source/data-model/c/c_order.md) | `bronze."shippingrateinquiry"` |
| `ISPRIVILEDGEDRATE` | `boolean` | not_null | [ADEMPIERE.C_ORDER.ISPRIVILEDGEDRATE](../../../source/data-model/c/c_order.md) | `CASE bronze."ispriviledgedrate" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `C_OPPORTUNITY_ID` | `bigint` | relationships → ADEMPIERE__C_OPPORTUNITY."C_OPPORTUNITY_ID" | [ADEMPIERE.C_ORDER.C_OPPORTUNITY_ID](../../../source/data-model/c/c_order.md) | `bronze."c_opportunity_id"` |
| `QUOTATIONORDER_ID` | `bigint` | relationships → ADEMPIERE__C_ORDER."C_ORDER_ID" | [ADEMPIERE.C_ORDER.QUOTATIONORDER_ID](../../../source/data-model/c/c_order.md) | `bronze."quotationorder_id"` |

Description is given for 6 of 92 rows only: `DOCSTATUS` (AD_Reference_ID=131); `DOCACTION` (AD_Reference_ID=135); `ISSELECTED` (Manual Invoice generation); `PAYMENTRULE` (AD_Reference_ID=195); `C_PAYMENT_ID` (Temporary); `C_CASHLINE_ID` (Temporary).

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `C_ORDER_ID` | unique | primary-key | the source's primary key |
| `C_ORDER_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | foreign-key | foreign key ADORG_CORDER |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `ISSOTRX` | not_null | not-null | the source column is NOT NULL |
| `DOCUMENTNO` | not_null | not-null | the source column is NOT NULL |
| `DOCSTATUS` | not_null | not-null | the source column is NOT NULL |
| `DOCSTATUS` | accepted values `??` Unknown, `AP` Approved, `CL` Closed, `CO` Completed, `DR` Drafted, `IN` Invalid, `IP` In Progress, `NA` Not Approved, `RE` Reversed, `VO` Voided, `WC` Waiting Confirmation, `WP` Waiting Payment | code-list | the application model's list (code-declared; the dictionary can add values) |
| `DOCACTION` | not_null | not-null | the source column is NOT NULL |
| `DOCACTION` | accepted values `--` &lt;None&gt;, `AP` Approve, `CL` Close, `CO` Complete, `IN` Invalidate, `PO` Post, `PR` Prepare, `RA` Reverse - Accrual, `RC` Reverse - Correct, `RE` Re-activate, `RJ` Reject, `VO` Void, `WC` Wait Complete, `XL` Unlock | code-list | the application model's list (code-declared; the dictionary can add values) |
| `PROCESSED` | not_null | not-null | the source column is NOT NULL |
| `C_DOCTYPE_ID` | not_null | not-null | the source column is NOT NULL |
| `C_DOCTYPE_ID` | relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID" | foreign-key | foreign key C_DOCTYPE_CORDER |
| `C_DOCTYPETARGET_ID` | not_null | not-null | the source column is NOT NULL |
| `C_DOCTYPETARGET_ID` | relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID" | foreign-key | foreign key CDOCTYPETARGET_CORDER |
| `ISAPPROVED` | not_null | not-null | the source column is NOT NULL |
| `ISCREDITAPPROVED` | not_null | not-null | the source column is NOT NULL |
| `ISDELIVERED` | not_null | not-null | the source column is NOT NULL |
| `ISINVOICED` | not_null | not-null | the source column is NOT NULL |
| `ISPRINTED` | not_null | not-null | the source column is NOT NULL |
| `ISTRANSFERRED` | not_null | not-null | the source column is NOT NULL |
| `ISSELECTED` | not_null | not-null | the source column is NOT NULL |
| `SALESREP_ID` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | foreign-key | foreign key ADUSER_SR_CORDER |
| `DATEORDERED` | not_null | not-null | the source column is NOT NULL |
| `DATEACCT` | not_null | not-null | the source column is NOT NULL |
| `C_BPARTNER_ID` | not_null | not-null | the source column is NOT NULL |
| `C_BPARTNER_ID` | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | foreign-key | foreign key CBPARTNER_CORDER |
| `C_BPARTNER_LOCATION_ID` | not_null | not-null | the source column is NOT NULL |
| `C_BPARTNER_LOCATION_ID` | relationships → ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID" | foreign-key | foreign key CBPARTNERLOCATION_CORDER |
| `ISDISCOUNTPRINTED` | not_null | not-null | the source column is NOT NULL |
| `C_CURRENCY_ID` | not_null | not-null | the source column is NOT NULL |
| `C_CURRENCY_ID` | relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID" | foreign-key | foreign key CCURRENCY_CORDER |
| `PAYMENTRULE` | not_null | not-null | the source column is NOT NULL |
| `PAYMENTRULE` | accepted values `B` Cash, `D` Direct Debit, `K` Credit Card, `M` Mixed POS Payment, `P` On Credit, `S` Check, `T` Direct Deposit | code-list | the application model's list (code-declared; the dictionary can add values) |
| `C_PAYMENTTERM_ID` | not_null | not-null | the source column is NOT NULL |
| `C_PAYMENTTERM_ID` | relationships → ADEMPIERE__C_PAYMENTTERM."C_PAYMENTTERM_ID" | foreign-key | foreign key CPAYMENTTERM_SOHEADER |
| `INVOICERULE` | not_null | not-null | the source column is NOT NULL |
| `INVOICERULE` | accepted values `D` After Delivery, `I` Immediate, `O` After Order delivered, `S` Customer Schedule after Delivery | code-list | the application model's list (code-declared; the dictionary can add values) |
| `DELIVERYRULE` | not_null | not-null | the source column is NOT NULL |
| `DELIVERYRULE` | accepted values `A` Availability, `F` Force, `L` Complete Line, `M` Manual, `O` Complete Order, `R` After Payment | code-list | the application model's list (code-declared; the dictionary can add values) |
| `FREIGHTCOSTRULE` | not_null | not-null | the source column is NOT NULL |
| `FREIGHTCOSTRULE` | accepted values `C` Calculated, `F` Fix price, `I` Freight included, `L` Line, `U` Customer Account | code-list | the application model's list (code-declared; the dictionary can add values) |
| `DELIVERYVIARULE` | not_null | not-null | the source column is NOT NULL |
| `DELIVERYVIARULE` | accepted values `D` Delivery, `P` Pickup, `S` Shipper | code-list | the application model's list (code-declared; the dictionary can add values) |
| `M_SHIPPER_ID` | relationships → ADEMPIERE__M_SHIPPER."M_SHIPPER_ID" | foreign-key | foreign key MSHIPPER_CORDER |
| `C_CHARGE_ID` | relationships → ADEMPIERE__C_CHARGE."C_CHARGE_ID" | foreign-key | foreign key CCHARGE_CORDER |
| `PRIORITYRULE` | not_null | not-null | the source column is NOT NULL |
| `PRIORITYRULE` | accepted values `1` Urgent, `3` High, `5` Medium, `7` Low, `9` Minor | code-list | the application model's list (code-declared; the dictionary can add values) |
| `TOTALLINES` | not_null | not-null | the source column is NOT NULL |
| `GRANDTOTAL` | not_null | not-null | the source column is NOT NULL |
| `M_WAREHOUSE_ID` | not_null | not-null | the source column is NOT NULL |
| `M_WAREHOUSE_ID` | relationships → ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID" | foreign-key | foreign key MWAREHOUSE_CORDER |
| `M_PRICELIST_ID` | not_null | not-null | the source column is NOT NULL |
| `M_PRICELIST_ID` | relationships → ADEMPIERE__M_PRICELIST."M_PRICELIST_ID" | foreign-key | foreign key MPRICELIST_SOHEADER |
| `ISTAXINCLUDED` | not_null | not-null | the source column is NOT NULL |
| `C_CAMPAIGN_ID` | relationships → ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID" | foreign-key | foreign key CCAMPAIGN_CORDER |
| `C_PROJECT_ID` | relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID" | foreign-key | foreign key CPROJECT_CORDER |
| `C_ACTIVITY_ID` | relationships → ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID" | foreign-key | foreign key CACTIVITY_CORDER |
| `POSTED` | not_null | not-null | the source column is NOT NULL |
| `C_PAYMENT_ID` | relationships → ADEMPIERE__C_PAYMENT."C_PAYMENT_ID" | foreign-key | foreign key CPAYMENT_CORDER |
| `C_CASHLINE_ID` | relationships → ADEMPIERE__C_CASHLINE."C_CASHLINE_ID" | foreign-key | foreign key CCASHLINE_CORDER |
| `SENDEMAIL` | not_null | not-null | the source column is NOT NULL |
| `AD_USER_ID` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | foreign-key | foreign key ADUSER_CORDER |
| `ISSELFSERVICE` | not_null | not-null | the source column is NOT NULL |
| `AD_ORGTRX_ID` | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | foreign-key | foreign key ADORGTRX_CORDER |
| `USER1_ID` | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID" | foreign-key | foreign key CELEMENTVALUEUSER1_CORDER |
| `USER2_ID` | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID" | foreign-key | foreign key CELEMENRVALUEUSER2_CORDER |
| `C_CONVERSIONTYPE_ID` | relationships → ADEMPIERE__C_CONVERSIONTYPE."C_CONVERSIONTYPE_ID" | foreign-key | foreign key CCONVERSIONTYPE_CORDER |
| `BILL_BPARTNER_ID` | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | foreign-key | foreign key CBPARTNERBILL_CORDER |
| `BILL_LOCATION_ID` | relationships → ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID" | foreign-key | foreign key CBPLOCATIONBILL_CORDER |
| `BILL_USER_ID` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | foreign-key | foreign key ADUSERBILL_CORDER |
| `PAY_BPARTNER_ID` | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | foreign-key | foreign key CBPARTNERPAY_CORDER |
| `PAY_LOCATION_ID` | relationships → ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID" | foreign-key | foreign key CBPLOCATIONPAY_CORDER |
| `REF_ORDER_ID` | relationships → ADEMPIERE__C_ORDER."C_ORDER_ID" | foreign-key | foreign key CORDER_REF |
| `ISDROPSHIP` | not_null | not-null | the source column is NOT NULL |
| `C_POS_ID` | relationships → ADEMPIERE__C_POS."C_POS_ID" | foreign-key | foreign key CPOS_CORDER |
| `LINK_ORDER_ID` | relationships → ADEMPIERE__C_ORDER."C_ORDER_ID" | foreign-key | foreign key LINKORDER_CORDER |
| `M_FREIGHTCATEGORY_ID` | relationships → ADEMPIERE__M_FREIGHTCATEGORY."M_FREIGHTCATEGORY_ID" | foreign-key | foreign key MFREIGHTCATEGORY_ORDER |
| `DROPSHIP_BPARTNER_ID` | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | foreign-key | foreign key DROPSHIPBPARTNER_CORDER |
| `DROPSHIP_LOCATION_ID` | relationships → ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID" | foreign-key | foreign key DROPSHIPLOCATION_CORDER |
| `DROPSHIP_USER_ID` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | foreign-key | foreign key DROPSHIPUSER_CORDER |
| `C_ORDERSOURCE_ID` | relationships → ADEMPIERE__C_ORDERSOURCE."C_ORDERSOURCE_ID" | foreign-key | foreign key C_ORDER__C_ORDERS_C_ORDERSOU |
| `ISPAYSCHEDULEVALID` | not_null | not-null | the source column is NOT NULL |
| `C_CASHPLANLINE_ID` | relationships → ADEMPIERE__C_CASHPLANLINE."C_CASHPLANLINE_ID" | foreign-key | foreign key CCASHPLANLINE_CORDER |
| `ISPRIVILEDGEDRATE` | not_null | not-null | the source column is NOT NULL |
| `C_OPPORTUNITY_ID` | relationships → ADEMPIERE__C_OPPORTUNITY."C_OPPORTUNITY_ID" | foreign-key | foreign key COPPORTUNITY_CORDER |
| `QUOTATIONORDER_ID` | relationships → ADEMPIERE__C_ORDER."C_ORDER_ID" | foreign-key | foreign key QUOTATIONORDER_CORDER |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='C_ORDER') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'C_ORDER') }}
)

select
    "C_ORDER_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    case "ISSOTRX" when 'Y' then true when 'N' then false end as "ISSOTRX",
    "DOCUMENTNO",
    "DOCSTATUS",
    "DOCACTION",
    case "PROCESSING" when 'Y' then true when 'N' then false end as "PROCESSING",
    case "PROCESSED" when 'Y' then true when 'N' then false end as "PROCESSED",
    "C_DOCTYPE_ID",
    "C_DOCTYPETARGET_ID",
    "DESCRIPTION",
    case "ISAPPROVED" when 'Y' then true when 'N' then false end as "ISAPPROVED",
    case "ISCREDITAPPROVED" when 'Y' then true when 'N' then false end as "ISCREDITAPPROVED",
    case "ISDELIVERED" when 'Y' then true when 'N' then false end as "ISDELIVERED",
    case "ISINVOICED" when 'Y' then true when 'N' then false end as "ISINVOICED",
    case "ISPRINTED" when 'Y' then true when 'N' then false end as "ISPRINTED",
    case "ISTRANSFERRED" when 'Y' then true when 'N' then false end as "ISTRANSFERRED",
    case "ISSELECTED" when 'Y' then true when 'N' then false end as "ISSELECTED",
    "SALESREP_ID",
    "DATEORDERED",
    "DATEPROMISED",
    "DATEPRINTED",
    "DATEACCT",
    "C_BPARTNER_ID",
    "C_BPARTNER_LOCATION_ID",
    "POREFERENCE",
    case "ISDISCOUNTPRINTED" when 'Y' then true when 'N' then false end as "ISDISCOUNTPRINTED",
    "C_CURRENCY_ID",
    "PAYMENTRULE",
    "C_PAYMENTTERM_ID",
    "INVOICERULE",
    "DELIVERYRULE",
    "FREIGHTCOSTRULE",
    "FREIGHTAMT",
    "DELIVERYVIARULE",
    "M_SHIPPER_ID",
    "C_CHARGE_ID",
    "CHARGEAMT",
    "PRIORITYRULE",
    "TOTALLINES",
    "GRANDTOTAL",
    "M_WAREHOUSE_ID",
    "M_PRICELIST_ID",
    case "ISTAXINCLUDED" when 'Y' then true when 'N' then false end as "ISTAXINCLUDED",
    "C_CAMPAIGN_ID",
    "C_PROJECT_ID",
    "C_ACTIVITY_ID",
    case "POSTED" when 'Y' then true when 'N' then false end as "POSTED",
    "C_PAYMENT_ID",
    "C_CASHLINE_ID",
    case "SENDEMAIL" when 'Y' then true when 'N' then false end as "SENDEMAIL",
    "AD_USER_ID",
    "COPYFROM",
    case "ISSELFSERVICE" when 'Y' then true when 'N' then false end as "ISSELFSERVICE",
    "AD_ORGTRX_ID",
    "USER1_ID",
    "USER2_ID",
    "C_CONVERSIONTYPE_ID",
    "BILL_BPARTNER_ID",
    "BILL_LOCATION_ID",
    "BILL_USER_ID",
    "PAY_BPARTNER_ID",
    "PAY_LOCATION_ID",
    "REF_ORDER_ID",
    case "ISDROPSHIP" when 'Y' then true when 'N' then false end as "ISDROPSHIP",
    "VOLUME",
    "WEIGHT",
    "ORDERTYPE",
    "C_POS_ID",
    "AMOUNTTENDERED",
    "AMOUNTREFUNDED",
    "LINK_ORDER_ID",
    "M_FREIGHTCATEGORY_ID",
    "DROPSHIP_BPARTNER_ID",
    "DROPSHIP_LOCATION_ID",
    "DROPSHIP_USER_ID",
    "PROMOTIONCODE",
    "C_ORDERSOURCE_ID",
    "PROCESSEDON",
    case "ISPAYSCHEDULEVALID" when 'Y' then true when 'N' then false end as "ISPAYSCHEDULEVALID",
    "C_CASHPLANLINE_ID",
    "C_ORDER_UU",
    "SHIPPINGRATEINQUIRY",
    case "ISPRIVILEDGEDRATE" when 'Y' then true when 'N' then false end as "ISPRIVILEDGEDRATE",
    "C_OPPORTUNITY_ID",
    "QUOTATIONORDER_ID",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from bronze
```
