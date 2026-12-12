---
title: "M_MOVEMENT"
order: 54
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.d9c3d1
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# M_MOVEMENT

Area [M](../../../source/data-model/m/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_M_Movement`, access level 1 - Org.

## Columns

47 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `m_movement_id` | Inventory Move | numeric(10,0) | PK | yes |  | Movement of Inventory |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) | → [AD_ORG](../../../source/data-model/ad/ad_org.md) | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `now()` |
| `documentno` | Document No | character varying(30) |  | yes |  | Document sequence number of the document |
| `description` | Description | character varying(255) |  |  |  | Optional short description of the record |
| `movementdate` | Movement Date | timestamp without time zone |  | yes |  | Date a product was moved in or out of inventory |
| `posted` | Posted | character(1) |  | yes | `Y` yes, `N` no | Posting status; default `'N'::bpchar` |
| `processed` | Processed | character(1) |  | yes | `Y` yes, `N` no | The document has been processed; default `'N'::bpchar` |
| `processing` | Process Now | character(1) |  |  | `Y` yes, `N` no | Process Now |
| `ad_orgtrx_id` | Trx Organization | numeric(10,0) |  |  |  | Performing or initiating organization |
| `c_project_id` | Project | numeric(10,0) | → [C_PROJECT](../../../source/data-model/c/c_project.md) |  |  | Financial Project |
| `c_campaign_id` | Campaign | numeric(10,0) | → [C_CAMPAIGN](../../../source/data-model/c/c_campaign.md) |  |  | Marketing Campaign |
| `c_activity_id` | Activity | numeric(10,0) | → [C_ACTIVITY](../../../source/data-model/c/c_activity.md) |  |  | Business Activity |
| `user1_id` | User Element List 1 | numeric(10,0) | → [C_ELEMENTVALUE](../../../source/data-model/c/c_elementvalue.md) |  |  | User defined list element #1 |
| `user2_id` | User Element List 2 | numeric(10,0) | → [C_ELEMENTVALUE](../../../source/data-model/c/c_elementvalue.md) (code) |  |  | User defined list element #2 |
| `datereceived` | Date Received | timestamp without time zone |  |  |  | Date a product was received |
| `docaction` | Document Action | character(2) |  | yes | `--` &lt;None&gt;, `AP` Approve, `CL` Close, [11 more](#codes) | The targeted status of the document |
| `docstatus` | Document Status | character(2) |  | yes | `??` Unknown, `AP` Approved, `CL` Closed, [9 more](#codes) | The current status of the document |
| `isintransit` | In Transit | character(1) |  | yes | `Y` yes, `N` no | Movement is in transit; default `'N'::bpchar` |
| `c_doctype_id` | Document Type | numeric(10,0) | → [C_DOCTYPE](../../../source/data-model/c/c_doctype.md) | yes |  | Document type or rules |
| `isapproved` | Approved | character(1) |  | yes | `Y` yes, `N` no | Indicates if this document requires approval; default `'N'::bpchar` |
| `approvalamt` | Approval Amount | numeric |  |  |  | Document Approval Amount |
| `freightcostrule` | Freight Cost Rule | character(1) |  |  | `C` Calculated, `F` Fix price, `I` Freight included, [2 more](#codes) | Method for charging Freight |
| `m_shipper_id` | Shipper | numeric(10,0) | → [M_SHIPPER](../../../source/data-model/m/m_shipper.md) |  |  | Method or manner of product delivery |
| `priorityrule` | Priority | character(1) |  |  | `1` Urgent, `3` High, `5` Medium, [2 more](#codes) | Priority of a document |
| `salesrep_id` | Sales Representative | numeric(10,0) | → [AD_USER](../../../source/data-model/ad/ad_user.md) (code) |  |  | Sales Representative or Company Agent |
| `ad_user_id` | User/Contact | numeric(10,0) | → [AD_USER](../../../source/data-model/ad/ad_user.md) |  |  | User within the system - Internal or Business Partner Contact |
| `c_bpartner_id` | Business Partner | numeric(10,0) | → [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) |  |  | Identifies a Business Partner |
| `c_bpartner_location_id` | Partner Location | numeric(10,0) | → [C_BPARTNER_LOCATION](../../../source/data-model/c/c_bpartner_location.md) |  |  | Identifies the (ship to) address for this Business Partner |
| `c_charge_id` | Charge | numeric(10,0) | → [C_CHARGE](../../../source/data-model/c/c_charge.md) |  |  | Additional document charges |
| `chargeamt` | Charge amount | numeric |  |  |  | Charge Amount |
| `createfrom` | Create lines from | character(1) |  |  |  | Process which will generate a new document lines based on an existing document |
| `dd_order_id` | Distribution Order | numeric(10,0) | → [DD_ORDER](../../../source/data-model/dd/dd_order.md) |  |  | Distribution Order |
| `deliveryrule` | Delivery Rule | character(1) |  |  | `A` Availability, `F` Force, `L` Complete Line, [3 more](#codes) | Defines the timing of Delivery |
| `deliveryviarule` | Delivery Via | character(1) |  |  | `D` Delivery, `P` Pickup, `S` Shipper | How the order will be delivered |
| `freightamt` | Freight Amount | numeric |  |  |  | Freight Amount |
| `reversal_id` | Reversal ID | numeric(10,0) | → [M_MOVEMENT](../../../source/data-model/m/m_movement.md) |  |  | ID of document reversal |
| `poreference` | Order Reference | character varying(20) |  |  |  | Transaction Reference Number (Sales Order, Purchase Order) of your Business Partner |
| `processedon` | Processed On | numeric |  |  |  | The date+time (expressed in decimal format) when the document has been processed |
| `m_movement_uu` | M_Movement_UU | character varying(36) |  |  |  | M_Movement_UU; default `NULL::character varying` |
| `m_warehouse_id` | Warehouse | numeric(10,0) | → [M_WAREHOUSE](../../../source/data-model/m/m_warehouse.md) |  |  | Storage Warehouse and Service Point; default `NULL::numeric` |
| `m_warehouseto_id` | Warehouse To | numeric(10,0) | → [M_WAREHOUSE](../../../source/data-model/m/m_warehouse.md) (code) |  |  | To Storage Warehouse and Service Point; default `NULL::numeric` |

## Check constraints

| name | expression |
|---|---|
| `m_movement.m_movement_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `m_movement.m_movement_processed_check` | `processed = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

on delete: NO ACTION (all 14 rows).

| table | columns |
|---|---|
| [AD_ORG](../../../source/data-model/ad/ad_org.md) | m_movement.ad_org_id → ad_org.ad_org_id |
| [AD_USER](../../../source/data-model/ad/ad_user.md) | m_movement.ad_user_id → ad_user.ad_user_id |
| [C_ACTIVITY](../../../source/data-model/c/c_activity.md) | m_movement.c_activity_id → c_activity.c_activity_id |
| [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) | m_movement.c_bpartner_id → c_bpartner.c_bpartner_id |
| [C_BPARTNER_LOCATION](../../../source/data-model/c/c_bpartner_location.md) | m_movement.c_bpartner_location_id → c_bpartner_location.c_bpartner_location_id |
| [C_CAMPAIGN](../../../source/data-model/c/c_campaign.md) | m_movement.c_campaign_id → c_campaign.c_campaign_id |
| [C_CHARGE](../../../source/data-model/c/c_charge.md) | m_movement.c_charge_id → c_charge.c_charge_id |
| [C_DOCTYPE](../../../source/data-model/c/c_doctype.md) | m_movement.c_doctype_id → c_doctype.c_doctype_id |
| [C_ELEMENTVALUE](../../../source/data-model/c/c_elementvalue.md) | m_movement.user1_id → c_elementvalue.c_elementvalue_id |
| [C_PROJECT](../../../source/data-model/c/c_project.md) | m_movement.c_project_id → c_project.c_project_id |
| [DD_ORDER](../../../source/data-model/dd/dd_order.md) | m_movement.dd_order_id → dd_order.dd_order_id |
| [M_MOVEMENT](../../../source/data-model/m/m_movement.md) | m_movement.reversal_id → m_movement.m_movement_id |
| [M_SHIPPER](../../../source/data-model/m/m_shipper.md) | m_movement.m_shipper_id → m_shipper.m_shipper_id |
| [M_WAREHOUSE](../../../source/data-model/m/m_warehouse.md) | m_movement.m_warehouse_id → m_warehouse.m_warehouse_id |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| `I_MOVEMENT` | i_movement.m_movement_id → m_movement.m_movement_id | NO ACTION |
| [M_MOVEMENT](../../../source/data-model/m/m_movement.md) | m_movement.reversal_id → m_movement.m_movement_id | NO ACTION |
| [M_MOVEMENTCONFIRM](../../../source/data-model/m/m_movementconfirm.md) | m_movementconfirm.m_movement_id → m_movement.m_movement_id | CASCADE |
| [M_MOVEMENTLINE](../../../source/data-model/m/m_movementline.md) | m_movementline.m_movement_id → m_movement.m_movement_id | CASCADE |

```mermaid
erDiagram
  AD_ORG ||--o{ M_MOVEMENT : ""
  AD_USER ||--o{ M_MOVEMENT : ""
  C_ACTIVITY ||--o{ M_MOVEMENT : ""
  C_BPARTNER ||--o{ M_MOVEMENT : ""
  C_BPARTNER_LOCATION ||--o{ M_MOVEMENT : ""
  C_CAMPAIGN ||--o{ M_MOVEMENT : ""
  C_CHARGE ||--o{ M_MOVEMENT : ""
  C_DOCTYPE ||--o{ M_MOVEMENT : ""
  C_ELEMENTVALUE ||--o{ M_MOVEMENT : ""
  C_PROJECT ||--o{ M_MOVEMENT : ""
  DD_ORDER ||--o{ M_MOVEMENT : ""
  M_MOVEMENT ||--o{ I_MOVEMENT : ""
  M_MOVEMENT ||--o{ M_MOVEMENT : ""
  M_MOVEMENT ||--o{ M_MOVEMENTCONFIRM : ""
  M_MOVEMENT ||--o{ M_MOVEMENTLINE : ""
  M_SHIPPER ||--o{ M_MOVEMENT : ""
  M_WAREHOUSE ||--o{ M_MOVEMENT : ""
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

- updates: **raw_sql_skips_updated**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 1 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared |
|---|---|---|
| component | `org.adempiere.base` | read, update |
| routine | `m_movement_candidate_v` | read |
| routine | `rv_unposted` | read |
| routine | `rv_unprocessed` | read |

## Schema history

68 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2024-05-14T13:59 | iD13 | `add_constraint` |  | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_column` | C_Department_ID | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_constraint` |  | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_constraint` |  | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_column` | C_CostCenter_ID | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_column` | C_Department_ID | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_constraint` |  | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_column` | C_CostCenter_ID | IDEMPIERE-5598 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `model_column_missing` | `columns.C_CostCenter_ID` | unexplained |
| `model_column_missing` | `columns.C_Department_ID` | unexplained |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.m_movement.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
