---
title: "C_INVOICELINE"
order: 97
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.638a8c
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# C_INVOICELINE

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_InvoiceLine`, access level 1 - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `c_invoiceline_id` | numeric(10,0) | PK | yes | Invoice Line |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `c_invoice_id` | numeric(10,0) |  | yes | Invoice | [C_INVOICE](../../../source/data-model/c/c_invoice.md) |  |  |
| `c_orderline_id` | numeric(10,0) |  |  | Sales Order Line | [C_ORDERLINE](../../../source/data-model/c/c_orderline.md) |  |  |
| `m_inoutline_id` | numeric(10,0) |  |  | Shipment/Receipt Line | [M_INOUTLINE](../../../source/data-model/m/m_inoutline.md) |  |  |
| `line` | numeric(10,0) |  | yes | Line No |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `m_product_id` | numeric(10,0) |  |  | Product | [M_PRODUCT](../../../source/data-model/m/m_product.md) |  |  |
| `qtyinvoiced` | numeric |  | yes | Quantity Invoiced |  |  |  |
| `pricelist` | numeric |  | yes | List Price |  |  |  |
| `priceactual` | numeric |  | yes | Unit Price |  |  |  |
| `pricelimit` | numeric |  | yes | Limit Price |  |  |  |
| `linenetamt` | numeric |  | yes | Line Amount |  |  |  |
| `c_charge_id` | numeric(10,0) |  |  | Charge | [C_CHARGE](../../../source/data-model/c/c_charge.md) |  |  |
| `c_uom_id` | numeric(10,0) |  |  | UOM | [C_UOM](../../../source/data-model/c/c_uom.md) |  |  |
| `c_tax_id` | numeric(10,0) |  |  | Tax | [C_TAX](../../../source/data-model/c/c_tax.md) |  |  |
| `s_resourceassignment_id` | numeric(10,0) |  |  | Resource Assignment |  |  |  |
| `a_asset_id` | numeric(10,0) |  |  | Asset | [A_ASSET](../../../source/data-model/a/a_asset.md) |  |  |
| `taxamt` | numeric |  |  | Tax Amount |  |  |  |
| `m_attributesetinstance_id` | numeric(10,0) |  |  | Attribute Set Instance | [M_ATTRIBUTESETINSTANCE](../../../source/data-model/m/m_attributesetinstance.md) |  |  |
| `isdescription` | character(1) |  | yes | Description Only |  |  |  |
| `isprinted` | character(1) |  | yes | Printed |  |  |  |
| `linetotalamt` | numeric |  |  | Line Total |  |  |  |
| `ref_invoiceline_id` | numeric(10,0) |  |  | Referenced Invoice Line |  |  |  |
| `processed` | character(1) |  | yes | Processed |  |  |  |
| `qtyentered` | numeric |  | yes | Quantity |  |  |  |
| `priceentered` | numeric |  | yes | Price |  |  |  |
| `c_project_id` | numeric(10,0) |  |  | Project | [C_PROJECT](../../../source/data-model/c/c_project.md) |  |  |
| `c_projectphase_id` | numeric(10,0) |  |  | Project Phase | [C_PROJECTPHASE](../../../source/data-model/c/c_projectphase.md) |  |  |
| `c_projecttask_id` | numeric(10,0) |  |  | Project Task | [C_PROJECTTASK](../../../source/data-model/c/c_projecttask.md) |  |  |
| `rrstartdate` | timestamp without time zone |  |  | Revenue Recognition Start |  |  |  |
| `rramt` | numeric |  |  | Revenue Recognition Amt |  |  |  |
| `c_campaign_id` | numeric(10,0) |  |  | Campaign | [C_CAMPAIGN](../../../source/data-model/c/c_campaign.md) |  |  |
| `c_activity_id` | numeric(10,0) |  |  | Activity | [C_ACTIVITY](../../../source/data-model/c/c_activity.md) |  |  |
| `user1_id` | numeric(10,0) |  |  | User Element List 1 | [C_ELEMENTVALUE](../../../source/data-model/c/c_elementvalue.md) |  |  |
| `user2_id` | numeric(10,0) |  |  | User Element List 2 | [C_ELEMENTVALUE](../../../source/data-model/c/c_elementvalue.md) |  |  |
| `ad_orgtrx_id` | numeric(10,0) |  |  | Trx Organization |  |  |  |
| `m_rmaline_id` | numeric(10,0) |  |  | RMA Line | [M_RMALINE](../../../source/data-model/m/m_rmaline.md) |  |  |
| `a_createasset` | character(1) |  |  | Create Asset |  |  |  |
| `a_processed` | character(1) |  |  | Processed |  |  |  |
| `a_capvsexp` | character varying(3) |  |  | Capital/Expense |  |  |  |
| `a_asset_group_id` | numeric(10,0) |  |  | Asset Group | [A_ASSET_GROUP](../../../source/data-model/a/a_asset_group.md) |  |  |
| `c_invoiceline_uu` | character varying(36) |  |  | C_InvoiceLine_UU |  |  |  |
| `isfixedassetinvoice` | character(1) |  |  | Is Fixed Asset Invoice |  |  |  |
| `c_1099box_id` | numeric(10,0) |  |  | 1099 Box | [C_1099BOX](../../../source/data-model/c/c_1099box.md) |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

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

## How it changes

- updates: **raw_sql_skips_updated**
- deletes: **deleted_by_cascade**
- change log: **unknown**
- evidence: 4 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base` | read, update |  |  |
| component | `org.adempiere.base.callout` | read |  |  |
| component | `org.adempiere.base.process` | read |  |  |
| component | `org.adempiere.ui` | read |  |  |
| routine | [asu_get1099bucket](../../../source/logic/asu_get1099bucket.md) | read |  |  |
| routine | `c_invoice_candidate_v` | read |  |  |
| routine | `c_invoice_createfrom_v` | read |  |  |
| routine | `c_invoice_linetax_v` | read |  |  |
| routine | `c_invoice_linetax_vt` | read |  |  |
| routine | `c_invoiceline_v` | read |  |  |
| routine | [get1099bucket](../../../source/logic/get1099bucket.md) | read |  |  |
| routine | [invoiceDiscount](../../../source/logic/invoicediscount.md) | read |  |  |
| routine | `m_inout_createfrom_v` | read |  |  |
| routine | `rv_c_invoiceline` | read |  |  |
| routine | `rv_commissionrundetail` | read |  |  |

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

## Notes

<!-- ekos:manual id="table.c_invoiceline.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
