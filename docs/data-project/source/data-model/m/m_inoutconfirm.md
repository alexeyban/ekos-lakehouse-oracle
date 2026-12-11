---
title: "M_INOUTCONFIRM"
order: 40
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.b49dd5
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# M_INOUTCONFIRM

Area [M](../../../source/data-model/m/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_M_InOutConfirm`, access level 1 - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `m_inoutconfirm_id` | numeric(10,0) | PK | yes | Ship/Receipt Confirmation |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `documentno` | character varying(30) |  | yes | Document No |  |  |  |
| `m_inout_id` | numeric(10,0) |  | yes | Shipment/Receipt | [M_INOUT](../../../source/data-model/m/m_inout.md) |  |  |
| `confirmtype` | character(2) |  | yes | Confirmation Type |  |  |  |
| `isapproved` | character(1) |  | yes | Approved |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `processing` | character(1) |  |  | Process Now |  |  |  |
| `processed` | character(1) |  | yes | Processed |  |  |  |
| `createpackage` | character(1) |  |  | Create Package |  |  |  |
| `iscancelled` | character(1) |  | yes | Cancelled |  |  |  |
| `docstatus` | character(2) |  | yes | Document Status |  |  |  |
| `docaction` | character(2) |  | yes | Document Action |  |  |  |
| `isindispute` | character(1) |  | yes | In Dispute |  |  |  |
| `m_inventory_id` | numeric(10,0) |  |  | Phys.Inventory | [M_INVENTORY](../../../source/data-model/m/m_inventory.md) |  |  |
| `c_invoice_id` | numeric(10,0) |  |  | Invoice | [C_INVOICE](../../../source/data-model/c/c_invoice.md) |  |  |
| `approvalamt` | numeric |  |  | Approval Amount |  |  |  |
| `confirmationno` | character varying(20) |  |  | Confirmation No |  |  |  |
| `m_inoutconfirm_uu` | character varying(36) |  |  | M_InOutConfirm_UU |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `m_inoutconfirm.m_inoutconfirm_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `m_inoutconfirm.m_inoutconfirm_isapproved_check` | `isapproved = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `m_inoutconfirm.m_inoutconfirm_processed_check` | `processed = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [C_INVOICE](../../../source/data-model/c/c_invoice.md) | m_inoutconfirm.c_invoice_id → c_invoice.c_invoice_id | NO ACTION |
| [M_INOUT](../../../source/data-model/m/m_inout.md) | m_inoutconfirm.m_inout_id → m_inout.m_inout_id | CASCADE |
| [M_INVENTORY](../../../source/data-model/m/m_inventory.md) | m_inoutconfirm.m_inventory_id → m_inventory.m_inventory_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [M_INOUTLINECONFIRM](../../../source/data-model/m/m_inoutlineconfirm.md) | m_inoutlineconfirm.m_inoutconfirm_id → m_inoutconfirm.m_inoutconfirm_id | CASCADE |

```mermaid
erDiagram
  C_INVOICE ||--o{ M_INOUTCONFIRM : ""
  M_INOUT ||--o{ M_INOUTCONFIRM : ""
  M_INOUTCONFIRM ||--o{ M_INOUTLINECONFIRM : ""
  M_INVENTORY ||--o{ M_INOUTCONFIRM : ""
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
| routine | `m_inoutconfirm_v` | read |  |  |
| routine | `m_inoutconfirm_vt` | read |  |  |
| routine | `rv_inoutconfirm` | read |  |  |
| routine | `rv_inoutlineconfirm` | read |  |  |

## Schema history

22 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | DOCUMENTNO | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_4_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | CONFIRMATIONNO | IDEMPIERE-3862 |

## Notes

<!-- ekos:manual id="table.m_inoutconfirm.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
