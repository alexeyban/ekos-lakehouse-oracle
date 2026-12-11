---
title: "S_RESOURCEASSIGNMENT"
order: 3
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.5343b8
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# S_RESOURCEASSIGNMENT

Area [S](../../../source/data-model/s/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_S_ResourceAssignment`, access level 1 - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `s_resourceassignment_id` | numeric(10,0) | PK | yes | Resource Assignment |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `s_resource_id` | numeric(10,0) |  | yes | Resource | [S_RESOURCE](../../../source/data-model/s/s_resource.md) |  |  |
| `name` | character varying(60) |  | yes | Name |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `assigndatefrom` | timestamp without time zone |  | yes | Assign From |  |  |  |
| `assigndateto` | timestamp without time zone |  |  | Assign To |  |  |  |
| `qty` | numeric |  |  | Quantity |  |  |  |
| `isconfirmed` | character(1) |  | yes | Confirmed |  |  |  |
| `s_resourceassignment_uu` | character varying(36) |  |  | S_ResourceAssignment_UU |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `s_resourceassignment.s_resourceassignment_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `s_resourceassignment.s_resourceassignment_isconfirmed_check` | `isconfirmed = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [S_RESOURCE](../../../source/data-model/s/s_resource.md) | s_resourceassignment.s_resource_id → s_resource.s_resource_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [C_INVOICELINE](../../../source/data-model/c/c_invoiceline.md) | c_invoiceline.s_resourceassignment_id → s_resourceassignment.s_resourceassignment_id | NO ACTION |
| [C_ORDERLINE](../../../source/data-model/c/c_orderline.md) | c_orderline.s_resourceassignment_id → s_resourceassignment.s_resourceassignment_id | NO ACTION |
| [S_TIMEEXPENSELINE](../../../source/data-model/s/s_timeexpenseline.md) | s_timeexpenseline.s_resourceassignment_id → s_resourceassignment.s_resourceassignment_id | NO ACTION |

```mermaid
erDiagram
  S_RESOURCE ||--o{ S_RESOURCEASSIGNMENT : ""
  S_RESOURCEASSIGNMENT ||--o{ C_INVOICELINE : ""
  S_RESOURCEASSIGNMENT ||--o{ C_ORDERLINE : ""
  S_RESOURCEASSIGNMENT ||--o{ S_TIMEEXPENSELINE : ""
```

## How it changes

- updates: **po_only**
- deletes: **deleted_by_app**
- change log: **unknown**
- evidence: 3 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base` | read |  |  |
| component | `org.adempiere.base.callout` | read |  |  |
| component | `org.adempiere.ui.zk` | read |  |  |
| routine | `c_invoice_linetax_v` | read |  |  |
| routine | `c_invoice_linetax_vt` | read |  |  |
| routine | `c_order_linetax_v` | read |  |  |
| routine | `c_order_linetax_vt` | read |  |  |

## Schema history

15 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | S_RESOURCEASSIGNMENT_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | DESCRIPTION | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |

## Notes

<!-- ekos:manual id="table.s_resourceassignment.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
