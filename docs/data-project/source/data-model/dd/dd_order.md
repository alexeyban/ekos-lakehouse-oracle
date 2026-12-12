---
title: "DD_ORDER"
order: 3
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.df3392
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# DD_ORDER

Area [DD](../../../source/data-model/dd/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.eevolution.model.X_DD_Order`, access level 1 - Org.

## Columns

64 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `documentno` | Document No | character varying(30) |  | yes |  | Document sequence number of the document |
| `ad_orgtrx_id` | Trx Organization | numeric(10,0) | → [AD_ORG](../../../source/data-model/ad/ad_org.md) |  |  | Performing or initiating organization |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `ad_user_id` | User/Contact | numeric(10,0) | → [AD_USER](../../../source/data-model/ad/ad_user.md) |  |  | User within the system - Internal or Business Partner Contact |
| `c_activity_id` | Activity | numeric(10,0) | → [C_ACTIVITY](../../../source/data-model/c/c_activity.md) |  |  | Business Activity |
| `c_bpartner_id` | Business Partner | numeric(10,0) | → [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) | yes |  | Identifies a Business Partner |
| `c_bpartner_location_id` | Partner Location | numeric(10,0) | → [C_BPARTNER_LOCATION](../../../source/data-model/c/c_bpartner_location.md) | yes |  | Identifies the (ship to) address for this Business Partner |
| `c_campaign_id` | Campaign | numeric(10,0) | → [C_CAMPAIGN](../../../source/data-model/c/c_campaign.md) |  |  | Marketing Campaign |
| `c_charge_id` | Charge | numeric(10,0) | → [C_CHARGE](../../../source/data-model/c/c_charge.md) |  |  | Additional document charges |
| `c_doctype_id` | Document Type | numeric(10,0) | → [C_DOCTYPE](../../../source/data-model/c/c_doctype.md) | yes |  | Document type or rules |
| `c_invoice_id` | Invoice | numeric(10,0) | → [C_INVOICE](../../../source/data-model/c/c_invoice.md) |  |  | Invoice Identifier |
| `c_order_id` | Order | numeric(10,0) | → [C_ORDER](../../../source/data-model/c/c_order.md) |  |  | Order |
| `c_project_id` | Project | numeric(10,0) | → [C_PROJECT](../../../source/data-model/c/c_project.md) |  |  | Financial Project |
| `chargeamt` | Charge amount | numeric |  |  |  | Charge Amount |
| `createconfirm` | Create Confirm | character(1) |  |  |  | Create Confirm |
| `createfrom` | Create lines from | character(1) |  |  |  | Process which will generate a new document lines based on an existing document |
| `createpackage` | Create Package | character(1) |  |  |  | Create Package |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `statement_timestamp()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `dd_order_id` | Distribution Order | numeric(10,0) | PK | yes |  | Distribution Order |
| `dateordered` | Date Ordered | timestamp without time zone |  | yes |  | Date of Order |
| `dateprinted` | Date Printed | timestamp without time zone |  |  |  | Date the document was printed. |
| `datepromised` | Date Promised | timestamp without time zone |  | yes |  | Date Order was promised |
| `datereceived` | Date Received | timestamp without time zone |  |  |  | Date a product was received |
| `deliveryrule` | Delivery Rule | character(1) |  | yes | `A` Availability, `F` Force, `L` Complete Line, [3 more](#codes) | Defines the timing of Delivery; default `'A'::bpchar` |
| `deliveryviarule` | Delivery Via | character(1) |  | yes | `D` Delivery, `P` Pickup, `S` Shipper | How the order will be delivered; default `'P'::bpchar` |
| `description` | Description | character varying(255) |  |  |  | Optional short description of the record |
| `docaction` | Document Action | character(2) |  | yes | `--` &lt;None&gt;, `AP` Approve, `CL` Close, [11 more](#codes) | The targeted status of the document; default `'CO'::bpchar` |
| `docstatus` | Document Status | character(2) |  | yes | `??` Unknown, `AP` Approved, `CL` Closed, [9 more](#codes) | The current status of the document; default `'DR'::bpchar` |
| `freightamt` | Freight Amount | numeric |  |  |  | Freight Amount |
| `freightcostrule` | Freight Cost Rule | character(1) |  | yes | `C` Calculated, `F` Fix price, `I` Freight included, [2 more](#codes) | Method for charging Freight; default `'I'::bpchar` |
| `generateto` | Generate To | character(1) |  |  |  | Generate To |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `isapproved` | Approved | character(1) |  | yes | `Y` yes, `N` no | Indicates if this document requires approval |
| `isdelivered` | Delivered | character(1) |  |  | `Y` yes, `N` no | Delivered |
| `isdropship` | Drop Shipment | character(1) |  |  | `Y` yes, `N` no | Drop Shipments are sent directly to the Drop Shipment Location |
| `isindispute` | In Dispute | character(1) |  | yes | `Y` yes, `N` no | Document is in dispute |
| `isintransit` | In Transit | character(1) |  | yes | `Y` yes, `N` no | Movement is in transit |
| `isprinted` | Printed | character(1) |  | yes | `Y` yes, `N` no | Indicates if this document / line is printed |
| `issotrx` | Sales Transaction | character(1) |  | yes | `Y` yes, `N` no | This is a Sales Transaction |
| `isselected` | Selected | character(1) |  |  | `Y` yes, `N` no | Selected |
| `m_shipper_id` | Shipper | numeric(10,0) | → [M_SHIPPER](../../../source/data-model/m/m_shipper.md) |  |  | Method or manner of product delivery |
| `m_warehouse_id` | Warehouse | numeric(10,0) | → [M_WAREHOUSE](../../../source/data-model/m/m_warehouse.md) | yes |  | Storage Warehouse and Service Point |
| `nopackages` | No Packages | numeric(10,0) |  |  |  | Number of packages shipped |
| `poreference` | Order Reference | character varying(20) |  |  |  | Transaction Reference Number (Sales Order, Purchase Order) of your Business Partner |
| `pickdate` | Pick Date | timestamp without time zone |  |  |  | Date/Time when picked for Shipment |
| `posted` | Posted | character(1) |  | yes | `Y` yes, `N` no | Posting status |
| `priorityrule` | Priority | character(1) |  | yes | `1` Urgent, `3` High, `5` Medium, [2 more](#codes) | Priority of a document; default `'5'::bpchar` |
| `processed` | Processed | character(1) |  | yes | `Y` yes, `N` no | The document has been processed |
| `processing` | Process Now | character(1) |  |  | `Y` yes, `N` no | Process Now |
| `ref_order_id` | Referenced Order | numeric(10,0) | → [C_ORDER](../../../source/data-model/c/c_order.md) (code) |  |  | Reference to corresponding Sales/Purchase Order |
| `salesrep_id` | Sales Representative | numeric(10,0) | → [AD_USER](../../../source/data-model/ad/ad_user.md) (code) |  |  | Sales Representative or Company Agent |
| `sendemail` | Send EMail | character(1) |  | yes | `Y` yes, `N` no | Enable sending Document EMail; named like personal data (email) but a yes/no flag |
| `shipdate` | Ship Date | timestamp without time zone |  |  |  | Shipment Date/Time |
| `trackingno` | Tracking No | character varying(60) |  |  |  | Number to track the shipment |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `statement_timestamp()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `user1_id` | User Element List 1 | numeric(10,0) | → [C_ELEMENTVALUE](../../../source/data-model/c/c_elementvalue.md) |  |  | User defined list element #1 |
| `user2_id` | User Element List 2 | numeric(10,0) | → [C_ELEMENTVALUE](../../../source/data-model/c/c_elementvalue.md) (code) |  |  | User defined list element #2 |
| `volume` | Volume | numeric |  |  |  | Volume of a product |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `weight` | Weight | numeric |  |  |  | Weight of a product |
| `processedon` | Processed On | numeric |  |  |  | The date+time (expressed in decimal format) when the document has been processed |
| `dd_order_uu` | DD_Order_UU | character varying(36) |  |  |  | DD_Order_UU; default `NULL::character varying` |

## Check constraints

| name | expression |
|---|---|
| `dd_order.dd_order_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `dd_order.dd_order_isapproved_check` | `isapproved = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `dd_order.dd_order_isdelivered_check` | `isdelivered = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `dd_order.dd_order_isdropship_check` | `isdropship = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `dd_order.dd_order_isindispute_check` | `isindispute = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `dd_order.dd_order_isintransit_check` | `isintransit = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `dd_order.dd_order_isprinted_check` | `isprinted = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `dd_order.dd_order_isselected_check` | `isselected = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `dd_order.dd_order_issotrx_check` | `issotrx = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `dd_order.dd_order_processed_check` | `processed = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `dd_order.dd_order_sendemail_check` | `sendemail = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

on delete: NO ACTION (all 14 rows).

| table | columns |
|---|---|
| [AD_ORG](../../../source/data-model/ad/ad_org.md) | dd_order.ad_orgtrx_id → ad_org.ad_org_id |
| [AD_USER](../../../source/data-model/ad/ad_user.md) | dd_order.ad_user_id → ad_user.ad_user_id |
| [C_ACTIVITY](../../../source/data-model/c/c_activity.md) | dd_order.c_activity_id → c_activity.c_activity_id |
| [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) | dd_order.c_bpartner_id → c_bpartner.c_bpartner_id |
| [C_BPARTNER_LOCATION](../../../source/data-model/c/c_bpartner_location.md) | dd_order.c_bpartner_location_id → c_bpartner_location.c_bpartner_location_id |
| [C_CAMPAIGN](../../../source/data-model/c/c_campaign.md) | dd_order.c_campaign_id → c_campaign.c_campaign_id |
| [C_CHARGE](../../../source/data-model/c/c_charge.md) | dd_order.c_charge_id → c_charge.c_charge_id |
| [C_DOCTYPE](../../../source/data-model/c/c_doctype.md) | dd_order.c_doctype_id → c_doctype.c_doctype_id |
| [C_ELEMENTVALUE](../../../source/data-model/c/c_elementvalue.md) | dd_order.user1_id → c_elementvalue.c_elementvalue_id |
| [C_INVOICE](../../../source/data-model/c/c_invoice.md) | dd_order.c_invoice_id → c_invoice.c_invoice_id |
| [C_ORDER](../../../source/data-model/c/c_order.md) | dd_order.c_order_id → c_order.c_order_id |
| [C_PROJECT](../../../source/data-model/c/c_project.md) | dd_order.c_project_id → c_project.c_project_id |
| [M_SHIPPER](../../../source/data-model/m/m_shipper.md) | dd_order.m_shipper_id → m_shipper.m_shipper_id |
| [M_WAREHOUSE](../../../source/data-model/m/m_warehouse.md) | dd_order.m_warehouse_id → m_warehouse.m_warehouse_id |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [DD_ORDERLINE](../../../source/data-model/dd/dd_orderline.md) | dd_orderline.dd_order_id → dd_order.dd_order_id | NO ACTION |
| [M_MOVEMENT](../../../source/data-model/m/m_movement.md) | m_movement.dd_order_id → dd_order.dd_order_id | NO ACTION |
| [PP_MRP](../../../source/data-model/pp/pp_mrp.md) | pp_mrp.dd_order_id → dd_order.dd_order_id | NO ACTION |

```mermaid
erDiagram
  AD_ORG ||--o{ DD_ORDER : ""
  AD_USER ||--o{ DD_ORDER : ""
  C_ACTIVITY ||--o{ DD_ORDER : ""
  C_BPARTNER ||--o{ DD_ORDER : ""
  C_BPARTNER_LOCATION ||--o{ DD_ORDER : ""
  C_CAMPAIGN ||--o{ DD_ORDER : ""
  C_CHARGE ||--o{ DD_ORDER : ""
  C_DOCTYPE ||--o{ DD_ORDER : ""
  C_ELEMENTVALUE ||--o{ DD_ORDER : ""
  C_INVOICE ||--o{ DD_ORDER : ""
  C_ORDER ||--o{ DD_ORDER : ""
  C_PROJECT ||--o{ DD_ORDER : ""
  DD_ORDER ||--o{ DD_ORDERLINE : ""
  DD_ORDER ||--o{ M_MOVEMENT : ""
  DD_ORDER ||--o{ PP_MRP : ""
  M_SHIPPER ||--o{ DD_ORDER : ""
  M_WAREHOUSE ||--o{ DD_ORDER : ""
```

## Codes

The values the application's code names for 6 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `DELIVERYRULE` | `A` | Availability |
| `DELIVERYRULE` | `F` | Force |
| `DELIVERYRULE` | `L` | Complete Line |
| `DELIVERYRULE` | `M` | Manual |
| `DELIVERYRULE` | `O` | Complete Order |
| `DELIVERYRULE` | `R` | After Payment |
| `DELIVERYVIARULE` | `D` | Delivery |
| `DELIVERYVIARULE` | `P` | Pickup |
| `DELIVERYVIARULE` | `S` | Shipper |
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
| `FREIGHTCOSTRULE` | `C` | Calculated |
| `FREIGHTCOSTRULE` | `F` | Fix price |
| `FREIGHTCOSTRULE` | `I` | Freight included |
| `FREIGHTCOSTRULE` | `L` | Line |
| `FREIGHTCOSTRULE` | `U` | Customer Account |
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

declared: read (all 7 rows).

| actor | name |
|---|---|
| component | `org.adempiere.base` |
| component | `org.adempiere.base.process` |
| routine | `dd_order_header_v` |
| routine | `dd_order_header_vt` |
| routine | [documentNo](../../../source/logic/documentno.md) |
| routine | `m_movement_candidate_v` |
| routine | `rv_dd_orderdetail` |

## Schema history

63 change(s); the latest:

| applied | release | operation | tickets |
|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.dd_order.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
