---
title: "Scope"
order: 2
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.ec4406
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# Scope

Why each table is, or is not, a core entity of the guide, and which source objects the lakehouse does not load and why.

## Core entities and why

| table | score | why |
|---|---|---|
| [C_INVOICE](../guide/entities/c_invoice.md) | 14.0 | read by the mart(s) gold__invoices_by_month; a document with a lifecycle; the header of line records; 28 table(s) point to it |
| [C_ORDER](../guide/entities/c_order.md) | 14.0 | read by the mart(s) gold__category_region_sales, gold__orders_per_customer, gold__sales_by_month; a document with a lifecycle; the header of line records; 26 table(s) point to it |
| [M_INOUT](../guide/entities/m_inout.md) | 9.0 | a document with a lifecycle; the header of line records; 8 table(s) point to it |
| [M_RMA](../guide/entities/m_rma.md) | 8.8 | a document with a lifecycle; the header of line records; 6 table(s) point to it |
| [GL_JOURNAL](../guide/entities/gl_journal.md) | 8.3 | a document with a lifecycle; the header of line records; 4 table(s) point to it |
| [M_INVENTORY](../guide/entities/m_inventory.md) | 8.3 | a document with a lifecycle; the header of line records; 4 table(s) point to it |
| [C_BPARTNER](../guide/entities/c_bpartner.md) | 8.0 | read by the mart(s) gold__orders_per_customer, gold__sales_by_month; 103 table(s) point to it |
| [C_DEPOSITBATCH](../guide/entities/c_depositbatch.md) | 8.0 | a document with a lifecycle; the header of line records; 3 table(s) point to it |
| [C_ORDERLINE](../guide/entities/c_orderline.md) | 8.0 | read by the mart(s) gold__category_region_sales; 13 table(s) point to it |
| [C_REGION](../guide/entities/c_region.md) | 8.0 | read by the mart(s) gold__category_region_sales; 8 table(s) point to it |
| [DD_ORDER](../guide/entities/dd_order.md) | 8.0 | a document with a lifecycle; the header of line records; 3 table(s) point to it |
| [M_MOVEMENT](../guide/entities/m_movement.md) | 8.0 | a document with a lifecycle; the header of line records; 3 table(s) point to it |
| [M_PRODUCTION](../guide/entities/m_production.md) | 8.0 | a document with a lifecycle; the header of line records; 3 table(s) point to it |
| [M_PRODUCT_CATEGORY](../guide/entities/m_product_category.md) | 8.0 | read by the mart(s) gold__category_region_sales; 15 table(s) point to it |
| [C_BANKSTATEMENT](../guide/entities/c_bankstatement.md) | 7.6 | a document with a lifecycle; the header of line records; 2 table(s) point to it |
| [M_REQUISITION](../guide/entities/m_requisition.md) | 7.6 | a document with a lifecycle; the header of line records; 2 table(s) point to it |
| [C_CASH](../guide/entities/c_cash.md) | 7.0 | a document with a lifecycle; the header of line records; 1 table(s) point to it |
| [C_PAYMENT](../guide/entities/c_payment.md) | 7.0 | a document with a lifecycle; 19 table(s) point to it |
| [S_TIMEEXPENSE](../guide/entities/s_timeexpense.md) | 7.0 | a document with a lifecycle; the header of line records; 1 table(s) point to it |
| [GL_JOURNALBATCH](../guide/entities/gl_journalbatch.md) | 6.8 | a document with a lifecycle; 6 table(s) point to it |
| [C_PROJECTISSUE](../guide/entities/c_projectissue.md) | 6.6 | a document with a lifecycle; 5 table(s) point to it |
| [A_ASSET_ADDITION](../guide/entities/a_asset_addition.md) | 5.6 | a document with a lifecycle; 2 table(s) point to it |
| [C_BANKTRANSFER](../guide/entities/c_banktransfer.md) | 5.6 | a document with a lifecycle; 2 table(s) point to it |
| [A_ASSET_DISPOSED](../guide/entities/a_asset_disposed.md) | 5.0 | a document with a lifecycle; 1 table(s) point to it |
| [A_DEPRECIATION_ENTRY](../guide/entities/a_depreciation_entry.md) | 5.0 | a document with a lifecycle; 1 table(s) point to it |
| [C_ALLOCATIONHDR](../guide/entities/c_allocationhdr.md) | 5.0 | a document with a lifecycle; 1 table(s) point to it |
| [C_PROJECT](../guide/entities/c_project.md) | 5.0 | the header of line records; 49 table(s) point to it |
| [M_INOUTCONFIRM](../guide/entities/m_inoutconfirm.md) | 5.0 | a document with a lifecycle; 1 table(s) point to it |
| [M_MOVEMENTCONFIRM](../guide/entities/m_movementconfirm.md) | 5.0 | a document with a lifecycle; 1 table(s) point to it |
| [PP_PRODUCT_BOM](../guide/entities/pp_product_bom.md) | 5.0 | the header of line records; 9 table(s) point to it |
| [M_DISCOUNTSCHEMA](../guide/entities/m_discountschema.md) | 4.6 | the header of line records; 5 table(s) point to it |
| [M_PROMOTION](../guide/entities/m_promotion.md) | 4.6 | the header of line records; 5 table(s) point to it |
| [A_ASSET_REVAL](../guide/entities/a_asset_reval.md) | 4.0 | a document with a lifecycle |
| [A_ASSET_TRANSFER](../guide/entities/a_asset_transfer.md) | 4.0 | a document with a lifecycle |
| [C_PAYSELECTION](../guide/entities/c_payselection.md) | 4.0 | the header of line records; 3 table(s) point to it |
| [DD_NETWORKDISTRIBUTION](../guide/entities/dd_networkdistribution.md) | 4.0 | the header of line records; 3 table(s) point to it |
| [M_DISTRIBUTIONLIST](../guide/entities/m_distributionlist.md) | 4.0 | the header of line records; 3 table(s) point to it |
| [M_FORECAST](../guide/entities/m_forecast.md) | 4.0 | the header of line records; 3 table(s) point to it |
| [M_PACKAGE](../guide/entities/m_package.md) | 4.0 | the header of line records; 3 table(s) point to it |
| [C_COMMISSION](../guide/entities/c_commission.md) | 3.6 | the header of line records; 2 table(s) point to it |

548 other business table(s) are tier 2 (a reference page each); 284 table(s) of other classes (configuration, logs, translations, transient data) are tier 3. The score adds 5 for a table a mart reads, 4 for a document with a lifecycle, 2 for the header of line records, up to 3 for the tables that point to it and up to 1 for its rows; only business tables (and tables no review has classed yet) are ranked. The whole ranking is `_model/ranking.json`.

## Not in the lakehouse

- **165 view(s)** are not loaded: the lakehouse loads tables, and silver and gold rebuild what a view computes. Among them: `AD_ALLCLIENTS_V`, `AD_ALLROLES_V`, `AD_ALLUSERROLES_V`, `AD_ALLUSERS_V`, `AD_CHANGELOG_V`, `AD_FIELD_V` and 159 more.
- **55 table(s)** are out of scope by the scope review.
- **26 table(s)** in scope are not in the extraction plan (the plan refused them or they came after it): `AD_ARCHIVE_BLOB`, `AD_ATTACHMENTFILE`, `AD_ATTACHMENT_ENTRY`, `AD_IMAGE_BLOB`, `AD_PASSWORDRESETTOKEN`, `AD_REQUIREDPLUGIN` and 20 more. The pipeline's [source overview](../source/index.md) says why a table was refused.
