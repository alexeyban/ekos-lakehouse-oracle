---
title: "Business description"
order: 10
ekos_generated: true
doc_id: BUS-OVW
purpose: "Purpose, scope, owners, consumers and KPIs of the data product."
owner: "Data Owner"
status: generated
version: 1.622253
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# Business description

## Purpose

<!-- ekos:manual id="business-purpose" -->
_Why this data product exists: the decisions it supports and for whom._
<!-- /ekos:manual -->

## Scope

<!-- ekos:manual id="business-scope" -->
_What is in scope._

**Out of scope:** _What is deliberately not covered._
<!-- /ekos:manual -->

## Source system

<!-- ekos:manual id="business-source" -->
_What PostgreSQL is used for in the business, and who owns it._
<!-- /ekos:manual -->

The pipeline reads **849 tables** from PostgreSQL (Trino catalog `idempiere`); 1 table(s) are refused because a column has no faithful landing ([details](../source/index.md#refused-tables)).

Business entities, as the source describes them:

| Entity | Description |
|---|---|
| [ADEMPIERE.AD_ATTRIBUTE](../source/tables/adempiere.ad_attribute.md) | User Defined Attributes |
| [ADEMPIERE.AD_ATTRIBUTE_VALUE](../source/tables/adempiere.ad_attribute_value.md) | Values for user defined attributes |
| [ADEMPIERE.AD_COLUMN](../source/tables/adempiere.ad_column.md) | AD Column definition |
| [ADEMPIERE.AD_FIND](../source/tables/adempiere.ad_find.md) | Search Window |
| [ADEMPIERE.AD_ISSUE](../source/tables/adempiere.ad_issue.md) | Compiere Automatic Issue Reporting |
| [ADEMPIERE.AD_PINSTANCE](../source/tables/adempiere.ad_pinstance.md) | Internal Process Table |
| [ADEMPIERE.AD_REGISTRATION](../source/tables/adempiere.ad_registration.md) | System Registration (Singeton) |
| [ADEMPIERE.AD_ROLE_ORGACCESS](../source/tables/adempiere.ad_role_orgaccess.md) | Base For OrgList |
| [ADEMPIERE.AD_TABLE](../source/tables/adempiere.ad_table.md) | AD_Table definition |
| [ADEMPIERE.AD_TREEBAR](../source/tables/adempiere.ad_treebar.md) | User Shortcuts |
| [ADEMPIERE.AD_TREENODE](../source/tables/adempiere.ad_treenode.md) | Generic TreeNodes |
| [ADEMPIERE.AD_TREENODEBP](../source/tables/adempiere.ad_treenodebp.md) | TreeNodes for Business Partners |
| [ADEMPIERE.AD_TREENODECMC](../source/tables/adempiere.ad_treenodecmc.md) | Contariner Tree Nodes |
| [ADEMPIERE.AD_TREENODECMM](../source/tables/adempiere.ad_treenodecmm.md) | Media Tree Nodes |
| [ADEMPIERE.AD_TREENODECMS](../source/tables/adempiere.ad_treenodecms.md) | Container Stage Tree Nodes |
| [ADEMPIERE.AD_TREENODECMT](../source/tables/adempiere.ad_treenodecmt.md) | Template Tree Nodes |
| [ADEMPIERE.AD_TREENODEMM](../source/tables/adempiere.ad_treenodemm.md) | TreeNodes for Menues |
| [ADEMPIERE.AD_TREENODEPR](../source/tables/adempiere.ad_treenodepr.md) | TreeNodes for Products |
| [ADEMPIERE.AD_TREENODEU1](../source/tables/adempiere.ad_treenodeu1.md) | User Defined Tree Nodes 3 |
| [ADEMPIERE.AD_TREENODEU2](../source/tables/adempiere.ad_treenodeu2.md) | User Defined Tree Nodes 4 |
| [ADEMPIERE.C_ALLOCATIONLINE](../source/tables/adempiere.c_allocationline.md) | The total of Amount+DiscountAmt+WriteOffAmt is the receivables/payables |
| [ADEMPIERE.C_BANKACCOUNT](../source/tables/adempiere.c_bankaccount.md) | Own Bank Account |
| [ADEMPIERE.C_BP_BANKACCOUNT](../source/tables/adempiere.c_bp_bankaccount.md) | Default Payment Info |
| [ADEMPIERE.C_ELEMENT](../source/tables/adempiere.c_element.md) | Defines the element of an account key |
| [ADEMPIERE.C_ELEMENTVALUE](../source/tables/adempiere.c_elementvalue.md) | Element Values |
| [ADEMPIERE.C_ORDER](../source/tables/adempiere.c_order.md) | Sales & Purchase Order |
| [ADEMPIERE.C_PAYMENT](../source/tables/adempiere.c_payment.md) | The Payment Line |
| [ADEMPIERE.C_PAYMENTBATCH](../source/tables/adempiere.c_paymentbatch.md) | For Batch Processing (usually payments or direct debit) |
| [ADEMPIERE.C_PAYMENTPROCESSOR](../source/tables/adempiere.c_paymentprocessor.md) | Process Definition for Payments/Receipts (Check, CC, etc.) |
| [ADEMPIERE.C_PAYSELECTION](../source/tables/adempiere.c_payselection.md) | Default values for PaySelectionLine |
| [ADEMPIERE.C_REVENUERECOGNITION_PLAN](../source/tables/adempiere.c_revenuerecognition_plan.md) | Based on on Plan, the GL Journals are generated |
| [ADEMPIERE.C_WITHHOLDING](../source/tables/adempiere.c_withholding.md) | Withholding Certificate |
| [ADEMPIERE.M_CHANGENOTICE](../source/tables/adempiere.m_changenotice.md) | Change Notice |
| [ADEMPIERE.M_CHANGEREQUEST](../source/tables/adempiere.m_changerequest.md) | Change Request |
| [ADEMPIERE.M_DISCOUNTSCHEMA](../source/tables/adempiere.m_discountschema.md) | Trade Discount |
| [ADEMPIERE.M_INOUT](../source/tables/adempiere.m_inout.md) | Shipment & Customer Returns, Receipts & Vendor Returns |
| [ADEMPIERE.M_INVENTORY](../source/tables/adempiere.m_inventory.md) | Physical Incentory |
| [ADEMPIERE.M_MOVEMENT](../source/tables/adempiere.m_movement.md) | Internal Inventory Movements |
| [ADEMPIERE.M_PRODUCTION](../source/tables/adempiere.m_production.md) | Receipts & Vendor Returns |
| [ADEMPIERE.M_PRODUCTIONLINE](../source/tables/adempiere.m_productionline.md) | The actual quantities (BOM = planned) |
| [ADEMPIERE.T_REPORT](../source/tables/adempiere.t_report.md) | Temporary Store for Report Data |

## Owners and stakeholders

<!-- ekos:manual id="business-raci" -->
_Data owner, data steward, technical owner, approvers of gold marts (stakeholder + data engineer, RFC 0195)._
<!-- /ekos:manual -->

## Consumers

<!-- ekos:manual id="business-consumers" -->
_Reports, dashboards, applications and teams that read the gold marts._
<!-- /ekos:manual -->

## Business questions answered (gold marts)

| Mart | Question | Grain | Status |
|---|---|---|---|
| [category_region_sales](../target/gold/marts/category_region_sales.md) | monthly sales by product category and region for completed orders, last two years | month, product_category, region | built |
| [invoices_by_month](../target/gold/marts/invoices_by_month.md) | Completed customer invoices per month. | month | built |
| [orders_per_customer](../target/gold/marts/orders_per_customer.md) | number of completed sales orders per customer and month | month, customer | built |
| [sales_by_month](../target/gold/marts/sales_by_month.md) | Completed sales orders per month and customer. | month, customer | built |

### KPI definitions

| KPI | Mart | Definition (as written by the stakeholder) |
|---|---|---|
| `sales` | category_region_sales | sum of c_orderline.linenetamt |
| `invoiced` | invoices_by_month | sum of c_invoice.grandtotal |
| `invoices` | invoices_by_month | count of c_invoice |
| `count_of_c_order_id` | orders_per_customer | count of c_order |
| `total` | sales_by_month | sum of c_order.grandtotal |
| `orders` | sales_by_month | count of c_order |
