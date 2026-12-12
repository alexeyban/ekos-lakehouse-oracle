---
title: "M_INOUT"
order: 39
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.3a1d37
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# M_INOUT

Area [M](../../../source/data-model/m/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_M_InOut`, access level 1 - Org.

## Columns

78 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `m_inout_id` | Shipment/Receipt | numeric(10,0) | PK | yes |  | Material Shipment Document |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) | → [AD_ORG](../../../source/data-model/ad/ad_org.md) | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `issotrx` | Sales Transaction | character(1) |  | yes | `Y` yes, `N` no | This is a Sales Transaction; default `'Y'::bpchar` |
| `documentno` | Document No | character varying(30) |  | yes |  | Document sequence number of the document |
| `docaction` | Document Action | character(2) |  | yes | `--` &lt;None&gt;, `AP` Approve, `CL` Close, [11 more](#codes) | The targeted status of the document |
| `docstatus` | Document Status | character(2) |  | yes | `??` Unknown, `AP` Approved, `CL` Closed, [9 more](#codes) | The current status of the document |
| `posted` | Posted | character(1) |  | yes | `Y` yes, `N` no | Posting status; default `'N'::bpchar` |
| `processing` | Process Now | character(1) |  |  | `Y` yes, `N` no | Process Now |
| `processed` | Processed | character(1) |  | yes | `Y` yes, `N` no | The document has been processed; default `'N'::bpchar` |
| `c_doctype_id` | Document Type | numeric(10,0) | → [C_DOCTYPE](../../../source/data-model/c/c_doctype.md) | yes |  | Document type or rules |
| `description` | Description | character varying(255) |  |  |  | Optional short description of the record |
| `c_order_id` | Order | numeric(10,0) | → [C_ORDER](../../../source/data-model/c/c_order.md) |  |  | Order |
| `dateordered` | Date Ordered | timestamp without time zone |  |  |  | Date of Order |
| `isprinted` | Printed | character(1) |  | yes | `Y` yes, `N` no | Indicates if this document / line is printed; default `'N'::bpchar` |
| `movementtype` | Movement Type | character(2) |  | yes | `C+` Customer Returns, `C-` Customer Shipment, `I+` Inventory In, [9 more](#codes) | Method of moving the inventory |
| `movementdate` | Movement Date | timestamp without time zone |  | yes |  | Date a product was moved in or out of inventory |
| `dateacct` | Account Date | timestamp without time zone |  | yes |  | Accounting Date |
| `c_bpartner_id` | Business Partner | numeric(10,0) | → [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) | yes |  | Identifies a Business Partner |
| `c_bpartner_location_id` | Partner Location | numeric(10,0) | → [C_BPARTNER_LOCATION](../../../source/data-model/c/c_bpartner_location.md) (code) | yes |  | Identifies the (ship to) address for this Business Partner |
| `m_warehouse_id` | Warehouse | numeric(10,0) | → [M_WAREHOUSE](../../../source/data-model/m/m_warehouse.md) | yes |  | Storage Warehouse and Service Point |
| `poreference` | Order Reference | character varying(20) |  |  |  | Transaction Reference Number (Sales Order, Purchase Order) of your Business Partner |
| `deliveryrule` | Delivery Rule | character(1) |  | yes | `A` Availability, `F` Force, `L` Complete Line, [3 more](#codes) | Defines the timing of Delivery |
| `freightcostrule` | Freight Cost Rule | character(1) |  | yes | `C` Calculated, `F` Fix price, `I` Freight included, [2 more](#codes) | Method for charging Freight |
| `freightamt` | Freight Amount | numeric |  |  |  | Freight Amount; default `0` |
| `deliveryviarule` | Delivery Via | character(1) |  | yes | `D` Delivery, `P` Pickup, `S` Shipper | How the order will be delivered |
| `m_shipper_id` | Shipper | numeric(10,0) | → [M_SHIPPER](../../../source/data-model/m/m_shipper.md) |  |  | Method or manner of product delivery |
| `c_charge_id` | Charge | numeric(10,0) | → [C_CHARGE](../../../source/data-model/c/c_charge.md) |  |  | Additional document charges |
| `chargeamt` | Charge amount | numeric |  |  |  | Charge Amount; default `0` |
| `priorityrule` | Priority | character(1) |  | yes | `1` Urgent, `3` High, `5` Medium, [2 more](#codes) | Priority of a document |
| `dateprinted` | Date Printed | timestamp without time zone |  |  |  | Date the document was printed. |
| `c_invoice_id` | Invoice | numeric(10,0) | → [C_INVOICE](../../../source/data-model/c/c_invoice.md) |  |  | Invoice Identifier |
| `createfrom` | Create lines from | character(1) |  |  |  | Process which will generate a new document lines based on an existing document |
| `generateto` | Generate To | character(1) |  |  |  | Generate To |
| `sendemail` | Send EMail | character(1) |  | yes | `Y` yes, `N` no | Enable sending Document EMail; named like personal data (email) but a yes/no flag; default `'N'::bpchar` |
| `ad_user_id` | User/Contact | numeric(10,0) | → [AD_USER](../../../source/data-model/ad/ad_user.md) |  |  | User within the system - Internal or Business Partner Contact |
| `salesrep_id` | Sales Representative | numeric(10,0) | → [AD_USER](../../../source/data-model/ad/ad_user.md) (code) |  |  | Sales Representative or Company Agent |
| `nopackages` | No Packages | numeric(10,0) |  |  |  | Number of packages shipped; default `(1)::numeric` |
| `pickdate` | Pick Date | timestamp without time zone |  |  |  | Date/Time when picked for Shipment |
| `shipdate` | Ship Date | timestamp without time zone |  |  |  | Shipment Date/Time |
| `trackingno` | Tracking No | character varying(60) |  |  |  | Number to track the shipment |
| `ad_orgtrx_id` | Trx Organization | numeric(10,0) |  |  |  | Performing or initiating organization |
| `c_project_id` | Project | numeric(10,0) | → [C_PROJECT](../../../source/data-model/c/c_project.md) |  |  | Financial Project |
| `c_campaign_id` | Campaign | numeric(10,0) | → [C_CAMPAIGN](../../../source/data-model/c/c_campaign.md) |  |  | Marketing Campaign |
| `c_activity_id` | Activity | numeric(10,0) | → [C_ACTIVITY](../../../source/data-model/c/c_activity.md) |  |  | Business Activity |
| `user1_id` | User Element List 1 | numeric(10,0) | → [C_ELEMENTVALUE](../../../source/data-model/c/c_elementvalue.md) |  |  | User defined list element #1 |
| `user2_id` | User Element List 2 | numeric(10,0) | → [C_ELEMENTVALUE](../../../source/data-model/c/c_elementvalue.md) (code) |  |  | User defined list element #2 |
| `datereceived` | Date Received | timestamp without time zone |  |  |  | Date a product was received |
| `isintransit` | In Transit | character(1) |  | yes | `Y` yes, `N` no | Movement is in transit; default `'N'::bpchar` |
| `ref_inout_id` | Referenced Shipment | numeric(10,0) | → [M_INOUT](../../../source/data-model/m/m_inout.md) |  |  | Referenced Shipment |
| `createconfirm` | Create Confirm | character(1) |  |  |  | Create Confirm |
| `createpackage` | Create Package | character(1) |  |  |  | Create Package |
| `isapproved` | Approved | character(1) |  | yes | `Y` yes, `N` no | Indicates if this document requires approval; default `'N'::bpchar` |
| `isindispute` | In Dispute | character(1) |  | yes | `Y` yes, `N` no | Document is in dispute; default `'N'::bpchar` |
| `volume` | Volume | numeric |  |  |  | Volume of a product |
| `weight` | Weight | numeric |  |  |  | Weight of a product |
| `m_rma_id` | RMA | numeric(10,0) | → [M_RMA](../../../source/data-model/m/m_rma.md) |  |  | Return Material Authorization |
| `reversal_id` | Reversal ID | numeric(10,0) | → [M_INOUT](../../../source/data-model/m/m_inout.md) (code) |  |  | ID of document reversal |
| `isdropship` | Drop Shipment | character(1) |  |  | `Y` yes, `N` no | Drop Shipments are sent directly to the Drop Shipment Location; default `'N'::bpchar` |
| `dropship_bpartner_id` | Drop Ship Business Partner | numeric(10,0) | → [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) (code) |  |  | Business Partner to ship to |
| `dropship_location_id` | Drop Shipment Location | numeric(10,0) | → [C_BPARTNER_LOCATION](../../../source/data-model/c/c_bpartner_location.md) |  |  | Business Partner Location for shipping to |
| `dropship_user_id` | Drop Shipment Contact | numeric(10,0) | → [AD_USER](../../../source/data-model/ad/ad_user.md) (code) |  |  | Business Partner Contact for drop shipment |
| `processedon` | Processed On | numeric |  |  |  | The date+time (expressed in decimal format) when the document has been processed |
| `m_inout_uu` | M_InOut_UU | character varying(36) |  |  |  | M_InOut_UU; default `NULL::character varying` |
| `freightcharges` | Freight Charges | character varying(10) |  |  | `A_Col` Collect, `B_3P` 3rd Party, `C_Con` Consignee, [2 more](#codes) | Freight Charges; default `NULL::character varying` |
| `shipperaccount` | Shipper Account Number | character varying(40) |  |  |  | Shipper Account Number; default `NULL::character varying` |
| `insurance` | Insurance | character(1) |  |  | `1` Insure, `2` Do Not Insure | Insurance; default `NULL::bpchar` |
| `fob` | Freight Terms | character varying(10) |  |  | `A_DFOBO` FOB Origin, `B_EXW` Ex Works, `CFR` CFR - Cost and Freight, [13 more](#codes) | Freight Terms; default `NULL::character varying` |
| `isalternatereturnaddress` | Alternate Return Address | character(1) |  | yes | `Y` yes, `N` no | Alternate Return Address; named like personal data (postal address) but a yes/no flag; default `'N'::bpchar` |
| `returnbpartner_id` | Return Partner | numeric(10,0) | → [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) (code) |  |  | Return Partner; default `NULL::numeric` |
| `returnlocation_id` | Return Location | numeric(10,0) | → [C_BPARTNER_LOCATION](../../../source/data-model/c/c_bpartner_location.md) (code) |  |  | Return Location; default `NULL::numeric` |
| `returnuser_id` | Return User/Contact | numeric(10,0) | → [AD_USER](../../../source/data-model/ad/ad_user.md) (code) |  |  | Return User/Contact; default `NULL::numeric` |
| `createlinesfrom` | Create lines from | character(1) |  |  |  | Process which will generate a new document lines based on an existing document; default `NULL::bpchar` |

## Check constraints

| name | expression |
|---|---|
| `m_inout.m_inout_createfrom_check` | `createfrom = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `m_inout.m_inout_generateto_check` | `generateto = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `m_inout.m_inout_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `m_inout.m_inout_isalternatereturnaddress_check` | `isalternatereturnaddress = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `m_inout.m_inout_isdropship_check` | `isdropship = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `m_inout.m_inout_isprinted_check` | `isprinted = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `m_inout.m_inout_issotrx_check` | `issotrx = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `m_inout.m_inout_processed_check` | `processed = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

on delete: NO ACTION (all 16 rows).

| table | columns |
|---|---|
| [AD_ORG](../../../source/data-model/ad/ad_org.md) | m_inout.ad_org_id → ad_org.ad_org_id |
| [AD_USER](../../../source/data-model/ad/ad_user.md) | m_inout.ad_user_id → ad_user.ad_user_id |
| [C_ACTIVITY](../../../source/data-model/c/c_activity.md) | m_inout.c_activity_id → c_activity.c_activity_id |
| [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) | m_inout.c_bpartner_id → c_bpartner.c_bpartner_id |
| [C_BPARTNER_LOCATION](../../../source/data-model/c/c_bpartner_location.md) | m_inout.dropship_location_id → c_bpartner_location.c_bpartner_location_id |
| [C_CAMPAIGN](../../../source/data-model/c/c_campaign.md) | m_inout.c_campaign_id → c_campaign.c_campaign_id |
| [C_CHARGE](../../../source/data-model/c/c_charge.md) | m_inout.c_charge_id → c_charge.c_charge_id |
| [C_DOCTYPE](../../../source/data-model/c/c_doctype.md) | m_inout.c_doctype_id → c_doctype.c_doctype_id |
| [C_ELEMENTVALUE](../../../source/data-model/c/c_elementvalue.md) | m_inout.user1_id → c_elementvalue.c_elementvalue_id |
| [C_INVOICE](../../../source/data-model/c/c_invoice.md) | m_inout.c_invoice_id → c_invoice.c_invoice_id |
| [C_ORDER](../../../source/data-model/c/c_order.md) | m_inout.c_order_id → c_order.c_order_id |
| [C_PROJECT](../../../source/data-model/c/c_project.md) | m_inout.c_project_id → c_project.c_project_id |
| [M_INOUT](../../../source/data-model/m/m_inout.md) | m_inout.ref_inout_id → m_inout.m_inout_id |
| [M_RMA](../../../source/data-model/m/m_rma.md) | m_inout.m_rma_id → m_rma.m_rma_id |
| [M_SHIPPER](../../../source/data-model/m/m_shipper.md) | m_inout.m_shipper_id → m_shipper.m_shipper_id |
| [M_WAREHOUSE](../../../source/data-model/m/m_warehouse.md) | m_inout.m_warehouse_id → m_warehouse.m_warehouse_id |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [C_LANDEDCOST](../../../source/data-model/c/c_landedcost.md) | c_landedcost.m_inout_id → m_inout.m_inout_id | NO ACTION |
| [M_INOUT](../../../source/data-model/m/m_inout.md) | m_inout.ref_inout_id → m_inout.m_inout_id | NO ACTION |
| [M_INOUTCONFIRM](../../../source/data-model/m/m_inoutconfirm.md) | m_inoutconfirm.m_inout_id → m_inout.m_inout_id | CASCADE |
| [M_INOUTLINE](../../../source/data-model/m/m_inoutline.md) | m_inoutline.m_inout_id → m_inout.m_inout_id | CASCADE |
| [M_PACKAGE](../../../source/data-model/m/m_package.md) | m_package.m_inout_id → m_inout.m_inout_id | NO ACTION |
| [M_RMA](../../../source/data-model/m/m_rma.md) | m_rma.inout_id → m_inout.m_inout_id | NO ACTION |
| [M_SHIPPINGTRANSACTION](../../../source/data-model/m/m_shippingtransaction.md) | m_shippingtransaction.m_inout_id → m_inout.m_inout_id | NO ACTION |
| [R_REQUEST](../../../source/data-model/r/r_request.md) | r_request.m_inout_id → m_inout.m_inout_id | NO ACTION |
| [R_REQUESTACTION](../../../source/data-model/r/r_requestaction.md) | r_requestaction.m_inout_id → m_inout.m_inout_id | NO ACTION |

```mermaid
erDiagram
  AD_ORG ||--o{ M_INOUT : ""
  AD_USER ||--o{ M_INOUT : ""
  C_ACTIVITY ||--o{ M_INOUT : ""
  C_BPARTNER ||--o{ M_INOUT : ""
  C_BPARTNER_LOCATION ||--o{ M_INOUT : ""
  C_CAMPAIGN ||--o{ M_INOUT : ""
  C_CHARGE ||--o{ M_INOUT : ""
  C_DOCTYPE ||--o{ M_INOUT : ""
  C_ELEMENTVALUE ||--o{ M_INOUT : ""
  C_INVOICE ||--o{ M_INOUT : ""
  C_ORDER ||--o{ M_INOUT : ""
  C_PROJECT ||--o{ M_INOUT : ""
  M_INOUT ||--o{ C_LANDEDCOST : ""
  M_INOUT ||--o{ M_INOUT : ""
  M_INOUT ||--o{ M_INOUTCONFIRM : ""
  M_INOUT ||--o{ M_INOUTLINE : ""
  M_INOUT ||--o{ M_PACKAGE : ""
  M_INOUT ||--o{ M_RMA : ""
  M_INOUT ||--o{ M_SHIPPINGTRANSACTION : ""
  M_INOUT ||--o{ R_REQUEST : ""
  M_INOUT ||--o{ R_REQUESTACTION : ""
  M_RMA ||--o{ M_INOUT : ""
  M_SHIPPER ||--o{ M_INOUT : ""
  M_WAREHOUSE ||--o{ M_INOUT : ""
```

## Codes

The values the application's code names for 10 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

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
| `FOB` | `A_DFOBO` | FOB Origin |
| `FOB` | `B_EXW` | Ex Works |
| `FOB` | `CFR` | CFR - Cost and Freight |
| `FOB` | `CIF` | CIF - Cost, Insurance, and Freight (FedEx) |
| `FOB` | `CIP` | CIP - Carriage and Insurance Paid To (FedEx) |
| `FOB` | `CPT` | CPT - Carriage Paid To |
| `FOB` | `DAF` | DAF - Delivered at Frontier |
| `FOB` | `DDP` | DDP - Delivered Duty Paid (FedEx) |
| `FOB` | `DDU` | DDU - Delivered Duty Unpaid (FedEx) |
| `FOB` | `DEQ` | DEQ - Delivered Ex Quay |
| `FOB` | `DES` | DES - Delivered Ex Ship |
| `FOB` | `DFOBD` | Domestic FOB Destination |
| `FOB` | `EXW` | EXW - Ex Works (FedEx) |
| `FOB` | `FAS` | FAS - Free Alongside Ship |
| `FOB` | `FCA` | FCA - Free Carrier (FedEx) |
| `FOB` | `FOB` | FOB - Free on Board (FedEx) |
| `FREIGHTCHARGES` | `A_Col` | Collect |
| `FREIGHTCHARGES` | `B_3P` | 3rd Party |
| `FREIGHTCHARGES` | `C_Con` | Consignee |
| `FREIGHTCHARGES` | `D_PP` | Prepaid |
| `FREIGHTCHARGES` | `E_PPB` | Prepaid and Bill |
| `FREIGHTCOSTRULE` | `C` | Calculated |
| `FREIGHTCOSTRULE` | `F` | Fix price |
| `FREIGHTCOSTRULE` | `I` | Freight included |
| `FREIGHTCOSTRULE` | `L` | Line |
| `FREIGHTCOSTRULE` | `U` | Customer Account |
| `INSURANCE` | `1` | Insure |
| `INSURANCE` | `2` | Do Not Insure |
| `MOVEMENTTYPE` | `C+` | Customer Returns |
| `MOVEMENTTYPE` | `C-` | Customer Shipment |
| `MOVEMENTTYPE` | `I+` | Inventory In |
| `MOVEMENTTYPE` | `I-` | Inventory Out |
| `MOVEMENTTYPE` | `M+` | Movement To |
| `MOVEMENTTYPE` | `M-` | Movement From |
| `MOVEMENTTYPE` | `P+` | Production + |
| `MOVEMENTTYPE` | `P-` | Production - |
| `MOVEMENTTYPE` | `V+` | Vendor Receipts |
| `MOVEMENTTYPE` | `V-` | Vendor Returns |
| `MOVEMENTTYPE` | `W+` | Work Order + |
| `MOVEMENTTYPE` | `W-` | Work Order - |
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

declared: read (all 21 rows).

| actor | name |
|---|---|
| component | `org.adempiere.base` |
| component | `org.adempiere.base.process` |
| component | `org.adempiere.ui` |
| component | `org.adempiere.ui.zk` |
| routine | `M_INOUT_CANDIDATE_V` |
| routine | `M_INOUT_HEADER_V` |
| routine | `M_INOUT_HEADER_VT` |
| routine | `c_invoice_createfrom_v` |
| routine | `m_inout_candidate_v` |
| routine | `m_inout_createfrom_v` |
| routine | `m_inout_header_v` |
| routine | `m_inout_header_vt` |
| routine | `m_inoutconfirm_v` |
| routine | `m_inoutconfirm_vt` |
| routine | `m_inoutlinema_returned` |
| routine | `m_rma_createfrom_v` |
| routine | `rv_inoutconfirm` |
| routine | `rv_inoutdetails` |
| routine | `rv_inoutlineconfirm` |
| routine | `rv_unposted` |
| routine | `rv_unprocessed` |

## Schema history

112 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2024-05-14T13:59 | iD13 | `add_column` | C_CostCenter_ID | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_column` | C_CostCenter_ID | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_constraint` |  | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_column` | C_Department_ID | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_constraint` |  | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_constraint` |  | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_column` | C_Department_ID | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_constraint` |  | IDEMPIERE-5598 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2022-09-01T14:50 | i9 | `add_column` | CreateLinesFrom | IDEMPIERE-5396 |
| 2022-09-01T14:50 | i9 | `add_column` | CreateLinesFrom | IDEMPIERE-5396 |
| 2022-06-29T09:40 | i9 | `create_index` |  | IDEMPIERE-4269 |
| 2022-06-29T09:40 | i9 | `create_index` |  | IDEMPIERE-4269 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `model_column_missing` | `columns.C_CostCenter_ID` | unexplained |
| `model_column_missing` | `columns.C_Department_ID` | unexplained |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.m_inout.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
