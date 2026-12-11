---
title: "M_INOUT"
order: 39
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.f0b930
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# M_INOUT

Area [M](../../../source/data-model/m/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_M_InOut`, access level 1 - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `m_inout_id` | numeric(10,0) | PK | yes | Shipment/Receipt |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `issotrx` | character(1) |  | yes | Sales Transaction |  |  |  |
| `documentno` | character varying(30) |  | yes | Document No |  |  |  |
| `docaction` | character(2) |  | yes | Document Action |  |  |  |
| `docstatus` | character(2) |  | yes | Document Status |  |  |  |
| `posted` | character(1) |  | yes | Posted |  |  |  |
| `processing` | character(1) |  |  | Process Now |  |  |  |
| `processed` | character(1) |  | yes | Processed |  |  |  |
| `c_doctype_id` | numeric(10,0) |  | yes | Document Type | [C_DOCTYPE](../../../source/data-model/c/c_doctype.md) |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `c_order_id` | numeric(10,0) |  |  | Order | [C_ORDER](../../../source/data-model/c/c_order.md) |  |  |
| `dateordered` | timestamp without time zone |  |  | Date Ordered |  |  |  |
| `isprinted` | character(1) |  | yes | Printed |  |  |  |
| `movementtype` | character(2) |  | yes | Movement Type |  |  |  |
| `movementdate` | timestamp without time zone |  | yes | Movement Date |  |  |  |
| `dateacct` | timestamp without time zone |  | yes | Account Date |  |  |  |
| `c_bpartner_id` | numeric(10,0) |  | yes | Business Partner | [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) |  |  |
| `c_bpartner_location_id` | numeric(10,0) |  | yes | Partner Location | [C_BPARTNER_LOCATION](../../../source/data-model/c/c_bpartner_location.md) |  |  |
| `m_warehouse_id` | numeric(10,0) |  | yes | Warehouse | [M_WAREHOUSE](../../../source/data-model/m/m_warehouse.md) |  |  |
| `poreference` | character varying(20) |  |  | Order Reference |  |  |  |
| `deliveryrule` | character(1) |  | yes | Delivery Rule |  |  |  |
| `freightcostrule` | character(1) |  | yes | Freight Cost Rule |  |  |  |
| `freightamt` | numeric |  |  | Freight Amount |  |  |  |
| `deliveryviarule` | character(1) |  | yes | Delivery Via |  |  |  |
| `m_shipper_id` | numeric(10,0) |  |  | Shipper | [M_SHIPPER](../../../source/data-model/m/m_shipper.md) |  |  |
| `c_charge_id` | numeric(10,0) |  |  | Charge | [C_CHARGE](../../../source/data-model/c/c_charge.md) |  |  |
| `chargeamt` | numeric |  |  | Charge amount |  |  |  |
| `priorityrule` | character(1) |  | yes | Priority |  |  |  |
| `dateprinted` | timestamp without time zone |  |  | Date Printed |  |  |  |
| `c_invoice_id` | numeric(10,0) |  |  | Invoice | [C_INVOICE](../../../source/data-model/c/c_invoice.md) |  |  |
| `createfrom` | character(1) |  |  | Create lines from |  |  |  |
| `generateto` | character(1) |  |  | Generate To |  |  |  |
| `sendemail` | character(1) |  | yes | Send EMail |  |  |  |
| `ad_user_id` | numeric(10,0) |  |  | User/Contact | [AD_USER](../../../source/data-model/ad/ad_user.md) |  |  |
| `salesrep_id` | numeric(10,0) |  |  | Sales Representative | [AD_USER](../../../source/data-model/ad/ad_user.md) |  |  |
| `nopackages` | numeric(10,0) |  |  | No Packages |  |  |  |
| `pickdate` | timestamp without time zone |  |  | Pick Date |  |  |  |
| `shipdate` | timestamp without time zone |  |  | Ship Date |  |  |  |
| `trackingno` | character varying(60) |  |  | Tracking No |  |  |  |
| `ad_orgtrx_id` | numeric(10,0) |  |  | Trx Organization |  |  |  |
| `c_project_id` | numeric(10,0) |  |  | Project | [C_PROJECT](../../../source/data-model/c/c_project.md) |  |  |
| `c_campaign_id` | numeric(10,0) |  |  | Campaign | [C_CAMPAIGN](../../../source/data-model/c/c_campaign.md) |  |  |
| `c_activity_id` | numeric(10,0) |  |  | Activity | [C_ACTIVITY](../../../source/data-model/c/c_activity.md) |  |  |
| `user1_id` | numeric(10,0) |  |  | User Element List 1 | [C_ELEMENTVALUE](../../../source/data-model/c/c_elementvalue.md) |  |  |
| `user2_id` | numeric(10,0) |  |  | User Element List 2 | [C_ELEMENTVALUE](../../../source/data-model/c/c_elementvalue.md) |  |  |
| `datereceived` | timestamp without time zone |  |  | Date Received |  |  |  |
| `isintransit` | character(1) |  | yes | In Transit |  |  |  |
| `ref_inout_id` | numeric(10,0) |  |  | Referenced Shipment |  |  |  |
| `createconfirm` | character(1) |  |  | Create Confirm |  |  |  |
| `createpackage` | character(1) |  |  | Create Package |  |  |  |
| `isapproved` | character(1) |  | yes | Approved |  |  |  |
| `isindispute` | character(1) |  | yes | In Dispute |  |  |  |
| `volume` | numeric |  |  | Volume |  |  |  |
| `weight` | numeric |  |  | Weight |  |  |  |
| `m_rma_id` | numeric(10,0) |  |  | RMA | [M_RMA](../../../source/data-model/m/m_rma.md) |  |  |
| `reversal_id` | numeric(10,0) |  |  | Reversal ID | [M_INOUT](../../../source/data-model/m/m_inout.md) |  |  |
| `isdropship` | character(1) |  |  | Drop Shipment |  |  |  |
| `dropship_bpartner_id` | numeric(10,0) |  |  | Drop Ship Business Partner | [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) |  |  |
| `dropship_location_id` | numeric(10,0) |  |  | Drop Shipment Location | [C_BPARTNER_LOCATION](../../../source/data-model/c/c_bpartner_location.md) |  |  |
| `dropship_user_id` | numeric(10,0) |  |  | Drop Shipment Contact | [AD_USER](../../../source/data-model/ad/ad_user.md) |  |  |
| `processedon` | numeric |  |  | Processed On |  |  |  |
| `m_inout_uu` | character varying(36) |  |  | M_InOut_UU |  |  |  |
| `freightcharges` | character varying(10) |  |  | Freight Charges |  |  |  |
| `shipperaccount` | character varying(40) |  |  | Shipper Account Number |  |  |  |
| `insurance` | character(1) |  |  | Insurance |  |  |  |
| `fob` | character varying(10) |  |  | Freight Terms |  |  |  |
| `isalternatereturnaddress` | character(1) |  | yes | Alternate Return Address |  |  |  |
| `returnbpartner_id` | numeric(10,0) |  |  | Return Partner | [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) |  |  |
| `returnlocation_id` | numeric(10,0) |  |  | Return Location | [C_BPARTNER_LOCATION](../../../source/data-model/c/c_bpartner_location.md) |  |  |
| `returnuser_id` | numeric(10,0) |  |  | Return User/Contact | [AD_USER](../../../source/data-model/ad/ad_user.md) |  |  |
| `createlinesfrom` | character(1) |  |  | Create lines from |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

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

| table | columns | on delete |
|---|---|---|
| [AD_ORG](../../../source/data-model/ad/ad_org.md) | m_inout.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [AD_USER](../../../source/data-model/ad/ad_user.md) | m_inout.ad_user_id → ad_user.ad_user_id | NO ACTION |
| [C_ACTIVITY](../../../source/data-model/c/c_activity.md) | m_inout.c_activity_id → c_activity.c_activity_id | NO ACTION |
| [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) | m_inout.c_bpartner_id → c_bpartner.c_bpartner_id | NO ACTION |
| [C_BPARTNER_LOCATION](../../../source/data-model/c/c_bpartner_location.md) | m_inout.dropship_location_id → c_bpartner_location.c_bpartner_location_id | NO ACTION |
| [C_CAMPAIGN](../../../source/data-model/c/c_campaign.md) | m_inout.c_campaign_id → c_campaign.c_campaign_id | NO ACTION |
| [C_CHARGE](../../../source/data-model/c/c_charge.md) | m_inout.c_charge_id → c_charge.c_charge_id | NO ACTION |
| [C_DOCTYPE](../../../source/data-model/c/c_doctype.md) | m_inout.c_doctype_id → c_doctype.c_doctype_id | NO ACTION |
| [C_ELEMENTVALUE](../../../source/data-model/c/c_elementvalue.md) | m_inout.user1_id → c_elementvalue.c_elementvalue_id | NO ACTION |
| [C_INVOICE](../../../source/data-model/c/c_invoice.md) | m_inout.c_invoice_id → c_invoice.c_invoice_id | NO ACTION |
| [C_ORDER](../../../source/data-model/c/c_order.md) | m_inout.c_order_id → c_order.c_order_id | NO ACTION |
| [C_PROJECT](../../../source/data-model/c/c_project.md) | m_inout.c_project_id → c_project.c_project_id | NO ACTION |
| [M_INOUT](../../../source/data-model/m/m_inout.md) | m_inout.ref_inout_id → m_inout.m_inout_id | NO ACTION |
| [M_RMA](../../../source/data-model/m/m_rma.md) | m_inout.m_rma_id → m_rma.m_rma_id | NO ACTION |
| [M_SHIPPER](../../../source/data-model/m/m_shipper.md) | m_inout.m_shipper_id → m_shipper.m_shipper_id | NO ACTION |
| [M_WAREHOUSE](../../../source/data-model/m/m_warehouse.md) | m_inout.m_warehouse_id → m_warehouse.m_warehouse_id | NO ACTION |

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
| component | `org.adempiere.ui` | read |  |  |
| component | `org.adempiere.ui.zk` | read |  |  |
| routine | `M_INOUT_CANDIDATE_V` | read |  |  |
| routine | `M_INOUT_HEADER_V` | read |  |  |
| routine | `M_INOUT_HEADER_VT` | read |  |  |
| routine | `c_invoice_createfrom_v` | read |  |  |
| routine | `m_inout_candidate_v` | read |  |  |
| routine | `m_inout_createfrom_v` | read |  |  |
| routine | `m_inout_header_v` | read |  |  |
| routine | `m_inout_header_vt` | read |  |  |
| routine | `m_inoutconfirm_v` | read |  |  |
| routine | `m_inoutconfirm_vt` | read |  |  |
| routine | `m_inoutlinema_returned` | read |  |  |
| routine | `m_rma_createfrom_v` | read |  |  |
| routine | `rv_inoutconfirm` | read |  |  |
| routine | `rv_inoutdetails` | read |  |  |
| routine | `rv_inoutlineconfirm` | read |  |  |
| routine | `rv_unposted` | read |  |  |
| routine | `rv_unprocessed` | read |  |  |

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

## Notes

<!-- ekos:manual id="table.m_inout.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
