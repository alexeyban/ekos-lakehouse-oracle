---
title: "PP_ORDER"
order: 4
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.9a7176
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# PP_ORDER

Area [PP](../../../source/data-model/pp/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.eevolution.model.X_PP_Order`, access level 1 - Org.

## Columns

66 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `documentno` | Document No | character varying(60) |  | yes |  | Document sequence number of the document |
| `s_resource_id` | Resource | numeric(10,0) | → [S_RESOURCE](../../../source/data-model/s/s_resource.md) | yes |  | Resource |
| `m_product_id` | Product | numeric(10,0) | → [M_PRODUCT](../../../source/data-model/m/m_product.md) | yes |  | Product, Service, Item |
| `m_warehouse_id` | Warehouse | numeric(10,0) | → [M_WAREHOUSE](../../../source/data-model/m/m_warehouse.md) | yes |  | Storage Warehouse and Service Point |
| `assay` | Quantity Assay | numeric |  |  |  | Indicated the Quantity Assay to use into Quality Order; default `(0)::numeric` |
| `c_activity_id` | Activity | numeric(10,0) | → [C_ACTIVITY](../../../source/data-model/c/c_activity.md) |  |  | Business Activity |
| `c_campaign_id` | Campaign | numeric(10,0) | → [C_CAMPAIGN](../../../source/data-model/c/c_campaign.md) |  |  | Marketing Campaign |
| `c_doctypetarget_id` | Target Document Type | numeric(10,0) | → [C_DOCTYPE](../../../source/data-model/c/c_doctype.md) (code) | yes |  | Target document type for conversing documents; default `(0)::numeric` |
| `c_doctype_id` | Document Type | numeric(10,0) | → [C_DOCTYPE](../../../source/data-model/c/c_doctype.md) |  |  | Document type or rules; default `(0)::numeric` |
| `c_orderline_id` | Sales Order Line | numeric(10,0) | → [C_ORDERLINE](../../../source/data-model/c/c_orderline.md) |  |  | Sales Order Line |
| `c_project_id` | Project | numeric(10,0) | → [C_PROJECT](../../../source/data-model/c/c_project.md) |  |  | Financial Project |
| `c_uom_id` | UOM | numeric(10,0) | → [C_UOM](../../../source/data-model/c/c_uom.md) | yes |  | Unit of Measure |
| `copyfrom` | Copy From | character(1) |  |  |  | Copy From Record |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `statement_timestamp()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `dateconfirm` | Date Confirm | timestamp without time zone |  |  |  | Date Confirm of this Order |
| `datedelivered` | Date Delivered | timestamp without time zone |  |  |  | Date when the product was delivered |
| `datefinish` | Finish Date | timestamp without time zone |  |  |  | Finish or (planned) completion date |
| `datefinishschedule` | Date Finish Schedule | timestamp without time zone |  |  |  | Scheduled Finish date for this Order |
| `dateordered` | Date Ordered | timestamp without time zone |  | yes |  | Date of Order |
| `datepromised` | Date Promised | timestamp without time zone |  | yes |  | Date Order was promised |
| `datestart` | Date Start | timestamp without time zone |  |  |  | Date Start for this Order |
| `datestartschedule` | Date Start Schedule | timestamp without time zone |  | yes |  | Scheduled start date for this Order |
| `description` | Description | character varying(510) |  |  |  | Optional short description of the record |
| `docaction` | Document Action | character(2) |  | yes | `--` &lt;None&gt;, `AP` Approve, `CL` Close, [11 more](#codes) | The targeted status of the document; default `'--'::bpchar` |
| `docstatus` | Document Status | character(2) |  | yes | `??` Unknown, `AP` Approved, `CL` Closed, [9 more](#codes) | The current status of the document; default `'DR'::bpchar` |
| `floatafter` | Float After | numeric |  |  |  | Float After |
| `floatbefored` | Float Before | numeric |  |  |  | Float Before |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system |
| `isapproved` | Approved | character(1) |  | yes | `Y` yes, `N` no | Indicates if this document requires approval; default `'N'::bpchar` |
| `isprinted` | Printed | character(1) |  | yes | `Y` yes, `N` no | Indicates if this document / line is printed; default `'N'::bpchar` |
| `isqtypercentage` | Is Qty Percentage | character(1) |  |  | `Y` yes, `N` no | Indicate that this component is based in % Quantity |
| `issotrx` | Sales Transaction | character(1) |  | yes | `Y` yes, `N` no | This is a Sales Transaction; default `'N'::bpchar` |
| `isselected` | Selected | character(1) |  | yes | `Y` yes, `N` no | Selected; default `'N'::bpchar` |
| `line` | Line No | numeric(10,0) |  | yes |  | Unique line for this document |
| `lot` | Lot No | character varying(20) |  |  |  | Lot number (alphanumeric) |
| `m_attributesetinstance_id` | Attribute Set Instance | numeric(10,0) | → [M_ATTRIBUTESETINSTANCE](../../../source/data-model/m/m_attributesetinstance.md) |  |  | Product Attribute Set Instance |
| `ordertype` | Order Type | character varying(1) |  |  |  | Type of Order: MRP records grouped by source (Sales Order, Purchase Order, Distribution Order, Requisition) |
| `pp_order_id` | Manufacturing Order | numeric(10,0) | PK | yes |  | Manufacturing Order |
| `pp_product_bom_id` | BOM &amp; Formula | numeric(10,0) | → [PP_PRODUCT_BOM](../../../source/data-model/pp/pp_product_bom.md) | yes |  | BOM &amp; Formula |
| `planner_id` | Planner | numeric(10,0) | → [AD_USER](../../../source/data-model/ad/ad_user.md) |  |  | Planner |
| `posted` | Posted | character(1) |  |  | `Y` yes, `N` no | Posting status |
| `priorityrule` | Priority | character(1) |  | yes | `1` Urgent, `3` High, `5` Medium, [2 more](#codes) | Priority of a document |
| `processed` | Processed | character(1) |  | yes | `Y` yes, `N` no | The document has been processed; default `'N'::bpchar` |
| `processing` | Process Now | character(1) |  |  | `Y` yes, `N` no | Process Now |
| `qtybatchsize` | Qty Batch Size | numeric |  |  |  | Qty Batch Size; default `(0)::numeric` |
| `qtybatchs` | Qty Batch | numeric |  |  |  | Qty Batch; default `(0)::numeric` |
| `qtydelivered` | Delivered Quantity | numeric |  | yes |  | Delivered Quantity; default `(0)::numeric` |
| `qtyentered` | Quantity | numeric |  |  |  | The Quantity Entered is based on the selected UoM; default `(1)::numeric` |
| `qtyordered` | Ordered Quantity | numeric |  | yes |  | Ordered Quantity; default `(1)::numeric` |
| `qtyreject` | Qty Reject | numeric |  | yes |  | Qty Reject; default `(0)::numeric` |
| `qtyreserved` | Reserved Quantity | numeric |  |  |  | Reserved Quantity |
| `qtyscrap` | Scrap % | numeric |  | yes |  | Scrap % Quantity for this component; default `(0)::numeric` |
| `scheduletype` | Schedule Type | character varying(1) |  |  |  | Type of schedule; default `'D'::character varying` |
| `serno` | Serial No | character varying(20) |  |  |  | Product Serial Number |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `statement_timestamp()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `user1_id` | User Element List 1 | numeric(10,0) | → [C_ELEMENTVALUE](../../../source/data-model/c/c_elementvalue.md) |  |  | User defined list element #1 |
| `user2_id` | User Element List 2 | numeric(10,0) | → [C_ELEMENTVALUE](../../../source/data-model/c/c_elementvalue.md) (code) |  |  | User defined list element #2 |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `yield` | Yield % | numeric |  | yes |  | The Yield is the percentage of a lot that is expected to be of acceptable wuality may fall below 100 percent; default `(100)::numeric` |
| `ad_orgtrx_id` | Trx Organization | numeric(10,0) | → [AD_ORG](../../../source/data-model/ad/ad_org.md) |  |  | Performing or initiating organization |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `ad_workflow_id` | Workflow | numeric(10,0) | → [AD_WORKFLOW](../../../source/data-model/ad/ad_workflow.md) | yes |  | Workflow or combination of tasks |
| `processedon` | Processed On | numeric |  |  |  | The date+time (expressed in decimal format) when the document has been processed |
| `pp_order_uu` | PP_Order_UU | character varying(36) |  |  |  | PP_Order_UU; default `NULL::character varying` |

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

on delete: NO ACTION (all 15 rows).

| table | columns |
|---|---|
| [AD_ORG](../../../source/data-model/ad/ad_org.md) | pp_order.ad_orgtrx_id → ad_org.ad_org_id |
| [AD_USER](../../../source/data-model/ad/ad_user.md) | pp_order.planner_id → ad_user.ad_user_id |
| [AD_WORKFLOW](../../../source/data-model/ad/ad_workflow.md) | pp_order.ad_workflow_id → ad_workflow.ad_workflow_id |
| [C_ACTIVITY](../../../source/data-model/c/c_activity.md) | pp_order.c_activity_id → c_activity.c_activity_id |
| [C_CAMPAIGN](../../../source/data-model/c/c_campaign.md) | pp_order.c_campaign_id → c_campaign.c_campaign_id |
| [C_DOCTYPE](../../../source/data-model/c/c_doctype.md) | pp_order.c_doctype_id → c_doctype.c_doctype_id |
| [C_ELEMENTVALUE](../../../source/data-model/c/c_elementvalue.md) | pp_order.user1_id → c_elementvalue.c_elementvalue_id |
| [C_ORDERLINE](../../../source/data-model/c/c_orderline.md) | pp_order.c_orderline_id → c_orderline.c_orderline_id |
| [C_PROJECT](../../../source/data-model/c/c_project.md) | pp_order.c_project_id → c_project.c_project_id |
| [C_UOM](../../../source/data-model/c/c_uom.md) | pp_order.c_uom_id → c_uom.c_uom_id |
| [M_ATTRIBUTESETINSTANCE](../../../source/data-model/m/m_attributesetinstance.md) | pp_order.m_attributesetinstance_id → m_attributesetinstance.m_attributesetinstance_id |
| [M_PRODUCT](../../../source/data-model/m/m_product.md) | pp_order.m_product_id → m_product.m_product_id |
| [M_WAREHOUSE](../../../source/data-model/m/m_warehouse.md) | pp_order.m_warehouse_id → m_warehouse.m_warehouse_id |
| [PP_PRODUCT_BOM](../../../source/data-model/pp/pp_product_bom.md) | pp_order.pp_product_bom_id → pp_product_bom.pp_product_bom_id |
| [S_RESOURCE](../../../source/data-model/s/s_resource.md) | pp_order.s_resource_id → s_resource.s_resource_id |

**Declared — referenced by**

on delete: NO ACTION (all 10 rows).

| table | columns |
|---|---|
| [PP_COST_COLLECTOR](../../../source/data-model/pp/pp_cost_collector.md) | pp_cost_collector.pp_order_id → pp_order.pp_order_id |
| [PP_MRP](../../../source/data-model/pp/pp_mrp.md) | pp_mrp.pp_order_id → pp_order.pp_order_id |
| [PP_ORDER_BOM](../../../source/data-model/pp/pp_order_bom.md) | pp_order_bom.pp_order_id → pp_order.pp_order_id |
| [PP_ORDER_BOMLINE](../../../source/data-model/pp/pp_order_bomline.md) | pp_order_bomline.pp_order_id → pp_order.pp_order_id |
| [PP_ORDER_COST](../../../source/data-model/pp/pp_order_cost.md) | pp_order_cost.pp_order_id → pp_order.pp_order_id |
| [PP_ORDER_NODE](../../../source/data-model/pp/pp_order_node.md) | pp_order_node.pp_order_id → pp_order.pp_order_id |
| [PP_ORDER_NODENEXT](../../../source/data-model/pp/pp_order_nodenext.md) | pp_order_nodenext.pp_order_id → pp_order.pp_order_id |
| [PP_ORDER_NODE_ASSET](../../../source/data-model/pp/pp_order_node_asset.md) | pp_order_node_asset.pp_order_id → pp_order.pp_order_id |
| [PP_ORDER_NODE_PRODUCT](../../../source/data-model/pp/pp_order_node_product.md) | pp_order_node_product.pp_order_id → pp_order.pp_order_id |
| [PP_ORDER_WORKFLOW](../../../source/data-model/pp/pp_order_workflow.md) | pp_order_workflow.pp_order_id → pp_order.pp_order_id |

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

## Codes

The values the application's code names for 3 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `DOCACTION` | `--` | &lt;None&gt; |
| `DOCACTION` | `AP` | Approve |
| `DOCACTION` | `CL` | Close |
| `DOCACTION` | `CO` | Complete |
| `DOCACTION` | `IN` | Invalidate |
| `DOCACTION` | `PO` | Post |
| `DOCACTION` | `PR` | Prepare |
| `DOCACTION` | `RA` | Reverse - Accrual |
| `DOCACTION` | `RC` | Reverse - Correct |
| `DOCACTION` | `RE` | Re-activate |
| `DOCACTION` | `RJ` | Reject |
| `DOCACTION` | `VO` | Void |
| `DOCACTION` | `WC` | Wait Complete |
| `DOCACTION` | `XL` | Unlock |
| `DOCSTATUS` | `??` | Unknown |
| `DOCSTATUS` | `AP` | Approved |
| `DOCSTATUS` | `CL` | Closed |
| `DOCSTATUS` | `CO` | Completed |
| `DOCSTATUS` | `DR` | Drafted |
| `DOCSTATUS` | `IN` | Invalid |
| `DOCSTATUS` | `IP` | In Progress |
| `DOCSTATUS` | `NA` | Not Approved |
| `DOCSTATUS` | `RE` | Reversed |
| `DOCSTATUS` | `VO` | Voided |
| `DOCSTATUS` | `WC` | Waiting Confirmation |
| `DOCSTATUS` | `WP` | Waiting Payment |
| `PRIORITYRULE` | `1` | Urgent |
| `PRIORITYRULE` | `3` | High |
| `PRIORITYRULE` | `5` | Medium |
| `PRIORITYRULE` | `7` | Low |
| `PRIORITYRULE` | `9` | Minor |

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

declared: read (all 13 rows).

| actor | name |
|---|---|
| routine | [documentNo](../../../source/logic/documentno.md) |
| routine | `pp_order_bom_header_v` |
| routine | `pp_order_bom_header_vt` |
| routine | `pp_order_bomline_v` |
| routine | `pp_order_bomline_vt` |
| routine | `pp_order_header_v` |
| routine | `pp_order_header_vt` |
| routine | `pp_order_workflow_header_v` |
| routine | `pp_order_workflow_header_vt` |
| routine | `rv_pp_order` |
| routine | `rv_pp_order_bomline` |
| routine | `rv_pp_order_storage` |
| routine | `rv_pp_order_transactions` |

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

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.pp_order.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
