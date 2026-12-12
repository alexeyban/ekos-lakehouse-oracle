---
title: "C_ORDERLINE"
order: 114
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.c5d9f7
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# C_ORDERLINE

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_OrderLine`, access level 1 - Org.

## Columns

59 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | notes |
|---|---|---|---|---|---|
| `c_orderline_id` | Sales Order Line | numeric(10,0) | PK | yes | Sales Order Line |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) | → [AD_ORG](../../../source/data-model/ad/ad_org.md) | yes | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes | User who updated this records |
| `c_order_id` | Order | numeric(10,0) | → [C_ORDER](../../../source/data-model/c/c_order.md) | yes | Order |
| `line` | Line No | numeric(10,0) |  | yes | Unique line for this document |
| `c_bpartner_id` | Business Partner | numeric(10,0) | → [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) |  | Identifies a Business Partner |
| `c_bpartner_location_id` | Partner Location | numeric(10,0) | → [C_BPARTNER_LOCATION](../../../source/data-model/c/c_bpartner_location.md) |  | Identifies the (ship to) address for this Business Partner |
| `dateordered` | Date Ordered | timestamp without time zone |  | yes | Date of Order |
| `datepromised` | Date Promised | timestamp without time zone |  |  | Date Order was promised |
| `datedelivered` | Date Delivered | timestamp without time zone |  |  | Date when the product was delivered |
| `dateinvoiced` | Date Invoiced | timestamp without time zone |  |  | Date printed on Invoice |
| `description` | Description | character varying(255) |  |  | Optional short description of the record |
| `m_product_id` | Product | numeric(10,0) | → [M_PRODUCT](../../../source/data-model/m/m_product.md) |  | Product, Service, Item |
| `m_warehouse_id` | Warehouse | numeric(10,0) | → [M_WAREHOUSE](../../../source/data-model/m/m_warehouse.md) | yes | Storage Warehouse and Service Point |
| `c_uom_id` | UOM | numeric(10,0) | → [C_UOM](../../../source/data-model/c/c_uom.md) | yes | Unit of Measure |
| `qtyordered` | Ordered Quantity | numeric |  | yes | Ordered Quantity; default `0` |
| `qtyreserved` | Reserved Quantity | numeric |  | yes | Reserved Quantity; default `0` |
| `qtydelivered` | Delivered Quantity | numeric |  | yes | Delivered Quantity; default `0` |
| `qtyinvoiced` | Quantity Invoiced | numeric |  | yes | Invoiced Quantity; default `0` |
| `m_shipper_id` | Shipper | numeric(10,0) | → [M_SHIPPER](../../../source/data-model/m/m_shipper.md) |  | Method or manner of product delivery |
| `c_currency_id` | Currency | numeric(10,0) | → [C_CURRENCY](../../../source/data-model/c/c_currency.md) | yes | The Currency for this record |
| `pricelist` | List Price | numeric |  | yes | List Price; default `0` |
| `priceactual` | Unit Price | numeric |  | yes | Actual Price; default `0` |
| `pricelimit` | Limit Price | numeric |  | yes | Lowest price for a product; default `0` |
| `linenetamt` | Line Amount | numeric |  | yes | Line Extended Amount (Quantity * Actual Price) without Freight and Charges; default `0` |
| `discount` | Discount % | numeric |  |  | Discount in percent |
| `freightamt` | Freight Amount | numeric |  | yes | Freight Amount; default `0` |
| `c_charge_id` | Charge | numeric(10,0) | → [C_CHARGE](../../../source/data-model/c/c_charge.md) |  | Additional document charges |
| `c_tax_id` | Tax | numeric(10,0) | → [C_TAX](../../../source/data-model/c/c_tax.md) | yes | Tax identifier |
| `s_resourceassignment_id` | Resource Assignment | numeric(10,0) | → [S_RESOURCEASSIGNMENT](../../../source/data-model/s/s_resourceassignment.md) |  | Resource Assignment |
| `ref_orderline_id` | Referenced Order Line | numeric(10,0) | → [C_ORDERLINE](../../../source/data-model/c/c_orderline.md) |  | Reference to corresponding Sales/Purchase Order |
| `m_attributesetinstance_id` | Attribute Set Instance | numeric(10,0) | → [M_ATTRIBUTESETINSTANCE](../../../source/data-model/m/m_attributesetinstance.md) |  | Product Attribute Set Instance; default `0` |
| `isdescription` | Description Only | character(1) |  | yes | if true, the line is just description and no transaction; default `'N'::bpchar` |
| `processed` | Processed | character(1) |  | yes | The document has been processed; default `'N'::bpchar` |
| `qtyentered` | Quantity | numeric |  | yes | The Quantity Entered is based on the selected UoM |
| `priceentered` | Price | numeric |  | yes | Price Entered - the price based on the selected/base UoM |
| `c_project_id` | Project | numeric(10,0) | → [C_PROJECT](../../../source/data-model/c/c_project.md) |  | Financial Project |
| `pricecost` | Cost Price | numeric |  |  | Price per Unit of Measure including all indirect costs (Freight, etc.) |
| `qtylostsales` | Lost Sales Qty | numeric |  | yes | Quantity of potential sales; default `0` |
| `c_projectphase_id` | Project Phase | numeric(10,0) | → [C_PROJECTPHASE](../../../source/data-model/c/c_projectphase.md) |  | Phase of a Project |
| `c_projecttask_id` | Project Task | numeric(10,0) | → [C_PROJECTTASK](../../../source/data-model/c/c_projecttask.md) |  | Actual Project Task in a Phase |
| `rrstartdate` | Revenue Recognition Start | timestamp without time zone |  |  | Revenue Recognition Start Date |
| `rramt` | Revenue Recognition Amt | numeric |  |  | Revenue Recognition Amount |
| `c_campaign_id` | Campaign | numeric(10,0) | → [C_CAMPAIGN](../../../source/data-model/c/c_campaign.md) |  | Marketing Campaign |
| `c_activity_id` | Activity | numeric(10,0) | → [C_ACTIVITY](../../../source/data-model/c/c_activity.md) |  | Business Activity |
| `user1_id` | User Element List 1 | numeric(10,0) | → [C_ELEMENTVALUE](../../../source/data-model/c/c_elementvalue.md) |  | User defined list element #1 |
| `user2_id` | User Element List 2 | numeric(10,0) | → [C_ELEMENTVALUE](../../../source/data-model/c/c_elementvalue.md) (code) |  | User defined list element #2 |
| `ad_orgtrx_id` | Trx Organization | numeric(10,0) |  |  | Performing or initiating organization |
| `link_orderline_id` | Linked Order Line | numeric(10,0) | → [C_ORDERLINE](../../../source/data-model/c/c_orderline.md) (code) |  | This field links a sales order line to the purchase order line that is generated from it. |
| `pp_cost_collector_id` | Manufacturing Cost Collector | numeric(10,0) | → [PP_COST_COLLECTOR](../../../source/data-model/pp/pp_cost_collector.md) |  | Manufacturing Cost Collector |
| `m_promotion_id` |  | numeric(10,0) | → [M_PROMOTION](../../../source/data-model/m/m_promotion.md) |  |  |
| `c_orderline_uu` | C_OrderLine_UU | character varying(36) |  |  | C_OrderLine_UU; default `NULL::character varying` |
| `createshipment` | Create Shipment | character(1) |  |  | Create Shipment; default `'N'::bpchar` |
| `createproduction` | Create Production | character(1) |  |  | Create Production; default `'N'::bpchar` |

values is given for 3 of 59 rows only: `isactive` (`Y` yes, `N` no); `isdescription` (`Y` yes, `N` no); `processed` (`Y` yes, `N` no).

## Check constraints

| name | expression |
|---|---|
| `c_orderline.c_orderline_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_ORG](../../../source/data-model/ad/ad_org.md) | c_orderline.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [C_ACTIVITY](../../../source/data-model/c/c_activity.md) | c_orderline.c_activity_id → c_activity.c_activity_id | NO ACTION |
| [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) | c_orderline.c_bpartner_id → c_bpartner.c_bpartner_id | NO ACTION |
| [C_BPARTNER_LOCATION](../../../source/data-model/c/c_bpartner_location.md) | c_orderline.c_bpartner_location_id → c_bpartner_location.c_bpartner_location_id | NO ACTION |
| [C_CAMPAIGN](../../../source/data-model/c/c_campaign.md) | c_orderline.c_campaign_id → c_campaign.c_campaign_id | NO ACTION |
| [C_CHARGE](../../../source/data-model/c/c_charge.md) | c_orderline.c_charge_id → c_charge.c_charge_id | NO ACTION |
| [C_CURRENCY](../../../source/data-model/c/c_currency.md) | c_orderline.c_currency_id → c_currency.c_currency_id | NO ACTION |
| [C_ELEMENTVALUE](../../../source/data-model/c/c_elementvalue.md) | c_orderline.user1_id → c_elementvalue.c_elementvalue_id | NO ACTION |
| [C_ORDER](../../../source/data-model/c/c_order.md) | c_orderline.c_order_id → c_order.c_order_id | NO ACTION |
| [C_ORDERLINE](../../../source/data-model/c/c_orderline.md) | c_orderline.ref_orderline_id → c_orderline.c_orderline_id | NO ACTION |
| [C_PROJECT](../../../source/data-model/c/c_project.md) | c_orderline.c_project_id → c_project.c_project_id | NO ACTION |
| [C_PROJECTPHASE](../../../source/data-model/c/c_projectphase.md) | c_orderline.c_projectphase_id → c_projectphase.c_projectphase_id | SET NULL |
| [C_PROJECTTASK](../../../source/data-model/c/c_projecttask.md) | c_orderline.c_projecttask_id → c_projecttask.c_projecttask_id | SET NULL |
| [C_TAX](../../../source/data-model/c/c_tax.md) | c_orderline.c_tax_id → c_tax.c_tax_id | NO ACTION |
| [C_UOM](../../../source/data-model/c/c_uom.md) | c_orderline.c_uom_id → c_uom.c_uom_id | NO ACTION |
| [M_ATTRIBUTESETINSTANCE](../../../source/data-model/m/m_attributesetinstance.md) | c_orderline.m_attributesetinstance_id → m_attributesetinstance.m_attributesetinstance_id | NO ACTION |
| [M_PRODUCT](../../../source/data-model/m/m_product.md) | c_orderline.m_product_id → m_product.m_product_id | NO ACTION |
| [M_PROMOTION](../../../source/data-model/m/m_promotion.md) | c_orderline.m_promotion_id → m_promotion.m_promotion_id | NO ACTION |
| [M_SHIPPER](../../../source/data-model/m/m_shipper.md) | c_orderline.m_shipper_id → m_shipper.m_shipper_id | NO ACTION |
| [M_WAREHOUSE](../../../source/data-model/m/m_warehouse.md) | c_orderline.m_warehouse_id → m_warehouse.m_warehouse_id | NO ACTION |
| [PP_COST_COLLECTOR](../../../source/data-model/pp/pp_cost_collector.md) | c_orderline.pp_cost_collector_id → pp_cost_collector.pp_cost_collector_id | NO ACTION |
| [S_RESOURCEASSIGNMENT](../../../source/data-model/s/s_resourceassignment.md) | c_orderline.s_resourceassignment_id → s_resourceassignment.s_resourceassignment_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [C_COMMISSIONDETAIL](../../../source/data-model/c/c_commissiondetail.md) | c_commissiondetail.c_orderline_id → c_orderline.c_orderline_id | NO ACTION |
| [C_INVOICELINE](../../../source/data-model/c/c_invoiceline.md) | c_invoiceline.c_orderline_id → c_orderline.c_orderline_id | NO ACTION |
| [C_ORDERLANDEDCOSTALLOCATION](../../../source/data-model/c/c_orderlandedcostallocation.md) | c_orderlandedcostallocation.c_orderline_id → c_orderline.c_orderline_id | NO ACTION |
| [C_ORDERLINE](../../../source/data-model/c/c_orderline.md) | c_orderline.ref_orderline_id → c_orderline.c_orderline_id | NO ACTION |
| `I_ORDER` | i_order.c_orderline_id → c_orderline.c_orderline_id | SET NULL |
| [M_COSTDETAIL](../../../source/data-model/m/m_costdetail.md) | m_costdetail.c_orderline_id → c_orderline.c_orderline_id | NO ACTION |
| [M_DEMANDDETAIL](../../../source/data-model/m/m_demanddetail.md) | m_demanddetail.c_orderline_id → c_orderline.c_orderline_id | CASCADE |
| [M_INOUTLINE](../../../source/data-model/m/m_inoutline.md) | m_inoutline.c_orderline_id → c_orderline.c_orderline_id | NO ACTION |
| [M_MATCHPO](../../../source/data-model/m/m_matchpo.md) | m_matchpo.c_orderline_id → c_orderline.c_orderline_id | NO ACTION |
| [M_PRODUCTION](../../../source/data-model/m/m_production.md) | m_production.c_orderline_id → c_orderline.c_orderline_id | NO ACTION |
| [M_REQUISITIONLINE](../../../source/data-model/m/m_requisitionline.md) | m_requisitionline.c_orderline_id → c_orderline.c_orderline_id | NO ACTION |
| [PP_MRP](../../../source/data-model/pp/pp_mrp.md) | pp_mrp.c_orderline_id → c_orderline.c_orderline_id | NO ACTION |
| [PP_ORDER](../../../source/data-model/pp/pp_order.md) | pp_order.c_orderline_id → c_orderline.c_orderline_id | NO ACTION |
| [S_TIMEEXPENSELINE](../../../source/data-model/s/s_timeexpenseline.md) | s_timeexpenseline.c_orderline_id → c_orderline.c_orderline_id | NO ACTION |

```mermaid
erDiagram
  AD_ORG ||--o{ C_ORDERLINE : ""
  C_ACTIVITY ||--o{ C_ORDERLINE : ""
  C_BPARTNER ||--o{ C_ORDERLINE : ""
  C_BPARTNER_LOCATION ||--o{ C_ORDERLINE : ""
  C_CAMPAIGN ||--o{ C_ORDERLINE : ""
  C_CHARGE ||--o{ C_ORDERLINE : ""
  C_CURRENCY ||--o{ C_ORDERLINE : ""
  C_ELEMENTVALUE ||--o{ C_ORDERLINE : ""
  C_ORDER ||--o{ C_ORDERLINE : ""
  C_ORDERLINE ||--o{ C_COMMISSIONDETAIL : ""
  C_ORDERLINE ||--o{ C_INVOICELINE : ""
  C_ORDERLINE ||--o{ C_ORDERLANDEDCOSTALLOCATION : ""
  C_ORDERLINE ||--o{ C_ORDERLINE : ""
  C_ORDERLINE ||--o{ I_ORDER : ""
  C_ORDERLINE ||--o{ M_COSTDETAIL : ""
  C_ORDERLINE ||--o{ M_DEMANDDETAIL : ""
  C_ORDERLINE ||--o{ M_INOUTLINE : ""
  C_ORDERLINE ||--o{ M_MATCHPO : ""
  C_ORDERLINE ||--o{ M_PRODUCTION : ""
  C_ORDERLINE ||--o{ M_REQUISITIONLINE : ""
  C_PROJECT ||--o{ C_ORDERLINE : ""
  C_PROJECTPHASE ||--o{ C_ORDERLINE : ""
  C_PROJECTTASK ||--o{ C_ORDERLINE : ""
  C_TAX ||--o{ C_ORDERLINE : ""
  C_UOM ||--o{ C_ORDERLINE : ""
  M_ATTRIBUTESETINSTANCE ||--o{ C_ORDERLINE : ""
  M_PRODUCT ||--o{ C_ORDERLINE : ""
  M_PROMOTION ||--o{ C_ORDERLINE : ""
  M_SHIPPER ||--o{ C_ORDERLINE : ""
  M_WAREHOUSE ||--o{ C_ORDERLINE : ""
```

5 more neighbour(s) not drawn.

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
| component | `org.adempiere.base.process` | read |
| component | `org.adempiere.ui` | read |
| component | `org.adempiere.ui.zk` | read |
| routine | `M_INOUT_CANDIDATE_V` | read |
| routine | `c_invoice_candidate_v` | read |
| routine | `c_invoice_createfrom_v` | read |
| routine | `c_order_linetax_v` | read |
| routine | `c_order_linetax_vt` | read |
| routine | `m_inout_candidate_v` | read |
| routine | `m_inout_createfrom_v` | read |
| routine | `m_inout_line_v` | read |
| routine | `m_inout_line_vt` | read |
| routine | `m_inout_lineconfirm_v` | read |
| routine | `m_inout_lineconfirm_vt` | read |
| routine | `rv_commissionrundetail` | read |
| routine | `rv_orderdetail` | read |

## Schema history

74 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2024-05-14T13:59 | iD13 | `add_column` | C_Department_ID | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_constraint` |  | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_constraint` |  | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_constraint` |  | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_constraint` |  | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_column` | C_CostCenter_ID | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_column` | C_CostCenter_ID | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_column` | C_Department_ID | IDEMPIERE-5598 |
| 2023-06-21T18:41 | iD10 | `drop_constraint` |  | IDEMPIERE-5747 |
| 2023-06-21T18:41 | iD10 | `add_constraint` |  | IDEMPIERE-5747 |
| 2023-06-21T18:41 | iD10 | `add_constraint` |  | IDEMPIERE-5747 |
| 2023-06-21T18:41 | iD10 | `drop_constraint` |  | IDEMPIERE-5747 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `mandatory_but_nullable` | `columns.C_BPartner_Location_ID.nullable` | unexplained |
| `model_column_missing` | `columns.C_CostCenter_ID` | unexplained |
| `model_column_missing` | `columns.C_Department_ID` | unexplained |
| `mandatory_but_nullable` | `columns.M_AttributeSetInstance_ID.nullable` | unexplained |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.c_orderline.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
