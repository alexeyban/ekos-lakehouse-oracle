---
title: "Data dictionary — PP"
order: 1
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-DICT
purpose: "Every source column with its business name, meaning and allowed values."
owner: "Data Steward"
status: generated
version: 2.0f1a03
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# Data dictionary — PP

Every column of area **PP**. Allowed values come from code lists, the application model's yes/no columns, check constraints and references; no value is ever read from a row.

| table | column | type | nullable | logical type | business name | description | allowed values |
|---|---|---|---|---|---|---|---|
| [PP_COST_COLLECTOR](../../source/data-model/pp/pp_cost_collector.md) | `m_product_id` | numeric(10,0) | no | identifier | Product | Product, Service, Item | → [M_PRODUCT](../../source/data-model/m/m_product.md) |
| [PP_COST_COLLECTOR](../../source/data-model/pp/pp_cost_collector.md) | `ad_orgtrx_id` | numeric(10,0) | yes | identifier | Trx Organization | Performing or initiating organization | → [AD_ORG](../../source/data-model/ad/ad_org.md) |
| [PP_COST_COLLECTOR](../../source/data-model/pp/pp_cost_collector.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [PP_COST_COLLECTOR](../../source/data-model/pp/pp_cost_collector.md) | `ad_user_id` | numeric(10,0) | yes | identifier | User/Contact | User within the system - Internal or Business Partner Contact | → [AD_USER](../../source/data-model/ad/ad_user.md) |
| [PP_COST_COLLECTOR](../../source/data-model/pp/pp_cost_collector.md) | `c_activity_id` | numeric(10,0) | yes | identifier | Activity | Business Activity | → [C_ACTIVITY](../../source/data-model/c/c_activity.md) |
| [PP_COST_COLLECTOR](../../source/data-model/pp/pp_cost_collector.md) | `c_campaign_id` | numeric(10,0) | yes | identifier | Campaign | Marketing Campaign | → [C_CAMPAIGN](../../source/data-model/c/c_campaign.md) |
| [PP_COST_COLLECTOR](../../source/data-model/pp/pp_cost_collector.md) | `c_doctypetarget_id` | numeric(10,0) | no | identifier | Target Document Type | Target document type for conversing documents | → [C_DOCTYPE](../../source/data-model/c/c_doctype.md) |
| [PP_COST_COLLECTOR](../../source/data-model/pp/pp_cost_collector.md) | `c_doctype_id` | numeric(10,0) | no | identifier | Document Type | Document type or rules | → [C_DOCTYPE](../../source/data-model/c/c_doctype.md) |
| [PP_COST_COLLECTOR](../../source/data-model/pp/pp_cost_collector.md) | `c_project_id` | numeric(10,0) | yes | identifier | Project | Financial Project | → [C_PROJECT](../../source/data-model/c/c_project.md) |
| [PP_COST_COLLECTOR](../../source/data-model/pp/pp_cost_collector.md) | `c_uom_id` | numeric(10,0) | yes | identifier | UOM | Unit of Measure | → [C_UOM](../../source/data-model/c/c_uom.md) |
| [PP_COST_COLLECTOR](../../source/data-model/pp/pp_cost_collector.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [PP_COST_COLLECTOR](../../source/data-model/pp/pp_cost_collector.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [PP_COST_COLLECTOR](../../source/data-model/pp/pp_cost_collector.md) | `dateacct` | timestamp without time zone | no | timestamp | Account Date | Accounting Date |  |
| [PP_COST_COLLECTOR](../../source/data-model/pp/pp_cost_collector.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [PP_COST_COLLECTOR](../../source/data-model/pp/pp_cost_collector.md) | `docaction` | character(2) | yes | code | Document Action | The targeted status of the document | `--` = &lt;None&gt;; `AP` = Approve; `CL` = Close; `CO` = Complete; `IN` = Invalidate; `PO` = Post; `PR` = Prepare; `RA` = Reverse - Accrual; [and 6 more](../../source/data-model/pp/pp_cost_collector.md#codes) |
| [PP_COST_COLLECTOR](../../source/data-model/pp/pp_cost_collector.md) | `docstatus` | character(2) | yes | code | Document Status | The current status of the document | `??` = Unknown; `AP` = Approved; `CL` = Closed; `CO` = Completed; `DR` = Drafted; `IN` = Invalid; `IP` = In Progress; `NA` = Not Approved; [and 4 more](../../source/data-model/pp/pp_cost_collector.md#codes) |
| [PP_COST_COLLECTOR](../../source/data-model/pp/pp_cost_collector.md) | `durationreal` | numeric | yes | number | Duration Real | Duration Real |  |
| [PP_COST_COLLECTOR](../../source/data-model/pp/pp_cost_collector.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [PP_COST_COLLECTOR](../../source/data-model/pp/pp_cost_collector.md) | `isbatchtime` | character(1) | yes | flag | Is Batch Time | Is Batch Time | `Y`, `N`<br>check `isbatchtime = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [PP_COST_COLLECTOR](../../source/data-model/pp/pp_cost_collector.md) | `m_attributesetinstance_id` | numeric(10,0) | yes | identifier | Attribute Set Instance | Product Attribute Set Instance | → [M_ATTRIBUTESETINSTANCE](../../source/data-model/m/m_attributesetinstance.md) |
| [PP_COST_COLLECTOR](../../source/data-model/pp/pp_cost_collector.md) | `m_locator_id` | numeric(10,0) | no | identifier | Locator | Warehouse Locator | → [M_LOCATOR](../../source/data-model/m/m_locator.md) |
| [PP_COST_COLLECTOR](../../source/data-model/pp/pp_cost_collector.md) | `m_warehouse_id` | numeric(10,0) | no | identifier | Warehouse | Storage Warehouse and Service Point | → [M_WAREHOUSE](../../source/data-model/m/m_warehouse.md) |
| [PP_COST_COLLECTOR](../../source/data-model/pp/pp_cost_collector.md) | `movementdate` | timestamp without time zone | no | timestamp | Movement Date | Date a product was moved in or out of inventory |  |
| [PP_COST_COLLECTOR](../../source/data-model/pp/pp_cost_collector.md) | `movementqty` | numeric | no | quantity | Movement Quantity | Quantity of a product moved. |  |
| [PP_COST_COLLECTOR](../../source/data-model/pp/pp_cost_collector.md) | `pp_cost_collector_id` | numeric(10,0) | no | identifier | Manufacturing Cost Collector | Manufacturing Cost Collector |  |
| [PP_COST_COLLECTOR](../../source/data-model/pp/pp_cost_collector.md) | `pp_order_bomline_id` | numeric(10,0) | yes | identifier | Manufacturing Order BOM Line | Manufacturing Order BOM Line | → [PP_ORDER_BOMLINE](../../source/data-model/pp/pp_order_bomline.md) |
| [PP_COST_COLLECTOR](../../source/data-model/pp/pp_cost_collector.md) | `pp_order_id` | numeric(10,0) | no | identifier | Manufacturing Order | Manufacturing Order | → [PP_ORDER](../../source/data-model/pp/pp_order.md) |
| [PP_COST_COLLECTOR](../../source/data-model/pp/pp_cost_collector.md) | `pp_order_node_id` | numeric(10,0) | yes | identifier | Manufacturing Order Activity | Workflow Node (activity), step or process | → [PP_ORDER_NODE](../../source/data-model/pp/pp_order_node.md) |
| [PP_COST_COLLECTOR](../../source/data-model/pp/pp_cost_collector.md) | `pp_order_workflow_id` | numeric(10,0) | yes | identifier | Manufacturing Order Workflow | Manufacturing Order Workflow | → [PP_ORDER_WORKFLOW](../../source/data-model/pp/pp_order_workflow.md) |
| [PP_COST_COLLECTOR](../../source/data-model/pp/pp_cost_collector.md) | `posted` | character(1) | no | flag | Posted | Posting status | `Y`, `N` |
| [PP_COST_COLLECTOR](../../source/data-model/pp/pp_cost_collector.md) | `processed` | character(1) | no | flag | Processed | The document has been processed | `Y`, `N`<br>check `processed = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [PP_COST_COLLECTOR](../../source/data-model/pp/pp_cost_collector.md) | `processing` | character(1) | yes | flag | Process Now | Process Now | `Y`, `N` |
| [PP_COST_COLLECTOR](../../source/data-model/pp/pp_cost_collector.md) | `qtyreject` | numeric | yes | quantity | Qty Reject | Qty Reject |  |
| [PP_COST_COLLECTOR](../../source/data-model/pp/pp_cost_collector.md) | `s_resource_id` | numeric(10,0) | no | identifier | Resource | Resource | → [S_RESOURCE](../../source/data-model/s/s_resource.md) |
| [PP_COST_COLLECTOR](../../source/data-model/pp/pp_cost_collector.md) | `scrappedqty` | numeric | yes | quantity | Scrapped Quantity | The Quantity scrapped due to QA issues |  |
| [PP_COST_COLLECTOR](../../source/data-model/pp/pp_cost_collector.md) | `setuptimereal` | numeric | yes | number | Setup Time Real | Setup Time Real |  |
| [PP_COST_COLLECTOR](../../source/data-model/pp/pp_cost_collector.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [PP_COST_COLLECTOR](../../source/data-model/pp/pp_cost_collector.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [PP_COST_COLLECTOR](../../source/data-model/pp/pp_cost_collector.md) | `user1_id` | numeric(10,0) | yes | identifier | User Element List 1 | User defined list element #1 | → [AD_USER](../../source/data-model/ad/ad_user.md) |
| [PP_COST_COLLECTOR](../../source/data-model/pp/pp_cost_collector.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [PP_COST_COLLECTOR](../../source/data-model/pp/pp_cost_collector.md) | `user2_id` | numeric(10,0) | yes | identifier | User Element List 2 | User defined list element #2 | → [AD_USER](../../source/data-model/ad/ad_user.md) |
| [PP_COST_COLLECTOR](../../source/data-model/pp/pp_cost_collector.md) | `reversal_id` | numeric(10,0) | yes | identifier | Reversal ID | ID of document reversal | → [PP_COST_COLLECTOR](../../source/data-model/pp/pp_cost_collector.md) |
| [PP_COST_COLLECTOR](../../source/data-model/pp/pp_cost_collector.md) | `costcollectortype` | character varying(3) | no | code | Cost Collector Type | Transaction Type for Manufacturing Management | `100` = Material Receipt; `110` = Component Issue; `120` = Usage Variance; `130` = Method Change Variance; `140` = Rate Variance; `150` = Mix Variance; `160` = Activity Control |
| [PP_COST_COLLECTOR](../../source/data-model/pp/pp_cost_collector.md) | `issubcontracting` | character(1) | yes | flag | Is Subcontracting | Is Subcontracting | `Y`, `N`<br>check `issubcontracting = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [PP_COST_COLLECTOR](../../source/data-model/pp/pp_cost_collector.md) | `documentno` | character varying(30) | no | text | Document No | Document sequence number of the document |  |
| [PP_COST_COLLECTOR](../../source/data-model/pp/pp_cost_collector.md) | `processedon` | numeric | yes | number | Processed On | The date+time (expressed in decimal format) when the document has been processed |  |
| [PP_COST_COLLECTOR](../../source/data-model/pp/pp_cost_collector.md) | `pp_cost_collector_uu` | character varying(36) | yes | text | PP_Cost_Collector_UU | PP_Cost_Collector_UU |  |
| [PP_COST_COLLECTORMA](../../source/data-model/pp/pp_cost_collectorma.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [PP_COST_COLLECTORMA](../../source/data-model/pp/pp_cost_collectorma.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [PP_COST_COLLECTORMA](../../source/data-model/pp/pp_cost_collectorma.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [PP_COST_COLLECTORMA](../../source/data-model/pp/pp_cost_collectorma.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [PP_COST_COLLECTORMA](../../source/data-model/pp/pp_cost_collectorma.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [PP_COST_COLLECTORMA](../../source/data-model/pp/pp_cost_collectorma.md) | `m_attributesetinstance_id` | numeric(10,0) | no | identifier | Attribute Set Instance | Product Attribute Set Instance | → [M_ATTRIBUTESETINSTANCE](../../source/data-model/m/m_attributesetinstance.md) |
| [PP_COST_COLLECTORMA](../../source/data-model/pp/pp_cost_collectorma.md) | `movementqty` | numeric | no | quantity | Movement Quantity | Quantity of a product moved. |  |
| [PP_COST_COLLECTORMA](../../source/data-model/pp/pp_cost_collectorma.md) | `pp_cost_collectorma_id` | numeric(10,0) | no | identifier | Manufacturing Order MA | Manufacturing Order MA |  |
| [PP_COST_COLLECTORMA](../../source/data-model/pp/pp_cost_collectorma.md) | `pp_cost_collector_id` | numeric(10,0) | no | identifier | Manufacturing Cost Collector | Manufacturing Cost Collector | → [PP_COST_COLLECTOR](../../source/data-model/pp/pp_cost_collector.md) |
| [PP_COST_COLLECTORMA](../../source/data-model/pp/pp_cost_collectorma.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [PP_COST_COLLECTORMA](../../source/data-model/pp/pp_cost_collectorma.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [PP_COST_COLLECTORMA](../../source/data-model/pp/pp_cost_collectorma.md) | `pp_cost_collectorma_uu` | character varying(36) | yes | text | PP_Cost_CollectorMA_UU | PP_Cost_CollectorMA_UU |  |
| [PP_MRP](../../source/data-model/pp/pp_mrp.md) | `name` | character varying(120) | yes | text | Name | Alphanumeric identifier of the entity |  |
| [PP_MRP](../../source/data-model/pp/pp_mrp.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [PP_MRP](../../source/data-model/pp/pp_mrp.md) | `c_bpartner_id` | numeric(10,0) | yes | identifier | Business Partner | Identifies a Business Partner | → [C_BPARTNER](../../source/data-model/c/c_bpartner.md) |
| [PP_MRP](../../source/data-model/pp/pp_mrp.md) | `c_orderline_id` | numeric(10,0) | yes | identifier | Sales Order Line | Sales Order Line | → [C_ORDERLINE](../../source/data-model/c/c_orderline.md) |
| [PP_MRP](../../source/data-model/pp/pp_mrp.md) | `c_order_id` | numeric(10,0) | yes | identifier | Order | Order | → [C_ORDER](../../source/data-model/c/c_order.md) |
| [PP_MRP](../../source/data-model/pp/pp_mrp.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [PP_MRP](../../source/data-model/pp/pp_mrp.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [PP_MRP](../../source/data-model/pp/pp_mrp.md) | `dateconfirm` | timestamp without time zone | yes | timestamp | Date Confirm | Date Confirm of this Order |  |
| [PP_MRP](../../source/data-model/pp/pp_mrp.md) | `datefinishschedule` | timestamp without time zone | yes | timestamp | Date Finish Schedule | Scheduled Finish date for this Order |  |
| [PP_MRP](../../source/data-model/pp/pp_mrp.md) | `dateordered` | timestamp without time zone | no | timestamp | Date Ordered | Date of Order |  |
| [PP_MRP](../../source/data-model/pp/pp_mrp.md) | `datepromised` | timestamp without time zone | no | timestamp | Date Promised | Date Order was promised |  |
| [PP_MRP](../../source/data-model/pp/pp_mrp.md) | `datesimulation` | timestamp without time zone | yes | timestamp | Date Simulation | Simulation date for this Material Plan |  |
| [PP_MRP](../../source/data-model/pp/pp_mrp.md) | `datestart` | timestamp without time zone | yes | timestamp | Date Start | Date Start for this Order |  |
| [PP_MRP](../../source/data-model/pp/pp_mrp.md) | `datestartschedule` | timestamp without time zone | yes | timestamp | Date Start Schedule | Scheduled start date for this Order |  |
| [PP_MRP](../../source/data-model/pp/pp_mrp.md) | `description` | character varying(1020) | yes | text | Description | Optional short description of the record |  |
| [PP_MRP](../../source/data-model/pp/pp_mrp.md) | `docstatus` | character varying(2) | yes | code | Document Status | The current status of the document | `??` = Unknown; `AP` = Approved; `CL` = Closed; `CO` = Completed; `DR` = Drafted; `IN` = Invalid; `IP` = In Progress; `NA` = Not Approved; [and 4 more](../../source/data-model/pp/pp_mrp.md#codes) |
| [PP_MRP](../../source/data-model/pp/pp_mrp.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [PP_MRP](../../source/data-model/pp/pp_mrp.md) | `isavailable` | character(1) | yes | flag | Available | Resource is available | `Y`, `N`<br>check `isavailable = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [PP_MRP](../../source/data-model/pp/pp_mrp.md) | `m_forecastline_id` | numeric(10,0) | yes | identifier | Forecast Line | Forecast Line | → [M_FORECASTLINE](../../source/data-model/m/m_forecastline.md) |
| [PP_MRP](../../source/data-model/pp/pp_mrp.md) | `m_forecast_id` | numeric(10,0) | yes | identifier | Forecast | Material Forecast | → [M_FORECAST](../../source/data-model/m/m_forecast.md) |
| [PP_MRP](../../source/data-model/pp/pp_mrp.md) | `m_product_id` | numeric(10,0) | yes | identifier | Product | Product, Service, Item | → [M_PRODUCT](../../source/data-model/m/m_product.md) |
| [PP_MRP](../../source/data-model/pp/pp_mrp.md) | `m_requisitionline_id` | numeric(10,0) | yes | identifier | Requisition Line | Material Requisition Line | → [M_REQUISITIONLINE](../../source/data-model/m/m_requisitionline.md) |
| [PP_MRP](../../source/data-model/pp/pp_mrp.md) | `m_requisition_id` | numeric(10,0) | yes | identifier | Requisition | Material Requisition | → [M_REQUISITION](../../source/data-model/m/m_requisition.md) |
| [PP_MRP](../../source/data-model/pp/pp_mrp.md) | `m_warehouse_id` | numeric(10,0) | no | identifier | Warehouse | Storage Warehouse and Service Point | → [M_WAREHOUSE](../../source/data-model/m/m_warehouse.md) |
| [PP_MRP](../../source/data-model/pp/pp_mrp.md) | `pp_mrp_id` | numeric(10,0) | no | identifier | Material Requirement Planning | MRP ID |  |
| [PP_MRP](../../source/data-model/pp/pp_mrp.md) | `pp_order_bomline_id` | numeric(10,0) | yes | identifier | Manufacturing Order BOM Line | Manufacturing Order BOM Line | → [PP_ORDER_BOMLINE](../../source/data-model/pp/pp_order_bomline.md) |
| [PP_MRP](../../source/data-model/pp/pp_mrp.md) | `pp_order_id` | numeric(10,0) | yes | identifier | Manufacturing Order | Manufacturing Order | → [PP_ORDER](../../source/data-model/pp/pp_order.md) |
| [PP_MRP](../../source/data-model/pp/pp_mrp.md) | `planner_id` | numeric(10,0) | yes | identifier | Planner | Planner | → [AD_USER](../../source/data-model/ad/ad_user.md) |
| [PP_MRP](../../source/data-model/pp/pp_mrp.md) | `priority` | character varying(10) | yes | text | Priority | Indicates if this request is of a high, medium or low priority. |  |
| [PP_MRP](../../source/data-model/pp/pp_mrp.md) | `qty` | numeric | yes | quantity | Quantity | Quantity |  |
| [PP_MRP](../../source/data-model/pp/pp_mrp.md) | `s_resource_id` | numeric(10,0) | yes | identifier | Resource | Resource | → [S_RESOURCE](../../source/data-model/s/s_resource.md) |
| [PP_MRP](../../source/data-model/pp/pp_mrp.md) | `ordertype` | character varying(3) | yes | code | Order Type | Type of Order: MRP records grouped by source (Sales Order, Purchase Order, Distribution Order, Requisition) | `DOO` = Distribution Order; `FCT` = Forecast; `MOP` = Manufacturing Order; `POO` = Purchase Order; `POR` = Material Requisition; `SOO` = Sales Order; `STK` = Safety Stock |
| [PP_MRP](../../source/data-model/pp/pp_mrp.md) | `typemrp` | character(1) | yes | code | MRP Type | MRP Type determines whether a record is demand or supply | `D` = Demand; `S` = Supply |
| [PP_MRP](../../source/data-model/pp/pp_mrp.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [PP_MRP](../../source/data-model/pp/pp_mrp.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [PP_MRP](../../source/data-model/pp/pp_mrp.md) | `value` | character varying(80) | no | text | Search Key | Search key for the record in the format required - must be unique |  |
| [PP_MRP](../../source/data-model/pp/pp_mrp.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [PP_MRP](../../source/data-model/pp/pp_mrp.md) | `version` | numeric | yes | number | Version | Version of the table definition |  |
| [PP_MRP](../../source/data-model/pp/pp_mrp.md) | `dd_order_id` | numeric(10,0) | yes | identifier | Distribution Order | Distribution Order | → [DD_ORDER](../../source/data-model/dd/dd_order.md) |
| [PP_MRP](../../source/data-model/pp/pp_mrp.md) | `dd_orderline_id` | numeric(10,0) | yes | identifier | Distribution Order Line | Distribution Order Line | → [DD_ORDERLINE](../../source/data-model/dd/dd_orderline.md) |
| [PP_MRP](../../source/data-model/pp/pp_mrp.md) | `pp_mrp_uu` | character varying(36) | yes | text | PP_MRP_UU | PP_MRP_UU |  |
| [PP_ORDER](../../source/data-model/pp/pp_order.md) | `documentno` | character varying(60) | no | text | Document No | Document sequence number of the document |  |
| [PP_ORDER](../../source/data-model/pp/pp_order.md) | `s_resource_id` | numeric(10,0) | no | identifier | Resource | Resource | → [S_RESOURCE](../../source/data-model/s/s_resource.md) |
| [PP_ORDER](../../source/data-model/pp/pp_order.md) | `m_product_id` | numeric(10,0) | no | identifier | Product | Product, Service, Item | → [M_PRODUCT](../../source/data-model/m/m_product.md) |
| [PP_ORDER](../../source/data-model/pp/pp_order.md) | `m_warehouse_id` | numeric(10,0) | no | identifier | Warehouse | Storage Warehouse and Service Point | → [M_WAREHOUSE](../../source/data-model/m/m_warehouse.md) |
| [PP_ORDER](../../source/data-model/pp/pp_order.md) | `assay` | numeric | yes | number | Quantity Assay | Indicated the Quantity Assay to use into Quality Order |  |
| [PP_ORDER](../../source/data-model/pp/pp_order.md) | `c_activity_id` | numeric(10,0) | yes | identifier | Activity | Business Activity | → [C_ACTIVITY](../../source/data-model/c/c_activity.md) |
| [PP_ORDER](../../source/data-model/pp/pp_order.md) | `c_campaign_id` | numeric(10,0) | yes | identifier | Campaign | Marketing Campaign | → [C_CAMPAIGN](../../source/data-model/c/c_campaign.md) |
| [PP_ORDER](../../source/data-model/pp/pp_order.md) | `c_doctypetarget_id` | numeric(10,0) | no | identifier | Target Document Type | Target document type for conversing documents | → [C_DOCTYPE](../../source/data-model/c/c_doctype.md) |
| [PP_ORDER](../../source/data-model/pp/pp_order.md) | `c_doctype_id` | numeric(10,0) | yes | identifier | Document Type | Document type or rules | → [C_DOCTYPE](../../source/data-model/c/c_doctype.md) |
| [PP_ORDER](../../source/data-model/pp/pp_order.md) | `c_orderline_id` | numeric(10,0) | yes | identifier | Sales Order Line | Sales Order Line | → [C_ORDERLINE](../../source/data-model/c/c_orderline.md) |
| [PP_ORDER](../../source/data-model/pp/pp_order.md) | `c_project_id` | numeric(10,0) | yes | identifier | Project | Financial Project | → [C_PROJECT](../../source/data-model/c/c_project.md) |
| [PP_ORDER](../../source/data-model/pp/pp_order.md) | `c_uom_id` | numeric(10,0) | no | identifier | UOM | Unit of Measure | → [C_UOM](../../source/data-model/c/c_uom.md) |
| [PP_ORDER](../../source/data-model/pp/pp_order.md) | `copyfrom` | character(1) | yes | text | Copy From | Copy From Record |  |
| [PP_ORDER](../../source/data-model/pp/pp_order.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [PP_ORDER](../../source/data-model/pp/pp_order.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [PP_ORDER](../../source/data-model/pp/pp_order.md) | `dateconfirm` | timestamp without time zone | yes | timestamp | Date Confirm | Date Confirm of this Order |  |
| [PP_ORDER](../../source/data-model/pp/pp_order.md) | `datedelivered` | timestamp without time zone | yes | timestamp | Date Delivered | Date when the product was delivered |  |
| [PP_ORDER](../../source/data-model/pp/pp_order.md) | `datefinish` | timestamp without time zone | yes | timestamp | Finish Date | Finish or (planned) completion date |  |
| [PP_ORDER](../../source/data-model/pp/pp_order.md) | `datefinishschedule` | timestamp without time zone | yes | timestamp | Date Finish Schedule | Scheduled Finish date for this Order |  |
| [PP_ORDER](../../source/data-model/pp/pp_order.md) | `dateordered` | timestamp without time zone | no | timestamp | Date Ordered | Date of Order |  |
| [PP_ORDER](../../source/data-model/pp/pp_order.md) | `datepromised` | timestamp without time zone | no | timestamp | Date Promised | Date Order was promised |  |
| [PP_ORDER](../../source/data-model/pp/pp_order.md) | `datestart` | timestamp without time zone | yes | timestamp | Date Start | Date Start for this Order |  |
| [PP_ORDER](../../source/data-model/pp/pp_order.md) | `datestartschedule` | timestamp without time zone | no | timestamp | Date Start Schedule | Scheduled start date for this Order |  |
| [PP_ORDER](../../source/data-model/pp/pp_order.md) | `description` | character varying(510) | yes | text | Description | Optional short description of the record |  |
| [PP_ORDER](../../source/data-model/pp/pp_order.md) | `docaction` | character(2) | no | code | Document Action | The targeted status of the document | `--` = &lt;None&gt;; `AP` = Approve; `CL` = Close; `CO` = Complete; `IN` = Invalidate; `PO` = Post; `PR` = Prepare; `RA` = Reverse - Accrual; [and 6 more](../../source/data-model/pp/pp_order.md#codes) |
| [PP_ORDER](../../source/data-model/pp/pp_order.md) | `docstatus` | character(2) | no | code | Document Status | The current status of the document | `??` = Unknown; `AP` = Approved; `CL` = Closed; `CO` = Completed; `DR` = Drafted; `IN` = Invalid; `IP` = In Progress; `NA` = Not Approved; [and 4 more](../../source/data-model/pp/pp_order.md#codes) |
| [PP_ORDER](../../source/data-model/pp/pp_order.md) | `floatafter` | numeric | yes | number | Float After | Float After |  |
| [PP_ORDER](../../source/data-model/pp/pp_order.md) | `floatbefored` | numeric | yes | number | Float Before | Float Before |  |
| [PP_ORDER](../../source/data-model/pp/pp_order.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [PP_ORDER](../../source/data-model/pp/pp_order.md) | `isapproved` | character(1) | no | flag | Approved | Indicates if this document requires approval | `Y`, `N`<br>check `isapproved = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [PP_ORDER](../../source/data-model/pp/pp_order.md) | `isprinted` | character(1) | no | flag | Printed | Indicates if this document / line is printed | `Y`, `N`<br>check `isprinted = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [PP_ORDER](../../source/data-model/pp/pp_order.md) | `isqtypercentage` | character(1) | yes | flag | Is Qty Percentage | Indicate that this component is based in % Quantity | `Y`, `N`<br>check `isqtypercentage = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [PP_ORDER](../../source/data-model/pp/pp_order.md) | `issotrx` | character(1) | no | flag | Sales Transaction | This is a Sales Transaction | `Y`, `N`<br>check `issotrx = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [PP_ORDER](../../source/data-model/pp/pp_order.md) | `isselected` | character(1) | no | flag | Selected | Selected | `Y`, `N`<br>check `isselected = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [PP_ORDER](../../source/data-model/pp/pp_order.md) | `line` | numeric(10,0) | no | number | Line No | Unique line for this document |  |
| [PP_ORDER](../../source/data-model/pp/pp_order.md) | `lot` | character varying(20) | yes | text | Lot No | Lot number (alphanumeric) |  |
| [PP_ORDER](../../source/data-model/pp/pp_order.md) | `m_attributesetinstance_id` | numeric(10,0) | yes | identifier | Attribute Set Instance | Product Attribute Set Instance | → [M_ATTRIBUTESETINSTANCE](../../source/data-model/m/m_attributesetinstance.md) |
| [PP_ORDER](../../source/data-model/pp/pp_order.md) | `ordertype` | character varying(1) | yes | text | Order Type | Type of Order: MRP records grouped by source (Sales Order, Purchase Order, Distribution Order, Requisition) |  |
| [PP_ORDER](../../source/data-model/pp/pp_order.md) | `pp_order_id` | numeric(10,0) | no | identifier | Manufacturing Order | Manufacturing Order |  |
| [PP_ORDER](../../source/data-model/pp/pp_order.md) | `pp_product_bom_id` | numeric(10,0) | no | identifier | BOM &amp; Formula | BOM &amp; Formula | → [PP_PRODUCT_BOM](../../source/data-model/pp/pp_product_bom.md) |
| [PP_ORDER](../../source/data-model/pp/pp_order.md) | `planner_id` | numeric(10,0) | yes | identifier | Planner | Planner | → [AD_USER](../../source/data-model/ad/ad_user.md) |
| [PP_ORDER](../../source/data-model/pp/pp_order.md) | `posted` | character(1) | yes | flag | Posted | Posting status | `Y`, `N` |
| [PP_ORDER](../../source/data-model/pp/pp_order.md) | `priorityrule` | character(1) | no | code | Priority | Priority of a document | `1` = Urgent; `3` = High; `5` = Medium; `7` = Low; `9` = Minor |
| [PP_ORDER](../../source/data-model/pp/pp_order.md) | `processed` | character(1) | no | flag | Processed | The document has been processed | `Y`, `N`<br>check `processed = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [PP_ORDER](../../source/data-model/pp/pp_order.md) | `processing` | character(1) | yes | flag | Process Now | Process Now | `Y`, `N` |
| [PP_ORDER](../../source/data-model/pp/pp_order.md) | `qtybatchsize` | numeric | yes | quantity | Qty Batch Size | Qty Batch Size |  |
| [PP_ORDER](../../source/data-model/pp/pp_order.md) | `qtybatchs` | numeric | yes | quantity | Qty Batch | Qty Batch |  |
| [PP_ORDER](../../source/data-model/pp/pp_order.md) | `qtydelivered` | numeric | no | quantity | Delivered Quantity | Delivered Quantity |  |
| [PP_ORDER](../../source/data-model/pp/pp_order.md) | `qtyentered` | numeric | yes | quantity | Quantity | The Quantity Entered is based on the selected UoM |  |
| [PP_ORDER](../../source/data-model/pp/pp_order.md) | `qtyordered` | numeric | no | quantity | Ordered Quantity | Ordered Quantity |  |
| [PP_ORDER](../../source/data-model/pp/pp_order.md) | `qtyreject` | numeric | no | quantity | Qty Reject | Qty Reject |  |
| [PP_ORDER](../../source/data-model/pp/pp_order.md) | `qtyreserved` | numeric | yes | quantity | Reserved Quantity | Reserved Quantity |  |
| [PP_ORDER](../../source/data-model/pp/pp_order.md) | `qtyscrap` | numeric | no | quantity | Scrap % | Scrap % Quantity for this component |  |
| [PP_ORDER](../../source/data-model/pp/pp_order.md) | `scheduletype` | character varying(1) | yes | text | Schedule Type | Type of schedule |  |
| [PP_ORDER](../../source/data-model/pp/pp_order.md) | `serno` | character varying(20) | yes | text | Serial No | Product Serial Number |  |
| [PP_ORDER](../../source/data-model/pp/pp_order.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [PP_ORDER](../../source/data-model/pp/pp_order.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [PP_ORDER](../../source/data-model/pp/pp_order.md) | `user1_id` | numeric(10,0) | yes | identifier | User Element List 1 | User defined list element #1 | → [C_ELEMENTVALUE](../../source/data-model/c/c_elementvalue.md) |
| [PP_ORDER](../../source/data-model/pp/pp_order.md) | `user2_id` | numeric(10,0) | yes | identifier | User Element List 2 | User defined list element #2 | → [C_ELEMENTVALUE](../../source/data-model/c/c_elementvalue.md) |
| [PP_ORDER](../../source/data-model/pp/pp_order.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [PP_ORDER](../../source/data-model/pp/pp_order.md) | `yield` | numeric | no | number | Yield % | The Yield is the percentage of a lot that is expected to be of acceptable wuality may fall below 100 percent |  |
| [PP_ORDER](../../source/data-model/pp/pp_order.md) | `ad_orgtrx_id` | numeric(10,0) | yes | identifier | Trx Organization | Performing or initiating organization | → [AD_ORG](../../source/data-model/ad/ad_org.md) |
| [PP_ORDER](../../source/data-model/pp/pp_order.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [PP_ORDER](../../source/data-model/pp/pp_order.md) | `ad_workflow_id` | numeric(10,0) | no | identifier | Workflow | Workflow or combination of tasks | → [AD_WORKFLOW](../../source/data-model/ad/ad_workflow.md) |
| [PP_ORDER](../../source/data-model/pp/pp_order.md) | `processedon` | numeric | yes | number | Processed On | The date+time (expressed in decimal format) when the document has been processed |  |
| [PP_ORDER](../../source/data-model/pp/pp_order.md) | `pp_order_uu` | character varying(36) | yes | text | PP_Order_UU | PP_Order_UU |  |
| [PP_ORDER_BOM](../../source/data-model/pp/pp_order_bom.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [PP_ORDER_BOM](../../source/data-model/pp/pp_order_bom.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [PP_ORDER_BOM](../../source/data-model/pp/pp_order_bom.md) | `bomtype` | character(1) | yes | code | BOM Type | Type of BOM | `A` = Current Active; `C` = Product Configure; `F` = Future; `K` = Make-To-Kit; `M` = Maintenance; `O` = Make-To-Order; `P` = Previous; `R` = Repair; [and 1 more](../../source/data-model/pp/pp_order_bom.md#codes) |
| [PP_ORDER_BOM](../../source/data-model/pp/pp_order_bom.md) | `bomuse` | character(1) | yes | code | BOM Use | The use of the Bill of Material | `A` = Master; `E` = Engineering; `M` = Manufacturing; `P` = Planning; `Q` = Quality |
| [PP_ORDER_BOM](../../source/data-model/pp/pp_order_bom.md) | `c_uom_id` | numeric(10,0) | no | identifier | UOM | Unit of Measure | → [C_UOM](../../source/data-model/c/c_uom.md) |
| [PP_ORDER_BOM](../../source/data-model/pp/pp_order_bom.md) | `copyfrom` | character(1) | yes | text | Copy From | Copy From Record |  |
| [PP_ORDER_BOM](../../source/data-model/pp/pp_order_bom.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [PP_ORDER_BOM](../../source/data-model/pp/pp_order_bom.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [PP_ORDER_BOM](../../source/data-model/pp/pp_order_bom.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [PP_ORDER_BOM](../../source/data-model/pp/pp_order_bom.md) | `documentno` | character varying(20) | yes | text | Document No | Document sequence number of the document |  |
| [PP_ORDER_BOM](../../source/data-model/pp/pp_order_bom.md) | `help` | character varying(2000) | yes | text | Comment/Help | Comment or Hint |  |
| [PP_ORDER_BOM](../../source/data-model/pp/pp_order_bom.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [PP_ORDER_BOM](../../source/data-model/pp/pp_order_bom.md) | `m_attributesetinstance_id` | numeric(10,0) | yes | identifier | Attribute Set Instance | Product Attribute Set Instance | → [M_ATTRIBUTESETINSTANCE](../../source/data-model/m/m_attributesetinstance.md) |
| [PP_ORDER_BOM](../../source/data-model/pp/pp_order_bom.md) | `m_changenotice_id` | numeric(10,0) | yes | identifier | Change Notice | Bill of Materials (Engineering) Change Notice (Version) | → [M_CHANGENOTICE](../../source/data-model/m/m_changenotice.md) |
| [PP_ORDER_BOM](../../source/data-model/pp/pp_order_bom.md) | `m_product_id` | numeric(10,0) | no | identifier | Product | Product, Service, Item | → [M_PRODUCT](../../source/data-model/m/m_product.md) |
| [PP_ORDER_BOM](../../source/data-model/pp/pp_order_bom.md) | `pp_order_bom_id` | numeric(10,0) | no | identifier | Manufacturing Order BOM | Manufacturing Order BOM |  |
| [PP_ORDER_BOM](../../source/data-model/pp/pp_order_bom.md) | `pp_order_id` | numeric(10,0) | no | identifier | Manufacturing Order | Manufacturing Order | → [PP_ORDER](../../source/data-model/pp/pp_order.md) |
| [PP_ORDER_BOM](../../source/data-model/pp/pp_order_bom.md) | `processing` | character(1) | yes | flag | Process Now | Process Now | `Y`, `N` |
| [PP_ORDER_BOM](../../source/data-model/pp/pp_order_bom.md) | `revision` | character varying(10) | yes | text | Revision | Revision |  |
| [PP_ORDER_BOM](../../source/data-model/pp/pp_order_bom.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [PP_ORDER_BOM](../../source/data-model/pp/pp_order_bom.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [PP_ORDER_BOM](../../source/data-model/pp/pp_order_bom.md) | `validfrom` | timestamp without time zone | no | timestamp | Valid from | Valid from including this date (first day) |  |
| [PP_ORDER_BOM](../../source/data-model/pp/pp_order_bom.md) | `validto` | timestamp without time zone | yes | timestamp | Valid to | Valid to including this date (last day) |  |
| [PP_ORDER_BOM](../../source/data-model/pp/pp_order_bom.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [PP_ORDER_BOM](../../source/data-model/pp/pp_order_bom.md) | `value` | character varying(80) | no | text | Search Key | Search key for the record in the format required - must be unique |  |
| [PP_ORDER_BOM](../../source/data-model/pp/pp_order_bom.md) | `pp_order_bom_uu` | character varying(36) | yes | text | PP_Order_BOM_UU | PP_Order_BOM_UU |  |
| [PP_ORDER_BOMLINE](../../source/data-model/pp/pp_order_bomline.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [PP_ORDER_BOMLINE](../../source/data-model/pp/pp_order_bomline.md) | `feature` | character varying(30) | yes | text | Feature | Indicated the Feature for Product Configure |  |
| [PP_ORDER_BOMLINE](../../source/data-model/pp/pp_order_bomline.md) | `m_product_id` | numeric(10,0) | no | identifier | Product | Product, Service, Item | → [M_PRODUCT](../../source/data-model/m/m_product.md) |
| [PP_ORDER_BOMLINE](../../source/data-model/pp/pp_order_bomline.md) | `backflushgroup` | character varying(30) | yes | text | Backflush Group | The Grouping Components to the Backflush |  |
| [PP_ORDER_BOMLINE](../../source/data-model/pp/pp_order_bomline.md) | `c_uom_id` | numeric(10,0) | no | identifier | UOM | Unit of Measure | → [C_UOM](../../source/data-model/c/c_uom.md) |
| [PP_ORDER_BOMLINE](../../source/data-model/pp/pp_order_bomline.md) | `componenttype` | character(2) | yes | code | Component Type | Component Type for a Bill of Material or Formula | `BY` = By-Product; `CO` = Component; `CP` = Co-Product; `OP` = Option; `PH` = Phantom; `PK` = Packing; `PL` = Planning; `TL` = Tools; [and 1 more](../../source/data-model/pp/pp_order_bomline.md#codes) |
| [PP_ORDER_BOMLINE](../../source/data-model/pp/pp_order_bomline.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [PP_ORDER_BOMLINE](../../source/data-model/pp/pp_order_bomline.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [PP_ORDER_BOMLINE](../../source/data-model/pp/pp_order_bomline.md) | `datedelivered` | timestamp without time zone | yes | timestamp | Date Delivered | Date when the product was delivered |  |
| [PP_ORDER_BOMLINE](../../source/data-model/pp/pp_order_bomline.md) | `forecast` | numeric | yes | number | Forecast | Indicated the % of participation this component into a of the BOM Planning |  |
| [PP_ORDER_BOMLINE](../../source/data-model/pp/pp_order_bomline.md) | `help` | character varying(2000) | yes | text | Comment/Help | Comment or Hint |  |
| [PP_ORDER_BOMLINE](../../source/data-model/pp/pp_order_bomline.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [PP_ORDER_BOMLINE](../../source/data-model/pp/pp_order_bomline.md) | `iscritical` | character(1) | no | flag | Is Critical Component | Indicate that a Manufacturing Order can not begin without have this component | `Y`, `N`<br>check `iscritical = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [PP_ORDER_BOMLINE](../../source/data-model/pp/pp_order_bomline.md) | `isqtypercentage` | character(1) | yes | flag | Is Qty Percentage | Indicate that this component is based in % Quantity | `Y`, `N`<br>check `isqtypercentage = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [PP_ORDER_BOMLINE](../../source/data-model/pp/pp_order_bomline.md) | `issuemethod` | character(1) | yes | code | Issue Method | There are two methods for issue the components to Manufacturing Order | `0` = Issue; `1` = Backflush; `2` = Floor Stock |
| [PP_ORDER_BOMLINE](../../source/data-model/pp/pp_order_bomline.md) | `leadtimeoffset` | numeric(10,0) | yes | number | Lead Time Offset | Optional Lead Time offset before starting production |  |
| [PP_ORDER_BOMLINE](../../source/data-model/pp/pp_order_bomline.md) | `line` | numeric(10,0) | no | number | Line No | Unique line for this document |  |
| [PP_ORDER_BOMLINE](../../source/data-model/pp/pp_order_bomline.md) | `m_attributesetinstance_id` | numeric(10,0) | yes | identifier | Attribute Set Instance | Product Attribute Set Instance | → [M_ATTRIBUTESETINSTANCE](../../source/data-model/m/m_attributesetinstance.md) |
| [PP_ORDER_BOMLINE](../../source/data-model/pp/pp_order_bomline.md) | `m_changenotice_id` | numeric(10,0) | yes | identifier | Change Notice | Bill of Materials (Engineering) Change Notice (Version) | → [M_CHANGENOTICE](../../source/data-model/m/m_changenotice.md) |
| [PP_ORDER_BOMLINE](../../source/data-model/pp/pp_order_bomline.md) | `m_locator_id` | numeric(10,0) | yes | identifier | Locator | Warehouse Locator | → [M_LOCATOR](../../source/data-model/m/m_locator.md) |
| [PP_ORDER_BOMLINE](../../source/data-model/pp/pp_order_bomline.md) | `m_warehouse_id` | numeric(10,0) | no | identifier | Warehouse | Storage Warehouse and Service Point | → [M_WAREHOUSE](../../source/data-model/m/m_warehouse.md) |
| [PP_ORDER_BOMLINE](../../source/data-model/pp/pp_order_bomline.md) | `pp_order_bomline_id` | numeric(10,0) | no | identifier | Manufacturing Order BOM Line | Manufacturing Order BOM Line |  |
| [PP_ORDER_BOMLINE](../../source/data-model/pp/pp_order_bomline.md) | `pp_order_bom_id` | numeric(10,0) | no | identifier | Manufacturing Order BOM | Manufacturing Order BOM | → [PP_ORDER_BOM](../../source/data-model/pp/pp_order_bom.md) |
| [PP_ORDER_BOMLINE](../../source/data-model/pp/pp_order_bomline.md) | `pp_order_id` | numeric(10,0) | no | identifier | Manufacturing Order | Manufacturing Order | → [PP_ORDER](../../source/data-model/pp/pp_order.md) |
| [PP_ORDER_BOMLINE](../../source/data-model/pp/pp_order_bomline.md) | `qtybom` | numeric | no | quantity | Quantity | Indicate the Quantity use in this BOM |  |
| [PP_ORDER_BOMLINE](../../source/data-model/pp/pp_order_bomline.md) | `qtybatch` | numeric | no | quantity | Quantity in % | Indicate the Quantity % use in this Formula |  |
| [PP_ORDER_BOMLINE](../../source/data-model/pp/pp_order_bomline.md) | `qtydelivered` | numeric | no | quantity | Delivered Quantity | Delivered Quantity |  |
| [PP_ORDER_BOMLINE](../../source/data-model/pp/pp_order_bomline.md) | `qtyentered` | numeric | yes | quantity | Quantity | The Quantity Entered is based on the selected UoM |  |
| [PP_ORDER_BOMLINE](../../source/data-model/pp/pp_order_bomline.md) | `qtypost` | numeric | no | quantity | Qty Post | Qty Post |  |
| [PP_ORDER_BOMLINE](../../source/data-model/pp/pp_order_bomline.md) | `qtyreject` | numeric | no | quantity | Qty Reject | Qty Reject |  |
| [PP_ORDER_BOMLINE](../../source/data-model/pp/pp_order_bomline.md) | `qtyrequiered` | numeric | no | quantity | Qty Required | Qty Required |  |
| [PP_ORDER_BOMLINE](../../source/data-model/pp/pp_order_bomline.md) | `qtyreserved` | numeric | no | quantity | Reserved Quantity | Reserved Quantity |  |
| [PP_ORDER_BOMLINE](../../source/data-model/pp/pp_order_bomline.md) | `qtyscrap` | numeric | no | quantity | Scrap % | Scrap % Quantity for this component |  |
| [PP_ORDER_BOMLINE](../../source/data-model/pp/pp_order_bomline.md) | `scrap` | numeric | yes | number | Scrap % | Indicate the Scrap %  for calculate the Scrap Quantity |  |
| [PP_ORDER_BOMLINE](../../source/data-model/pp/pp_order_bomline.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [PP_ORDER_BOMLINE](../../source/data-model/pp/pp_order_bomline.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [PP_ORDER_BOMLINE](../../source/data-model/pp/pp_order_bomline.md) | `validfrom` | timestamp without time zone | no | timestamp | Valid from | Valid from including this date (first day) |  |
| [PP_ORDER_BOMLINE](../../source/data-model/pp/pp_order_bomline.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [PP_ORDER_BOMLINE](../../source/data-model/pp/pp_order_bomline.md) | `validto` | timestamp without time zone | yes | timestamp | Valid to | Valid to including this date (last day) |  |
| [PP_ORDER_BOMLINE](../../source/data-model/pp/pp_order_bomline.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [PP_ORDER_BOMLINE](../../source/data-model/pp/pp_order_bomline.md) | `assay` | numeric | yes | number | Quantity Assay | Indicated the Quantity Assay to use into Quality Order |  |
| [PP_ORDER_BOMLINE](../../source/data-model/pp/pp_order_bomline.md) | `ad_user_id` | numeric(10,0) | yes | identifier | User/Contact | User within the system - Internal or Business Partner Contact | → [AD_USER](../../source/data-model/ad/ad_user.md) |
| [PP_ORDER_BOMLINE](../../source/data-model/pp/pp_order_bomline.md) | `costallocationperc` | numeric | yes | amount | Cost Allocation Percent | Cost allocation percent in case of a co-product. |  |
| [PP_ORDER_BOMLINE](../../source/data-model/pp/pp_order_bomline.md) | `pp_order_bomline_uu` | character varying(36) | yes | text | PP_Order_BOMLine_UU | PP_Order_BOMLine_UU |  |
| [PP_ORDER_BOMLINEMA](../../source/data-model/pp/pp_order_bomlinema.md) | `AD_Client_ID` | NUMERIC(10) | no | identifier |  |  |  |
| [PP_ORDER_BOMLINE_TRL](../../source/data-model/pp/pp_order_bomline_trl.md) | `ad_client_id` | numeric(10,0) | no | identifier |  |  |  |
| [PP_ORDER_BOMLINE_TRL](../../source/data-model/pp/pp_order_bomline_trl.md) | `ad_language` | character varying(6) | no | identifier |  |  | → [AD_LANGUAGE](../../source/data-model/ad/ad_language.md) |
| [PP_ORDER_BOMLINE_TRL](../../source/data-model/pp/pp_order_bomline_trl.md) | `ad_org_id` | numeric(10,0) | no | identifier |  |  |  |
| [PP_ORDER_BOMLINE_TRL](../../source/data-model/pp/pp_order_bomline_trl.md) | `created` | timestamp without time zone | no | timestamp |  |  |  |
| [PP_ORDER_BOMLINE_TRL](../../source/data-model/pp/pp_order_bomline_trl.md) | `createdby` | numeric(10,0) | no | number |  |  |  |
| [PP_ORDER_BOMLINE_TRL](../../source/data-model/pp/pp_order_bomline_trl.md) | `description` | character varying(255) | yes | text |  |  |  |
| [PP_ORDER_BOMLINE_TRL](../../source/data-model/pp/pp_order_bomline_trl.md) | `help` | character varying(2000) | yes | text |  |  |  |
| [PP_ORDER_BOMLINE_TRL](../../source/data-model/pp/pp_order_bomline_trl.md) | `isactive` | character(1) | no | text |  |  | check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [PP_ORDER_BOMLINE_TRL](../../source/data-model/pp/pp_order_bomline_trl.md) | `istranslated` | character(1) | no | text |  |  | check `istranslated = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [PP_ORDER_BOMLINE_TRL](../../source/data-model/pp/pp_order_bomline_trl.md) | `pp_order_bomline_id` | numeric(10,0) | no | identifier |  |  | → [PP_ORDER_BOMLINE](../../source/data-model/pp/pp_order_bomline.md) |
| [PP_ORDER_BOMLINE_TRL](../../source/data-model/pp/pp_order_bomline_trl.md) | `updated` | timestamp without time zone | no | timestamp |  |  |  |
| [PP_ORDER_BOMLINE_TRL](../../source/data-model/pp/pp_order_bomline_trl.md) | `updatedby` | numeric(10,0) | no | number |  |  |  |
| [PP_ORDER_BOMLINE_TRL](../../source/data-model/pp/pp_order_bomline_trl.md) | `pp_order_bomline_trl_uu` | character varying(36) | yes | text |  |  |  |
| [PP_ORDER_BOM_TRL](../../source/data-model/pp/pp_order_bom_trl.md) | `ad_client_id` | numeric(10,0) | no | identifier |  |  |  |
| [PP_ORDER_BOM_TRL](../../source/data-model/pp/pp_order_bom_trl.md) | `ad_language` | character varying(6) | no | identifier |  |  | → [AD_LANGUAGE](../../source/data-model/ad/ad_language.md) |
| [PP_ORDER_BOM_TRL](../../source/data-model/pp/pp_order_bom_trl.md) | `ad_org_id` | numeric(10,0) | no | identifier |  |  |  |
| [PP_ORDER_BOM_TRL](../../source/data-model/pp/pp_order_bom_trl.md) | `created` | timestamp without time zone | no | timestamp |  |  |  |
| [PP_ORDER_BOM_TRL](../../source/data-model/pp/pp_order_bom_trl.md) | `createdby` | numeric(10,0) | no | number |  |  |  |
| [PP_ORDER_BOM_TRL](../../source/data-model/pp/pp_order_bom_trl.md) | `description` | character varying(255) | yes | text |  |  |  |
| [PP_ORDER_BOM_TRL](../../source/data-model/pp/pp_order_bom_trl.md) | `help` | character varying(2000) | yes | text |  |  |  |
| [PP_ORDER_BOM_TRL](../../source/data-model/pp/pp_order_bom_trl.md) | `isactive` | character(1) | no | text |  |  | check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [PP_ORDER_BOM_TRL](../../source/data-model/pp/pp_order_bom_trl.md) | `istranslated` | character(1) | no | text |  |  | check `istranslated = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [PP_ORDER_BOM_TRL](../../source/data-model/pp/pp_order_bom_trl.md) | `name` | character varying(60) | no | text |  |  |  |
| [PP_ORDER_BOM_TRL](../../source/data-model/pp/pp_order_bom_trl.md) | `pp_order_bom_id` | numeric(10,0) | no | identifier |  |  | → [PP_ORDER_BOM](../../source/data-model/pp/pp_order_bom.md) |
| [PP_ORDER_BOM_TRL](../../source/data-model/pp/pp_order_bom_trl.md) | `updated` | timestamp without time zone | no | timestamp |  |  |  |
| [PP_ORDER_BOM_TRL](../../source/data-model/pp/pp_order_bom_trl.md) | `updatedby` | numeric(10,0) | no | number |  |  |  |
| [PP_ORDER_BOM_TRL](../../source/data-model/pp/pp_order_bom_trl.md) | `pp_order_bom_trl_uu` | character varying(36) | yes | text |  |  |  |
| [PP_ORDER_COST](../../source/data-model/pp/pp_order_cost.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [PP_ORDER_COST](../../source/data-model/pp/pp_order_cost.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [PP_ORDER_COST](../../source/data-model/pp/pp_order_cost.md) | `ad_workflow_id` | numeric(10,0) | yes | identifier | Workflow | Workflow or combination of tasks | → [AD_WORKFLOW](../../source/data-model/ad/ad_workflow.md) |
| [PP_ORDER_COST](../../source/data-model/pp/pp_order_cost.md) | `c_acctschema_id` | numeric(10,0) | no | identifier | Accounting Schema | Rules for accounting | → [C_ACCTSCHEMA](../../source/data-model/c/c_acctschema.md) |
| [PP_ORDER_COST](../../source/data-model/pp/pp_order_cost.md) | `costingmethod` | character(1) | yes | code | Costing Method | Indicates how Costs will be calculated | `A` = Average PO; `F` = Fifo; `I` = Average Invoice; `L` = Lifo; `S` = Standard Costing; `U` = User Defined; `i` = Last Invoice; `p` = Last PO Price; [and 1 more](../../source/data-model/pp/pp_order_cost.md#codes) |
| [PP_ORDER_COST](../../source/data-model/pp/pp_order_cost.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [PP_ORDER_COST](../../source/data-model/pp/pp_order_cost.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [PP_ORDER_COST](../../source/data-model/pp/pp_order_cost.md) | `cumulatedamt` | numeric | yes | amount | Accumulated Amt | Total Amount |  |
| [PP_ORDER_COST](../../source/data-model/pp/pp_order_cost.md) | `cumulatedamtpost` | numeric | yes | amount | Cumulated Amt Post | Cumulated Amt Post |  |
| [PP_ORDER_COST](../../source/data-model/pp/pp_order_cost.md) | `cumulatedqty` | numeric | yes | quantity | Accumulated Qty | Total Quantity |  |
| [PP_ORDER_COST](../../source/data-model/pp/pp_order_cost.md) | `cumulatedqtypost` | numeric | yes | quantity | Cumulated Qty Post | Cumulated Qty Post |  |
| [PP_ORDER_COST](../../source/data-model/pp/pp_order_cost.md) | `currentcostprice` | numeric | yes | amount | Current Cost Price | The currently used cost price |  |
| [PP_ORDER_COST](../../source/data-model/pp/pp_order_cost.md) | `currentcostpricell` | numeric | yes | amount | Current Cost Price Lower Level | Current Price Lower Level Is the sum of the costs of the components of this product manufactured for this level. |  |
| [PP_ORDER_COST](../../source/data-model/pp/pp_order_cost.md) | `currentqty` | numeric | yes | quantity | Current Quantity | Current Quantity |  |
| [PP_ORDER_COST](../../source/data-model/pp/pp_order_cost.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [PP_ORDER_COST](../../source/data-model/pp/pp_order_cost.md) | `m_attributesetinstance_id` | numeric(10,0) | yes | identifier | Attribute Set Instance | Product Attribute Set Instance | → [M_ATTRIBUTESETINSTANCE](../../source/data-model/m/m_attributesetinstance.md) |
| [PP_ORDER_COST](../../source/data-model/pp/pp_order_cost.md) | `m_costelement_id` | numeric(10,0) | yes | identifier | Cost Element | Product Cost Element | → [M_COSTELEMENT](../../source/data-model/m/m_costelement.md) |
| [PP_ORDER_COST](../../source/data-model/pp/pp_order_cost.md) | `m_costtype_id` | numeric(10,0) | no | identifier | Cost Type | Type of Cost (e.g. Current, Plan, Future) | → [M_COSTTYPE](../../source/data-model/m/m_costtype.md) |
| [PP_ORDER_COST](../../source/data-model/pp/pp_order_cost.md) | `m_product_id` | numeric(10,0) | no | identifier | Product | Product, Service, Item | → [M_PRODUCT](../../source/data-model/m/m_product.md) |
| [PP_ORDER_COST](../../source/data-model/pp/pp_order_cost.md) | `pp_order_cost_id` | numeric(10,0) | no | identifier | Manufacturing Order Cost | Manufacturing Order Cost |  |
| [PP_ORDER_COST](../../source/data-model/pp/pp_order_cost.md) | `pp_order_id` | numeric(10,0) | no | identifier | Manufacturing Order | Manufacturing Order | → [PP_ORDER](../../source/data-model/pp/pp_order.md) |
| [PP_ORDER_COST](../../source/data-model/pp/pp_order_cost.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [PP_ORDER_COST](../../source/data-model/pp/pp_order_cost.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [PP_ORDER_COST](../../source/data-model/pp/pp_order_cost.md) | `pp_order_cost_uu` | character varying(36) | yes | text | PP_Order_Cost_UU | PP_Order_Cost_UU |  |
| [PP_ORDER_NODE](../../source/data-model/pp/pp_order_node.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [PP_ORDER_NODE](../../source/data-model/pp/pp_order_node.md) | `ad_column_id` | numeric(10,0) | yes | identifier | Column | Column in the table | → [AD_COLUMN](../../source/data-model/ad/ad_column.md) |
| [PP_ORDER_NODE](../../source/data-model/pp/pp_order_node.md) | `ad_form_id` | numeric(10,0) | yes | identifier | Special Form | Special Form | → [AD_FORM](../../source/data-model/ad/ad_form.md) |
| [PP_ORDER_NODE](../../source/data-model/pp/pp_order_node.md) | `ad_image_id` | numeric(10,0) | yes | identifier | Image | Image or Icon | → [AD_IMAGE](../../source/data-model/ad/ad_image.md) |
| [PP_ORDER_NODE](../../source/data-model/pp/pp_order_node.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [PP_ORDER_NODE](../../source/data-model/pp/pp_order_node.md) | `ad_process_id` | numeric(10,0) | yes | identifier | Process | Process or Report | → [AD_PROCESS](../../source/data-model/ad/ad_process.md) |
| [PP_ORDER_NODE](../../source/data-model/pp/pp_order_node.md) | `ad_task_id` | numeric(10,0) | yes | identifier | OS Task | Operation System Task | → [AD_TASK](../../source/data-model/ad/ad_task.md) |
| [PP_ORDER_NODE](../../source/data-model/pp/pp_order_node.md) | `ad_wf_block_id` | numeric(10,0) | yes | identifier | Workflow Block | Workflow Transaction Execution Block | → [AD_WF_BLOCK](../../source/data-model/ad/ad_wf_block.md) |
| [PP_ORDER_NODE](../../source/data-model/pp/pp_order_node.md) | `ad_wf_node_id` | numeric(10,0) | no | identifier | Node | Workflow Node (activity), step or process | → [AD_WF_NODE](../../source/data-model/ad/ad_wf_node.md) |
| [PP_ORDER_NODE](../../source/data-model/pp/pp_order_node.md) | `ad_wf_responsible_id` | numeric(10,0) | yes | identifier | Workflow Responsible | Responsible for Workflow Execution | → [AD_WF_RESPONSIBLE](../../source/data-model/ad/ad_wf_responsible.md) |
| [PP_ORDER_NODE](../../source/data-model/pp/pp_order_node.md) | `ad_window_id` | numeric(10,0) | yes | identifier | Window | Data entry or display window | → [AD_WINDOW](../../source/data-model/ad/ad_window.md) |
| [PP_ORDER_NODE](../../source/data-model/pp/pp_order_node.md) | `ad_workflow_id` | numeric(10,0) | no | identifier | Workflow | Workflow or combination of tasks | → [AD_WORKFLOW](../../source/data-model/ad/ad_workflow.md) |
| [PP_ORDER_NODE](../../source/data-model/pp/pp_order_node.md) | `action` | character(1) | no | code | Action | Indicates the Action to be performed | `B` = User Workbench; `C` = User Choice; `D` = Document Action; `F` = Sub Workflow; `I` = User Info; `M` = EMail; `P` = Apps Process; `R` = Apps Report; [and 5 more](../../source/data-model/pp/pp_order_node.md#codes) |
| [PP_ORDER_NODE](../../source/data-model/pp/pp_order_node.md) | `attributename` | character varying(60) | yes | text | Attribute Name | Name of the Attribute |  |
| [PP_ORDER_NODE](../../source/data-model/pp/pp_order_node.md) | `attributevalue` | character varying(60) | yes | text | Attribute Value | Value of the Attribute |  |
| [PP_ORDER_NODE](../../source/data-model/pp/pp_order_node.md) | `c_bpartner_id` | numeric(10,0) | yes | identifier | Business Partner | Identifies a Business Partner | → [C_BPARTNER](../../source/data-model/c/c_bpartner.md) |
| [PP_ORDER_NODE](../../source/data-model/pp/pp_order_node.md) | `cost` | numeric | no | amount | Cost | Cost information |  |
| [PP_ORDER_NODE](../../source/data-model/pp/pp_order_node.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [PP_ORDER_NODE](../../source/data-model/pp/pp_order_node.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [PP_ORDER_NODE](../../source/data-model/pp/pp_order_node.md) | `datefinish` | timestamp without time zone | yes | timestamp | Finish Date | Finish or (planned) completion date |  |
| [PP_ORDER_NODE](../../source/data-model/pp/pp_order_node.md) | `datefinishschedule` | timestamp without time zone | yes | timestamp | Date Finish Schedule | Scheduled Finish date for this Order |  |
| [PP_ORDER_NODE](../../source/data-model/pp/pp_order_node.md) | `datestart` | timestamp without time zone | yes | timestamp | Date Start | Date Start for this Order |  |
| [PP_ORDER_NODE](../../source/data-model/pp/pp_order_node.md) | `datestartschedule` | timestamp without time zone | yes | timestamp | Date Start Schedule | Scheduled start date for this Order |  |
| [PP_ORDER_NODE](../../source/data-model/pp/pp_order_node.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [PP_ORDER_NODE](../../source/data-model/pp/pp_order_node.md) | `docaction` | character(2) | yes | code | Document Action | The targeted status of the document | `--` = &lt;None&gt;; `AP` = Approve; `CL` = Close; `CO` = Complete; `IN` = Invalidate; `PO` = Post; `PR` = Prepare; `RA` = Reverse - Accrual; [and 6 more](../../source/data-model/pp/pp_order_node.md#codes) |
| [PP_ORDER_NODE](../../source/data-model/pp/pp_order_node.md) | `docstatus` | character(2) | yes | code | Document Status | The current status of the document | `??` = Unknown; `AP` = Approved; `CL` = Closed; `CO` = Completed; `DR` = Drafted; `IN` = Invalid; `IP` = In Progress; `NA` = Not Approved; [and 4 more](../../source/data-model/pp/pp_order_node.md#codes) |
| [PP_ORDER_NODE](../../source/data-model/pp/pp_order_node.md) | `duration` | numeric(10,0) | yes | number | Duration | Normal Duration in Duration Unit |  |
| [PP_ORDER_NODE](../../source/data-model/pp/pp_order_node.md) | `durationreal` | numeric(10,0) | yes | number | Duration Real | Duration Real |  |
| [PP_ORDER_NODE](../../source/data-model/pp/pp_order_node.md) | `durationrequiered` | numeric(10,0) | yes | number | Duration Required | Duration Required |  |
| [PP_ORDER_NODE](../../source/data-model/pp/pp_order_node.md) | `entitytype` | character varying(40) | no | identifier | Entity Type | Dictionary Entity Type; Determines ownership and synchronization | → [AD_ENTITYTYPE](../../source/data-model/ad/ad_entitytype.md) |
| [PP_ORDER_NODE](../../source/data-model/pp/pp_order_node.md) | `finishmode` | character(1) | yes | code | Finish Mode | Workflow Activity Finish Mode | `A` = Automatic; `M` = Manual |
| [PP_ORDER_NODE](../../source/data-model/pp/pp_order_node.md) | `help` | character varying(2000) | yes | text | Comment/Help | Comment or Hint |  |
| [PP_ORDER_NODE](../../source/data-model/pp/pp_order_node.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [PP_ORDER_NODE](../../source/data-model/pp/pp_order_node.md) | `iscentrallymaintained` | character(1) | no | flag | Centrally maintained | Information maintained in System Element table | `Y`, `N`<br>check `iscentrallymaintained = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [PP_ORDER_NODE](../../source/data-model/pp/pp_order_node.md) | `ismilestone` | character(1) | yes | flag | Is Milestone | Is Milestone | `Y`, `N`<br>check `ismilestone = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [PP_ORDER_NODE](../../source/data-model/pp/pp_order_node.md) | `issubcontracting` | character(1) | yes | flag | Is Subcontracting | Is Subcontracting | `Y`, `N`<br>check `issubcontracting = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [PP_ORDER_NODE](../../source/data-model/pp/pp_order_node.md) | `joinelement` | character(1) | no | code | Join Element | Semantics for multiple incoming Transitions | `A` = AND; `X` = XOR |
| [PP_ORDER_NODE](../../source/data-model/pp/pp_order_node.md) | `limit` | numeric(10,0) | no | number | Duration Limit | Maximum Duration in Duration Unit |  |
| [PP_ORDER_NODE](../../source/data-model/pp/pp_order_node.md) | `movingtime` | numeric(10,0) | yes | number | Moving Time | Moving Time |  |
| [PP_ORDER_NODE](../../source/data-model/pp/pp_order_node.md) | `overlapunits` | numeric(10,0) | yes | number | Overlap Units | Overlap Units are number of units that must be completed before they are moved the next activity |  |
| [PP_ORDER_NODE](../../source/data-model/pp/pp_order_node.md) | `pp_order_id` | numeric(10,0) | no | identifier | Manufacturing Order | Manufacturing Order | → [PP_ORDER](../../source/data-model/pp/pp_order.md) |
| [PP_ORDER_NODE](../../source/data-model/pp/pp_order_node.md) | `pp_order_node_id` | numeric(10,0) | no | identifier | Manufacturing Order Activity | Workflow Node (activity), step or process |  |
| [PP_ORDER_NODE](../../source/data-model/pp/pp_order_node.md) | `pp_order_workflow_id` | numeric(10,0) | no | identifier | Manufacturing Order Workflow | Manufacturing Order Workflow | → [PP_ORDER_WORKFLOW](../../source/data-model/pp/pp_order_workflow.md) |
| [PP_ORDER_NODE](../../source/data-model/pp/pp_order_node.md) | `priority` | numeric(10,0) | no | number | Priority | Indicates if this request is of a high, medium or low priority. |  |
| [PP_ORDER_NODE](../../source/data-model/pp/pp_order_node.md) | `qtydelivered` | numeric | yes | quantity | Delivered Quantity | Delivered Quantity |  |
| [PP_ORDER_NODE](../../source/data-model/pp/pp_order_node.md) | `qtyreject` | numeric | yes | quantity | Qty Reject | Qty Reject |  |
| [PP_ORDER_NODE](../../source/data-model/pp/pp_order_node.md) | `qtyrequiered` | numeric | yes | quantity | Qty Required | Qty Required |  |
| [PP_ORDER_NODE](../../source/data-model/pp/pp_order_node.md) | `qtyscrap` | numeric | yes | quantity | Scrap % | Scrap % Quantity for this component |  |
| [PP_ORDER_NODE](../../source/data-model/pp/pp_order_node.md) | `queuingtime` | numeric(10,0) | yes | number | Queuing Time | Queue time is the time a job waits at a work center before begin handled. |  |
| [PP_ORDER_NODE](../../source/data-model/pp/pp_order_node.md) | `s_resource_id` | numeric(10,0) | yes | identifier | Resource | Resource | → [S_RESOURCE](../../source/data-model/s/s_resource.md) |
| [PP_ORDER_NODE](../../source/data-model/pp/pp_order_node.md) | `setuptime` | numeric(10,0) | yes | number | Setup Time | Setup time before starting Production |  |
| [PP_ORDER_NODE](../../source/data-model/pp/pp_order_node.md) | `setuptimereal` | numeric(10,0) | yes | number | Setup Time Real | Setup Time Real |  |
| [PP_ORDER_NODE](../../source/data-model/pp/pp_order_node.md) | `setuptimerequiered` | numeric(10,0) | yes | number | Setup Time Required | Setup Time Required |  |
| [PP_ORDER_NODE](../../source/data-model/pp/pp_order_node.md) | `splitelement` | character(1) | no | code | Split Element | Semantics for multiple outgoing Transitions | `A` = AND; `X` = XOR |
| [PP_ORDER_NODE](../../source/data-model/pp/pp_order_node.md) | `startmode` | character(1) | yes | code | Start Mode | Workflow Activity Start Mode | `A` = Automatic; `M` = Manual |
| [PP_ORDER_NODE](../../source/data-model/pp/pp_order_node.md) | `subflowexecution` | character(1) | yes | code | Subflow Execution | Mode how the sub-workflow is executed | `A` = Asynchronously; `S` = Synchronously |
| [PP_ORDER_NODE](../../source/data-model/pp/pp_order_node.md) | `unitscycles` | numeric(10,0) | yes | number | Units by Cycles | The Units by Cycles are defined for process type  Flow Repetitive Dedicated and  indicated the product to be manufactured on a production line for duration unit. |  |
| [PP_ORDER_NODE](../../source/data-model/pp/pp_order_node.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [PP_ORDER_NODE](../../source/data-model/pp/pp_order_node.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [PP_ORDER_NODE](../../source/data-model/pp/pp_order_node.md) | `validfrom` | timestamp without time zone | yes | timestamp | Valid from | Valid from including this date (first day) |  |
| [PP_ORDER_NODE](../../source/data-model/pp/pp_order_node.md) | `validto` | timestamp without time zone | yes | timestamp | Valid to | Valid to including this date (last day) |  |
| [PP_ORDER_NODE](../../source/data-model/pp/pp_order_node.md) | `value` | character varying(40) | no | text | Search Key | Search key for the record in the format required - must be unique |  |
| [PP_ORDER_NODE](../../source/data-model/pp/pp_order_node.md) | `waitingtime` | numeric(10,0) | no | number | Waiting Time | Workflow Simulation Waiting time |  |
| [PP_ORDER_NODE](../../source/data-model/pp/pp_order_node.md) | `workflow_id` | numeric(10,0) | yes | identifier | Workflow | Workflow or tasks | → [AD_WORKFLOW](../../source/data-model/ad/ad_workflow.md) |
| [PP_ORDER_NODE](../../source/data-model/pp/pp_order_node.md) | `workingtime` | numeric(10,0) | no | number | Working Time | Workflow Simulation Execution Time |  |
| [PP_ORDER_NODE](../../source/data-model/pp/pp_order_node.md) | `xposition` | numeric(10,0) | no | number | X Position | Absolute X (horizontal) position in 1/72 of an inch |  |
| [PP_ORDER_NODE](../../source/data-model/pp/pp_order_node.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [PP_ORDER_NODE](../../source/data-model/pp/pp_order_node.md) | `yposition` | numeric(10,0) | no | number | Y Position | Absolute Y (vertical) position in 1/72 of an inch |  |
| [PP_ORDER_NODE](../../source/data-model/pp/pp_order_node.md) | `yield` | numeric(10,0) | yes | number | Yield % | The Yield is the percentage of a lot that is expected to be of acceptable wuality may fall below 100 percent |  |
| [PP_ORDER_NODE](../../source/data-model/pp/pp_order_node.md) | `pp_order_node_uu` | character varying(36) | yes | text | PP_Order_Node_UU | PP_Order_Node_UU |  |
| [PP_ORDER_NODENEXT](../../source/data-model/pp/pp_order_nodenext.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [PP_ORDER_NODENEXT](../../source/data-model/pp/pp_order_nodenext.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [PP_ORDER_NODENEXT](../../source/data-model/pp/pp_order_nodenext.md) | `ad_wf_next_id` | numeric(10,0) | yes | identifier | Next Node | Next Node in workflow | → [AD_WF_NODE](../../source/data-model/ad/ad_wf_node.md) |
| [PP_ORDER_NODENEXT](../../source/data-model/pp/pp_order_nodenext.md) | `ad_wf_node_id` | numeric(10,0) | no | identifier | Node | Workflow Node (activity), step or process | → [AD_WF_NODE](../../source/data-model/ad/ad_wf_node.md) |
| [PP_ORDER_NODENEXT](../../source/data-model/pp/pp_order_nodenext.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [PP_ORDER_NODENEXT](../../source/data-model/pp/pp_order_nodenext.md) | `createdby` | numeric(10,0) | yes | number | Created By | User who created this records |  |
| [PP_ORDER_NODENEXT](../../source/data-model/pp/pp_order_nodenext.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [PP_ORDER_NODENEXT](../../source/data-model/pp/pp_order_nodenext.md) | `entitytype` | character varying(40) | no | identifier | Entity Type | Dictionary Entity Type; Determines ownership and synchronization | → [AD_ENTITYTYPE](../../source/data-model/ad/ad_entitytype.md) |
| [PP_ORDER_NODENEXT](../../source/data-model/pp/pp_order_nodenext.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [PP_ORDER_NODENEXT](../../source/data-model/pp/pp_order_nodenext.md) | `isstduserworkflow` | character(1) | yes | flag | Std User Workflow | Standard Manual User Approval Workflow | `Y`, `N`<br>check `isstduserworkflow = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [PP_ORDER_NODENEXT](../../source/data-model/pp/pp_order_nodenext.md) | `pp_order_id` | numeric(10,0) | no | identifier | Manufacturing Order | Manufacturing Order | → [PP_ORDER](../../source/data-model/pp/pp_order.md) |
| [PP_ORDER_NODENEXT](../../source/data-model/pp/pp_order_nodenext.md) | `pp_order_next_id` | numeric(10,0) | yes | identifier | Manufacturing Order Activity Next | Manufacturing Order Activity Next | → [PP_ORDER_NODE](../../source/data-model/pp/pp_order_node.md) |
| [PP_ORDER_NODENEXT](../../source/data-model/pp/pp_order_nodenext.md) | `pp_order_nodenext_id` | numeric(10,0) | no | identifier | Manufacturing Order Activity Next | Manufacturing Order Activity Next |  |
| [PP_ORDER_NODENEXT](../../source/data-model/pp/pp_order_nodenext.md) | `pp_order_node_id` | numeric(10,0) | no | identifier | Manufacturing Order Activity | Workflow Node (activity), step or process | → [PP_ORDER_NODE](../../source/data-model/pp/pp_order_node.md) |
| [PP_ORDER_NODENEXT](../../source/data-model/pp/pp_order_nodenext.md) | `seqno` | numeric(10,0) | no | number | Sequence | Method of ordering records; lowest number comes first |  |
| [PP_ORDER_NODENEXT](../../source/data-model/pp/pp_order_nodenext.md) | `transitioncode` | character varying(2000) | yes | text | Transition Code | Code resulting in TRUE of FALSE |  |
| [PP_ORDER_NODENEXT](../../source/data-model/pp/pp_order_nodenext.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [PP_ORDER_NODENEXT](../../source/data-model/pp/pp_order_nodenext.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [PP_ORDER_NODENEXT](../../source/data-model/pp/pp_order_nodenext.md) | `pp_order_nodenext_uu` | character varying(36) | yes | text | PP_Order_NodeNext_UU | PP_Order_NodeNext_UU |  |
| [PP_ORDER_NODE_ASSET](../../source/data-model/pp/pp_order_node_asset.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [PP_ORDER_NODE_ASSET](../../source/data-model/pp/pp_order_node_asset.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [PP_ORDER_NODE_ASSET](../../source/data-model/pp/pp_order_node_asset.md) | `a_asset_id` | numeric(10,0) | no | identifier | Asset | Asset used internally or by customers | → [A_ASSET](../../source/data-model/a/a_asset.md) |
| [PP_ORDER_NODE_ASSET](../../source/data-model/pp/pp_order_node_asset.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [PP_ORDER_NODE_ASSET](../../source/data-model/pp/pp_order_node_asset.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [PP_ORDER_NODE_ASSET](../../source/data-model/pp/pp_order_node_asset.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [PP_ORDER_NODE_ASSET](../../source/data-model/pp/pp_order_node_asset.md) | `pp_order_id` | numeric(10,0) | no | identifier | Manufacturing Order | Manufacturing Order | → [PP_ORDER](../../source/data-model/pp/pp_order.md) |
| [PP_ORDER_NODE_ASSET](../../source/data-model/pp/pp_order_node_asset.md) | `pp_order_node_asset_id` | numeric(10,0) | no | identifier | Manufacturing Order Activity Asset | Manufacturing Order Activity Asset |  |
| [PP_ORDER_NODE_ASSET](../../source/data-model/pp/pp_order_node_asset.md) | `pp_order_node_id` | numeric(10,0) | no | identifier | Manufacturing Order Activity | Workflow Node (activity), step or process | → [PP_ORDER_NODE](../../source/data-model/pp/pp_order_node.md) |
| [PP_ORDER_NODE_ASSET](../../source/data-model/pp/pp_order_node_asset.md) | `pp_order_workflow_id` | numeric(10,0) | no | identifier | Manufacturing Order Workflow | Manufacturing Order Workflow | → [PP_ORDER_WORKFLOW](../../source/data-model/pp/pp_order_workflow.md) |
| [PP_ORDER_NODE_ASSET](../../source/data-model/pp/pp_order_node_asset.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [PP_ORDER_NODE_ASSET](../../source/data-model/pp/pp_order_node_asset.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [PP_ORDER_NODE_ASSET](../../source/data-model/pp/pp_order_node_asset.md) | `pp_order_node_asset_uu` | character varying(36) | yes | text | PP_Order_Node_Asset_UU | PP_Order_Node_Asset_UU |  |
| [PP_ORDER_NODE_PRODUCT](../../source/data-model/pp/pp_order_node_product.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [PP_ORDER_NODE_PRODUCT](../../source/data-model/pp/pp_order_node_product.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [PP_ORDER_NODE_PRODUCT](../../source/data-model/pp/pp_order_node_product.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [PP_ORDER_NODE_PRODUCT](../../source/data-model/pp/pp_order_node_product.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [PP_ORDER_NODE_PRODUCT](../../source/data-model/pp/pp_order_node_product.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [PP_ORDER_NODE_PRODUCT](../../source/data-model/pp/pp_order_node_product.md) | `m_product_id` | numeric(10,0) | no | identifier | Product | Product, Service, Item | → [M_PRODUCT](../../source/data-model/m/m_product.md) |
| [PP_ORDER_NODE_PRODUCT](../../source/data-model/pp/pp_order_node_product.md) | `pp_order_id` | numeric(10,0) | no | identifier | Manufacturing Order | Manufacturing Order | → [PP_ORDER](../../source/data-model/pp/pp_order.md) |
| [PP_ORDER_NODE_PRODUCT](../../source/data-model/pp/pp_order_node_product.md) | `pp_order_node_id` | numeric(10,0) | no | identifier | Manufacturing Order Activity | Workflow Node (activity), step or process | → [PP_ORDER_NODE](../../source/data-model/pp/pp_order_node.md) |
| [PP_ORDER_NODE_PRODUCT](../../source/data-model/pp/pp_order_node_product.md) | `pp_order_node_product_id` | numeric(10,0) | no | identifier | Manufacturing Order Activity Product | Manufacturing Order Activity Product |  |
| [PP_ORDER_NODE_PRODUCT](../../source/data-model/pp/pp_order_node_product.md) | `pp_order_workflow_id` | numeric(10,0) | no | identifier | Manufacturing Order Workflow | Manufacturing Order Workflow | → [PP_ORDER_WORKFLOW](../../source/data-model/pp/pp_order_workflow.md) |
| [PP_ORDER_NODE_PRODUCT](../../source/data-model/pp/pp_order_node_product.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [PP_ORDER_NODE_PRODUCT](../../source/data-model/pp/pp_order_node_product.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [PP_ORDER_NODE_PRODUCT](../../source/data-model/pp/pp_order_node_product.md) | `yield` | numeric(10,0) | yes | number |  |  |  |
| [PP_ORDER_NODE_PRODUCT](../../source/data-model/pp/pp_order_node_product.md) | `issubcontracting` | character(1) | yes | flag | Is Subcontracting | Is Subcontracting | `Y`, `N`<br>check `issubcontracting = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [PP_ORDER_NODE_PRODUCT](../../source/data-model/pp/pp_order_node_product.md) | `seqno` | numeric(10,0) | yes | number | Sequence | Method of ordering records; lowest number comes first |  |
| [PP_ORDER_NODE_PRODUCT](../../source/data-model/pp/pp_order_node_product.md) | `qty` | numeric | yes | quantity | Quantity | Quantity |  |
| [PP_ORDER_NODE_PRODUCT](../../source/data-model/pp/pp_order_node_product.md) | `pp_order_node_product_uu` | character varying(36) | yes | text | PP_Order_Node_Product_UU | PP_Order_Node_Product_UU |  |
| [PP_ORDER_NODE_TRL](../../source/data-model/pp/pp_order_node_trl.md) | `ad_client_id` | numeric(10,0) | no | identifier |  |  |  |
| [PP_ORDER_NODE_TRL](../../source/data-model/pp/pp_order_node_trl.md) | `ad_language` | character varying(6) | no | identifier |  |  | → [AD_LANGUAGE](../../source/data-model/ad/ad_language.md) |
| [PP_ORDER_NODE_TRL](../../source/data-model/pp/pp_order_node_trl.md) | `ad_org_id` | numeric(10,0) | no | identifier |  |  |  |
| [PP_ORDER_NODE_TRL](../../source/data-model/pp/pp_order_node_trl.md) | `created` | timestamp without time zone | no | timestamp |  |  |  |
| [PP_ORDER_NODE_TRL](../../source/data-model/pp/pp_order_node_trl.md) | `createdby` | numeric(10,0) | no | number |  |  |  |
| [PP_ORDER_NODE_TRL](../../source/data-model/pp/pp_order_node_trl.md) | `description` | character varying(255) | yes | text |  |  |  |
| [PP_ORDER_NODE_TRL](../../source/data-model/pp/pp_order_node_trl.md) | `help` | character varying(2000) | yes | text |  |  |  |
| [PP_ORDER_NODE_TRL](../../source/data-model/pp/pp_order_node_trl.md) | `isactive` | character(1) | no | text |  |  | check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [PP_ORDER_NODE_TRL](../../source/data-model/pp/pp_order_node_trl.md) | `istranslated` | character(1) | no | text |  |  | check `istranslated = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [PP_ORDER_NODE_TRL](../../source/data-model/pp/pp_order_node_trl.md) | `name` | character varying(60) | no | text |  |  |  |
| [PP_ORDER_NODE_TRL](../../source/data-model/pp/pp_order_node_trl.md) | `pp_order_node_id` | numeric(10,0) | no | identifier |  |  | → [PP_ORDER_NODE](../../source/data-model/pp/pp_order_node.md) |
| [PP_ORDER_NODE_TRL](../../source/data-model/pp/pp_order_node_trl.md) | `updated` | timestamp without time zone | no | timestamp |  |  |  |
| [PP_ORDER_NODE_TRL](../../source/data-model/pp/pp_order_node_trl.md) | `updatedby` | numeric(10,0) | no | number |  |  |  |
| [PP_ORDER_NODE_TRL](../../source/data-model/pp/pp_order_node_trl.md) | `pp_order_node_trl_uu` | character varying(36) | yes | text |  |  |  |
| [PP_ORDER_WORKFLOW](../../source/data-model/pp/pp_order_workflow.md) | `workflowtype` | character(1) | yes | code | Workflow Type | Type of Workflow | `M` = Maintain; `Q` = Query Only; `S` = Single Record; `T` = Transaction |
| [PP_ORDER_WORKFLOW](../../source/data-model/pp/pp_order_workflow.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [PP_ORDER_WORKFLOW](../../source/data-model/pp/pp_order_workflow.md) | `ad_table_id` | numeric(10,0) | yes | identifier | Table | Database Table information | → [AD_TABLE](../../source/data-model/ad/ad_table.md) |
| [PP_ORDER_WORKFLOW](../../source/data-model/pp/pp_order_workflow.md) | `ad_wf_node_id` | numeric(10,0) | yes | identifier | Node | Workflow Node (activity), step or process | → [AD_WF_NODE](../../source/data-model/ad/ad_wf_node.md) |
| [PP_ORDER_WORKFLOW](../../source/data-model/pp/pp_order_workflow.md) | `ad_wf_responsible_id` | numeric(10,0) | yes | identifier | Workflow Responsible | Responsible for Workflow Execution | → [AD_WF_RESPONSIBLE](../../source/data-model/ad/ad_wf_responsible.md) |
| [PP_ORDER_WORKFLOW](../../source/data-model/pp/pp_order_workflow.md) | `ad_workflowprocessor_id` | numeric(10,0) | yes | identifier | Workflow Processor | Workflow Processor Server | → [AD_WORKFLOWPROCESSOR](../../source/data-model/ad/ad_workflowprocessor.md) |
| [PP_ORDER_WORKFLOW](../../source/data-model/pp/pp_order_workflow.md) | `ad_workflow_id` | numeric(10,0) | no | identifier | Workflow | Workflow or combination of tasks | → [AD_WORKFLOW](../../source/data-model/ad/ad_workflow.md) |
| [PP_ORDER_WORKFLOW](../../source/data-model/pp/pp_order_workflow.md) | `accesslevel` | character(1) | no | code | Data Access Level | Access Level required | `1` = Organization; `2` = Client only; `3` = Client+Organization; `4` = System only; `6` = System+Client; `7` = All |
| [PP_ORDER_WORKFLOW](../../source/data-model/pp/pp_order_workflow.md) | `author` | character varying(20) | no | text | Author | Author/Creator of the Entity |  |
| [PP_ORDER_WORKFLOW](../../source/data-model/pp/pp_order_workflow.md) | `cost` | numeric | yes | amount | Cost | Cost information |  |
| [PP_ORDER_WORKFLOW](../../source/data-model/pp/pp_order_workflow.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [PP_ORDER_WORKFLOW](../../source/data-model/pp/pp_order_workflow.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [PP_ORDER_WORKFLOW](../../source/data-model/pp/pp_order_workflow.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [PP_ORDER_WORKFLOW](../../source/data-model/pp/pp_order_workflow.md) | `documentno` | character varying(32) | yes | text | Document No | Document sequence number of the document |  |
| [PP_ORDER_WORKFLOW](../../source/data-model/pp/pp_order_workflow.md) | `duration` | numeric(10,0) | no | number | Duration | Normal Duration in Duration Unit |  |
| [PP_ORDER_WORKFLOW](../../source/data-model/pp/pp_order_workflow.md) | `durationunit` | character(1) | no | code | Duration Unit | Unit of Duration | `D` = Day; `M` = Month; `Y` = Year; `h` = hour; `m` = minute; `s` = second |
| [PP_ORDER_WORKFLOW](../../source/data-model/pp/pp_order_workflow.md) | `entitytype` | character varying(40) | no | identifier | Entity Type | Dictionary Entity Type; Determines ownership and synchronization | → [AD_ENTITYTYPE](../../source/data-model/ad/ad_entitytype.md) |
| [PP_ORDER_WORKFLOW](../../source/data-model/pp/pp_order_workflow.md) | `help` | character varying(2000) | yes | text | Comment/Help | Comment or Hint |  |
| [PP_ORDER_WORKFLOW](../../source/data-model/pp/pp_order_workflow.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [PP_ORDER_WORKFLOW](../../source/data-model/pp/pp_order_workflow.md) | `isdefault` | character(1) | yes | flag | Default | Default value | `Y`, `N`<br>check `isdefault = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [PP_ORDER_WORKFLOW](../../source/data-model/pp/pp_order_workflow.md) | `limit` | numeric(10,0) | no | number | Duration Limit | Maximum Duration in Duration Unit |  |
| [PP_ORDER_WORKFLOW](../../source/data-model/pp/pp_order_workflow.md) | `movingtime` | numeric(10,0) | yes | number | Moving Time | Moving Time |  |
| [PP_ORDER_WORKFLOW](../../source/data-model/pp/pp_order_workflow.md) | `pp_order_id` | numeric(10,0) | no | identifier | Manufacturing Order | Manufacturing Order | → [PP_ORDER](../../source/data-model/pp/pp_order.md) |
| [PP_ORDER_WORKFLOW](../../source/data-model/pp/pp_order_workflow.md) | `pp_order_node_id` | numeric(10,0) | yes | identifier | Manufacturing Order Activity | Workflow Node (activity), step or process | → [PP_ORDER_NODE](../../source/data-model/pp/pp_order_node.md) |
| [PP_ORDER_WORKFLOW](../../source/data-model/pp/pp_order_workflow.md) | `pp_order_workflow_id` | numeric(10,0) | no | identifier | Manufacturing Order Workflow | Manufacturing Order Workflow |  |
| [PP_ORDER_WORKFLOW](../../source/data-model/pp/pp_order_workflow.md) | `priority` | numeric(10,0) | no | number | Priority | Indicates if this request is of a high, medium or low priority. |  |
| [PP_ORDER_WORKFLOW](../../source/data-model/pp/pp_order_workflow.md) | `processtype` | character(2) | yes | code | Process Type | Process Type | `BF` = Batch Flow; `CF` = Continuous Flow; `DR` = Dedicate Repetititive Flow; `JS` = Job Shop; `MR` = Mixed Repetitive Flow; `PL` = Plant |
| [PP_ORDER_WORKFLOW](../../source/data-model/pp/pp_order_workflow.md) | `publishstatus` | character(1) | no | code | Publication Status | Status of Publication | `R` = Released; `T` = Test; `U` = Under Revision; `V` = Void |
| [PP_ORDER_WORKFLOW](../../source/data-model/pp/pp_order_workflow.md) | `qtybatchsize` | numeric | yes | quantity | Qty Batch Size | Qty Batch Size |  |
| [PP_ORDER_WORKFLOW](../../source/data-model/pp/pp_order_workflow.md) | `queuingtime` | numeric(10,0) | yes | number | Queuing Time | Queue time is the time a job waits at a work center before begin handled. |  |
| [PP_ORDER_WORKFLOW](../../source/data-model/pp/pp_order_workflow.md) | `s_resource_id` | numeric(10,0) | yes | identifier | Resource | Resource | → [S_RESOURCE](../../source/data-model/s/s_resource.md) |
| [PP_ORDER_WORKFLOW](../../source/data-model/pp/pp_order_workflow.md) | `setuptime` | numeric(10,0) | yes | number | Setup Time | Setup time before starting Production |  |
| [PP_ORDER_WORKFLOW](../../source/data-model/pp/pp_order_workflow.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [PP_ORDER_WORKFLOW](../../source/data-model/pp/pp_order_workflow.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [PP_ORDER_WORKFLOW](../../source/data-model/pp/pp_order_workflow.md) | `validfrom` | timestamp without time zone | yes | timestamp | Valid from | Valid from including this date (first day) |  |
| [PP_ORDER_WORKFLOW](../../source/data-model/pp/pp_order_workflow.md) | `validto` | timestamp without time zone | yes | timestamp | Valid to | Valid to including this date (last day) |  |
| [PP_ORDER_WORKFLOW](../../source/data-model/pp/pp_order_workflow.md) | `validateworkflow` | character(1) | yes | text | Validate Workflow | Validate Workflow |  |
| [PP_ORDER_WORKFLOW](../../source/data-model/pp/pp_order_workflow.md) | `value` | character varying(240) | yes | text | Search Key | Search key for the record in the format required - must be unique |  |
| [PP_ORDER_WORKFLOW](../../source/data-model/pp/pp_order_workflow.md) | `version` | numeric(10,0) | no | number | Version | Version of the table definition |  |
| [PP_ORDER_WORKFLOW](../../source/data-model/pp/pp_order_workflow.md) | `waitingtime` | numeric(10,0) | no | number | Waiting Time | Workflow Simulation Waiting time |  |
| [PP_ORDER_WORKFLOW](../../source/data-model/pp/pp_order_workflow.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [PP_ORDER_WORKFLOW](../../source/data-model/pp/pp_order_workflow.md) | `workingtime` | numeric(10,0) | yes | number | Working Time | Workflow Simulation Execution Time |  |
| [PP_ORDER_WORKFLOW](../../source/data-model/pp/pp_order_workflow.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [PP_ORDER_WORKFLOW](../../source/data-model/pp/pp_order_workflow.md) | `yield` | numeric(10,0) | yes | number | Yield % | The Yield is the percentage of a lot that is expected to be of acceptable wuality may fall below 100 percent |  |
| [PP_ORDER_WORKFLOW](../../source/data-model/pp/pp_order_workflow.md) | `unitscycles` | numeric | yes | number | Units by Cycles | The Units by Cycles are defined for process type  Flow Repetitive Dedicated and  indicated the product to be manufactured on a production line for duration unit. |  |
| [PP_ORDER_WORKFLOW](../../source/data-model/pp/pp_order_workflow.md) | `overlapunits` | numeric | yes | number | Overlap Units | Overlap Units are number of units that must be completed before they are moved the next activity |  |
| [PP_ORDER_WORKFLOW](../../source/data-model/pp/pp_order_workflow.md) | `pp_order_workflow_uu` | character varying(36) | yes | text | PP_Order_Workflow_UU | PP_Order_Workflow_UU |  |
| [PP_ORDER_WORKFLOW_TRL](../../source/data-model/pp/pp_order_workflow_trl.md) | `ad_client_id` | numeric(10,0) | no | identifier |  |  |  |
| [PP_ORDER_WORKFLOW_TRL](../../source/data-model/pp/pp_order_workflow_trl.md) | `ad_language` | character varying(6) | no | identifier |  |  | → [AD_LANGUAGE](../../source/data-model/ad/ad_language.md) |
| [PP_ORDER_WORKFLOW_TRL](../../source/data-model/pp/pp_order_workflow_trl.md) | `ad_org_id` | numeric(10,0) | no | identifier |  |  |  |
| [PP_ORDER_WORKFLOW_TRL](../../source/data-model/pp/pp_order_workflow_trl.md) | `created` | timestamp without time zone | no | timestamp |  |  |  |
| [PP_ORDER_WORKFLOW_TRL](../../source/data-model/pp/pp_order_workflow_trl.md) | `createdby` | numeric(10,0) | no | number |  |  |  |
| [PP_ORDER_WORKFLOW_TRL](../../source/data-model/pp/pp_order_workflow_trl.md) | `description` | character varying(255) | yes | text |  |  |  |
| [PP_ORDER_WORKFLOW_TRL](../../source/data-model/pp/pp_order_workflow_trl.md) | `help` | character varying(2000) | yes | text |  |  |  |
| [PP_ORDER_WORKFLOW_TRL](../../source/data-model/pp/pp_order_workflow_trl.md) | `isactive` | character(1) | no | text |  |  | check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [PP_ORDER_WORKFLOW_TRL](../../source/data-model/pp/pp_order_workflow_trl.md) | `istranslated` | character(1) | no | text |  |  | check `istranslated = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [PP_ORDER_WORKFLOW_TRL](../../source/data-model/pp/pp_order_workflow_trl.md) | `name` | character varying(60) | no | text |  |  |  |
| [PP_ORDER_WORKFLOW_TRL](../../source/data-model/pp/pp_order_workflow_trl.md) | `pp_order_workflow_id` | numeric(10,0) | no | identifier |  |  | → [PP_ORDER_WORKFLOW](../../source/data-model/pp/pp_order_workflow.md) |
| [PP_ORDER_WORKFLOW_TRL](../../source/data-model/pp/pp_order_workflow_trl.md) | `updated` | timestamp without time zone | no | timestamp |  |  |  |
| [PP_ORDER_WORKFLOW_TRL](../../source/data-model/pp/pp_order_workflow_trl.md) | `updatedby` | numeric(10,0) | no | number |  |  |  |
| [PP_ORDER_WORKFLOW_TRL](../../source/data-model/pp/pp_order_workflow_trl.md) | `pp_order_workflow_trl_uu` | character varying(36) | yes | text |  |  |  |
| [PP_PRODUCT_BOM](../../source/data-model/pp/pp_product_bom.md) | `value` | character varying(80) | no | text | Search Key | Search key for the record in the format required - must be unique |  |
| [PP_PRODUCT_BOM](../../source/data-model/pp/pp_product_bom.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [PP_PRODUCT_BOM](../../source/data-model/pp/pp_product_bom.md) | `documentno` | character varying(22) | yes | text |  |  |  |
| [PP_PRODUCT_BOM](../../source/data-model/pp/pp_product_bom.md) | `revision` | character varying(10) | yes | text | Revision | Revision |  |
| [PP_PRODUCT_BOM](../../source/data-model/pp/pp_product_bom.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [PP_PRODUCT_BOM](../../source/data-model/pp/pp_product_bom.md) | `copyfrom` | character(1) | yes | text | Copy From | Copy From Record |  |
| [PP_PRODUCT_BOM](../../source/data-model/pp/pp_product_bom.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [PP_PRODUCT_BOM](../../source/data-model/pp/pp_product_bom.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [PP_PRODUCT_BOM](../../source/data-model/pp/pp_product_bom.md) | `help` | character varying(2000) | yes | text | Comment/Help | Comment or Hint |  |
| [PP_PRODUCT_BOM](../../source/data-model/pp/pp_product_bom.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [PP_PRODUCT_BOM](../../source/data-model/pp/pp_product_bom.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [PP_PRODUCT_BOM](../../source/data-model/pp/pp_product_bom.md) | `m_changenotice_id` | numeric(10,0) | yes | identifier | Change Notice | Bill of Materials (Engineering) Change Notice (Version) | → [M_CHANGENOTICE](../../source/data-model/m/m_changenotice.md) |
| [PP_PRODUCT_BOM](../../source/data-model/pp/pp_product_bom.md) | `m_product_id` | numeric(10,0) | no | identifier | Product | Product, Service, Item | → [M_PRODUCT](../../source/data-model/m/m_product.md) |
| [PP_PRODUCT_BOM](../../source/data-model/pp/pp_product_bom.md) | `pp_product_bom_id` | numeric(10,0) | no | identifier | BOM &amp; Formula | BOM &amp; Formula |  |
| [PP_PRODUCT_BOM](../../source/data-model/pp/pp_product_bom.md) | `processing` | character(1) | yes | flag | Process Now | Process Now | `Y`, `N` |
| [PP_PRODUCT_BOM](../../source/data-model/pp/pp_product_bom.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [PP_PRODUCT_BOM](../../source/data-model/pp/pp_product_bom.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [PP_PRODUCT_BOM](../../source/data-model/pp/pp_product_bom.md) | `validfrom` | timestamp without time zone | yes | timestamp | Valid from | Valid from including this date (first day) |  |
| [PP_PRODUCT_BOM](../../source/data-model/pp/pp_product_bom.md) | `validto` | timestamp without time zone | yes | timestamp | Valid to | Valid to including this date (last day) |  |
| [PP_PRODUCT_BOM](../../source/data-model/pp/pp_product_bom.md) | `m_attributesetinstance_id` | numeric(10,0) | yes | identifier | Attribute Set Instance | Product Attribute Set Instance | → [M_ATTRIBUTESETINSTANCE](../../source/data-model/m/m_attributesetinstance.md) |
| [PP_PRODUCT_BOM](../../source/data-model/pp/pp_product_bom.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [PP_PRODUCT_BOM](../../source/data-model/pp/pp_product_bom.md) | `bomtype` | character(1) | yes | code | BOM Type | Type of BOM | `A` = Current Active; `C` = Product Configure; `F` = Future; `K` = Make-To-Kit; `M` = Maintenance; `O` = Make-To-Order; `P` = Previous; `R` = Repair; [and 1 more](../../source/data-model/pp/pp_product_bom.md#codes) |
| [PP_PRODUCT_BOM](../../source/data-model/pp/pp_product_bom.md) | `bomuse` | character(1) | yes | code | BOM Use | The use of the Bill of Material | `A` = Master; `E` = Engineering; `M` = Manufacturing; `P` = Planning; `Q` = Quality |
| [PP_PRODUCT_BOM](../../source/data-model/pp/pp_product_bom.md) | `c_uom_id` | numeric(10,0) | yes | identifier | UOM | Unit of Measure | → [C_UOM](../../source/data-model/c/c_uom.md) |
| [PP_PRODUCT_BOM](../../source/data-model/pp/pp_product_bom.md) | `pp_product_bom_uu` | character varying(36) | yes | text | PP_Product_BOM_UU | PP_Product_BOM_UU |  |
| [PP_PRODUCT_BOMLINE](../../source/data-model/pp/pp_product_bomline.md) | `feature` | character varying(30) | yes | text | Feature | Indicated the Feature for Product Configure |  |
| [PP_PRODUCT_BOMLINE](../../source/data-model/pp/pp_product_bomline.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [PP_PRODUCT_BOMLINE](../../source/data-model/pp/pp_product_bomline.md) | `assay` | numeric | yes | number | Quantity Assay | Indicated the Quantity Assay to use into Quality Order |  |
| [PP_PRODUCT_BOMLINE](../../source/data-model/pp/pp_product_bomline.md) | `backflushgroup` | character varying(20) | yes | text | Backflush Group | The Grouping Components to the Backflush |  |
| [PP_PRODUCT_BOMLINE](../../source/data-model/pp/pp_product_bomline.md) | `c_uom_id` | numeric(10,0) | yes | identifier | UOM | Unit of Measure | → [C_UOM](../../source/data-model/c/c_uom.md) |
| [PP_PRODUCT_BOMLINE](../../source/data-model/pp/pp_product_bomline.md) | `componenttype` | character(2) | yes | code | Component Type | Component Type for a Bill of Material or Formula | `BY` = By-Product; `CO` = Component; `CP` = Co-Product; `OP` = Option; `PH` = Phantom; `PK` = Packing; `PL` = Planning; `TL` = Tools; [and 1 more](../../source/data-model/pp/pp_product_bomline.md#codes) |
| [PP_PRODUCT_BOMLINE](../../source/data-model/pp/pp_product_bomline.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [PP_PRODUCT_BOMLINE](../../source/data-model/pp/pp_product_bomline.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [PP_PRODUCT_BOMLINE](../../source/data-model/pp/pp_product_bomline.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [PP_PRODUCT_BOMLINE](../../source/data-model/pp/pp_product_bomline.md) | `forecast` | numeric | yes | number | Forecast | Indicated the % of participation this component into a of the BOM Planning |  |
| [PP_PRODUCT_BOMLINE](../../source/data-model/pp/pp_product_bomline.md) | `help` | character varying(2000) | yes | text | Comment/Help | Comment or Hint |  |
| [PP_PRODUCT_BOMLINE](../../source/data-model/pp/pp_product_bomline.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [PP_PRODUCT_BOMLINE](../../source/data-model/pp/pp_product_bomline.md) | `iscritical` | character(1) | yes | flag | Is Critical Component | Indicate that a Manufacturing Order can not begin without have this component | `Y`, `N`<br>check `iscritical = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [PP_PRODUCT_BOMLINE](../../source/data-model/pp/pp_product_bomline.md) | `isqtypercentage` | character(1) | yes | flag | Is Qty Percentage | Indicate that this component is based in % Quantity | `Y`, `N`<br>check `isqtypercentage = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [PP_PRODUCT_BOMLINE](../../source/data-model/pp/pp_product_bomline.md) | `issuemethod` | character(1) | yes | code | Issue Method | There are two methods for issue the components to Manufacturing Order | `0` = Issue; `1` = Backflush; `2` = Floor Stock |
| [PP_PRODUCT_BOMLINE](../../source/data-model/pp/pp_product_bomline.md) | `leadtimeoffset` | numeric(10,0) | yes | number | Lead Time Offset | Optional Lead Time offset before starting production |  |
| [PP_PRODUCT_BOMLINE](../../source/data-model/pp/pp_product_bomline.md) | `line` | numeric(10,0) | no | number | Line No | Unique line for this document |  |
| [PP_PRODUCT_BOMLINE](../../source/data-model/pp/pp_product_bomline.md) | `m_attributesetinstance_id` | numeric(10,0) | yes | identifier | Attribute Set Instance | Product Attribute Set Instance | → [M_ATTRIBUTESETINSTANCE](../../source/data-model/m/m_attributesetinstance.md) |
| [PP_PRODUCT_BOMLINE](../../source/data-model/pp/pp_product_bomline.md) | `m_changenotice_id` | numeric(10,0) | yes | identifier | Change Notice | Bill of Materials (Engineering) Change Notice (Version) | → [M_CHANGENOTICE](../../source/data-model/m/m_changenotice.md) |
| [PP_PRODUCT_BOMLINE](../../source/data-model/pp/pp_product_bomline.md) | `m_product_id` | numeric(10,0) | no | identifier | Product | Product, Service, Item | → [M_PRODUCT](../../source/data-model/m/m_product.md) |
| [PP_PRODUCT_BOMLINE](../../source/data-model/pp/pp_product_bomline.md) | `pp_product_bomline_id` | numeric(10,0) | no | identifier | BOM Line | BOM Line |  |
| [PP_PRODUCT_BOMLINE](../../source/data-model/pp/pp_product_bomline.md) | `pp_product_bom_id` | numeric(10,0) | no | identifier | BOM &amp; Formula | BOM &amp; Formula | → [PP_PRODUCT_BOM](../../source/data-model/pp/pp_product_bom.md) |
| [PP_PRODUCT_BOMLINE](../../source/data-model/pp/pp_product_bomline.md) | `qtybom` | numeric | yes | quantity | Quantity | Indicate the Quantity use in this BOM |  |
| [PP_PRODUCT_BOMLINE](../../source/data-model/pp/pp_product_bomline.md) | `qtybatch` | numeric | yes | quantity | Quantity in % | Indicate the Quantity % use in this Formula |  |
| [PP_PRODUCT_BOMLINE](../../source/data-model/pp/pp_product_bomline.md) | `scrap` | numeric | yes | number | Scrap % | Indicate the Scrap %  for calculate the Scrap Quantity |  |
| [PP_PRODUCT_BOMLINE](../../source/data-model/pp/pp_product_bomline.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [PP_PRODUCT_BOMLINE](../../source/data-model/pp/pp_product_bomline.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [PP_PRODUCT_BOMLINE](../../source/data-model/pp/pp_product_bomline.md) | `validfrom` | timestamp without time zone | yes | timestamp | Valid from | Valid from including this date (first day) |  |
| [PP_PRODUCT_BOMLINE](../../source/data-model/pp/pp_product_bomline.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [PP_PRODUCT_BOMLINE](../../source/data-model/pp/pp_product_bomline.md) | `validto` | timestamp without time zone | yes | timestamp | Valid to | Valid to including this date (last day) |  |
| [PP_PRODUCT_BOMLINE](../../source/data-model/pp/pp_product_bomline.md) | `costallocationperc` | numeric | yes | amount | Cost Allocation Percent | Cost allocation percent in case of a co-product. |  |
| [PP_PRODUCT_BOMLINE](../../source/data-model/pp/pp_product_bomline.md) | `pp_product_bomline_uu` | character varying(36) | yes | text | PP_Product_BOMLine_UU | PP_Product_BOMLine_UU |  |
| [PP_PRODUCT_BOMLINE_TRL](../../source/data-model/pp/pp_product_bomline_trl.md) | `ad_client_id` | numeric(10,0) | no | identifier |  |  |  |
| [PP_PRODUCT_BOMLINE_TRL](../../source/data-model/pp/pp_product_bomline_trl.md) | `ad_language` | character varying(6) | no | identifier |  |  | → [AD_LANGUAGE](../../source/data-model/ad/ad_language.md) |
| [PP_PRODUCT_BOMLINE_TRL](../../source/data-model/pp/pp_product_bomline_trl.md) | `ad_org_id` | numeric(10,0) | no | identifier |  |  |  |
| [PP_PRODUCT_BOMLINE_TRL](../../source/data-model/pp/pp_product_bomline_trl.md) | `created` | timestamp without time zone | no | timestamp |  |  |  |
| [PP_PRODUCT_BOMLINE_TRL](../../source/data-model/pp/pp_product_bomline_trl.md) | `createdby` | numeric(10,0) | no | number |  |  |  |
| [PP_PRODUCT_BOMLINE_TRL](../../source/data-model/pp/pp_product_bomline_trl.md) | `description` | character varying(255) | yes | text |  |  |  |
| [PP_PRODUCT_BOMLINE_TRL](../../source/data-model/pp/pp_product_bomline_trl.md) | `help` | character varying(2000) | yes | text |  |  |  |
| [PP_PRODUCT_BOMLINE_TRL](../../source/data-model/pp/pp_product_bomline_trl.md) | `isactive` | character(1) | no | text |  |  | check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [PP_PRODUCT_BOMLINE_TRL](../../source/data-model/pp/pp_product_bomline_trl.md) | `istranslated` | character(1) | no | text |  |  | check `istranslated = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [PP_PRODUCT_BOMLINE_TRL](../../source/data-model/pp/pp_product_bomline_trl.md) | `pp_product_bomline_id` | numeric(10,0) | no | identifier |  |  | → [PP_PRODUCT_BOMLINE](../../source/data-model/pp/pp_product_bomline.md) |
| [PP_PRODUCT_BOMLINE_TRL](../../source/data-model/pp/pp_product_bomline_trl.md) | `updated` | timestamp without time zone | no | timestamp |  |  |  |
| [PP_PRODUCT_BOMLINE_TRL](../../source/data-model/pp/pp_product_bomline_trl.md) | `updatedby` | numeric(10,0) | no | number |  |  |  |
| [PP_PRODUCT_BOMLINE_TRL](../../source/data-model/pp/pp_product_bomline_trl.md) | `pp_product_bomline_trl_uu` | character varying(36) | yes | text |  |  |  |
| [PP_PRODUCT_BOM_TRL](../../source/data-model/pp/pp_product_bom_trl.md) | `ad_client_id` | numeric(10,0) | no | identifier |  |  |  |
| [PP_PRODUCT_BOM_TRL](../../source/data-model/pp/pp_product_bom_trl.md) | `ad_language` | character varying(6) | no | identifier |  |  | → [AD_LANGUAGE](../../source/data-model/ad/ad_language.md) |
| [PP_PRODUCT_BOM_TRL](../../source/data-model/pp/pp_product_bom_trl.md) | `ad_org_id` | numeric(10,0) | no | identifier |  |  |  |
| [PP_PRODUCT_BOM_TRL](../../source/data-model/pp/pp_product_bom_trl.md) | `created` | timestamp without time zone | no | timestamp |  |  |  |
| [PP_PRODUCT_BOM_TRL](../../source/data-model/pp/pp_product_bom_trl.md) | `createdby` | numeric(10,0) | no | number |  |  |  |
| [PP_PRODUCT_BOM_TRL](../../source/data-model/pp/pp_product_bom_trl.md) | `description` | character varying(255) | yes | text |  |  |  |
| [PP_PRODUCT_BOM_TRL](../../source/data-model/pp/pp_product_bom_trl.md) | `help` | character varying(2000) | yes | text |  |  |  |
| [PP_PRODUCT_BOM_TRL](../../source/data-model/pp/pp_product_bom_trl.md) | `isactive` | character(1) | no | text |  |  | check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [PP_PRODUCT_BOM_TRL](../../source/data-model/pp/pp_product_bom_trl.md) | `istranslated` | character(1) | no | text |  |  | check `istranslated = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [PP_PRODUCT_BOM_TRL](../../source/data-model/pp/pp_product_bom_trl.md) | `name` | character varying(60) | no | text |  |  |  |
| [PP_PRODUCT_BOM_TRL](../../source/data-model/pp/pp_product_bom_trl.md) | `pp_product_bom_id` | numeric(10,0) | no | identifier |  |  | → [PP_PRODUCT_BOM](../../source/data-model/pp/pp_product_bom.md) |
| [PP_PRODUCT_BOM_TRL](../../source/data-model/pp/pp_product_bom_trl.md) | `updated` | timestamp without time zone | no | timestamp |  |  |  |
| [PP_PRODUCT_BOM_TRL](../../source/data-model/pp/pp_product_bom_trl.md) | `updatedby` | numeric(10,0) | no | number |  |  |  |
| [PP_PRODUCT_BOM_TRL](../../source/data-model/pp/pp_product_bom_trl.md) | `pp_product_bom_trl_uu` | character varying(36) | yes | text |  |  |  |
| [PP_PRODUCT_PLANNING](../../source/data-model/pp/pp_product_planning.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [PP_PRODUCT_PLANNING](../../source/data-model/pp/pp_product_planning.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [PP_PRODUCT_PLANNING](../../source/data-model/pp/pp_product_planning.md) | `ad_workflow_id` | numeric(10,0) | yes | identifier | Workflow | Workflow or combination of tasks | → [AD_WORKFLOW](../../source/data-model/ad/ad_workflow.md) |
| [PP_PRODUCT_PLANNING](../../source/data-model/pp/pp_product_planning.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [PP_PRODUCT_PLANNING](../../source/data-model/pp/pp_product_planning.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [PP_PRODUCT_PLANNING](../../source/data-model/pp/pp_product_planning.md) | `deliverytime_promised` | numeric | yes | number | Promised Delivery Time | Promised days between order and delivery |  |
| [PP_PRODUCT_PLANNING](../../source/data-model/pp/pp_product_planning.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [PP_PRODUCT_PLANNING](../../source/data-model/pp/pp_product_planning.md) | `iscreateplan` | character(1) | no | flag | Create Plan | Indicates whether planned orders will be generated by MRP | `Y`, `N`<br>check `iscreateplan = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [PP_PRODUCT_PLANNING](../../source/data-model/pp/pp_product_planning.md) | `isissue` | character(1) | no | text |  |  | check `isissue = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [PP_PRODUCT_PLANNING](../../source/data-model/pp/pp_product_planning.md) | `ismps` | character(1) | yes | flag | Is MPS | Is MPS | `Y`, `N`<br>check `ismps = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [PP_PRODUCT_PLANNING](../../source/data-model/pp/pp_product_planning.md) | `isphantom` | character(1) | no | flag | Phantom | Phantom Component | `Y`, `N`<br>check `isphantom = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [PP_PRODUCT_PLANNING](../../source/data-model/pp/pp_product_planning.md) | `isrequiredmrp` | character(1) | no | flag | Required Calculate MRP | Required Calculate MRP | `Y`, `N`<br>check `isrequiredmrp = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [PP_PRODUCT_PLANNING](../../source/data-model/pp/pp_product_planning.md) | `m_product_id` | numeric(10,0) | no | identifier | Product | Product, Service, Item | → [M_PRODUCT](../../source/data-model/m/m_product.md) |
| [PP_PRODUCT_PLANNING](../../source/data-model/pp/pp_product_planning.md) | `m_warehouse_id` | numeric(10,0) | yes | identifier | Warehouse | Storage Warehouse and Service Point | → [M_WAREHOUSE](../../source/data-model/m/m_warehouse.md) |
| [PP_PRODUCT_PLANNING](../../source/data-model/pp/pp_product_planning.md) | `order_max` | numeric | yes | number | Maximum Order Qty | Maximum order quantity in UOM |  |
| [PP_PRODUCT_PLANNING](../../source/data-model/pp/pp_product_planning.md) | `order_min` | numeric | yes | number | Minimum Order Qty | Minimum order quantity in UOM |  |
| [PP_PRODUCT_PLANNING](../../source/data-model/pp/pp_product_planning.md) | `order_pack` | numeric | yes | number | Order Pack Qty | Package order size in UOM (e.g. order set of 5 units) |  |
| [PP_PRODUCT_PLANNING](../../source/data-model/pp/pp_product_planning.md) | `order_period` | numeric | yes | number | Order Period | Order Period |  |
| [PP_PRODUCT_PLANNING](../../source/data-model/pp/pp_product_planning.md) | `order_policy` | character varying(3) | yes | code | Order Policy | Order Policy | `FOQ` = Fixed Order Quantity; `LFL` = Lot-for-Lot; `POQ` = Period Order Quantity |
| [PP_PRODUCT_PLANNING](../../source/data-model/pp/pp_product_planning.md) | `order_qty` | numeric | yes | quantity | Order Qty | Order Qty |  |
| [PP_PRODUCT_PLANNING](../../source/data-model/pp/pp_product_planning.md) | `pp_product_bom_id` | numeric(10,0) | yes | identifier | BOM &amp; Formula | BOM &amp; Formula | → [PP_PRODUCT_BOM](../../source/data-model/pp/pp_product_bom.md) |
| [PP_PRODUCT_PLANNING](../../source/data-model/pp/pp_product_planning.md) | `pp_product_planning_id` | numeric(10,0) | no | identifier | Product Planning | Product Planning |  |
| [PP_PRODUCT_PLANNING](../../source/data-model/pp/pp_product_planning.md) | `planner_id` | numeric(10,0) | yes | identifier | Planner | Planner | → [AD_USER](../../source/data-model/ad/ad_user.md) |
| [PP_PRODUCT_PLANNING](../../source/data-model/pp/pp_product_planning.md) | `s_resource_id` | numeric(10,0) | yes | identifier | Resource | Resource | → [S_RESOURCE](../../source/data-model/s/s_resource.md) |
| [PP_PRODUCT_PLANNING](../../source/data-model/pp/pp_product_planning.md) | `timefence` | numeric | yes | number | Time Fence | Time Fence |  |
| [PP_PRODUCT_PLANNING](../../source/data-model/pp/pp_product_planning.md) | `transferttime` | numeric | yes | number | Transfer Time | Transfer Time |  |
| [PP_PRODUCT_PLANNING](../../source/data-model/pp/pp_product_planning.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [PP_PRODUCT_PLANNING](../../source/data-model/pp/pp_product_planning.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [PP_PRODUCT_PLANNING](../../source/data-model/pp/pp_product_planning.md) | `workingtime` | numeric | yes | number | Working Time | Workflow Simulation Execution Time |  |
| [PP_PRODUCT_PLANNING](../../source/data-model/pp/pp_product_planning.md) | `yield` | numeric(10,0) | yes | number | Yield % | The Yield is the percentage of a lot that is expected to be of acceptable wuality may fall below 100 percent |  |
| [PP_PRODUCT_PLANNING](../../source/data-model/pp/pp_product_planning.md) | `dd_networkdistribution_id` | numeric(10,0) | yes | identifier | Network Distribution | Network Distribution | → [DD_NETWORKDISTRIBUTION](../../source/data-model/dd/dd_networkdistribution.md) |
| [PP_PRODUCT_PLANNING](../../source/data-model/pp/pp_product_planning.md) | `safetystock` | numeric | yes | number | Safety Stock Qty | Safety stock is a term used to describe a level of stock that is maintained below the cycle stock to buffer against stock-outs |  |
| [PP_PRODUCT_PLANNING](../../source/data-model/pp/pp_product_planning.md) | `isrequireddrp` | character(1) | no | flag | Required Calculate DRP | Required Calculate DRP | `Y`, `N`<br>check `isrequireddrp = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [PP_PRODUCT_PLANNING](../../source/data-model/pp/pp_product_planning.md) | `pp_product_planning_uu` | character varying(36) | yes | text | PP_Product_Planning_UU | PP_Product_Planning_UU |  |
| [PP_WF_NODE_ASSET](../../source/data-model/pp/pp_wf_node_asset.md) | `pp_wf_node_asset_id` | numeric(10,0) | no | identifier | Workflow Node Asset | Workflow Node Asset |  |
| [PP_WF_NODE_ASSET](../../source/data-model/pp/pp_wf_node_asset.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [PP_WF_NODE_ASSET](../../source/data-model/pp/pp_wf_node_asset.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [PP_WF_NODE_ASSET](../../source/data-model/pp/pp_wf_node_asset.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [PP_WF_NODE_ASSET](../../source/data-model/pp/pp_wf_node_asset.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [PP_WF_NODE_ASSET](../../source/data-model/pp/pp_wf_node_asset.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [PP_WF_NODE_ASSET](../../source/data-model/pp/pp_wf_node_asset.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [PP_WF_NODE_ASSET](../../source/data-model/pp/pp_wf_node_asset.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [PP_WF_NODE_ASSET](../../source/data-model/pp/pp_wf_node_asset.md) | `ad_wf_node_id` | numeric(10,0) | no | identifier | Node | Workflow Node (activity), step or process | → [AD_WF_NODE](../../source/data-model/ad/ad_wf_node.md) |
| [PP_WF_NODE_ASSET](../../source/data-model/pp/pp_wf_node_asset.md) | `a_asset_id` | numeric(10,0) | no | identifier | Asset | Asset used internally or by customers | → [A_ASSET](../../source/data-model/a/a_asset.md) |
| [PP_WF_NODE_ASSET](../../source/data-model/pp/pp_wf_node_asset.md) | `seqno` | numeric(10,0) | no | number | Sequence | Method of ordering records; lowest number comes first |  |
| [PP_WF_NODE_ASSET](../../source/data-model/pp/pp_wf_node_asset.md) | `pp_wf_node_asset_uu` | character varying(36) | yes | text | PP_WF_Node_Asset_UU | PP_WF_Node_Asset_UU |  |
| [PP_WF_NODE_PRODUCT](../../source/data-model/pp/pp_wf_node_product.md) | `entitytype` | character varying(40) | no | identifier | Entity Type | Dictionary Entity Type; Determines ownership and synchronization | → [AD_ENTITYTYPE](../../source/data-model/ad/ad_entitytype.md) |
| [PP_WF_NODE_PRODUCT](../../source/data-model/pp/pp_wf_node_product.md) | `configurationlevel` | character(1) | yes | code | Configuration Level | Configuration Level for this parameter | `C` = Client; `O` = Organization; `S` = System |
| [PP_WF_NODE_PRODUCT](../../source/data-model/pp/pp_wf_node_product.md) | `ad_wf_node_id` | numeric(10,0) | no | identifier | Node | Workflow Node (activity), step or process | → [AD_WF_NODE](../../source/data-model/ad/ad_wf_node.md) |
| [PP_WF_NODE_PRODUCT](../../source/data-model/pp/pp_wf_node_product.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [PP_WF_NODE_PRODUCT](../../source/data-model/pp/pp_wf_node_product.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [PP_WF_NODE_PRODUCT](../../source/data-model/pp/pp_wf_node_product.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [PP_WF_NODE_PRODUCT](../../source/data-model/pp/pp_wf_node_product.md) | `m_product_id` | numeric(10,0) | no | identifier | Product | Product, Service, Item | → [M_PRODUCT](../../source/data-model/m/m_product.md) |
| [PP_WF_NODE_PRODUCT](../../source/data-model/pp/pp_wf_node_product.md) | `pp_wf_node_product_id` | numeric(10,0) | no | identifier | Workflow Node Product | Workflow Node Product |  |
| [PP_WF_NODE_PRODUCT](../../source/data-model/pp/pp_wf_node_product.md) | `qty` | numeric | yes | quantity | Quantity | Quantity |  |
| [PP_WF_NODE_PRODUCT](../../source/data-model/pp/pp_wf_node_product.md) | `seqno` | numeric(10,0) | yes | number | Sequence | Method of ordering records; lowest number comes first |  |
| [PP_WF_NODE_PRODUCT](../../source/data-model/pp/pp_wf_node_product.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [PP_WF_NODE_PRODUCT](../../source/data-model/pp/pp_wf_node_product.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [PP_WF_NODE_PRODUCT](../../source/data-model/pp/pp_wf_node_product.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [PP_WF_NODE_PRODUCT](../../source/data-model/pp/pp_wf_node_product.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [PP_WF_NODE_PRODUCT](../../source/data-model/pp/pp_wf_node_product.md) | `issubcontracting` | character(1) | yes | flag | Is Subcontracting | Is Subcontracting | `Y`, `N`<br>check `issubcontracting = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [PP_WF_NODE_PRODUCT](../../source/data-model/pp/pp_wf_node_product.md) | `yield` | numeric(10,0) | yes | number |  |  |  |
| [PP_WF_NODE_PRODUCT](../../source/data-model/pp/pp_wf_node_product.md) | `pp_wf_node_product_uu` | character varying(36) | yes | text | PP_WF_Node_Product_UU | PP_WF_Node_Product_UU |  |
