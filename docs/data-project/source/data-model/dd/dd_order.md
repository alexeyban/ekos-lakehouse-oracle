---
title: "DD_ORDER"
order: 3
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.aa58dd
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# DD_ORDER

Area [DD](../../../source/data-model/dd/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.eevolution.model.X_DD_Order`, access level 1 - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `documentno` | character varying(30) |  | yes | Document No |  |  |  |
| `ad_orgtrx_id` | numeric(10,0) |  |  | Trx Organization |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `ad_user_id` | numeric(10,0) |  |  | User/Contact | [AD_USER](../../../source/data-model/ad/ad_user.md) |  |  |
| `c_activity_id` | numeric(10,0) |  |  | Activity | [C_ACTIVITY](../../../source/data-model/c/c_activity.md) |  |  |
| `c_bpartner_id` | numeric(10,0) |  | yes | Business Partner | [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) |  |  |
| `c_bpartner_location_id` | numeric(10,0) |  | yes | Partner Location | [C_BPARTNER_LOCATION](../../../source/data-model/c/c_bpartner_location.md) |  |  |
| `c_campaign_id` | numeric(10,0) |  |  | Campaign | [C_CAMPAIGN](../../../source/data-model/c/c_campaign.md) |  |  |
| `c_charge_id` | numeric(10,0) |  |  | Charge | [C_CHARGE](../../../source/data-model/c/c_charge.md) |  |  |
| `c_doctype_id` | numeric(10,0) |  | yes | Document Type | [C_DOCTYPE](../../../source/data-model/c/c_doctype.md) |  |  |
| `c_invoice_id` | numeric(10,0) |  |  | Invoice | [C_INVOICE](../../../source/data-model/c/c_invoice.md) |  |  |
| `c_order_id` | numeric(10,0) |  |  | Order | [C_ORDER](../../../source/data-model/c/c_order.md) |  |  |
| `c_project_id` | numeric(10,0) |  |  | Project | [C_PROJECT](../../../source/data-model/c/c_project.md) |  |  |
| `chargeamt` | numeric |  |  | Charge amount |  |  |  |
| `createconfirm` | character(1) |  |  | Create Confirm |  |  |  |
| `createfrom` | character(1) |  |  | Create lines from |  |  |  |
| `createpackage` | character(1) |  |  | Create Package |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `dd_order_id` | numeric(10,0) | PK | yes | Distribution Order |  |  |  |
| `dateordered` | timestamp without time zone |  | yes | Date Ordered |  |  |  |
| `dateprinted` | timestamp without time zone |  |  | Date Printed |  |  |  |
| `datepromised` | timestamp without time zone |  | yes | Date Promised |  |  |  |
| `datereceived` | timestamp without time zone |  |  | Date Received |  |  |  |
| `deliveryrule` | character(1) |  | yes | Delivery Rule |  |  |  |
| `deliveryviarule` | character(1) |  | yes | Delivery Via |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `docaction` | character(2) |  | yes | Document Action |  |  |  |
| `docstatus` | character(2) |  | yes | Document Status |  |  |  |
| `freightamt` | numeric |  |  | Freight Amount |  |  |  |
| `freightcostrule` | character(1) |  | yes | Freight Cost Rule |  |  |  |
| `generateto` | character(1) |  |  | Generate To |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `isapproved` | character(1) |  | yes | Approved |  |  |  |
| `isdelivered` | character(1) |  |  | Delivered |  |  |  |
| `isdropship` | character(1) |  |  | Drop Shipment |  |  |  |
| `isindispute` | character(1) |  | yes | In Dispute |  |  |  |
| `isintransit` | character(1) |  | yes | In Transit |  |  |  |
| `isprinted` | character(1) |  | yes | Printed |  |  |  |
| `issotrx` | character(1) |  | yes | Sales Transaction |  |  |  |
| `isselected` | character(1) |  |  | Selected |  |  |  |
| `m_shipper_id` | numeric(10,0) |  |  | Shipper | [M_SHIPPER](../../../source/data-model/m/m_shipper.md) |  |  |
| `m_warehouse_id` | numeric(10,0) |  | yes | Warehouse | [M_WAREHOUSE](../../../source/data-model/m/m_warehouse.md) |  |  |
| `nopackages` | numeric(10,0) |  |  | No Packages |  |  |  |
| `poreference` | character varying(20) |  |  | Order Reference |  |  |  |
| `pickdate` | timestamp without time zone |  |  | Pick Date |  |  |  |
| `posted` | character(1) |  | yes | Posted |  |  |  |
| `priorityrule` | character(1) |  | yes | Priority |  |  |  |
| `processed` | character(1) |  | yes | Processed |  |  |  |
| `processing` | character(1) |  |  | Process Now |  |  |  |
| `ref_order_id` | numeric(10,0) |  |  | Referenced Order | [C_ORDER](../../../source/data-model/c/c_order.md) |  |  |
| `salesrep_id` | numeric(10,0) |  |  | Sales Representative | [AD_USER](../../../source/data-model/ad/ad_user.md) |  |  |
| `sendemail` | character(1) |  | yes | Send EMail |  |  |  |
| `shipdate` | timestamp without time zone |  |  | Ship Date |  |  |  |
| `trackingno` | character varying(60) |  |  | Tracking No |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `user1_id` | numeric(10,0) |  |  | User Element List 1 | [C_ELEMENTVALUE](../../../source/data-model/c/c_elementvalue.md) |  |  |
| `user2_id` | numeric(10,0) |  |  | User Element List 2 | [C_ELEMENTVALUE](../../../source/data-model/c/c_elementvalue.md) |  |  |
| `volume` | numeric |  |  | Volume |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `weight` | numeric |  |  | Weight |  |  |  |
| `processedon` | numeric |  |  | Processed On |  |  |  |
| `dd_order_uu` | character varying(36) |  |  | DD_Order_UU |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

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

| table | columns | on delete |
|---|---|---|
| [AD_ORG](../../../source/data-model/ad/ad_org.md) | dd_order.ad_orgtrx_id → ad_org.ad_org_id | NO ACTION |
| [AD_USER](../../../source/data-model/ad/ad_user.md) | dd_order.ad_user_id → ad_user.ad_user_id | NO ACTION |
| [C_ACTIVITY](../../../source/data-model/c/c_activity.md) | dd_order.c_activity_id → c_activity.c_activity_id | NO ACTION |
| [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) | dd_order.c_bpartner_id → c_bpartner.c_bpartner_id | NO ACTION |
| [C_BPARTNER_LOCATION](../../../source/data-model/c/c_bpartner_location.md) | dd_order.c_bpartner_location_id → c_bpartner_location.c_bpartner_location_id | NO ACTION |
| [C_CAMPAIGN](../../../source/data-model/c/c_campaign.md) | dd_order.c_campaign_id → c_campaign.c_campaign_id | NO ACTION |
| [C_CHARGE](../../../source/data-model/c/c_charge.md) | dd_order.c_charge_id → c_charge.c_charge_id | NO ACTION |
| [C_DOCTYPE](../../../source/data-model/c/c_doctype.md) | dd_order.c_doctype_id → c_doctype.c_doctype_id | NO ACTION |
| [C_ELEMENTVALUE](../../../source/data-model/c/c_elementvalue.md) | dd_order.user1_id → c_elementvalue.c_elementvalue_id | NO ACTION |
| [C_INVOICE](../../../source/data-model/c/c_invoice.md) | dd_order.c_invoice_id → c_invoice.c_invoice_id | NO ACTION |
| [C_ORDER](../../../source/data-model/c/c_order.md) | dd_order.c_order_id → c_order.c_order_id | NO ACTION |
| [C_PROJECT](../../../source/data-model/c/c_project.md) | dd_order.c_project_id → c_project.c_project_id | NO ACTION |
| [M_SHIPPER](../../../source/data-model/m/m_shipper.md) | dd_order.m_shipper_id → m_shipper.m_shipper_id | NO ACTION |
| [M_WAREHOUSE](../../../source/data-model/m/m_warehouse.md) | dd_order.m_warehouse_id → m_warehouse.m_warehouse_id | NO ACTION |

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
| component | `org.adempiere.base` | read |  |  |
| component | `org.adempiere.base.process` | read |  |  |
| routine | `dd_order_header_v` | read |  |  |
| routine | `dd_order_header_vt` | read |  |  |
| routine | [documentNo](../../../source/logic/documentno.md) | read |  |  |
| routine | `m_movement_candidate_v` | read |  |  |
| routine | `rv_dd_orderdetail` | read |  |  |

## Schema history

63 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |

## Notes

<!-- ekos:manual id="table.dd_order.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
