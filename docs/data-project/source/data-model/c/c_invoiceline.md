---
title: "C_INVOICELINE"
order: 97
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.4e1450
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# C_INVOICELINE

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_InvoiceLine`, access level 1 - Org.

## Columns

51 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `c_invoiceline_id` | Invoice Line | numeric(10,0) | PK | yes |  | Invoice Detail Line |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) | → [AD_ORG](../../../source/data-model/ad/ad_org.md) | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `c_invoice_id` | Invoice | numeric(10,0) | → [C_INVOICE](../../../source/data-model/c/c_invoice.md) | yes |  | Invoice Identifier |
| `c_orderline_id` | Sales Order Line | numeric(10,0) | → [C_ORDERLINE](../../../source/data-model/c/c_orderline.md) |  |  | Sales Order Line |
| `m_inoutline_id` | Shipment/Receipt Line | numeric(10,0) | → [M_INOUTLINE](../../../source/data-model/m/m_inoutline.md) |  |  | Line on Shipment or Receipt document |
| `line` | Line No | numeric(10,0) |  | yes |  | Unique line for this document |
| `description` | Description | character varying(255) |  |  |  | Optional short description of the record |
| `m_product_id` | Product | numeric(10,0) | → [M_PRODUCT](../../../source/data-model/m/m_product.md) |  |  | Product, Service, Item |
| `qtyinvoiced` | Quantity Invoiced | numeric |  | yes |  | Invoiced Quantity; default `0` |
| `pricelist` | List Price | numeric |  | yes |  | List Price; default `0` |
| `priceactual` | Unit Price | numeric |  | yes |  | Actual Price; default `0` |
| `pricelimit` | Limit Price | numeric |  | yes |  | Lowest price for a product; default `0` |
| `linenetamt` | Line Amount | numeric |  | yes |  | Line Extended Amount (Quantity * Actual Price) without Freight and Charges; default `0` |
| `c_charge_id` | Charge | numeric(10,0) | → [C_CHARGE](../../../source/data-model/c/c_charge.md) |  |  | Additional document charges |
| `c_uom_id` | UOM | numeric(10,0) | → [C_UOM](../../../source/data-model/c/c_uom.md) |  |  | Unit of Measure |
| `c_tax_id` | Tax | numeric(10,0) | → [C_TAX](../../../source/data-model/c/c_tax.md) |  |  | Tax identifier |
| `s_resourceassignment_id` | Resource Assignment | numeric(10,0) | → [S_RESOURCEASSIGNMENT](../../../source/data-model/s/s_resourceassignment.md) |  |  | Resource Assignment |
| `a_asset_id` | Asset | numeric(10,0) | → [A_ASSET](../../../source/data-model/a/a_asset.md) |  |  | Asset used internally or by customers |
| `taxamt` | Tax Amount | numeric |  |  |  | Tax Amount for a document; default `0` |
| `m_attributesetinstance_id` | Attribute Set Instance | numeric(10,0) | → [M_ATTRIBUTESETINSTANCE](../../../source/data-model/m/m_attributesetinstance.md) |  |  | Product Attribute Set Instance; default `0` |
| `isdescription` | Description Only | character(1) |  | yes | `Y` yes, `N` no | if true, the line is just description and no transaction; default `'N'::bpchar` |
| `isprinted` | Printed | character(1) |  | yes | `Y` yes, `N` no | Indicates if this document / line is printed; default `'Y'::bpchar` |
| `linetotalamt` | Line Total | numeric |  |  |  | Total line amount incl. Tax; default `0` |
| `ref_invoiceline_id` | Referenced Invoice Line | numeric(10,0) | → [C_INVOICELINE](../../../source/data-model/c/c_invoiceline.md) |  |  | Referenced Invoice Line |
| `processed` | Processed | character(1) |  | yes | `Y` yes, `N` no | The document has been processed; default `'N'::bpchar` |
| `qtyentered` | Quantity | numeric |  | yes |  | The Quantity Entered is based on the selected UoM |
| `priceentered` | Price | numeric |  | yes |  | Price Entered - the price based on the selected/base UoM |
| `c_project_id` | Project | numeric(10,0) | → [C_PROJECT](../../../source/data-model/c/c_project.md) |  |  | Financial Project |
| `c_projectphase_id` | Project Phase | numeric(10,0) | → [C_PROJECTPHASE](../../../source/data-model/c/c_projectphase.md) |  |  | Phase of a Project |
| `c_projecttask_id` | Project Task | numeric(10,0) | → [C_PROJECTTASK](../../../source/data-model/c/c_projecttask.md) |  |  | Actual Project Task in a Phase |
| `rrstartdate` | Revenue Recognition Start | timestamp without time zone |  |  |  | Revenue Recognition Start Date |
| `rramt` | Revenue Recognition Amt | numeric |  |  |  | Revenue Recognition Amount |
| `c_campaign_id` | Campaign | numeric(10,0) | → [C_CAMPAIGN](../../../source/data-model/c/c_campaign.md) |  |  | Marketing Campaign |
| `c_activity_id` | Activity | numeric(10,0) | → [C_ACTIVITY](../../../source/data-model/c/c_activity.md) |  |  | Business Activity |
| `user1_id` | User Element List 1 | numeric(10,0) | → [C_ELEMENTVALUE](../../../source/data-model/c/c_elementvalue.md) |  |  | User defined list element #1 |
| `user2_id` | User Element List 2 | numeric(10,0) | → [C_ELEMENTVALUE](../../../source/data-model/c/c_elementvalue.md) (code) |  |  | User defined list element #2 |
| `ad_orgtrx_id` | Trx Organization | numeric(10,0) |  |  |  | Performing or initiating organization |
| `m_rmaline_id` | RMA Line | numeric(10,0) | → [M_RMALINE](../../../source/data-model/m/m_rmaline.md) |  |  | Return Material Authorization Line |
| `a_createasset` | Create Asset | character(1) |  |  | `Y` yes, `N` no | Create Asset; default `'N'::bpchar` |
| `a_processed` | Processed | character(1) |  |  | `Y` yes, `N` no | Processed; default `'N'::bpchar` |
| `a_capvsexp` | Capital/Expense | character varying(3) |  |  | `Cap` Capital, `Exp` Expense | Capital/Expense |
| `a_asset_group_id` | Asset Group | numeric(10,0) | → [A_ASSET_GROUP](../../../source/data-model/a/a_asset_group.md) |  |  | Group of Assets |
| `c_invoiceline_uu` | C_InvoiceLine_UU | character varying(36) |  |  |  | C_InvoiceLine_UU; default `NULL::character varying` |
| `isfixedassetinvoice` | Is Fixed Asset Invoice | character(1) |  |  | `Y` yes, `N` no | Is Fixed Asset Invoice |
| `c_1099box_id` | 1099 Box | numeric(10,0) | → [C_1099BOX](../../../source/data-model/c/c_1099box.md) |  |  | 1099 Box; default `NULL::numeric` |

## Check constraints

| name | expression |
|---|---|
| `c_invoiceline.c_invoiceline_a_createasset_check` | `a_createasset = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_invoiceline.c_invoiceline_a_processed_check` | `a_processed = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_invoiceline.c_invoiceline_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_invoiceline.c_invoiceline_isfixedassetinvoice_check` | `isfixedassetinvoice = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_ORG](../../../source/data-model/ad/ad_org.md) | c_invoiceline.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [A_ASSET](../../../source/data-model/a/a_asset.md) | c_invoiceline.a_asset_id → a_asset.a_asset_id | NO ACTION |
| [A_ASSET_GROUP](../../../source/data-model/a/a_asset_group.md) | c_invoiceline.a_asset_group_id → a_asset_group.a_asset_group_id | NO ACTION |
| [C_1099BOX](../../../source/data-model/c/c_1099box.md) | c_invoiceline.c_1099box_id → c_1099box.c_1099box_id | NO ACTION |
| [C_ACTIVITY](../../../source/data-model/c/c_activity.md) | c_invoiceline.c_activity_id → c_activity.c_activity_id | NO ACTION |
| [C_CAMPAIGN](../../../source/data-model/c/c_campaign.md) | c_invoiceline.c_campaign_id → c_campaign.c_campaign_id | NO ACTION |
| [C_CHARGE](../../../source/data-model/c/c_charge.md) | c_invoiceline.c_charge_id → c_charge.c_charge_id | NO ACTION |
| [C_ELEMENTVALUE](../../../source/data-model/c/c_elementvalue.md) | c_invoiceline.user1_id → c_elementvalue.c_elementvalue_id | NO ACTION |
| [C_INVOICE](../../../source/data-model/c/c_invoice.md) | c_invoiceline.c_invoice_id → c_invoice.c_invoice_id | CASCADE |
| [C_INVOICELINE](../../../source/data-model/c/c_invoiceline.md) | c_invoiceline.ref_invoiceline_id → c_invoiceline.c_invoiceline_id | NO ACTION |
| [C_ORDERLINE](../../../source/data-model/c/c_orderline.md) | c_invoiceline.c_orderline_id → c_orderline.c_orderline_id | NO ACTION |
| [C_PROJECT](../../../source/data-model/c/c_project.md) | c_invoiceline.c_project_id → c_project.c_project_id | NO ACTION |
| [C_PROJECTPHASE](../../../source/data-model/c/c_projectphase.md) | c_invoiceline.c_projectphase_id → c_projectphase.c_projectphase_id | SET NULL |
| [C_PROJECTTASK](../../../source/data-model/c/c_projecttask.md) | c_invoiceline.c_projecttask_id → c_projecttask.c_projecttask_id | SET NULL |
| [C_TAX](../../../source/data-model/c/c_tax.md) | c_invoiceline.c_tax_id → c_tax.c_tax_id | NO ACTION |
| [C_UOM](../../../source/data-model/c/c_uom.md) | c_invoiceline.c_uom_id → c_uom.c_uom_id | NO ACTION |
| [M_ATTRIBUTESETINSTANCE](../../../source/data-model/m/m_attributesetinstance.md) | c_invoiceline.m_attributesetinstance_id → m_attributesetinstance.m_attributesetinstance_id | NO ACTION |
| [M_INOUTLINE](../../../source/data-model/m/m_inoutline.md) | c_invoiceline.m_inoutline_id → m_inoutline.m_inoutline_id | NO ACTION |
| [M_PRODUCT](../../../source/data-model/m/m_product.md) | c_invoiceline.m_product_id → m_product.m_product_id | NO ACTION |
| [M_RMALINE](../../../source/data-model/m/m_rmaline.md) | c_invoiceline.m_rmaline_id → m_rmaline.m_rmaline_id | NO ACTION |
| [S_RESOURCEASSIGNMENT](../../../source/data-model/s/s_resourceassignment.md) | c_invoiceline.s_resourceassignment_id → s_resourceassignment.s_resourceassignment_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [A_ASSET_ADDITION](../../../source/data-model/a/a_asset_addition.md) | a_asset_addition.c_invoiceline_id → c_invoiceline.c_invoiceline_id | NO ACTION |
| [A_ASSET_DISPOSED](../../../source/data-model/a/a_asset_disposed.md) | a_asset_disposed.c_invoiceline_id → c_invoiceline.c_invoiceline_id | NO ACTION |
| [A_ASSET_RETIREMENT](../../../source/data-model/a/a_asset_retirement.md) | a_asset_retirement.c_invoiceline_id → c_invoiceline.c_invoiceline_id | NO ACTION |
| [C_COMMISSIONDETAIL](../../../source/data-model/c/c_commissiondetail.md) | c_commissiondetail.c_invoiceline_id → c_invoiceline.c_invoiceline_id | NO ACTION |
| [C_INVOICEBATCHLINE](../../../source/data-model/c/c_invoicebatchline.md) | c_invoicebatchline.c_invoiceline_id → c_invoiceline.c_invoiceline_id | NO ACTION |
| [C_INVOICELINE](../../../source/data-model/c/c_invoiceline.md) | c_invoiceline.ref_invoiceline_id → c_invoiceline.c_invoiceline_id | NO ACTION |
| [C_LANDEDCOST](../../../source/data-model/c/c_landedcost.md) | c_landedcost.c_invoiceline_id → c_invoiceline.c_invoiceline_id | CASCADE |
| [C_LANDEDCOSTALLOCATION](../../../source/data-model/c/c_landedcostallocation.md) | c_landedcostallocation.c_invoiceline_id → c_invoiceline.c_invoiceline_id | NO ACTION |
| [C_REVENUERECOGNITION_PLAN](../../../source/data-model/c/c_revenuerecognition_plan.md) | c_revenuerecognition_plan.c_invoiceline_id → c_invoiceline.c_invoiceline_id | NO ACTION |
| [C_TAXDECLARATIONLINE](../../../source/data-model/c/c_taxdeclarationline.md) | c_taxdeclarationline.c_invoiceline_id → c_invoiceline.c_invoiceline_id | NO ACTION |
| `I_INVOICE` | i_invoice.c_invoiceline_id → c_invoiceline.c_invoiceline_id | SET NULL |
| [M_COSTDETAIL](../../../source/data-model/m/m_costdetail.md) | m_costdetail.c_invoiceline_id → c_invoiceline.c_invoiceline_id | NO ACTION |
| [M_INOUTLINECONFIRM](../../../source/data-model/m/m_inoutlineconfirm.md) | m_inoutlineconfirm.c_invoiceline_id → c_invoiceline.c_invoiceline_id | NO ACTION |
| [M_MATCHINV](../../../source/data-model/m/m_matchinv.md) | m_matchinv.c_invoiceline_id → c_invoiceline.c_invoiceline_id | NO ACTION |
| [M_MATCHPO](../../../source/data-model/m/m_matchpo.md) | m_matchpo.c_invoiceline_id → c_invoiceline.c_invoiceline_id | NO ACTION |
| [S_TIMEEXPENSELINE](../../../source/data-model/s/s_timeexpenseline.md) | s_timeexpenseline.c_invoiceline_id → c_invoiceline.c_invoiceline_id | NO ACTION |

```mermaid
erDiagram
  AD_ORG ||--o{ C_INVOICELINE : ""
  A_ASSET ||--o{ C_INVOICELINE : ""
  A_ASSET_GROUP ||--o{ C_INVOICELINE : ""
  C_1099BOX ||--o{ C_INVOICELINE : ""
  C_ACTIVITY ||--o{ C_INVOICELINE : ""
  C_CAMPAIGN ||--o{ C_INVOICELINE : ""
  C_CHARGE ||--o{ C_INVOICELINE : ""
  C_ELEMENTVALUE ||--o{ C_INVOICELINE : ""
  C_INVOICE ||--o{ C_INVOICELINE : ""
  C_INVOICELINE ||--o{ A_ASSET_ADDITION : ""
  C_INVOICELINE ||--o{ A_ASSET_DISPOSED : ""
  C_INVOICELINE ||--o{ A_ASSET_RETIREMENT : ""
  C_INVOICELINE ||--o{ C_COMMISSIONDETAIL : ""
  C_INVOICELINE ||--o{ C_INVOICEBATCHLINE : ""
  C_INVOICELINE ||--o{ C_INVOICELINE : ""
  C_INVOICELINE ||--o{ C_LANDEDCOST : ""
  C_INVOICELINE ||--o{ C_LANDEDCOSTALLOCATION : ""
  C_INVOICELINE ||--o{ C_REVENUERECOGNITION_PLAN : ""
  C_INVOICELINE ||--o{ C_TAXDECLARATIONLINE : ""
  C_INVOICELINE ||--o{ I_INVOICE : ""
  C_INVOICELINE ||--o{ M_COSTDETAIL : ""
  C_INVOICELINE ||--o{ M_INOUTLINECONFIRM : ""
  C_ORDERLINE ||--o{ C_INVOICELINE : ""
  C_PROJECT ||--o{ C_INVOICELINE : ""
  C_PROJECTPHASE ||--o{ C_INVOICELINE : ""
  C_PROJECTTASK ||--o{ C_INVOICELINE : ""
  C_TAX ||--o{ C_INVOICELINE : ""
  C_UOM ||--o{ C_INVOICELINE : ""
  M_ATTRIBUTESETINSTANCE ||--o{ C_INVOICELINE : ""
  M_INOUTLINE ||--o{ C_INVOICELINE : ""
```

6 more neighbour(s) not drawn.

## Codes

The values the application's code names for 1 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `A_CAPVSEXP` | `Cap` | Capital |
| `A_CAPVSEXP` | `Exp` | Expense |

## How it changes

- updates: **raw_sql_skips_updated**
- deletes: **deleted_by_cascade**
- change log: **unknown**
- evidence: 4 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared |
|---|---|---|
| component | `org.adempiere.base` | read, update |
| component | `org.adempiere.base.callout` | read |
| component | `org.adempiere.base.process` | read |
| component | `org.adempiere.ui` | read |
| routine | [asu_get1099bucket](../../../source/logic/asu_get1099bucket.md) | read |
| routine | `c_invoice_candidate_v` | read |
| routine | `c_invoice_createfrom_v` | read |
| routine | `c_invoice_linetax_v` | read |
| routine | `c_invoice_linetax_vt` | read |
| routine | `c_invoiceline_v` | read |
| routine | [get1099bucket](../../../source/logic/get1099bucket.md) | read |
| routine | [invoiceDiscount](../../../source/logic/invoicediscount.md) | read |
| routine | `m_inout_createfrom_v` | read |
| routine | `rv_c_invoiceline` | read |
| routine | `rv_commissionrundetail` | read |

## Schema history

73 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2025-04-21T11:45 | iD13 | `add_column` | C_Employee_ID | IDEMPIERE-5598 |
| 2025-04-21T11:45 | iD13 | `add_constraint` |  | IDEMPIERE-5598 |
| 2025-04-21T11:45 | iD13 | `add_constraint` |  | IDEMPIERE-5598 |
| 2025-04-21T11:45 | iD13 | `add_column` | C_Employee_ID | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_column` | C_Department_ID | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_constraint` |  | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_constraint` |  | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_column` | C_CostCenter_ID | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_column` | C_Department_ID | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_constraint` |  | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_column` | C_CostCenter_ID | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_constraint` |  | IDEMPIERE-5598 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `model_column_missing` | `columns.C_CostCenter_ID` | unexplained |
| `model_column_missing` | `columns.C_Department_ID` | unexplained |
| `model_column_missing` | `columns.C_Employee_ID` | unexplained |
| `mandatory_but_nullable` | `columns.C_Tax_ID.nullable` | unexplained |
| `mandatory_but_nullable` | `columns.M_AttributeSetInstance_ID.nullable` | unexplained |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.c_invoiceline.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
