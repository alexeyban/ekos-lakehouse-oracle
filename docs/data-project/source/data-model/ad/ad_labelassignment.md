---
title: "AD_LABELASSIGNMENT"
order: 72
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.f00485
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# AD_LABELASSIGNMENT

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_LabelAssignment`, access level 6 - System - Client.

## Columns

14 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | notes |
|---|---|---|---|---|---|
| `ad_labelassignment_id` | Label Assignment | numeric(10,0) | PK | yes | Label Assignment; default `NULL::numeric` |
| `ad_labelassignment_uu` | Label Assignment | character varying(36) |  |  | Label Assignment; default `NULL::character varying` |
| `ad_client_id` | Tenant | numeric(10,0) |  |  | Tenant for this installation.; default `NULL::numeric` |
| `ad_org_id` | Organization | numeric(10,0) |  |  | Organizational entity within tenant; default `NULL::numeric` |
| `created` | Created | timestamp without time zone |  |  | Date this record was created; default `statement_timestamp()` |
| `createdby` | Created By | numeric(10,0) |  |  | User who created this records; default `NULL::numeric` |
| `updated` | Updated | timestamp without time zone |  |  | Date this record was updated; default `statement_timestamp()` |
| `updatedby` | Updated By | numeric(10,0) |  |  | User who updated this records; default `NULL::numeric` |
| `isactive` | Active | character(1) |  |  | The record is active in the system; default `'Y'::bpchar` |
| `description` | Description | character varying(255) |  |  | Optional short description of the record; default `NULL::character varying` |
| `ad_label_id` | Label | numeric(10,0) | → [AD_LABEL](../../../source/data-model/ad/ad_label.md) | yes | Record Label |
| `ad_table_id` | Table | numeric(10,0) | → [AD_TABLE](../../../source/data-model/ad/ad_table.md) | yes | Database Table information |
| `record_id` | Record ID | numeric(10,0) |  |  | Direct internal record ID |
| `record_uu` | Record UUID | character varying(36) |  |  | Record UUID; default `NULL::character varying` |

values is given for 1 of 14 rows only: `isactive` (`Y` yes, `N` no).

## Check constraints

| name | expression |
|---|---|
| `ad_labelassignment.ad_labelassignment_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_LABEL](../../../source/data-model/ad/ad_label.md) | ad_labelassignment.AD_Label_ID → ad_label.ad_label_id |  |
| [AD_LABEL](../../../source/data-model/ad/ad_label.md) | ad_labelassignment.ad_label_id → ad_label.ad_label_id | NO ACTION |
| [AD_TABLE](../../../source/data-model/ad/ad_table.md) | ad_labelassignment.ad_table_id → ad_table.ad_table_id | NO ACTION |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  AD_LABEL ||--o{ AD_LABELASSIGNMENT : ""
  AD_TABLE ||--o{ AD_LABELASSIGNMENT : ""
```

## How it changes

- updates: **po_only**
- deletes: **deleted_by_app**
- change log: **unknown**
- evidence: 1 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base` | read |  |  |
| component | `org.adempiere.ui.zk` | read |  |  |

## Schema history

42 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-05-29T13:32 | iD11 | `modify_column` | Record_ID | IDEMPIERE-5567 |
| 2023-05-29T13:32 | iD11 | `modify_column` | Record_ID | IDEMPIERE-5567 |
| 2023-05-29T13:32 | iD11 | `create_index` |  | IDEMPIERE-5567 |
| 2023-05-29T13:32 | iD11 | `create_index` |  | IDEMPIERE-5567 |
| 2023-05-29T13:32 | iD11 | `add_column` | Record_UU | IDEMPIERE-5567 |
| 2023-05-29T13:32 | iD11 | `modify_column` | Record_ID | IDEMPIERE-5567 |
| 2023-05-29T13:32 | iD11 | `modify_column` | Record_ID | IDEMPIERE-5567 |
| 2023-05-29T13:32 | iD11 | `add_column` | Record_UU | IDEMPIERE-5567 |
| 2022-05-13T11:18 | iD10 | `create_index` |  | IDEMPIERE-5259 |
| 2022-05-13T11:18 | iD10 | `add_column` | Record_ID | IDEMPIERE-5259 |
| 2022-05-13T11:18 | iD10 | `add_column` | AD_Table_ID | IDEMPIERE-5259 |
| 2022-05-13T11:18 | iD10 | `add_column` | AD_LabelAssignment_UU | IDEMPIERE-5259 |
| 2022-05-13T11:18 | iD10 | `add_column` | IsActive | IDEMPIERE-5259 |
| 2022-05-13T11:18 | iD10 | `add_column` | IsActive | IDEMPIERE-5259 |
| 2022-05-13T11:18 | iD10 | `add_constraint` |  | IDEMPIERE-5259 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.ad_labelassignment.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
