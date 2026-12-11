---
title: "M_MOVEMENTCONFIRM"
order: 55
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.a0e09f
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# M_MOVEMENTCONFIRM

Area [M](../../../source/data-model/m/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_M_MovementConfirm`, access level 1 - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `m_movementconfirm_id` | numeric(10,0) | PK | yes | Move Confirm |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `m_movement_id` | numeric(10,0) |  | yes | Inventory Move | [M_MOVEMENT](../../../source/data-model/m/m_movement.md) |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `isapproved` | character(1) |  | yes | Approved |  |  |  |
| `approvalamt` | numeric |  |  | Approval Amount |  |  |  |
| `docaction` | character(2) |  | yes | Document Action |  |  |  |
| `docstatus` | character(2) |  | yes | Document Status |  |  |  |
| `processing` | character(1) |  |  | Process Now |  |  |  |
| `processed` | character(1) |  | yes | Processed |  |  |  |
| `m_inventory_id` | numeric(10,0) |  |  | Phys.Inventory | [M_INVENTORY](../../../source/data-model/m/m_inventory.md) |  |  |
| `documentno` | character varying(30) |  | yes | Document No |  |  |  |
| `m_movementconfirm_uu` | character varying(36) |  |  | M_MovementConfirm_UU |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `m_movementconfirm.m_movementconfirm_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `m_movementconfirm.m_movementconfirm_isapproved_check` | `isapproved = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `m_movementconfirm.m_movementconfirm_processed_check` | `processed = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [M_INVENTORY](../../../source/data-model/m/m_inventory.md) | m_movementconfirm.m_inventory_id → m_inventory.m_inventory_id | NO ACTION |
| [M_MOVEMENT](../../../source/data-model/m/m_movement.md) | m_movementconfirm.m_movement_id → m_movement.m_movement_id | CASCADE |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [M_MOVEMENTLINECONFIRM](../../../source/data-model/m/m_movementlineconfirm.md) | m_movementlineconfirm.m_movementconfirm_id → m_movementconfirm.m_movementconfirm_id | CASCADE |

```mermaid
erDiagram
  M_INVENTORY ||--o{ M_MOVEMENTCONFIRM : ""
  M_MOVEMENT ||--o{ M_MOVEMENTCONFIRM : ""
  M_MOVEMENTCONFIRM ||--o{ M_MOVEMENTLINECONFIRM : ""
```

## How it changes

- updates: **po_only**
- deletes: **deleted_by_cascade**
- change log: **unknown**
- evidence: 1 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base` | read |  |  |

## Schema history

17 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | DOCUMENTNO | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | M_MOVEMENTCONFIRM_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | DOCUMENTNO | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | DESCRIPTION | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_2_tmp | IDEMPIERE-3862 |

## Notes

<!-- ekos:manual id="table.m_movementconfirm.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
