---
title: "M_INOUTLINE"
order: 41
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.d38160
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# M_INOUTLINE

Area [M](../../../source/data-model/m/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_M_InOutLine`, access level 1 - Org.

## Columns

40 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `m_inoutline_id` | Shipment/Receipt Line | numeric(10,0) | PK | yes |  | Line on Shipment or Receipt document |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) | → [AD_ORG](../../../source/data-model/ad/ad_org.md) | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `line` | Line No | numeric(10,0) |  | yes |  | Unique line for this document |
| `description` | Description | character varying(255) |  |  |  | Optional short description of the record |
| `m_inout_id` | Shipment/Receipt | numeric(10,0) | → [M_INOUT](../../../source/data-model/m/m_inout.md) | yes |  | Material Shipment Document |
| `c_orderline_id` | Sales Order Line | numeric(10,0) | → [C_ORDERLINE](../../../source/data-model/c/c_orderline.md) |  |  | Sales Order Line |
| `m_locator_id` | Locator | numeric(10,0) | → [M_LOCATOR](../../../source/data-model/m/m_locator.md) |  |  | Warehouse Locator |
| `m_product_id` | Product | numeric(10,0) | → [M_PRODUCT](../../../source/data-model/m/m_product.md) |  |  | Product, Service, Item |
| `c_uom_id` | UOM | numeric(10,0) | → [C_UOM](../../../source/data-model/c/c_uom.md) | yes |  | Unit of Measure |
| `movementqty` | Movement Quantity | numeric |  | yes |  | Quantity of a product moved.; default `0` |
| `isinvoiced` | Invoiced | character(1) |  | yes | `Y` yes, `N` no | Is this invoiced?; default `'N'::bpchar` |
| `m_attributesetinstance_id` | Attribute Set Instance | numeric(10,0) | → [M_ATTRIBUTESETINSTANCE](../../../source/data-model/m/m_attributesetinstance.md) |  |  | Product Attribute Set Instance; default `0` |
| `isdescription` | Description Only | character(1) |  | yes | `Y` yes, `N` no | if true, the line is just description and no transaction; default `'N'::bpchar` |
| `confirmedqty` | Confirmed Quantity | numeric |  |  |  | Confirmation of a received quantity; default `0` |
| `pickedqty` | Picked Quantity | numeric |  |  |  | Picked Quantity; default `0` |
| `scrappedqty` | Scrapped Quantity | numeric |  |  |  | The Quantity scrapped due to QA issues; default `0` |
| `targetqty` | Target Quantity | numeric |  |  |  | Target Movement Quantity; default `0` |
| `ref_inoutline_id` | Referenced Shipment Line | numeric(10,0) | → [M_INOUTLINE](../../../source/data-model/m/m_inoutline.md) |  |  | Referenced Shipment Line |
| `processed` | Processed | character(1) |  | yes | `Y` yes, `N` no | The document has been processed; default `'N'::bpchar` |
| `qtyentered` | Quantity | numeric |  | yes |  | The Quantity Entered is based on the selected UoM |
| `c_charge_id` | Charge | numeric(10,0) | → [C_CHARGE](../../../source/data-model/c/c_charge.md) |  |  | Additional document charges |
| `c_project_id` | Project | numeric(10,0) | → [C_PROJECT](../../../source/data-model/c/c_project.md) |  |  | Financial Project |
| `c_projectphase_id` | Project Phase | numeric(10,0) | → [C_PROJECTPHASE](../../../source/data-model/c/c_projectphase.md) |  |  | Phase of a Project |
| `c_projecttask_id` | Project Task | numeric(10,0) | → [C_PROJECTTASK](../../../source/data-model/c/c_projecttask.md) |  |  | Actual Project Task in a Phase |
| `c_campaign_id` | Campaign | numeric(10,0) | → [C_CAMPAIGN](../../../source/data-model/c/c_campaign.md) |  |  | Marketing Campaign |
| `c_activity_id` | Activity | numeric(10,0) | → [C_ACTIVITY](../../../source/data-model/c/c_activity.md) |  |  | Business Activity |
| `user1_id` | User Element List 1 | numeric(10,0) | → [C_ELEMENTVALUE](../../../source/data-model/c/c_elementvalue.md) |  |  | User defined list element #1 |
| `user2_id` | User Element List 2 | numeric(10,0) | → [C_ELEMENTVALUE](../../../source/data-model/c/c_elementvalue.md) (code) |  |  | User defined list element #2 |
| `ad_orgtrx_id` | Trx Organization | numeric(10,0) |  |  |  | Performing or initiating organization |
| `m_rmaline_id` | RMA Line | numeric(10,0) | → [M_RMALINE](../../../source/data-model/m/m_rmaline.md) |  |  | Return Material Authorization Line |
| `reversalline_id` | Reversal Line | numeric(10,0) | → [M_INOUTLINE](../../../source/data-model/m/m_inoutline.md) (code) |  |  | Use to keep the reversal line ID for reversing costing purpose |
| `m_inoutline_uu` | M_InOutLine_UU | character varying(36) |  |  |  | M_InOutLine_UU; default `NULL::character varying` |
| `qtyoverreceipt` |  | numeric |  |  |  | default `0` |
| `isautoproduce` | Auto Produce | character(1) |  |  | `Y` yes, `N` no | Auto create production to fulfill shipment; default `'N'::bpchar` |

## Check constraints

| name | expression |
|---|---|
| `m_inoutline.m_inoutline_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `m_inoutline.m_inoutline_isautoproduce_check` | `isautoproduce = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `m_inoutline.m_inoutline_isinvoiced_check` | `isinvoiced = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_ORG](../../../source/data-model/ad/ad_org.md) | m_inoutline.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [C_ACTIVITY](../../../source/data-model/c/c_activity.md) | m_inoutline.c_activity_id → c_activity.c_activity_id | NO ACTION |
| [C_CAMPAIGN](../../../source/data-model/c/c_campaign.md) | m_inoutline.c_campaign_id → c_campaign.c_campaign_id | NO ACTION |
| [C_CHARGE](../../../source/data-model/c/c_charge.md) | m_inoutline.c_charge_id → c_charge.c_charge_id | NO ACTION |
| [C_ELEMENTVALUE](../../../source/data-model/c/c_elementvalue.md) | m_inoutline.user1_id → c_elementvalue.c_elementvalue_id | NO ACTION |
| [C_ORDERLINE](../../../source/data-model/c/c_orderline.md) | m_inoutline.c_orderline_id → c_orderline.c_orderline_id | NO ACTION |
| [C_PROJECT](../../../source/data-model/c/c_project.md) | m_inoutline.c_project_id → c_project.c_project_id | NO ACTION |
| [C_PROJECTPHASE](../../../source/data-model/c/c_projectphase.md) | m_inoutline.c_projectphase_id → c_projectphase.c_projectphase_id | NO ACTION |
| [C_PROJECTTASK](../../../source/data-model/c/c_projecttask.md) | m_inoutline.c_projecttask_id → c_projecttask.c_projecttask_id | NO ACTION |
| [C_UOM](../../../source/data-model/c/c_uom.md) | m_inoutline.c_uom_id → c_uom.c_uom_id | NO ACTION |
| [M_ATTRIBUTESETINSTANCE](../../../source/data-model/m/m_attributesetinstance.md) | m_inoutline.m_attributesetinstance_id → m_attributesetinstance.m_attributesetinstance_id | NO ACTION |
| [M_INOUT](../../../source/data-model/m/m_inout.md) | m_inoutline.m_inout_id → m_inout.m_inout_id | CASCADE |
| [M_INOUTLINE](../../../source/data-model/m/m_inoutline.md) | m_inoutline.ref_inoutline_id → m_inoutline.m_inoutline_id | NO ACTION |
| [M_LOCATOR](../../../source/data-model/m/m_locator.md) | m_inoutline.m_locator_id → m_locator.m_locator_id | NO ACTION |
| [M_PRODUCT](../../../source/data-model/m/m_product.md) | m_inoutline.m_product_id → m_product.m_product_id | NO ACTION |
| [M_RMALINE](../../../source/data-model/m/m_rmaline.md) | m_inoutline.m_rmaline_id → m_rmaline.m_rmaline_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [A_ASSET](../../../source/data-model/a/a_asset.md) | a_asset.m_inoutline_id → m_inoutline.m_inoutline_id | NO ACTION |
| [A_ASSET_ADDITION](../../../source/data-model/a/a_asset_addition.md) | a_asset_addition.m_inoutline_id → m_inoutline.m_inoutline_id | NO ACTION |
| [A_ASSET_DELIVERY](../../../source/data-model/a/a_asset_delivery.md) | a_asset_delivery.m_inoutline_id → m_inoutline.m_inoutline_id | CASCADE |
| [C_INVOICELINE](../../../source/data-model/c/c_invoiceline.md) | c_invoiceline.m_inoutline_id → m_inoutline.m_inoutline_id | NO ACTION |
| [C_LANDEDCOST](../../../source/data-model/c/c_landedcost.md) | c_landedcost.m_inoutline_id → m_inoutline.m_inoutline_id | NO ACTION |
| [C_LANDEDCOSTALLOCATION](../../../source/data-model/c/c_landedcostallocation.md) | c_landedcostallocation.m_inoutline_id → m_inoutline.m_inoutline_id | NO ACTION |
| [C_PROJECTISSUE](../../../source/data-model/c/c_projectissue.md) | c_projectissue.m_inoutline_id → m_inoutline.m_inoutline_id | NO ACTION |
| [M_COSTDETAIL](../../../source/data-model/m/m_costdetail.md) | m_costdetail.m_inoutline_id → m_inoutline.m_inoutline_id | NO ACTION |
| [M_INOUTLINE](../../../source/data-model/m/m_inoutline.md) | m_inoutline.ref_inoutline_id → m_inoutline.m_inoutline_id | NO ACTION |
| [M_INOUTLINECONFIRM](../../../source/data-model/m/m_inoutlineconfirm.md) | m_inoutlineconfirm.m_inoutline_id → m_inoutline.m_inoutline_id | CASCADE |
| [M_INOUTLINEMA](../../../source/data-model/m/m_inoutlinema.md) | m_inoutlinema.m_inoutline_id → m_inoutline.m_inoutline_id | CASCADE |
| [M_MATCHINV](../../../source/data-model/m/m_matchinv.md) | m_matchinv.m_inoutline_id → m_inoutline.m_inoutline_id | NO ACTION |
| [M_MATCHPO](../../../source/data-model/m/m_matchpo.md) | m_matchpo.m_inoutline_id → m_inoutline.m_inoutline_id | NO ACTION |
| [M_PACKAGELINE](../../../source/data-model/m/m_packageline.md) | m_packageline.m_inoutline_id → m_inoutline.m_inoutline_id | NO ACTION |
| [M_PRODUCTION](../../../source/data-model/m/m_production.md) | m_production.m_inoutline_id → m_inoutline.m_inoutline_id | NO ACTION |
| [M_RMALINE](../../../source/data-model/m/m_rmaline.md) | m_rmaline.m_inoutline_id → m_inoutline.m_inoutline_id | NO ACTION |
| [M_TRANSACTION](../../../source/data-model/m/m_transaction.md) | m_transaction.m_inoutline_id → m_inoutline.m_inoutline_id | NO ACTION |
| [M_TRANSACTIONALLOCATION](../../../source/data-model/m/m_transactionallocation.md) | m_transactionallocation.m_inoutline_id → m_inoutline.m_inoutline_id | NO ACTION |
| `T_TRANSACTION` | t_transaction.m_inoutline_id → m_inoutline.m_inoutline_id | CASCADE |

```mermaid
erDiagram
  AD_ORG ||--o{ M_INOUTLINE : ""
  C_ACTIVITY ||--o{ M_INOUTLINE : ""
  C_CAMPAIGN ||--o{ M_INOUTLINE : ""
  C_CHARGE ||--o{ M_INOUTLINE : ""
  C_ELEMENTVALUE ||--o{ M_INOUTLINE : ""
  C_ORDERLINE ||--o{ M_INOUTLINE : ""
  C_PROJECT ||--o{ M_INOUTLINE : ""
  C_PROJECTPHASE ||--o{ M_INOUTLINE : ""
  C_PROJECTTASK ||--o{ M_INOUTLINE : ""
  C_UOM ||--o{ M_INOUTLINE : ""
  M_ATTRIBUTESETINSTANCE ||--o{ M_INOUTLINE : ""
  M_INOUT ||--o{ M_INOUTLINE : ""
  M_INOUTLINE ||--o{ A_ASSET : ""
  M_INOUTLINE ||--o{ A_ASSET_ADDITION : ""
  M_INOUTLINE ||--o{ A_ASSET_DELIVERY : ""
  M_INOUTLINE ||--o{ C_INVOICELINE : ""
  M_INOUTLINE ||--o{ C_LANDEDCOST : ""
  M_INOUTLINE ||--o{ C_LANDEDCOSTALLOCATION : ""
  M_INOUTLINE ||--o{ C_PROJECTISSUE : ""
  M_INOUTLINE ||--o{ M_COSTDETAIL : ""
  M_INOUTLINE ||--o{ M_INOUTLINE : ""
  M_INOUTLINE ||--o{ M_INOUTLINECONFIRM : ""
  M_INOUTLINE ||--o{ M_INOUTLINEMA : ""
  M_INOUTLINE ||--o{ M_MATCHINV : ""
  M_INOUTLINE ||--o{ M_MATCHPO : ""
  M_INOUTLINE ||--o{ M_PACKAGELINE : ""
  M_INOUTLINE ||--o{ M_PRODUCTION : ""
  M_INOUTLINE ||--o{ M_RMALINE : ""
  M_LOCATOR ||--o{ M_INOUTLINE : ""
  M_PRODUCT ||--o{ M_INOUTLINE : ""
  M_RMALINE ||--o{ M_INOUTLINE : ""
```

3 more neighbour(s) not drawn.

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
| component | `org.adempiere.ui.zk` | read |
| routine | `M_INOUT_CANDIDATE_V` | read |
| routine | `c_invoice_candidate_v` | read |
| routine | `c_invoice_createfrom_v` | read |
| routine | `m_inout_candidate_v` | read |
| routine | `m_inout_createfrom_v` | read |
| routine | `m_inout_line_v` | read |
| routine | `m_inout_line_vt` | read |
| routine | `m_inout_lineconfirm_v` | read |
| routine | `m_inout_lineconfirm_vt` | read |
| routine | `m_inoutlinema_returned` | read |
| routine | `m_inoutlinema_v` | read |
| routine | `m_inoutlinema_vt` | read |
| routine | `m_packagelines_avail_v` | read |
| routine | `m_rma_createfrom_v` | read |
| routine | `m_transaction_v` | read |
| routine | `rv_inoutdetails` | read |
| routine | `rv_inoutlineconfirm` | read |
| routine | `rv_transaction` | read |
| routine | `x_packagelineweight` | read |

## Schema history

60 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2024-05-14T13:59 | iD13 | `add_constraint` |  | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_constraint` |  | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_column` | C_CostCenter_ID | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_column` | C_Department_ID | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_constraint` |  | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_column` | C_Department_ID | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_column` | C_CostCenter_ID | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_constraint` |  | IDEMPIERE-5598 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `model_column_missing` | `columns.C_CostCenter_ID` | unexplained |
| `model_column_missing` | `columns.C_Department_ID` | unexplained |
| `mandatory_but_nullable` | `columns.M_AttributeSetInstance_ID.nullable` | unexplained |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.m_inoutline.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
