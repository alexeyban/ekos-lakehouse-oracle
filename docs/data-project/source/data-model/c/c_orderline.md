---
title: "C_ORDERLINE"
order: 114
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.f74433
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# C_ORDERLINE

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_OrderLine`, access level 1 - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `c_orderline_id` | numeric(10,0) | PK | yes | Sales Order Line |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `c_order_id` | numeric(10,0) |  | yes | Order | [C_ORDER](../../../source/data-model/c/c_order.md) |  |  |
| `line` | numeric(10,0) |  | yes | Line No |  |  |  |
| `c_bpartner_id` | numeric(10,0) |  |  | Business Partner | [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) |  |  |
| `c_bpartner_location_id` | numeric(10,0) |  |  | Partner Location | [C_BPARTNER_LOCATION](../../../source/data-model/c/c_bpartner_location.md) |  |  |
| `dateordered` | timestamp without time zone |  | yes | Date Ordered |  |  |  |
| `datepromised` | timestamp without time zone |  |  | Date Promised |  |  |  |
| `datedelivered` | timestamp without time zone |  |  | Date Delivered |  |  |  |
| `dateinvoiced` | timestamp without time zone |  |  | Date Invoiced |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `m_product_id` | numeric(10,0) |  |  | Product | [M_PRODUCT](../../../source/data-model/m/m_product.md) |  |  |
| `m_warehouse_id` | numeric(10,0) |  | yes | Warehouse | [M_WAREHOUSE](../../../source/data-model/m/m_warehouse.md) |  |  |
| `c_uom_id` | numeric(10,0) |  | yes | UOM | [C_UOM](../../../source/data-model/c/c_uom.md) |  |  |
| `qtyordered` | numeric |  | yes | Ordered Quantity |  |  |  |
| `qtyreserved` | numeric |  | yes | Reserved Quantity |  |  |  |
| `qtydelivered` | numeric |  | yes | Delivered Quantity |  |  |  |
| `qtyinvoiced` | numeric |  | yes | Quantity Invoiced |  |  |  |
| `m_shipper_id` | numeric(10,0) |  |  | Shipper | [M_SHIPPER](../../../source/data-model/m/m_shipper.md) |  |  |
| `c_currency_id` | numeric(10,0) |  | yes | Currency | [C_CURRENCY](../../../source/data-model/c/c_currency.md) |  |  |
| `pricelist` | numeric |  | yes | List Price |  |  |  |
| `priceactual` | numeric |  | yes | Unit Price |  |  |  |
| `pricelimit` | numeric |  | yes | Limit Price |  |  |  |
| `linenetamt` | numeric |  | yes | Line Amount |  |  |  |
| `discount` | numeric |  |  | Discount % |  |  |  |
| `freightamt` | numeric |  | yes | Freight Amount |  |  |  |
| `c_charge_id` | numeric(10,0) |  |  | Charge | [C_CHARGE](../../../source/data-model/c/c_charge.md) |  |  |
| `c_tax_id` | numeric(10,0) |  | yes | Tax | [C_TAX](../../../source/data-model/c/c_tax.md) |  |  |
| `s_resourceassignment_id` | numeric(10,0) |  |  | Resource Assignment |  |  |  |
| `ref_orderline_id` | numeric(10,0) |  |  | Referenced Order Line | [C_ORDERLINE](../../../source/data-model/c/c_orderline.md) |  |  |
| `m_attributesetinstance_id` | numeric(10,0) |  |  | Attribute Set Instance | [M_ATTRIBUTESETINSTANCE](../../../source/data-model/m/m_attributesetinstance.md) |  |  |
| `isdescription` | character(1) |  | yes | Description Only |  |  |  |
| `processed` | character(1) |  | yes | Processed |  |  |  |
| `qtyentered` | numeric |  | yes | Quantity |  |  |  |
| `priceentered` | numeric |  | yes | Price |  |  |  |
| `c_project_id` | numeric(10,0) |  |  | Project | [C_PROJECT](../../../source/data-model/c/c_project.md) |  |  |
| `pricecost` | numeric |  |  | Cost Price |  |  |  |
| `qtylostsales` | numeric |  | yes | Lost Sales Qty |  |  |  |
| `c_projectphase_id` | numeric(10,0) |  |  | Project Phase | [C_PROJECTPHASE](../../../source/data-model/c/c_projectphase.md) |  |  |
| `c_projecttask_id` | numeric(10,0) |  |  | Project Task | [C_PROJECTTASK](../../../source/data-model/c/c_projecttask.md) |  |  |
| `rrstartdate` | timestamp without time zone |  |  | Revenue Recognition Start |  |  |  |
| `rramt` | numeric |  |  | Revenue Recognition Amt |  |  |  |
| `c_campaign_id` | numeric(10,0) |  |  | Campaign | [C_CAMPAIGN](../../../source/data-model/c/c_campaign.md) |  |  |
| `c_activity_id` | numeric(10,0) |  |  | Activity | [C_ACTIVITY](../../../source/data-model/c/c_activity.md) |  |  |
| `user1_id` | numeric(10,0) |  |  | User Element List 1 | [C_ELEMENTVALUE](../../../source/data-model/c/c_elementvalue.md) |  |  |
| `user2_id` | numeric(10,0) |  |  | User Element List 2 | [C_ELEMENTVALUE](../../../source/data-model/c/c_elementvalue.md) |  |  |
| `ad_orgtrx_id` | numeric(10,0) |  |  | Trx Organization |  |  |  |
| `link_orderline_id` | numeric(10,0) |  |  | Linked Order Line | [C_ORDERLINE](../../../source/data-model/c/c_orderline.md) |  |  |
| `pp_cost_collector_id` | numeric(10,0) |  |  | Manufacturing Cost Collector | [PP_COST_COLLECTOR](../../../source/data-model/pp/pp_cost_collector.md) |  |  |
| `m_promotion_id` | numeric(10,0) |  |  |  |  |  |  |
| `c_orderline_uu` | character varying(36) |  |  | C_OrderLine_UU |  |  |  |
| `createshipment` | character(1) |  |  | Create Shipment |  |  |  |
| `createproduction` | character(1) |  |  | Create Production |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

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

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base` | read, update |  |  |
| component | `org.adempiere.base.process` | read |  |  |
| component | `org.adempiere.ui` | read |  |  |
| component | `org.adempiere.ui.zk` | read |  |  |
| routine | `M_INOUT_CANDIDATE_V` | read |  |  |
| routine | `c_invoice_candidate_v` | read |  |  |
| routine | `c_invoice_createfrom_v` | read |  |  |
| routine | `c_order_linetax_v` | read |  |  |
| routine | `c_order_linetax_vt` | read |  |  |
| routine | `m_inout_candidate_v` | read |  |  |
| routine | `m_inout_createfrom_v` | read |  |  |
| routine | `m_inout_line_v` | read |  |  |
| routine | `m_inout_line_vt` | read |  |  |
| routine | `m_inout_lineconfirm_v` | read |  |  |
| routine | `m_inout_lineconfirm_vt` | read |  |  |
| routine | `rv_commissionrundetail` | read |  |  |
| routine | `rv_orderdetail` | read |  |  |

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

## Notes

<!-- ekos:manual id="table.c_orderline.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
