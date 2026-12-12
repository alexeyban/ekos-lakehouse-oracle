---
title: "Data dictionary — DD"
order: 1
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-DICT
purpose: "Every source column with its business name, meaning and allowed values."
owner: "Data Steward"
status: generated
version: 2.13caa7
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# Data dictionary — DD

Every column of area **DD**. Allowed values come from code lists, the application model's yes/no columns, check constraints and references; no value is ever read from a row.

| table | column | type | nullable | logical type | business name | description | allowed values |
|---|---|---|---|---|---|---|---|
| [DD_NETWORKDISTRIBUTION](../../source/data-model/dd/dd_networkdistribution.md) | `validfrom` | timestamp without time zone | yes | timestamp | Valid from | Valid from including this date (first day) |  |
| [DD_NETWORKDISTRIBUTION](../../source/data-model/dd/dd_networkdistribution.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [DD_NETWORKDISTRIBUTION](../../source/data-model/dd/dd_networkdistribution.md) | `copyfrom` | character(1) | yes | text | Copy From | Copy From Record |  |
| [DD_NETWORKDISTRIBUTION](../../source/data-model/dd/dd_networkdistribution.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [DD_NETWORKDISTRIBUTION](../../source/data-model/dd/dd_networkdistribution.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [DD_NETWORKDISTRIBUTION](../../source/data-model/dd/dd_networkdistribution.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [DD_NETWORKDISTRIBUTION](../../source/data-model/dd/dd_networkdistribution.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [DD_NETWORKDISTRIBUTION](../../source/data-model/dd/dd_networkdistribution.md) | `validto` | timestamp without time zone | yes | timestamp | Valid to | Valid to including this date (last day) |  |
| [DD_NETWORKDISTRIBUTION](../../source/data-model/dd/dd_networkdistribution.md) | `dd_networkdistribution_id` | numeric(10,0) | no | identifier | Network Distribution | Network Distribution |  |
| [DD_NETWORKDISTRIBUTION](../../source/data-model/dd/dd_networkdistribution.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [DD_NETWORKDISTRIBUTION](../../source/data-model/dd/dd_networkdistribution.md) | `help` | character varying(2000) | yes | text | Comment/Help | Comment or Hint |  |
| [DD_NETWORKDISTRIBUTION](../../source/data-model/dd/dd_networkdistribution.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [DD_NETWORKDISTRIBUTION](../../source/data-model/dd/dd_networkdistribution.md) | `m_changenotice_id` | numeric(10,0) | yes | identifier | Change Notice | Bill of Materials (Engineering) Change Notice (Version) | → [M_CHANGENOTICE](../../source/data-model/m/m_changenotice.md) |
| [DD_NETWORKDISTRIBUTION](../../source/data-model/dd/dd_networkdistribution.md) | `processing` | character(1) | yes | flag | Process Now | Process Now | `Y`, `N` |
| [DD_NETWORKDISTRIBUTION](../../source/data-model/dd/dd_networkdistribution.md) | `value` | character varying(80) | no | text | Search Key | Search key for the record in the format required - must be unique |  |
| [DD_NETWORKDISTRIBUTION](../../source/data-model/dd/dd_networkdistribution.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [DD_NETWORKDISTRIBUTION](../../source/data-model/dd/dd_networkdistribution.md) | `documentno` | character varying(22) | yes | text | Document No | Document sequence number of the document |  |
| [DD_NETWORKDISTRIBUTION](../../source/data-model/dd/dd_networkdistribution.md) | `revision` | character varying(10) | yes | text | Revision | Revision |  |
| [DD_NETWORKDISTRIBUTION](../../source/data-model/dd/dd_networkdistribution.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [DD_NETWORKDISTRIBUTION](../../source/data-model/dd/dd_networkdistribution.md) | `dd_networkdistribution_uu` | character varying(36) | yes | text | DD_NetworkDistribution_UU | DD_NetworkDistribution_UU |  |
| [DD_NETWORKDISTRIBUTIONLINE](../../source/data-model/dd/dd_networkdistributionline.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [DD_NETWORKDISTRIBUTIONLINE](../../source/data-model/dd/dd_networkdistributionline.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [DD_NETWORKDISTRIBUTIONLINE](../../source/data-model/dd/dd_networkdistributionline.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [DD_NETWORKDISTRIBUTIONLINE](../../source/data-model/dd/dd_networkdistributionline.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [DD_NETWORKDISTRIBUTIONLINE](../../source/data-model/dd/dd_networkdistributionline.md) | `dd_networkdistributionline_id` | numeric(10,0) | no | identifier | Network Distribution Line | Network Distribution Line |  |
| [DD_NETWORKDISTRIBUTIONLINE](../../source/data-model/dd/dd_networkdistributionline.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [DD_NETWORKDISTRIBUTIONLINE](../../source/data-model/dd/dd_networkdistributionline.md) | `m_shipper_id` | numeric(10,0) | no | identifier | Shipper | Method or manner of product delivery | → [M_SHIPPER](../../source/data-model/m/m_shipper.md) |
| [DD_NETWORKDISTRIBUTIONLINE](../../source/data-model/dd/dd_networkdistributionline.md) | `m_warehousesource_id` | numeric(10,0) | no | identifier | Source Warehouse | Optional Warehouse to replenish from | → [M_WAREHOUSE](../../source/data-model/m/m_warehouse.md) |
| [DD_NETWORKDISTRIBUTIONLINE](../../source/data-model/dd/dd_networkdistributionline.md) | `percent` | numeric | yes | number | Percent | Percentage |  |
| [DD_NETWORKDISTRIBUTIONLINE](../../source/data-model/dd/dd_networkdistributionline.md) | `transferttime` | numeric(10,0) | yes | number | Transfer Time | Transfer Time |  |
| [DD_NETWORKDISTRIBUTIONLINE](../../source/data-model/dd/dd_networkdistributionline.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [DD_NETWORKDISTRIBUTIONLINE](../../source/data-model/dd/dd_networkdistributionline.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [DD_NETWORKDISTRIBUTIONLINE](../../source/data-model/dd/dd_networkdistributionline.md) | `validto` | timestamp without time zone | yes | timestamp | Valid to | Valid to including this date (last day) |  |
| [DD_NETWORKDISTRIBUTIONLINE](../../source/data-model/dd/dd_networkdistributionline.md) | `priorityno` | numeric(10,0) | yes | number | Relative Priority | Where inventory should be picked from first |  |
| [DD_NETWORKDISTRIBUTIONLINE](../../source/data-model/dd/dd_networkdistributionline.md) | `dd_networkdistribution_id` | numeric(10,0) | no | identifier | Network Distribution | Network Distribution | → [DD_NETWORKDISTRIBUTION](../../source/data-model/dd/dd_networkdistribution.md) |
| [DD_NETWORKDISTRIBUTIONLINE](../../source/data-model/dd/dd_networkdistributionline.md) | `m_warehouse_id` | numeric(10,0) | no | identifier | Warehouse | Storage Warehouse and Service Point | → [M_WAREHOUSE](../../source/data-model/m/m_warehouse.md) |
| [DD_NETWORKDISTRIBUTIONLINE](../../source/data-model/dd/dd_networkdistributionline.md) | `validfrom` | timestamp without time zone | yes | timestamp | Valid from | Valid from including this date (first day) |  |
| [DD_NETWORKDISTRIBUTIONLINE](../../source/data-model/dd/dd_networkdistributionline.md) | `dd_networkdistributionline_uu` | character varying(36) | yes | text | DD_NetworkDistributionLine_UU | DD_NetworkDistributionLine_UU |  |
| [DD_ORDER](../../source/data-model/dd/dd_order.md) | `documentno` | character varying(30) | no | text | Document No | Document sequence number of the document |  |
| [DD_ORDER](../../source/data-model/dd/dd_order.md) | `ad_orgtrx_id` | numeric(10,0) | yes | identifier | Trx Organization | Performing or initiating organization | → [AD_ORG](../../source/data-model/ad/ad_org.md) |
| [DD_ORDER](../../source/data-model/dd/dd_order.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [DD_ORDER](../../source/data-model/dd/dd_order.md) | `ad_user_id` | numeric(10,0) | yes | identifier | User/Contact | User within the system - Internal or Business Partner Contact | → [AD_USER](../../source/data-model/ad/ad_user.md) |
| [DD_ORDER](../../source/data-model/dd/dd_order.md) | `c_activity_id` | numeric(10,0) | yes | identifier | Activity | Business Activity | → [C_ACTIVITY](../../source/data-model/c/c_activity.md) |
| [DD_ORDER](../../source/data-model/dd/dd_order.md) | `c_bpartner_id` | numeric(10,0) | no | identifier | Business Partner | Identifies a Business Partner | → [C_BPARTNER](../../source/data-model/c/c_bpartner.md) |
| [DD_ORDER](../../source/data-model/dd/dd_order.md) | `c_bpartner_location_id` | numeric(10,0) | no | identifier | Partner Location | Identifies the (ship to) address for this Business Partner | → [C_BPARTNER_LOCATION](../../source/data-model/c/c_bpartner_location.md) |
| [DD_ORDER](../../source/data-model/dd/dd_order.md) | `c_campaign_id` | numeric(10,0) | yes | identifier | Campaign | Marketing Campaign | → [C_CAMPAIGN](../../source/data-model/c/c_campaign.md) |
| [DD_ORDER](../../source/data-model/dd/dd_order.md) | `c_charge_id` | numeric(10,0) | yes | identifier | Charge | Additional document charges | → [C_CHARGE](../../source/data-model/c/c_charge.md) |
| [DD_ORDER](../../source/data-model/dd/dd_order.md) | `c_doctype_id` | numeric(10,0) | no | identifier | Document Type | Document type or rules | → [C_DOCTYPE](../../source/data-model/c/c_doctype.md) |
| [DD_ORDER](../../source/data-model/dd/dd_order.md) | `c_invoice_id` | numeric(10,0) | yes | identifier | Invoice | Invoice Identifier | → [C_INVOICE](../../source/data-model/c/c_invoice.md) |
| [DD_ORDER](../../source/data-model/dd/dd_order.md) | `c_order_id` | numeric(10,0) | yes | identifier | Order | Order | → [C_ORDER](../../source/data-model/c/c_order.md) |
| [DD_ORDER](../../source/data-model/dd/dd_order.md) | `c_project_id` | numeric(10,0) | yes | identifier | Project | Financial Project | → [C_PROJECT](../../source/data-model/c/c_project.md) |
| [DD_ORDER](../../source/data-model/dd/dd_order.md) | `chargeamt` | numeric | yes | amount | Charge amount | Charge Amount |  |
| [DD_ORDER](../../source/data-model/dd/dd_order.md) | `createconfirm` | character(1) | yes | text | Create Confirm | Create Confirm |  |
| [DD_ORDER](../../source/data-model/dd/dd_order.md) | `createfrom` | character(1) | yes | text | Create lines from | Process which will generate a new document lines based on an existing document |  |
| [DD_ORDER](../../source/data-model/dd/dd_order.md) | `createpackage` | character(1) | yes | text | Create Package | Create Package |  |
| [DD_ORDER](../../source/data-model/dd/dd_order.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [DD_ORDER](../../source/data-model/dd/dd_order.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [DD_ORDER](../../source/data-model/dd/dd_order.md) | `dd_order_id` | numeric(10,0) | no | identifier | Distribution Order | Distribution Order |  |
| [DD_ORDER](../../source/data-model/dd/dd_order.md) | `dateordered` | timestamp without time zone | no | timestamp | Date Ordered | Date of Order |  |
| [DD_ORDER](../../source/data-model/dd/dd_order.md) | `dateprinted` | timestamp without time zone | yes | timestamp | Date Printed | Date the document was printed. |  |
| [DD_ORDER](../../source/data-model/dd/dd_order.md) | `datepromised` | timestamp without time zone | no | timestamp | Date Promised | Date Order was promised |  |
| [DD_ORDER](../../source/data-model/dd/dd_order.md) | `datereceived` | timestamp without time zone | yes | timestamp | Date Received | Date a product was received |  |
| [DD_ORDER](../../source/data-model/dd/dd_order.md) | `deliveryrule` | character(1) | no | code | Delivery Rule | Defines the timing of Delivery | `A` = Availability; `F` = Force; `L` = Complete Line; `M` = Manual; `O` = Complete Order; `R` = After Payment |
| [DD_ORDER](../../source/data-model/dd/dd_order.md) | `deliveryviarule` | character(1) | no | code | Delivery Via | How the order will be delivered | `D` = Delivery; `P` = Pickup; `S` = Shipper |
| [DD_ORDER](../../source/data-model/dd/dd_order.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [DD_ORDER](../../source/data-model/dd/dd_order.md) | `docaction` | character(2) | no | code | Document Action | The targeted status of the document | `--` = &lt;None&gt;; `AP` = Approve; `CL` = Close; `CO` = Complete; `IN` = Invalidate; `PO` = Post; `PR` = Prepare; `RA` = Reverse - Accrual; [and 6 more](../../source/data-model/dd/dd_order.md#codes) |
| [DD_ORDER](../../source/data-model/dd/dd_order.md) | `docstatus` | character(2) | no | code | Document Status | The current status of the document | `??` = Unknown; `AP` = Approved; `CL` = Closed; `CO` = Completed; `DR` = Drafted; `IN` = Invalid; `IP` = In Progress; `NA` = Not Approved; [and 4 more](../../source/data-model/dd/dd_order.md#codes) |
| [DD_ORDER](../../source/data-model/dd/dd_order.md) | `freightamt` | numeric | yes | amount | Freight Amount | Freight Amount |  |
| [DD_ORDER](../../source/data-model/dd/dd_order.md) | `freightcostrule` | character(1) | no | code | Freight Cost Rule | Method for charging Freight | `C` = Calculated; `F` = Fix price; `I` = Freight included; `L` = Line; `U` = Customer Account |
| [DD_ORDER](../../source/data-model/dd/dd_order.md) | `generateto` | character(1) | yes | text | Generate To | Generate To |  |
| [DD_ORDER](../../source/data-model/dd/dd_order.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [DD_ORDER](../../source/data-model/dd/dd_order.md) | `isapproved` | character(1) | no | flag | Approved | Indicates if this document requires approval | `Y`, `N`<br>check `isapproved = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [DD_ORDER](../../source/data-model/dd/dd_order.md) | `isdelivered` | character(1) | yes | flag | Delivered | Delivered | `Y`, `N`<br>check `isdelivered = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [DD_ORDER](../../source/data-model/dd/dd_order.md) | `isdropship` | character(1) | yes | flag | Drop Shipment | Drop Shipments are sent directly to the Drop Shipment Location | `Y`, `N`<br>check `isdropship = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [DD_ORDER](../../source/data-model/dd/dd_order.md) | `isindispute` | character(1) | no | flag | In Dispute | Document is in dispute | `Y`, `N`<br>check `isindispute = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [DD_ORDER](../../source/data-model/dd/dd_order.md) | `isintransit` | character(1) | no | flag | In Transit | Movement is in transit | `Y`, `N`<br>check `isintransit = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [DD_ORDER](../../source/data-model/dd/dd_order.md) | `isprinted` | character(1) | no | flag | Printed | Indicates if this document / line is printed | `Y`, `N`<br>check `isprinted = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [DD_ORDER](../../source/data-model/dd/dd_order.md) | `issotrx` | character(1) | no | flag | Sales Transaction | This is a Sales Transaction | `Y`, `N`<br>check `issotrx = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [DD_ORDER](../../source/data-model/dd/dd_order.md) | `isselected` | character(1) | yes | flag | Selected | Selected | `Y`, `N`<br>check `isselected = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [DD_ORDER](../../source/data-model/dd/dd_order.md) | `m_shipper_id` | numeric(10,0) | yes | identifier | Shipper | Method or manner of product delivery | → [M_SHIPPER](../../source/data-model/m/m_shipper.md) |
| [DD_ORDER](../../source/data-model/dd/dd_order.md) | `m_warehouse_id` | numeric(10,0) | no | identifier | Warehouse | Storage Warehouse and Service Point | → [M_WAREHOUSE](../../source/data-model/m/m_warehouse.md) |
| [DD_ORDER](../../source/data-model/dd/dd_order.md) | `nopackages` | numeric(10,0) | yes | number | No Packages | Number of packages shipped |  |
| [DD_ORDER](../../source/data-model/dd/dd_order.md) | `poreference` | character varying(20) | yes | text | Order Reference | Transaction Reference Number (Sales Order, Purchase Order) of your Business Partner |  |
| [DD_ORDER](../../source/data-model/dd/dd_order.md) | `pickdate` | timestamp without time zone | yes | timestamp | Pick Date | Date/Time when picked for Shipment |  |
| [DD_ORDER](../../source/data-model/dd/dd_order.md) | `posted` | character(1) | no | flag | Posted | Posting status | `Y`, `N` |
| [DD_ORDER](../../source/data-model/dd/dd_order.md) | `priorityrule` | character(1) | no | code | Priority | Priority of a document | `1` = Urgent; `3` = High; `5` = Medium; `7` = Low; `9` = Minor |
| [DD_ORDER](../../source/data-model/dd/dd_order.md) | `processed` | character(1) | no | flag | Processed | The document has been processed | `Y`, `N`<br>check `processed = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [DD_ORDER](../../source/data-model/dd/dd_order.md) | `processing` | character(1) | yes | flag | Process Now | Process Now | `Y`, `N` |
| [DD_ORDER](../../source/data-model/dd/dd_order.md) | `ref_order_id` | numeric(10,0) | yes | identifier | Referenced Order | Reference to corresponding Sales/Purchase Order | → [C_ORDER](../../source/data-model/c/c_order.md) |
| [DD_ORDER](../../source/data-model/dd/dd_order.md) | `salesrep_id` | numeric(10,0) | yes | identifier | Sales Representative | Sales Representative or Company Agent | → [AD_USER](../../source/data-model/ad/ad_user.md) |
| [DD_ORDER](../../source/data-model/dd/dd_order.md) | `sendemail` | character(1) | no | flag | Send EMail | Enable sending Document EMail | `Y`, `N`<br>check `sendemail = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [DD_ORDER](../../source/data-model/dd/dd_order.md) | `shipdate` | timestamp without time zone | yes | timestamp | Ship Date | Shipment Date/Time |  |
| [DD_ORDER](../../source/data-model/dd/dd_order.md) | `trackingno` | character varying(60) | yes | text | Tracking No | Number to track the shipment |  |
| [DD_ORDER](../../source/data-model/dd/dd_order.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [DD_ORDER](../../source/data-model/dd/dd_order.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [DD_ORDER](../../source/data-model/dd/dd_order.md) | `user1_id` | numeric(10,0) | yes | identifier | User Element List 1 | User defined list element #1 | → [C_ELEMENTVALUE](../../source/data-model/c/c_elementvalue.md) |
| [DD_ORDER](../../source/data-model/dd/dd_order.md) | `user2_id` | numeric(10,0) | yes | identifier | User Element List 2 | User defined list element #2 | → [C_ELEMENTVALUE](../../source/data-model/c/c_elementvalue.md) |
| [DD_ORDER](../../source/data-model/dd/dd_order.md) | `volume` | numeric | yes | number | Volume | Volume of a product |  |
| [DD_ORDER](../../source/data-model/dd/dd_order.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [DD_ORDER](../../source/data-model/dd/dd_order.md) | `weight` | numeric | yes | number | Weight | Weight of a product |  |
| [DD_ORDER](../../source/data-model/dd/dd_order.md) | `processedon` | numeric | yes | number | Processed On | The date+time (expressed in decimal format) when the document has been processed |  |
| [DD_ORDER](../../source/data-model/dd/dd_order.md) | `dd_order_uu` | character varying(36) | yes | text | DD_Order_UU | DD_Order_UU |  |
| [DD_ORDERLINE](../../source/data-model/dd/dd_orderline.md) | `line` | numeric(10,0) | no | number | Line No | Unique line for this document |  |
| [DD_ORDERLINE](../../source/data-model/dd/dd_orderline.md) | `qtyintransit` | numeric | yes | quantity | Qty In Transit | Qty In Transit |  |
| [DD_ORDERLINE](../../source/data-model/dd/dd_orderline.md) | `qtyordered` | numeric | no | quantity | Ordered Quantity | Ordered Quantity |  |
| [DD_ORDERLINE](../../source/data-model/dd/dd_orderline.md) | `m_product_id` | numeric(10,0) | yes | identifier | Product | Product, Service, Item | → [M_PRODUCT](../../source/data-model/m/m_product.md) |
| [DD_ORDERLINE](../../source/data-model/dd/dd_orderline.md) | `dd_order_id` | numeric(10,0) | no | identifier | Distribution Order | Distribution Order | → [DD_ORDER](../../source/data-model/dd/dd_order.md) |
| [DD_ORDERLINE](../../source/data-model/dd/dd_orderline.md) | `c_charge_id` | numeric(10,0) | yes | identifier | Charge | Additional document charges | → [C_CHARGE](../../source/data-model/c/c_charge.md) |
| [DD_ORDERLINE](../../source/data-model/dd/dd_orderline.md) | `c_project_id` | numeric(10,0) | yes | identifier | Project | Financial Project | → [C_PROJECT](../../source/data-model/c/c_project.md) |
| [DD_ORDERLINE](../../source/data-model/dd/dd_orderline.md) | `c_uom_id` | numeric(10,0) | no | identifier | UOM | Unit of Measure | → [C_UOM](../../source/data-model/c/c_uom.md) |
| [DD_ORDERLINE](../../source/data-model/dd/dd_orderline.md) | `confirmedqty` | numeric | yes | quantity | Confirmed Quantity | Confirmation of a received quantity |  |
| [DD_ORDERLINE](../../source/data-model/dd/dd_orderline.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [DD_ORDERLINE](../../source/data-model/dd/dd_orderline.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [DD_ORDERLINE](../../source/data-model/dd/dd_orderline.md) | `dd_orderline_id` | numeric(10,0) | no | identifier | Distribution Order Line | Distribution Order Line |  |
| [DD_ORDERLINE](../../source/data-model/dd/dd_orderline.md) | `datedelivered` | timestamp without time zone | yes | timestamp | Date Delivered | Date when the product was delivered |  |
| [DD_ORDERLINE](../../source/data-model/dd/dd_orderline.md) | `dateordered` | timestamp without time zone | yes | timestamp | Date Ordered | Date of Order |  |
| [DD_ORDERLINE](../../source/data-model/dd/dd_orderline.md) | `datepromised` | timestamp without time zone | yes | timestamp | Date Promised | Date Order was promised |  |
| [DD_ORDERLINE](../../source/data-model/dd/dd_orderline.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record | check `isdescription = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [DD_ORDERLINE](../../source/data-model/dd/dd_orderline.md) | `freightamt` | numeric | yes | amount | Freight Amount | Freight Amount |  |
| [DD_ORDERLINE](../../source/data-model/dd/dd_orderline.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [DD_ORDERLINE](../../source/data-model/dd/dd_orderline.md) | `isdescription` | character(1) | no | flag | Description Only | if true, the line is just description and no transaction | `Y`, `N`<br>check `isdescription = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [DD_ORDERLINE](../../source/data-model/dd/dd_orderline.md) | `isinvoiced` | character(1) | no | flag | Invoiced | Is this invoiced? | `Y`, `N`<br>check `isinvoiced = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [DD_ORDERLINE](../../source/data-model/dd/dd_orderline.md) | `linenetamt` | numeric | yes | amount | Line Amount | Line Extended Amount (Quantity * Actual Price) without Freight and Charges |  |
| [DD_ORDERLINE](../../source/data-model/dd/dd_orderline.md) | `m_attributesetinstanceto_id` | numeric(10,0) | yes | identifier | Attribute Set Instance To | Target Product Attribute Set Instance | → [M_ATTRIBUTESETINSTANCE](../../source/data-model/m/m_attributesetinstance.md) |
| [DD_ORDERLINE](../../source/data-model/dd/dd_orderline.md) | `m_attributesetinstance_id` | numeric(10,0) | yes | identifier | Attribute Set Instance | Product Attribute Set Instance | → [M_ATTRIBUTESETINSTANCE](../../source/data-model/m/m_attributesetinstance.md) |
| [DD_ORDERLINE](../../source/data-model/dd/dd_orderline.md) | `m_locatorto_id` | numeric(10,0) | no | identifier | Locator To | Location inventory is moved to | → [M_LOCATOR](../../source/data-model/m/m_locator.md) |
| [DD_ORDERLINE](../../source/data-model/dd/dd_orderline.md) | `m_locator_id` | numeric(10,0) | no | identifier | Locator | Warehouse Locator | → [M_LOCATOR](../../source/data-model/m/m_locator.md) |
| [DD_ORDERLINE](../../source/data-model/dd/dd_orderline.md) | `pickedqty` | numeric | yes | quantity | Picked Quantity | Picked Quantity |  |
| [DD_ORDERLINE](../../source/data-model/dd/dd_orderline.md) | `processed` | character(1) | no | flag | Processed | The document has been processed | `Y`, `N`<br>check `processed = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [DD_ORDERLINE](../../source/data-model/dd/dd_orderline.md) | `qtydelivered` | numeric | yes | quantity | Delivered Quantity | Delivered Quantity |  |
| [DD_ORDERLINE](../../source/data-model/dd/dd_orderline.md) | `qtyentered` | numeric | no | quantity | Quantity | The Quantity Entered is based on the selected UoM |  |
| [DD_ORDERLINE](../../source/data-model/dd/dd_orderline.md) | `qtyreserved` | numeric | yes | quantity | Reserved Quantity | Reserved Quantity |  |
| [DD_ORDERLINE](../../source/data-model/dd/dd_orderline.md) | `scrappedqty` | numeric | yes | quantity | Scrapped Quantity | The Quantity scrapped due to QA issues |  |
| [DD_ORDERLINE](../../source/data-model/dd/dd_orderline.md) | `targetqty` | numeric | yes | quantity | Target Quantity | Target Movement Quantity |  |
| [DD_ORDERLINE](../../source/data-model/dd/dd_orderline.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [DD_ORDERLINE](../../source/data-model/dd/dd_orderline.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [DD_ORDERLINE](../../source/data-model/dd/dd_orderline.md) | `user1_id` | numeric(10,0) | yes | identifier | User Element List 1 | User defined list element #1 | → [C_ELEMENTVALUE](../../source/data-model/c/c_elementvalue.md) |
| [DD_ORDERLINE](../../source/data-model/dd/dd_orderline.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [DD_ORDERLINE](../../source/data-model/dd/dd_orderline.md) | `user2_id` | numeric(10,0) | yes | identifier | User Element List 2 | User defined list element #2 | → [C_ELEMENTVALUE](../../source/data-model/c/c_elementvalue.md) |
| [DD_ORDERLINE](../../source/data-model/dd/dd_orderline.md) | `ad_orgtrx_id` | numeric(10,0) | yes | identifier | Trx Organization | Performing or initiating organization | → [AD_ORG](../../source/data-model/ad/ad_org.md) |
| [DD_ORDERLINE](../../source/data-model/dd/dd_orderline.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [DD_ORDERLINE](../../source/data-model/dd/dd_orderline.md) | `c_activity_id` | numeric(10,0) | yes | identifier | Activity | Business Activity | → [C_ACTIVITY](../../source/data-model/c/c_activity.md) |
| [DD_ORDERLINE](../../source/data-model/dd/dd_orderline.md) | `c_campaign_id` | numeric(10,0) | yes | identifier | Campaign | Marketing Campaign | → [C_CAMPAIGN](../../source/data-model/c/c_campaign.md) |
| [DD_ORDERLINE](../../source/data-model/dd/dd_orderline.md) | `m_shipper_id` | numeric(10,0) | yes | identifier | Shipper | Method or manner of product delivery | → [M_SHIPPER](../../source/data-model/m/m_shipper.md) |
| [DD_ORDERLINE](../../source/data-model/dd/dd_orderline.md) | `dd_orderline_uu` | character varying(36) | yes | text | DD_OrderLine_UU | DD_OrderLine_UU |  |
