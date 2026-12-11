---
title: "Glossary"
order: 0
ekos_generated: true
doc_id: BUS-GLOSS
purpose: "Business terms, from the source application model and the target marts, and where each is implemented."
owner: "Data Steward"
status: generated
version: 1.b09a0e
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# Glossary

## Terms of the data product

Business terms, where each is defined and how it is implemented. A term used in a gold mart must resolve to a silver column or a confirmed concept (RFC 0195); unresolved terms are asked back to the author, never guessed.

| Term | Definition | Defined in | Implemented as |
|---|---|---|---|
| **month** (dimension) | month of c_order.dateordered via c_orderline.c_order_id | mart [category_region_sales](../target/gold/marts/category_region_sales.md) | `'C_ORDER.DATEORDERED' truncated to the month, joined via 'C_ORDERLINE.C_ORDER_ID'` |
| **product_category** (dimension) | m_product_category.name via c_orderline.m_product_id, m_product.m_product_category_id | mart [category_region_sales](../target/gold/marts/category_region_sales.md) | `column 'M_PRODUCT_CATEGORY.NAME', joined via 'C_ORDERLINE.M_PRODUCT_ID', 'M_PRODUCT.M_PRODUCT_CATEGORY_ID'` |
| **region** (dimension) | c_region.name via c_orderline.c_bpartner_location_id, c_location.c_region_id | mart [category_region_sales](../target/gold/marts/category_region_sales.md) | `column 'C_REGION.NAME', joined via 'C_ORDERLINE.C_BPARTNER_LOCATION_ID', 'C_LOCATION.C_REGION_ID'` |
| **sales** (measure) | sum of c_orderline.linenetamt | mart [category_region_sales](../target/gold/marts/category_region_sales.md) | `sum over 'C_ORDERLINE.LINENETAMT'` |
| **month** (dimension) | month of c_invoice.dateinvoiced | mart [invoices_by_month](../target/gold/marts/invoices_by_month.md) | `'C_INVOICE.DATEINVOICED' truncated to the month` |
| **invoiced** (measure) | sum of c_invoice.grandtotal | mart [invoices_by_month](../target/gold/marts/invoices_by_month.md) | `sum over 'C_INVOICE.GRANDTOTAL'` |
| **invoices** (measure) | count of c_invoice | mart [invoices_by_month](../target/gold/marts/invoices_by_month.md) | `count of the rows of 'C_INVOICE'` |
| **month** (dimension) | month of C_ORDER.CREATED | mart [orders_per_customer](../target/gold/marts/orders_per_customer.md) | `'C_ORDER.CREATED' truncated to the month` |
| **customer** (dimension) | c_bpartner.name via c_order.c_bpartner_id | mart [orders_per_customer](../target/gold/marts/orders_per_customer.md) | `column 'C_BPARTNER.NAME', joined via 'C_ORDER.C_BPARTNER_ID'` |
| **count_of_c_order_id** (measure) | count of c_order | mart [orders_per_customer](../target/gold/marts/orders_per_customer.md) | `count of the rows of 'C_ORDER'` |
| **month** (dimension) | month of c_order.dateordered | mart [sales_by_month](../target/gold/marts/sales_by_month.md) | `'C_ORDER.DATEORDERED' truncated to the month` |
| **customer** (dimension) | c_bpartner.name via c_order.c_bpartner_id | mart [sales_by_month](../target/gold/marts/sales_by_month.md) | `column 'C_BPARTNER.NAME', joined via 'C_ORDER.C_BPARTNER_ID'` |
| **total** (measure) | sum of c_order.grandtotal | mart [sales_by_month](../target/gold/marts/sales_by_month.md) | `sum over 'C_ORDER.GRANDTOTAL'` |
| **orders** (measure) | count of c_order | mart [sales_by_month](../target/gold/marts/sales_by_month.md) | `count of the rows of 'C_ORDER'` |
| **AD_ATTRIBUTE** (entity) | User Defined Attributes | [ADEMPIERE.AD_ATTRIBUTE](../source/tables/adempiere.ad_attribute.md) |  |
| **AD_ATTRIBUTE_VALUE** (entity) | Values for user defined attributes | [ADEMPIERE.AD_ATTRIBUTE_VALUE](../source/tables/adempiere.ad_attribute_value.md) |  |
| **AD_COLUMN** (entity) | AD Column definition | [ADEMPIERE.AD_COLUMN](../source/tables/adempiere.ad_column.md) |  |
| **AD_FIND** (entity) | Search Window | [ADEMPIERE.AD_FIND](../source/tables/adempiere.ad_find.md) |  |
| **AD_ISSUE** (entity) | Compiere Automatic Issue Reporting | [ADEMPIERE.AD_ISSUE](../source/tables/adempiere.ad_issue.md) |  |
| **AD_PINSTANCE** (entity) | Internal Process Table | [ADEMPIERE.AD_PINSTANCE](../source/tables/adempiere.ad_pinstance.md) |  |
| **AD_REGISTRATION** (entity) | System Registration (Singeton) | [ADEMPIERE.AD_REGISTRATION](../source/tables/adempiere.ad_registration.md) |  |
| **AD_ROLE_ORGACCESS** (entity) | Base For OrgList | [ADEMPIERE.AD_ROLE_ORGACCESS](../source/tables/adempiere.ad_role_orgaccess.md) |  |
| **AD_TABLE** (entity) | AD_Table definition | [ADEMPIERE.AD_TABLE](../source/tables/adempiere.ad_table.md) |  |
| **AD_TREEBAR** (entity) | User Shortcuts | [ADEMPIERE.AD_TREEBAR](../source/tables/adempiere.ad_treebar.md) |  |
| **AD_TREENODE** (entity) | Generic TreeNodes | [ADEMPIERE.AD_TREENODE](../source/tables/adempiere.ad_treenode.md) |  |
| **AD_TREENODEBP** (entity) | TreeNodes for Business Partners | [ADEMPIERE.AD_TREENODEBP](../source/tables/adempiere.ad_treenodebp.md) |  |
| **AD_TREENODECMC** (entity) | Contariner Tree Nodes | [ADEMPIERE.AD_TREENODECMC](../source/tables/adempiere.ad_treenodecmc.md) |  |
| **AD_TREENODECMM** (entity) | Media Tree Nodes | [ADEMPIERE.AD_TREENODECMM](../source/tables/adempiere.ad_treenodecmm.md) |  |
| **AD_TREENODECMS** (entity) | Container Stage Tree Nodes | [ADEMPIERE.AD_TREENODECMS](../source/tables/adempiere.ad_treenodecms.md) |  |
| **AD_TREENODECMT** (entity) | Template Tree Nodes | [ADEMPIERE.AD_TREENODECMT](../source/tables/adempiere.ad_treenodecmt.md) |  |
| **AD_TREENODEMM** (entity) | TreeNodes for Menues | [ADEMPIERE.AD_TREENODEMM](../source/tables/adempiere.ad_treenodemm.md) |  |
| **AD_TREENODEPR** (entity) | TreeNodes for Products | [ADEMPIERE.AD_TREENODEPR](../source/tables/adempiere.ad_treenodepr.md) |  |
| **AD_TREENODEU1** (entity) | User Defined Tree Nodes 3 | [ADEMPIERE.AD_TREENODEU1](../source/tables/adempiere.ad_treenodeu1.md) |  |
| **AD_TREENODEU2** (entity) | User Defined Tree Nodes 4 | [ADEMPIERE.AD_TREENODEU2](../source/tables/adempiere.ad_treenodeu2.md) |  |
| **C_ALLOCATIONLINE** (entity) | The total of Amount+DiscountAmt+WriteOffAmt is the receivables/payables | [ADEMPIERE.C_ALLOCATIONLINE](../source/tables/adempiere.c_allocationline.md) |  |
| **C_BANKACCOUNT** (entity) | Own Bank Account | [ADEMPIERE.C_BANKACCOUNT](../source/tables/adempiere.c_bankaccount.md) |  |
| **C_BP_BANKACCOUNT** (entity) | Default Payment Info | [ADEMPIERE.C_BP_BANKACCOUNT](../source/tables/adempiere.c_bp_bankaccount.md) |  |
| **C_ELEMENT** (entity) | Defines the element of an account key | [ADEMPIERE.C_ELEMENT](../source/tables/adempiere.c_element.md) |  |
| **C_ELEMENTVALUE** (entity) | Element Values | [ADEMPIERE.C_ELEMENTVALUE](../source/tables/adempiere.c_elementvalue.md) |  |
| **C_ORDER** (entity) | Sales & Purchase Order | [ADEMPIERE.C_ORDER](../source/tables/adempiere.c_order.md) |  |
| **C_PAYMENT** (entity) | The Payment Line | [ADEMPIERE.C_PAYMENT](../source/tables/adempiere.c_payment.md) |  |
| **C_PAYMENTBATCH** (entity) | For Batch Processing (usually payments or direct debit) | [ADEMPIERE.C_PAYMENTBATCH](../source/tables/adempiere.c_paymentbatch.md) |  |
| **C_PAYMENTPROCESSOR** (entity) | Process Definition for Payments/Receipts (Check, CC, etc.) | [ADEMPIERE.C_PAYMENTPROCESSOR](../source/tables/adempiere.c_paymentprocessor.md) |  |
| **C_PAYSELECTION** (entity) | Default values for PaySelectionLine | [ADEMPIERE.C_PAYSELECTION](../source/tables/adempiere.c_payselection.md) |  |
| **C_REVENUERECOGNITION_PLAN** (entity) | Based on on Plan, the GL Journals are generated | [ADEMPIERE.C_REVENUERECOGNITION_PLAN](../source/tables/adempiere.c_revenuerecognition_plan.md) |  |
| **C_WITHHOLDING** (entity) | Withholding Certificate | [ADEMPIERE.C_WITHHOLDING](../source/tables/adempiere.c_withholding.md) |  |
| **M_CHANGENOTICE** (entity) | Change Notice | [ADEMPIERE.M_CHANGENOTICE](../source/tables/adempiere.m_changenotice.md) |  |
| **M_CHANGEREQUEST** (entity) | Change Request | [ADEMPIERE.M_CHANGEREQUEST](../source/tables/adempiere.m_changerequest.md) |  |
| **M_DISCOUNTSCHEMA** (entity) | Trade Discount | [ADEMPIERE.M_DISCOUNTSCHEMA](../source/tables/adempiere.m_discountschema.md) |  |
| **M_INOUT** (entity) | Shipment & Customer Returns, Receipts & Vendor Returns | [ADEMPIERE.M_INOUT](../source/tables/adempiere.m_inout.md) |  |
| **M_INVENTORY** (entity) | Physical Incentory | [ADEMPIERE.M_INVENTORY](../source/tables/adempiere.m_inventory.md) |  |
| **M_MOVEMENT** (entity) | Internal Inventory Movements | [ADEMPIERE.M_MOVEMENT](../source/tables/adempiere.m_movement.md) |  |
| **M_PRODUCTION** (entity) | Receipts & Vendor Returns | [ADEMPIERE.M_PRODUCTION](../source/tables/adempiere.m_production.md) |  |
| **M_PRODUCTIONLINE** (entity) | The actual quantities (BOM = planned) | [ADEMPIERE.M_PRODUCTIONLINE](../source/tables/adempiere.m_productionline.md) |  |
| **T_REPORT** (entity) | Temporary Store for Report Data | [ADEMPIERE.T_REPORT](../source/tables/adempiere.t_report.md) |  |

### Additional terms

<!-- ekos:manual id="glossary-extra" -->
_Terms the business uses that are not yet in a mart description._
<!-- /ekos:manual -->

## Terms of the source application

3700 business term(s) from the application model's column names, each with the columns it names and the code that states it.

[#](../source/glossary/other.md) (8) · [A](../source/glossary/a.md) (615) · [B](../source/glossary/b.md) (87) · [C](../source/glossary/c.md) (468) · [D](../source/glossary/d.md) (238) · [E](../source/glossary/e.md) (107) · [F](../source/glossary/f.md) (109) · [G](../source/glossary/g.md) (52) · [H](../source/glossary/h.md) (47) · [I](../source/glossary/i.md) (155) · [J](../source/glossary/j.md) (13) · [K](../source/glossary/k.md) (9) · [L](../source/glossary/l.md) (130) · [M](../source/glossary/m.md) (246) · [N](../source/glossary/n.md) (48) · [O](../source/glossary/o.md) (104) · [P](../source/glossary/p.md) (365) · [Q](../source/glossary/q.md) (41) · [R](../source/glossary/r.md) (244) · [S](../source/glossary/s.md) (256) · [T](../source/glossary/t.md) (155) · [U](../source/glossary/u.md) (88) · [V](../source/glossary/v.md) (42) · [W](../source/glossary/w.md) (60) · [X](../source/glossary/x.md) (4) · [Y](../source/glossary/y.md) (4) · [Z](../source/glossary/z.md) (5)
