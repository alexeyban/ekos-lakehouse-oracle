---
title: "M_MOVEMENT"
order: 54
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.1eca44
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# M_MOVEMENT

Area [M](../../../source/data-model/m/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_M_Movement`, access level 1 - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `m_movement_id` | numeric(10,0) | PK | yes | Inventory Move |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `documentno` | character varying(30) |  | yes | Document No |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `movementdate` | timestamp without time zone |  | yes | Movement Date |  |  |  |
| `posted` | character(1) |  | yes | Posted |  |  |  |
| `processed` | character(1) |  | yes | Processed |  |  |  |
| `processing` | character(1) |  |  | Process Now |  |  |  |
| `ad_orgtrx_id` | numeric(10,0) |  |  | Trx Organization |  |  |  |
| `c_project_id` | numeric(10,0) |  |  | Project | [C_PROJECT](../../../source/data-model/c/c_project.md) |  |  |
| `c_campaign_id` | numeric(10,0) |  |  | Campaign | [C_CAMPAIGN](../../../source/data-model/c/c_campaign.md) |  |  |
| `c_activity_id` | numeric(10,0) |  |  | Activity | [C_ACTIVITY](../../../source/data-model/c/c_activity.md) |  |  |
| `user1_id` | numeric(10,0) |  |  | User Element List 1 | [C_ELEMENTVALUE](../../../source/data-model/c/c_elementvalue.md) |  |  |
| `user2_id` | numeric(10,0) |  |  | User Element List 2 | [C_ELEMENTVALUE](../../../source/data-model/c/c_elementvalue.md) |  |  |
| `datereceived` | timestamp without time zone |  |  | Date Received |  |  |  |
| `docaction` | character(2) |  | yes | Document Action |  |  |  |
| `docstatus` | character(2) |  | yes | Document Status |  |  |  |
| `isintransit` | character(1) |  | yes | In Transit |  |  |  |
| `c_doctype_id` | numeric(10,0) |  | yes | Document Type | [C_DOCTYPE](../../../source/data-model/c/c_doctype.md) |  |  |
| `isapproved` | character(1) |  | yes | Approved |  |  |  |
| `approvalamt` | numeric |  |  | Approval Amount |  |  |  |
| `freightcostrule` | character(1) |  |  | Freight Cost Rule |  |  |  |
| `m_shipper_id` | numeric(10,0) |  |  | Shipper | [M_SHIPPER](../../../source/data-model/m/m_shipper.md) |  |  |
| `priorityrule` | character(1) |  |  | Priority |  |  |  |
| `salesrep_id` | numeric(10,0) |  |  | Sales Representative | [AD_USER](../../../source/data-model/ad/ad_user.md) |  |  |
| `ad_user_id` | numeric(10,0) |  |  | User/Contact | [AD_USER](../../../source/data-model/ad/ad_user.md) |  |  |
| `c_bpartner_id` | numeric(10,0) |  |  | Business Partner | [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) |  |  |
| `c_bpartner_location_id` | numeric(10,0) |  |  | Partner Location | [C_BPARTNER_LOCATION](../../../source/data-model/c/c_bpartner_location.md) |  |  |
| `c_charge_id` | numeric(10,0) |  |  | Charge | [C_CHARGE](../../../source/data-model/c/c_charge.md) |  |  |
| `chargeamt` | numeric |  |  | Charge amount |  |  |  |
| `createfrom` | character(1) |  |  | Create lines from |  |  |  |
| `dd_order_id` | numeric(10,0) |  |  | Distribution Order | [DD_ORDER](../../../source/data-model/dd/dd_order.md) |  |  |
| `deliveryrule` | character(1) |  |  | Delivery Rule |  |  |  |
| `deliveryviarule` | character(1) |  |  | Delivery Via |  |  |  |
| `freightamt` | numeric |  |  | Freight Amount |  |  |  |
| `reversal_id` | numeric(10,0) |  |  | Reversal ID | [M_MOVEMENT](../../../source/data-model/m/m_movement.md) |  |  |
| `poreference` | character varying(20) |  |  | Order Reference |  |  |  |
| `processedon` | numeric |  |  | Processed On |  |  |  |
| `m_movement_uu` | character varying(36) |  |  | M_Movement_UU |  |  |  |
| `m_warehouse_id` | numeric(10,0) |  |  | Warehouse | [M_WAREHOUSE](../../../source/data-model/m/m_warehouse.md) |  |  |
| `m_warehouseto_id` | numeric(10,0) |  |  | Warehouse To | [M_WAREHOUSE](../../../source/data-model/m/m_warehouse.md) |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `m_movement.m_movement_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `m_movement.m_movement_processed_check` | `processed = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_ORG](../../../source/data-model/ad/ad_org.md) | m_movement.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [AD_USER](../../../source/data-model/ad/ad_user.md) | m_movement.ad_user_id → ad_user.ad_user_id | NO ACTION |
| [C_ACTIVITY](../../../source/data-model/c/c_activity.md) | m_movement.c_activity_id → c_activity.c_activity_id | NO ACTION |
| [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) | m_movement.c_bpartner_id → c_bpartner.c_bpartner_id | NO ACTION |
| [C_BPARTNER_LOCATION](../../../source/data-model/c/c_bpartner_location.md) | m_movement.c_bpartner_location_id → c_bpartner_location.c_bpartner_location_id | NO ACTION |
| [C_CAMPAIGN](../../../source/data-model/c/c_campaign.md) | m_movement.c_campaign_id → c_campaign.c_campaign_id | NO ACTION |
| [C_CHARGE](../../../source/data-model/c/c_charge.md) | m_movement.c_charge_id → c_charge.c_charge_id | NO ACTION |
| [C_DOCTYPE](../../../source/data-model/c/c_doctype.md) | m_movement.c_doctype_id → c_doctype.c_doctype_id | NO ACTION |
| [C_ELEMENTVALUE](../../../source/data-model/c/c_elementvalue.md) | m_movement.user1_id → c_elementvalue.c_elementvalue_id | NO ACTION |
| [C_PROJECT](../../../source/data-model/c/c_project.md) | m_movement.c_project_id → c_project.c_project_id | NO ACTION |
| [DD_ORDER](../../../source/data-model/dd/dd_order.md) | m_movement.dd_order_id → dd_order.dd_order_id | NO ACTION |
| [M_MOVEMENT](../../../source/data-model/m/m_movement.md) | m_movement.reversal_id → m_movement.m_movement_id | NO ACTION |
| [M_SHIPPER](../../../source/data-model/m/m_shipper.md) | m_movement.m_shipper_id → m_shipper.m_shipper_id | NO ACTION |
| [M_WAREHOUSE](../../../source/data-model/m/m_warehouse.md) | m_movement.m_warehouse_id → m_warehouse.m_warehouse_id | NO ACTION |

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

## How it changes

- updates: **raw_sql_skips_updated**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 1 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base` | read, update |  |  |
| routine | `m_movement_candidate_v` | read |  |  |
| routine | `rv_unposted` | read |  |  |
| routine | `rv_unprocessed` | read |  |  |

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

## Notes

<!-- ekos:manual id="table.m_movement.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
