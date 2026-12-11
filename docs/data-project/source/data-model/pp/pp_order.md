---
title: "PP_ORDER"
order: 4
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.755c85
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# PP_ORDER

Area [PP](../../../source/data-model/pp/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.eevolution.model.X_PP_Order`, access level 1 - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `documentno` | character varying(60) |  | yes | Document No |  |  |  |
| `s_resource_id` | numeric(10,0) |  | yes | Resource | [S_RESOURCE](../../../source/data-model/s/s_resource.md) |  |  |
| `m_product_id` | numeric(10,0) |  | yes | Product | [M_PRODUCT](../../../source/data-model/m/m_product.md) |  |  |
| `m_warehouse_id` | numeric(10,0) |  | yes | Warehouse | [M_WAREHOUSE](../../../source/data-model/m/m_warehouse.md) |  |  |
| `assay` | numeric |  |  | Quantity Assay |  |  |  |
| `c_activity_id` | numeric(10,0) |  |  | Activity | [C_ACTIVITY](../../../source/data-model/c/c_activity.md) |  |  |
| `c_campaign_id` | numeric(10,0) |  |  | Campaign | [C_CAMPAIGN](../../../source/data-model/c/c_campaign.md) |  |  |
| `c_doctypetarget_id` | numeric(10,0) |  | yes | Target Document Type | [C_DOCTYPE](../../../source/data-model/c/c_doctype.md) |  |  |
| `c_doctype_id` | numeric(10,0) |  |  | Document Type | [C_DOCTYPE](../../../source/data-model/c/c_doctype.md) |  |  |
| `c_orderline_id` | numeric(10,0) |  |  | Sales Order Line | [C_ORDERLINE](../../../source/data-model/c/c_orderline.md) |  |  |
| `c_project_id` | numeric(10,0) |  |  | Project | [C_PROJECT](../../../source/data-model/c/c_project.md) |  |  |
| `c_uom_id` | numeric(10,0) |  | yes | UOM | [C_UOM](../../../source/data-model/c/c_uom.md) |  |  |
| `copyfrom` | character(1) |  |  | Copy From |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `dateconfirm` | timestamp without time zone |  |  | Date Confirm |  |  |  |
| `datedelivered` | timestamp without time zone |  |  | Date Delivered |  |  |  |
| `datefinish` | timestamp without time zone |  |  | Finish Date |  |  |  |
| `datefinishschedule` | timestamp without time zone |  |  | Date Finish Schedule |  |  |  |
| `dateordered` | timestamp without time zone |  | yes | Date Ordered |  |  |  |
| `datepromised` | timestamp without time zone |  | yes | Date Promised |  |  |  |
| `datestart` | timestamp without time zone |  |  | Date Start |  |  |  |
| `datestartschedule` | timestamp without time zone |  | yes | Date Start Schedule |  |  |  |
| `description` | character varying(510) |  |  | Description |  |  |  |
| `docaction` | character(2) |  | yes | Document Action |  |  |  |
| `docstatus` | character(2) |  | yes | Document Status |  |  |  |
| `floatafter` | numeric |  |  | Float After |  |  |  |
| `floatbefored` | numeric |  |  | Float Before |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `isapproved` | character(1) |  | yes | Approved |  |  |  |
| `isprinted` | character(1) |  | yes | Printed |  |  |  |
| `isqtypercentage` | character(1) |  |  | Is Qty Percentage |  |  |  |
| `issotrx` | character(1) |  | yes | Sales Transaction |  |  |  |
| `isselected` | character(1) |  | yes | Selected |  |  |  |
| `line` | numeric(10,0) |  | yes | Line No |  |  |  |
| `lot` | character varying(20) |  |  | Lot No |  |  |  |
| `m_attributesetinstance_id` | numeric(10,0) |  |  | Attribute Set Instance | [M_ATTRIBUTESETINSTANCE](../../../source/data-model/m/m_attributesetinstance.md) |  |  |
| `ordertype` | character varying(1) |  |  | Order Type |  |  |  |
| `pp_order_id` | numeric(10,0) | PK | yes | Manufacturing Order |  |  |  |
| `pp_product_bom_id` | numeric(10,0) |  | yes | BOM &amp; Formula | [PP_PRODUCT_BOM](../../../source/data-model/pp/pp_product_bom.md) |  |  |
| `planner_id` | numeric(10,0) |  |  | Planner | [AD_USER](../../../source/data-model/ad/ad_user.md) |  |  |
| `posted` | character(1) |  |  | Posted |  |  |  |
| `priorityrule` | character(1) |  | yes | Priority |  |  |  |
| `processed` | character(1) |  | yes | Processed |  |  |  |
| `processing` | character(1) |  |  | Process Now |  |  |  |
| `qtybatchsize` | numeric |  |  | Qty Batch Size |  |  |  |
| `qtybatchs` | numeric |  |  | Qty Batch |  |  |  |
| `qtydelivered` | numeric |  | yes | Delivered Quantity |  |  |  |
| `qtyentered` | numeric |  |  | Quantity |  |  |  |
| `qtyordered` | numeric |  | yes | Ordered Quantity |  |  |  |
| `qtyreject` | numeric |  | yes | Qty Reject |  |  |  |
| `qtyreserved` | numeric |  |  | Reserved Quantity |  |  |  |
| `qtyscrap` | numeric |  | yes | Scrap % |  |  |  |
| `scheduletype` | character varying(1) |  |  | Schedule Type |  |  |  |
| `serno` | character varying(20) |  |  | Serial No |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `user1_id` | numeric(10,0) |  |  | User Element List 1 | [C_ELEMENTVALUE](../../../source/data-model/c/c_elementvalue.md) |  |  |
| `user2_id` | numeric(10,0) |  |  | User Element List 2 | [C_ELEMENTVALUE](../../../source/data-model/c/c_elementvalue.md) |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `yield` | numeric |  | yes | Yield % |  |  |  |
| `ad_orgtrx_id` | numeric(10,0) |  |  | Trx Organization |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `ad_workflow_id` | numeric(10,0) |  | yes | Workflow | [AD_WORKFLOW](../../../source/data-model/ad/ad_workflow.md) |  |  |
| `processedon` | numeric |  |  | Processed On |  |  |  |
| `pp_order_uu` | character varying(36) |  |  | PP_Order_UU |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `pp_order.pp_order_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `pp_order.pp_order_isapproved_check` | `isapproved = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `pp_order.pp_order_isprinted_check` | `isprinted = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `pp_order.pp_order_isqtypercentage_check` | `isqtypercentage = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `pp_order.pp_order_isselected_check` | `isselected = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `pp_order.pp_order_issotrx_check` | `issotrx = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `pp_order.pp_order_processed_check` | `processed = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_ORG](../../../source/data-model/ad/ad_org.md) | pp_order.ad_orgtrx_id → ad_org.ad_org_id | NO ACTION |
| [AD_USER](../../../source/data-model/ad/ad_user.md) | pp_order.planner_id → ad_user.ad_user_id | NO ACTION |
| [AD_WORKFLOW](../../../source/data-model/ad/ad_workflow.md) | pp_order.ad_workflow_id → ad_workflow.ad_workflow_id | NO ACTION |
| [C_ACTIVITY](../../../source/data-model/c/c_activity.md) | pp_order.c_activity_id → c_activity.c_activity_id | NO ACTION |
| [C_CAMPAIGN](../../../source/data-model/c/c_campaign.md) | pp_order.c_campaign_id → c_campaign.c_campaign_id | NO ACTION |
| [C_DOCTYPE](../../../source/data-model/c/c_doctype.md) | pp_order.c_doctype_id → c_doctype.c_doctype_id | NO ACTION |
| [C_ELEMENTVALUE](../../../source/data-model/c/c_elementvalue.md) | pp_order.user1_id → c_elementvalue.c_elementvalue_id | NO ACTION |
| [C_ORDERLINE](../../../source/data-model/c/c_orderline.md) | pp_order.c_orderline_id → c_orderline.c_orderline_id | NO ACTION |
| [C_PROJECT](../../../source/data-model/c/c_project.md) | pp_order.c_project_id → c_project.c_project_id | NO ACTION |
| [C_UOM](../../../source/data-model/c/c_uom.md) | pp_order.c_uom_id → c_uom.c_uom_id | NO ACTION |
| [M_ATTRIBUTESETINSTANCE](../../../source/data-model/m/m_attributesetinstance.md) | pp_order.m_attributesetinstance_id → m_attributesetinstance.m_attributesetinstance_id | NO ACTION |
| [M_PRODUCT](../../../source/data-model/m/m_product.md) | pp_order.m_product_id → m_product.m_product_id | NO ACTION |
| [M_WAREHOUSE](../../../source/data-model/m/m_warehouse.md) | pp_order.m_warehouse_id → m_warehouse.m_warehouse_id | NO ACTION |
| [PP_PRODUCT_BOM](../../../source/data-model/pp/pp_product_bom.md) | pp_order.pp_product_bom_id → pp_product_bom.pp_product_bom_id | NO ACTION |
| [S_RESOURCE](../../../source/data-model/s/s_resource.md) | pp_order.s_resource_id → s_resource.s_resource_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [PP_COST_COLLECTOR](../../../source/data-model/pp/pp_cost_collector.md) | pp_cost_collector.pp_order_id → pp_order.pp_order_id | NO ACTION |
| [PP_MRP](../../../source/data-model/pp/pp_mrp.md) | pp_mrp.pp_order_id → pp_order.pp_order_id | NO ACTION |
| [PP_ORDER_BOM](../../../source/data-model/pp/pp_order_bom.md) | pp_order_bom.pp_order_id → pp_order.pp_order_id | NO ACTION |
| [PP_ORDER_BOMLINE](../../../source/data-model/pp/pp_order_bomline.md) | pp_order_bomline.pp_order_id → pp_order.pp_order_id | NO ACTION |
| [PP_ORDER_COST](../../../source/data-model/pp/pp_order_cost.md) | pp_order_cost.pp_order_id → pp_order.pp_order_id | NO ACTION |
| [PP_ORDER_NODE](../../../source/data-model/pp/pp_order_node.md) | pp_order_node.pp_order_id → pp_order.pp_order_id | NO ACTION |
| [PP_ORDER_NODENEXT](../../../source/data-model/pp/pp_order_nodenext.md) | pp_order_nodenext.pp_order_id → pp_order.pp_order_id | NO ACTION |
| [PP_ORDER_NODE_ASSET](../../../source/data-model/pp/pp_order_node_asset.md) | pp_order_node_asset.pp_order_id → pp_order.pp_order_id | NO ACTION |
| [PP_ORDER_NODE_PRODUCT](../../../source/data-model/pp/pp_order_node_product.md) | pp_order_node_product.pp_order_id → pp_order.pp_order_id | NO ACTION |
| [PP_ORDER_WORKFLOW](../../../source/data-model/pp/pp_order_workflow.md) | pp_order_workflow.pp_order_id → pp_order.pp_order_id | NO ACTION |

```mermaid
erDiagram
  AD_ORG ||--o{ PP_ORDER : ""
  AD_USER ||--o{ PP_ORDER : ""
  AD_WORKFLOW ||--o{ PP_ORDER : ""
  C_ACTIVITY ||--o{ PP_ORDER : ""
  C_CAMPAIGN ||--o{ PP_ORDER : ""
  C_DOCTYPE ||--o{ PP_ORDER : ""
  C_ELEMENTVALUE ||--o{ PP_ORDER : ""
  C_ORDERLINE ||--o{ PP_ORDER : ""
  C_PROJECT ||--o{ PP_ORDER : ""
  C_UOM ||--o{ PP_ORDER : ""
  M_ATTRIBUTESETINSTANCE ||--o{ PP_ORDER : ""
  M_PRODUCT ||--o{ PP_ORDER : ""
  M_WAREHOUSE ||--o{ PP_ORDER : ""
  PP_ORDER ||--o{ PP_COST_COLLECTOR : ""
  PP_ORDER ||--o{ PP_MRP : ""
  PP_ORDER ||--o{ PP_ORDER_BOM : ""
  PP_ORDER ||--o{ PP_ORDER_BOMLINE : ""
  PP_ORDER ||--o{ PP_ORDER_COST : ""
  PP_ORDER ||--o{ PP_ORDER_NODE : ""
  PP_ORDER ||--o{ PP_ORDER_NODENEXT : ""
  PP_ORDER ||--o{ PP_ORDER_NODE_ASSET : ""
  PP_ORDER ||--o{ PP_ORDER_NODE_PRODUCT : ""
  PP_ORDER ||--o{ PP_ORDER_WORKFLOW : ""
  PP_PRODUCT_BOM ||--o{ PP_ORDER : ""
  S_RESOURCE ||--o{ PP_ORDER : ""
```

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| routine | [documentNo](../../../source/logic/documentno.md) | read |  |  |
| routine | `pp_order_bom_header_v` | read |  |  |
| routine | `pp_order_bom_header_vt` | read |  |  |
| routine | `pp_order_bomline_v` | read |  |  |
| routine | `pp_order_bomline_vt` | read |  |  |
| routine | `pp_order_header_v` | read |  |  |
| routine | `pp_order_header_vt` | read |  |  |
| routine | `pp_order_workflow_header_v` | read |  |  |
| routine | `pp_order_workflow_header_vt` | read |  |  |
| routine | `rv_pp_order` | read |  |  |
| routine | `rv_pp_order_bomline` | read |  |  |
| routine | `rv_pp_order_storage` | read |  |  |
| routine | `rv_pp_order_transactions` | read |  |  |

## Schema history

77 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2024-05-14T13:59 | iD13 | `add_constraint` |  | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_column` | C_CostCenter_ID | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_constraint` |  | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_column` | C_Department_ID | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_constraint` |  | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_constraint` |  | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_column` | C_CostCenter_ID | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_column` | C_Department_ID | IDEMPIERE-5598 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `model_column_missing` | `columns.C_CostCenter_ID` | unexplained |
| `model_column_missing` | `columns.C_Department_ID` | unexplained |

## Notes

<!-- ekos:manual id="table.pp_order.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
