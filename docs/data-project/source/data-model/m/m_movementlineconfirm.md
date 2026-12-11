---
title: "M_MOVEMENTLINECONFIRM"
order: 57
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.ccb0f0
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# M_MOVEMENTLINECONFIRM

Area [M](../../../source/data-model/m/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_M_MovementLineConfirm`, access level 1 - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `m_movementlineconfirm_id` | numeric(10,0) | PK | yes | Move Line Confirm |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `m_movementconfirm_id` | numeric(10,0) |  | yes | Move Confirm | [M_MOVEMENTCONFIRM](../../../source/data-model/m/m_movementconfirm.md) |  |  |
| `m_movementline_id` | numeric(10,0) |  | yes | Move Line | [M_MOVEMENTLINE](../../../source/data-model/m/m_movementline.md) |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `targetqty` | numeric |  | yes | Target Quantity |  |  |  |
| `confirmedqty` | numeric |  | yes | Confirmed Quantity |  |  |  |
| `differenceqty` | numeric |  | yes | Difference |  |  |  |
| `scrappedqty` | numeric |  | yes | Scrapped Quantity |  |  |  |
| `processed` | character(1) |  | yes | Processed |  |  |  |
| `m_inventoryline_id` | numeric(10,0) |  |  | Phys.Inventory Line | [M_INVENTORYLINE](../../../source/data-model/m/m_inventoryline.md) |  |  |
| `m_movementlineconfirm_uu` | character varying(36) |  |  | M_MovementLineConfirm_UU |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `m_movementlineconfirm.m_movementlineconfirm_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `m_movementlineconfirm.m_movementlineconfirm_processed_check` | `processed = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [M_INVENTORYLINE](../../../source/data-model/m/m_inventoryline.md) | m_movementlineconfirm.m_inventoryline_id → m_inventoryline.m_inventoryline_id | NO ACTION |
| [M_MOVEMENTCONFIRM](../../../source/data-model/m/m_movementconfirm.md) | m_movementlineconfirm.m_movementconfirm_id → m_movementconfirm.m_movementconfirm_id | CASCADE |
| [M_MOVEMENTLINE](../../../source/data-model/m/m_movementline.md) | m_movementlineconfirm.m_movementline_id → m_movementline.m_movementline_id | CASCADE |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  M_INVENTORYLINE ||--o{ M_MOVEMENTLINECONFIRM : ""
  M_MOVEMENTCONFIRM ||--o{ M_MOVEMENTLINECONFIRM : ""
  M_MOVEMENTLINE ||--o{ M_MOVEMENTLINECONFIRM : ""
```

## How it changes

- updates: **po_only**
- deletes: **deleted_by_cascade**
- change log: **unknown**
- evidence: 2 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base` | read |  |  |
| component | `org.adempiere.ui.zk` | read |  |  |

## Schema history

14 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | DESCRIPTION | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | M_MOVEMENTLINECONFIRM_UU | IDEMPIERE-3862 |

## Notes

<!-- ekos:manual id="table.m_movementlineconfirm.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
