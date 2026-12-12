---
title: "M_INOUTLINECONFIRM"
order: 42
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.c1ec60
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# M_INOUTLINECONFIRM

Area [M](../../../source/data-model/m/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_M_InOutLineConfirm`, access level 1 - Org.

## Columns

20 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | notes |
|---|---|---|---|---|---|
| `m_inoutlineconfirm_id` | Ship/Receipt Confirmation Line | numeric(10,0) | PK | yes | Material Shipment or Receipt Confirmation Line |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes | User who updated this records |
| `m_inoutconfirm_id` | Ship/Receipt Confirmation | numeric(10,0) | → [M_INOUTCONFIRM](../../../source/data-model/m/m_inoutconfirm.md) | yes | Material Shipment or Receipt Confirmation |
| `m_inoutline_id` | Shipment/Receipt Line | numeric(10,0) | → [M_INOUTLINE](../../../source/data-model/m/m_inoutline.md) | yes | Line on Shipment or Receipt document |
| `targetqty` | Target Quantity | numeric |  | yes | Target Movement Quantity; default `0` |
| `confirmedqty` | Confirmed Quantity | numeric |  | yes | Confirmation of a received quantity; default `0` |
| `description` | Description | character varying(255) |  |  | Optional short description of the record |
| `processed` | Processed | character(1) |  | yes | The document has been processed; default `'N'::bpchar` |
| `differenceqty` | Difference | numeric |  |  | Difference Quantity |
| `scrappedqty` | Scrapped Quantity | numeric |  |  | The Quantity scrapped due to QA issues |
| `m_inventoryline_id` | Phys.Inventory Line | numeric(10,0) | → [M_INVENTORYLINE](../../../source/data-model/m/m_inventoryline.md) |  | Unique line in an Inventory document |
| `c_invoiceline_id` | Invoice Line | numeric(10,0) | → [C_INVOICELINE](../../../source/data-model/c/c_invoiceline.md) |  | Invoice Detail Line |
| `confirmationno` | Confirmation No | character varying(20) |  |  | Confirmation Number |
| `m_inoutlineconfirm_uu` | M_InOutLineConfirm_UU | character varying(36) |  |  | M_InOutLineConfirm_UU; default `NULL::character varying` |

values is given for 2 of 20 rows only: `isactive` (`Y` yes, `N` no); `processed` (`Y` yes, `N` no).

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

declared: read (all 6 rows).

| actor | name |
|---|---|
| component | `org.adempiere.base` |
| component | `org.adempiere.base.process` |
| component | `org.adempiere.ui.zk` |
| routine | `m_inout_lineconfirm_v` |
| routine | `m_inout_lineconfirm_vt` |
| routine | `rv_inoutlineconfirm` |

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

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.m_inoutlineconfirm.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
