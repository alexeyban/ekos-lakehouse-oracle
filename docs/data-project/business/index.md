---
title: "Business description"
order: 10
ekos_generated: true
doc_id: BUS-OVW
purpose: "Purpose, scope, owners, consumers and KPIs of the data product."
owner: "Data Owner"
status: generated
version: 2.95f6e9
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# Business description

## Scope

<!-- ekos:manual id="business-scope" -->
_What is in scope._

**Out of scope:** _What is deliberately not covered._
<!-- /ekos:manual -->

## Source system

The pipeline reads **849 tables** from PostgreSQL (Trino catalog `idempiere`); 1 table(s) are refused because a column has no faithful landing ([details](../source/index.md#refused-tables)).

Business entities, as the source describes them:

| Entity | Description |
|---|---|
| [ADEMPIERE.AD_ATTRIBUTE](../source/data-model/ad/ad_attribute.md) | User Defined Attributes |
| [ADEMPIERE.AD_ATTRIBUTE_VALUE](../source/data-model/ad/ad_attribute_value.md) | Values for user defined attributes |
| [ADEMPIERE.AD_COLUMN](../source/data-model/ad/ad_column.md) | AD Column definition |
| [ADEMPIERE.AD_FIND](../source/data-model/ad/ad_find.md) | Search Window |
| [ADEMPIERE.AD_ISSUE](../source/data-model/ad/ad_issue.md) | Compiere Automatic Issue Reporting |
| [ADEMPIERE.AD_PINSTANCE](../source/data-model/ad/ad_pinstance.md) | Internal Process Table |
| [ADEMPIERE.AD_REGISTRATION](../source/data-model/ad/ad_registration.md) | System Registration (Singeton) |
| [ADEMPIERE.AD_ROLE_ORGACCESS](../source/data-model/ad/ad_role_orgaccess.md) | Base For OrgList |
| [ADEMPIERE.AD_TABLE](../source/data-model/ad/ad_table.md) | AD_Table definition |
| [ADEMPIERE.AD_TREEBAR](../source/data-model/ad/ad_treebar.md) | User Shortcuts |
| [ADEMPIERE.AD_TREENODE](../source/data-model/ad/ad_treenode.md) | Generic TreeNodes |
| [ADEMPIERE.AD_TREENODEBP](../source/data-model/ad/ad_treenodebp.md) | TreeNodes for Business Partners |
| [ADEMPIERE.AD_TREENODECMC](../source/data-model/ad/ad_treenodecmc.md) | Contariner Tree Nodes |
| [ADEMPIERE.AD_TREENODECMM](../source/data-model/ad/ad_treenodecmm.md) | Media Tree Nodes |
| [ADEMPIERE.AD_TREENODECMS](../source/data-model/ad/ad_treenodecms.md) | Container Stage Tree Nodes |
| [ADEMPIERE.AD_TREENODECMT](../source/data-model/ad/ad_treenodecmt.md) | Template Tree Nodes |
| [ADEMPIERE.AD_TREENODEMM](../source/data-model/ad/ad_treenodemm.md) | TreeNodes for Menues |
| [ADEMPIERE.AD_TREENODEPR](../source/data-model/ad/ad_treenodepr.md) | TreeNodes for Products |
| [ADEMPIERE.AD_TREENODEU1](../source/data-model/ad/ad_treenodeu1.md) | User Defined Tree Nodes 3 |
| [ADEMPIERE.AD_TREENODEU2](../source/data-model/ad/ad_treenodeu2.md) | User Defined Tree Nodes 4 |
| [ADEMPIERE.C_ALLOCATIONLINE](../source/data-model/c/c_allocationline.md) | The total of Amount+DiscountAmt+WriteOffAmt is the receivables/payables |
| [ADEMPIERE.C_BANKACCOUNT](../source/data-model/c/c_bankaccount.md) | Own Bank Account |
| [ADEMPIERE.C_BP_BANKACCOUNT](../source/data-model/c/c_bp_bankaccount.md) | Default Payment Info |
| [ADEMPIERE.C_ELEMENT](../source/data-model/c/c_element.md) | Defines the element of an account key |
| [ADEMPIERE.C_ELEMENTVALUE](../source/data-model/c/c_elementvalue.md) | Element Values |
| [ADEMPIERE.C_ORDER](../source/data-model/c/c_order.md) | Sales & Purchase Order |
| [ADEMPIERE.C_PAYMENT](../source/data-model/c/c_payment.md) | The Payment Line |
| [ADEMPIERE.C_PAYMENTBATCH](../source/data-model/c/c_paymentbatch.md) | For Batch Processing (usually payments or direct debit) |
| [ADEMPIERE.C_PAYMENTPROCESSOR](../source/data-model/c/c_paymentprocessor.md) | Process Definition for Payments/Receipts (Check, CC, etc.) |
| [ADEMPIERE.C_PAYSELECTION](../source/data-model/c/c_payselection.md) | Default values for PaySelectionLine |
| [ADEMPIERE.C_REVENUERECOGNITION_PLAN](../source/data-model/c/c_revenuerecognition_plan.md) | Based on on Plan, the GL Journals are generated |
| [ADEMPIERE.C_WITHHOLDING](../source/data-model/c/c_withholding.md) | Withholding Certificate |
| [ADEMPIERE.M_CHANGENOTICE](../source/data-model/m/m_changenotice.md) | Change Notice |
| [ADEMPIERE.M_CHANGEREQUEST](../source/data-model/m/m_changerequest.md) | Change Request |
| [ADEMPIERE.M_DISCOUNTSCHEMA](../source/data-model/m/m_discountschema.md) | Trade Discount |
| [ADEMPIERE.M_INOUT](../source/data-model/m/m_inout.md) | Shipment & Customer Returns, Receipts & Vendor Returns |
| [ADEMPIERE.M_INVENTORY](../source/data-model/m/m_inventory.md) | Physical Incentory |
| [ADEMPIERE.M_MOVEMENT](../source/data-model/m/m_movement.md) | Internal Inventory Movements |
| [ADEMPIERE.M_PRODUCTION](../source/data-model/m/m_production.md) | Receipts & Vendor Returns |
| [ADEMPIERE.M_PRODUCTIONLINE](../source/data-model/m/m_productionline.md) | The actual quantities (BOM = planned) |
| [ADEMPIERE.T_REPORT](../source/tables/adempiere.t_report.md) | Temporary Store for Report Data |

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

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="business-purpose" -->
<!-- Why this data product exists: the decisions it supports and for whom. -->
<!-- /ekos:manual -->
<!-- ekos:manual id="business-source" -->
<!-- What PostgreSQL is used for in the business, and who owns it. -->
<!-- /ekos:manual -->
<!-- ekos:manual id="business-raci" -->
<!-- Data owner, data steward, technical owner, approvers of gold marts (stakeholder + data engineer, RFC 0195). -->
<!-- /ekos:manual -->
<!-- ekos:manual id="business-consumers" -->
<!-- Reports, dashboards, applications and teams that read the gold marts. -->
<!-- /ekos:manual -->
