---
title: "S_RESOURCEASSIGNMENT"
order: 3
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.04bf29
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# S_RESOURCEASSIGNMENT

Area [S](../../../source/data-model/s/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_S_ResourceAssignment`, access level 1 - Org.

## Columns

16 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `s_resourceassignment_id` | Resource Assignment | numeric(10,0) | PK | yes |  | Resource Assignment |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `s_resource_id` | Resource | numeric(10,0) | → [S_RESOURCE](../../../source/data-model/s/s_resource.md) | yes |  | Resource |
| `name` | Name | character varying(60) |  | yes |  | Alphanumeric identifier of the entity |
| `description` | Description | character varying(255) |  |  |  | Optional short description of the record |
| `assigndatefrom` | Assign From | timestamp without time zone |  | yes |  | Assign resource from |
| `assigndateto` | Assign To | timestamp without time zone |  |  |  | Assign resource until |
| `qty` | Quantity | numeric |  |  |  | Quantity; default `0` |
| `isconfirmed` | Confirmed | character(1) |  | yes | `Y` yes, `N` no | Assignment is confirmed; default `'N'::bpchar` |
| `s_resourceassignment_uu` | S_ResourceAssignment_UU | character varying(36) |  |  |  | S_ResourceAssignment_UU; default `NULL::character varying` |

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

declared: read (all 7 rows).

| actor | name |
|---|---|
| component | `org.adempiere.base` |
| component | `org.adempiere.base.callout` |
| component | `org.adempiere.ui.zk` |
| routine | `c_invoice_linetax_v` |
| routine | `c_invoice_linetax_vt` |
| routine | `c_order_linetax_v` |
| routine | `c_order_linetax_vt` |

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

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.s_resourceassignment.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
