---
title: "PP_COST_COLLECTOR"
order: 1
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.5f2a33
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# PP_COST_COLLECTOR

Area [PP](../../../source/data-model/pp/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.eevolution.model.X_PP_Cost_Collector`, access level 1 - Org.

## Columns

47 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `m_product_id` | Product | numeric(10,0) | → [M_PRODUCT](../../../source/data-model/m/m_product.md) | yes |  | Product, Service, Item |
| `ad_orgtrx_id` | Trx Organization | numeric(10,0) | → [AD_ORG](../../../source/data-model/ad/ad_org.md) |  |  | Performing or initiating organization |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `ad_user_id` | User/Contact | numeric(10,0) | → [AD_USER](../../../source/data-model/ad/ad_user.md) |  |  | User within the system - Internal or Business Partner Contact |
| `c_activity_id` | Activity | numeric(10,0) | → [C_ACTIVITY](../../../source/data-model/c/c_activity.md) |  |  | Business Activity |
| `c_campaign_id` | Campaign | numeric(10,0) | → [C_CAMPAIGN](../../../source/data-model/c/c_campaign.md) |  |  | Marketing Campaign |
| `c_doctypetarget_id` | Target Document Type | numeric(10,0) | → [C_DOCTYPE](../../../source/data-model/c/c_doctype.md) (code) | yes |  | Target document type for conversing documents |
| `c_doctype_id` | Document Type | numeric(10,0) | → [C_DOCTYPE](../../../source/data-model/c/c_doctype.md) | yes |  | Document type or rules |
| `c_project_id` | Project | numeric(10,0) | → [C_PROJECT](../../../source/data-model/c/c_project.md) |  |  | Financial Project |
| `c_uom_id` | UOM | numeric(10,0) | → [C_UOM](../../../source/data-model/c/c_uom.md) |  |  | Unit of Measure |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `statement_timestamp()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `dateacct` | Account Date | timestamp without time zone |  | yes |  | Accounting Date |
| `description` | Description | character varying(255) |  |  |  | Optional short description of the record |
| `docaction` | Document Action | character(2) |  |  | `--` &lt;None&gt;, `AP` Approve, `CL` Close, [11 more](#codes) | The targeted status of the document; default `'CO'::bpchar` |
| `docstatus` | Document Status | character(2) |  |  | `??` Unknown, `AP` Approved, `CL` Closed, [9 more](#codes) | The current status of the document; default `'DR'::bpchar` |
| `durationreal` | Duration Real | numeric |  |  |  | Duration Real |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system |
| `isbatchtime` | Is Batch Time | character(1) |  |  | `Y` yes, `N` no | Is Batch Time; default `'N'::bpchar` |
| `m_attributesetinstance_id` | Attribute Set Instance | numeric(10,0) | → [M_ATTRIBUTESETINSTANCE](../../../source/data-model/m/m_attributesetinstance.md) |  |  | Product Attribute Set Instance |
| `m_locator_id` | Locator | numeric(10,0) | → [M_LOCATOR](../../../source/data-model/m/m_locator.md) | yes |  | Warehouse Locator |
| `m_warehouse_id` | Warehouse | numeric(10,0) | → [M_WAREHOUSE](../../../source/data-model/m/m_warehouse.md) | yes |  | Storage Warehouse and Service Point |
| `movementdate` | Movement Date | timestamp without time zone |  | yes |  | Date a product was moved in or out of inventory |
| `movementqty` | Movement Quantity | numeric |  | yes |  | Quantity of a product moved.; default `(0)::numeric` |
| `pp_cost_collector_id` | Manufacturing Cost Collector | numeric(10,0) | PK | yes |  | Manufacturing Cost Collector |
| `pp_order_bomline_id` | Manufacturing Order BOM Line | numeric(10,0) | → [PP_ORDER_BOMLINE](../../../source/data-model/pp/pp_order_bomline.md) |  |  | Manufacturing Order BOM Line |
| `pp_order_id` | Manufacturing Order | numeric(10,0) | → [PP_ORDER](../../../source/data-model/pp/pp_order.md) | yes |  | Manufacturing Order |
| `pp_order_node_id` | Manufacturing Order Activity | numeric(10,0) | → [PP_ORDER_NODE](../../../source/data-model/pp/pp_order_node.md) |  |  | Workflow Node (activity), step or process |
| `pp_order_workflow_id` | Manufacturing Order Workflow | numeric(10,0) | → [PP_ORDER_WORKFLOW](../../../source/data-model/pp/pp_order_workflow.md) |  |  | Manufacturing Order Workflow |
| `posted` | Posted | character(1) |  | yes | `Y` yes, `N` no | Posting status |
| `processed` | Processed | character(1) |  | yes | `Y` yes, `N` no | The document has been processed |
| `processing` | Process Now | character(1) |  |  | `Y` yes, `N` no | Process Now |
| `qtyreject` | Qty Reject | numeric |  |  |  | Qty Reject; default `(0)::numeric` |
| `s_resource_id` | Resource | numeric(10,0) | → [S_RESOURCE](../../../source/data-model/s/s_resource.md) | yes |  | Resource |
| `scrappedqty` | Scrapped Quantity | numeric |  |  |  | The Quantity scrapped due to QA issues; default `(0)::numeric` |
| `setuptimereal` | Setup Time Real | numeric |  |  |  | Setup Time Real; default `(0)::numeric` |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `statement_timestamp()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `user1_id` | User Element List 1 | numeric(10,0) | → [AD_USER](../../../source/data-model/ad/ad_user.md) (code) |  |  | User defined list element #1 |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `user2_id` | User Element List 2 | numeric(10,0) | → [AD_USER](../../../source/data-model/ad/ad_user.md) (code) |  |  | User defined list element #2 |
| `reversal_id` | Reversal ID | numeric(10,0) | → [PP_COST_COLLECTOR](../../../source/data-model/pp/pp_cost_collector.md) |  |  | ID of document reversal |
| `costcollectortype` | Cost Collector Type | character varying(3) |  | yes | `100` Material Receipt, `110` Component Issue, `120` Usage Variance, [4 more](#codes) | Transaction Type for Manufacturing Management |
| `issubcontracting` | Is Subcontracting | character(1) |  |  | `Y` yes, `N` no | Is Subcontracting |
| `documentno` | Document No | character varying(30) |  | yes |  | Document sequence number of the document |
| `processedon` | Processed On | numeric |  |  |  | The date+time (expressed in decimal format) when the document has been processed |
| `pp_cost_collector_uu` | PP_Cost_Collector_UU | character varying(36) |  |  |  | PP_Cost_Collector_UU; default `NULL::character varying` |

## Check constraints

| name | expression |
|---|---|
| `pp_cost_collector.pp_cost_collector_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `pp_cost_collector.pp_cost_collector_isbatchtime_check` | `isbatchtime = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `pp_cost_collector.pp_cost_collector_issubcontracting_check` | `issubcontracting = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `pp_cost_collector.pp_cost_collector_processed_check` | `processed = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

on delete: NO ACTION (all 17 rows).

| table | columns |
|---|---|
| [AD_ORG](../../../source/data-model/ad/ad_org.md) | pp_cost_collector.ad_orgtrx_id → ad_org.ad_org_id |
| [AD_USER](../../../source/data-model/ad/ad_user.md) | pp_cost_collector.ad_user_id → ad_user.ad_user_id |
| [C_ACTIVITY](../../../source/data-model/c/c_activity.md) | pp_cost_collector.c_activity_id → c_activity.c_activity_id |
| [C_CAMPAIGN](../../../source/data-model/c/c_campaign.md) | pp_cost_collector.c_campaign_id → c_campaign.c_campaign_id |
| [C_DOCTYPE](../../../source/data-model/c/c_doctype.md) | pp_cost_collector.c_doctype_id → c_doctype.c_doctype_id |
| [C_PROJECT](../../../source/data-model/c/c_project.md) | pp_cost_collector.c_project_id → c_project.c_project_id |
| [C_UOM](../../../source/data-model/c/c_uom.md) | pp_cost_collector.c_uom_id → c_uom.c_uom_id |
| [M_ATTRIBUTESETINSTANCE](../../../source/data-model/m/m_attributesetinstance.md) | pp_cost_collector.m_attributesetinstance_id → m_attributesetinstance.m_attributesetinstance_id |
| [M_LOCATOR](../../../source/data-model/m/m_locator.md) | pp_cost_collector.m_locator_id → m_locator.m_locator_id |
| [M_PRODUCT](../../../source/data-model/m/m_product.md) | pp_cost_collector.m_product_id → m_product.m_product_id |
| [M_WAREHOUSE](../../../source/data-model/m/m_warehouse.md) | pp_cost_collector.m_warehouse_id → m_warehouse.m_warehouse_id |
| [PP_COST_COLLECTOR](../../../source/data-model/pp/pp_cost_collector.md) | pp_cost_collector.reversal_id → pp_cost_collector.pp_cost_collector_id |
| [PP_ORDER](../../../source/data-model/pp/pp_order.md) | pp_cost_collector.pp_order_id → pp_order.pp_order_id |
| [PP_ORDER_BOMLINE](../../../source/data-model/pp/pp_order_bomline.md) | pp_cost_collector.pp_order_bomline_id → pp_order_bomline.pp_order_bomline_id |
| [PP_ORDER_NODE](../../../source/data-model/pp/pp_order_node.md) | pp_cost_collector.pp_order_node_id → pp_order_node.pp_order_node_id |
| [PP_ORDER_WORKFLOW](../../../source/data-model/pp/pp_order_workflow.md) | pp_cost_collector.pp_order_workflow_id → pp_order_workflow.pp_order_workflow_id |
| [S_RESOURCE](../../../source/data-model/s/s_resource.md) | pp_cost_collector.s_resource_id → s_resource.s_resource_id |

**Declared — referenced by**

on delete: NO ACTION (all 6 rows).

| table | columns |
|---|---|
| [C_ORDERLINE](../../../source/data-model/c/c_orderline.md) | c_orderline.pp_cost_collector_id → pp_cost_collector.pp_cost_collector_id |
| [HR_MOVEMENT](../../../source/data-model/hr/hr_movement.md) | hr_movement.pp_cost_collector_id → pp_cost_collector.pp_cost_collector_id |
| [M_COSTDETAIL](../../../source/data-model/m/m_costdetail.md) | m_costdetail.pp_cost_collector_id → pp_cost_collector.pp_cost_collector_id |
| [M_TRANSACTION](../../../source/data-model/m/m_transaction.md) | m_transaction.pp_cost_collector_id → pp_cost_collector.pp_cost_collector_id |
| [PP_COST_COLLECTOR](../../../source/data-model/pp/pp_cost_collector.md) | pp_cost_collector.reversal_id → pp_cost_collector.pp_cost_collector_id |
| [PP_COST_COLLECTORMA](../../../source/data-model/pp/pp_cost_collectorma.md) | pp_cost_collectorma.pp_cost_collector_id → pp_cost_collector.pp_cost_collector_id |

```mermaid
erDiagram
  AD_ORG ||--o{ PP_COST_COLLECTOR : ""
  AD_USER ||--o{ PP_COST_COLLECTOR : ""
  C_ACTIVITY ||--o{ PP_COST_COLLECTOR : ""
  C_CAMPAIGN ||--o{ PP_COST_COLLECTOR : ""
  C_DOCTYPE ||--o{ PP_COST_COLLECTOR : ""
  C_PROJECT ||--o{ PP_COST_COLLECTOR : ""
  C_UOM ||--o{ PP_COST_COLLECTOR : ""
  M_ATTRIBUTESETINSTANCE ||--o{ PP_COST_COLLECTOR : ""
  M_LOCATOR ||--o{ PP_COST_COLLECTOR : ""
  M_PRODUCT ||--o{ PP_COST_COLLECTOR : ""
  M_WAREHOUSE ||--o{ PP_COST_COLLECTOR : ""
  PP_COST_COLLECTOR ||--o{ C_ORDERLINE : ""
  PP_COST_COLLECTOR ||--o{ HR_MOVEMENT : ""
  PP_COST_COLLECTOR ||--o{ M_COSTDETAIL : ""
  PP_COST_COLLECTOR ||--o{ M_TRANSACTION : ""
  PP_COST_COLLECTOR ||--o{ PP_COST_COLLECTOR : ""
  PP_COST_COLLECTOR ||--o{ PP_COST_COLLECTORMA : ""
  PP_ORDER ||--o{ PP_COST_COLLECTOR : ""
  PP_ORDER_BOMLINE ||--o{ PP_COST_COLLECTOR : ""
  PP_ORDER_NODE ||--o{ PP_COST_COLLECTOR : ""
  PP_ORDER_WORKFLOW ||--o{ PP_COST_COLLECTOR : ""
  S_RESOURCE ||--o{ PP_COST_COLLECTOR : ""
```

## Codes

The values the application's code names for 3 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `COSTCOLLECTORTYPE` | `100` | Material Receipt |
| `COSTCOLLECTORTYPE` | `110` | Component Issue |
| `COSTCOLLECTORTYPE` | `120` | Usage Variance |
| `COSTCOLLECTORTYPE` | `130` | Method Change Variance |
| `COSTCOLLECTORTYPE` | `140` | Rate Variance |
| `COSTCOLLECTORTYPE` | `150` | Mix Variance |
| `COSTCOLLECTORTYPE` | `160` | Activity Control |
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
| routine | `rv_pp_order_transactions` | read |  |  |

## Schema history

68 change(s); the latest:

| applied | release | operation | tickets |
|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.pp_cost_collector.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
