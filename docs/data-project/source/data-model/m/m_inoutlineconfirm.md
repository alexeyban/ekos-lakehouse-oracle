---
title: "M_INOUTLINECONFIRM"
order: 42
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.208928
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# M_INOUTLINECONFIRM

Area [M](../../../source/data-model/m/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_M_InOutLineConfirm`, access level 1 - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `m_inoutlineconfirm_id` | numeric(10,0) | PK | yes | Ship/Receipt Confirmation Line |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `m_inoutconfirm_id` | numeric(10,0) |  | yes | Ship/Receipt Confirmation | [M_INOUTCONFIRM](../../../source/data-model/m/m_inoutconfirm.md) |  |  |
| `m_inoutline_id` | numeric(10,0) |  | yes | Shipment/Receipt Line | [M_INOUTLINE](../../../source/data-model/m/m_inoutline.md) |  |  |
| `targetqty` | numeric |  | yes | Target Quantity |  |  |  |
| `confirmedqty` | numeric |  | yes | Confirmed Quantity |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `processed` | character(1) |  | yes | Processed |  |  |  |
| `differenceqty` | numeric |  |  | Difference |  |  |  |
| `scrappedqty` | numeric |  |  | Scrapped Quantity |  |  |  |
| `m_inventoryline_id` | numeric(10,0) |  |  | Phys.Inventory Line | [M_INVENTORYLINE](../../../source/data-model/m/m_inventoryline.md) |  |  |
| `c_invoiceline_id` | numeric(10,0) |  |  | Invoice Line | [C_INVOICELINE](../../../source/data-model/c/c_invoiceline.md) |  |  |
| `confirmationno` | character varying(20) |  |  | Confirmation No |  |  |  |
| `m_inoutlineconfirm_uu` | character varying(36) |  |  | M_InOutLineConfirm_UU |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `m_inoutlineconfirm.m_inoutlineconfirm_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `m_inoutlineconfirm.m_inoutlineconfirm_processed_check` | `processed = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [C_INVOICELINE](../../../source/data-model/c/c_invoiceline.md) | m_inoutlineconfirm.c_invoiceline_id → c_invoiceline.c_invoiceline_id | NO ACTION |
| [M_INOUTCONFIRM](../../../source/data-model/m/m_inoutconfirm.md) | m_inoutlineconfirm.m_inoutconfirm_id → m_inoutconfirm.m_inoutconfirm_id | CASCADE |
| [M_INOUTLINE](../../../source/data-model/m/m_inoutline.md) | m_inoutlineconfirm.m_inoutline_id → m_inoutline.m_inoutline_id | CASCADE |
| [M_INVENTORYLINE](../../../source/data-model/m/m_inventoryline.md) | m_inoutlineconfirm.m_inventoryline_id → m_inventoryline.m_inventoryline_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| `I_INOUTLINECONFIRM` | i_inoutlineconfirm.m_inoutlineconfirm_id → m_inoutlineconfirm.m_inoutlineconfirm_id | CASCADE |

```mermaid
erDiagram
  C_INVOICELINE ||--o{ M_INOUTLINECONFIRM : ""
  M_INOUTCONFIRM ||--o{ M_INOUTLINECONFIRM : ""
  M_INOUTLINE ||--o{ M_INOUTLINECONFIRM : ""
  M_INOUTLINECONFIRM ||--o{ I_INOUTLINECONFIRM : ""
  M_INVENTORYLINE ||--o{ M_INOUTLINECONFIRM : ""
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
| component | `org.adempiere.base.process` | read |  |  |
| component | `org.adempiere.ui.zk` | read |  |  |
| routine | `m_inout_lineconfirm_v` | read |  |  |
| routine | `m_inout_lineconfirm_vt` | read |  |  |
| routine | `rv_inoutlineconfirm` | read |  |  |

## Schema history

19 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | DESCRIPTION | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | M_INOUTLINECONFIRM_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |

## Notes

<!-- ekos:manual id="table.m_inoutlineconfirm.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
