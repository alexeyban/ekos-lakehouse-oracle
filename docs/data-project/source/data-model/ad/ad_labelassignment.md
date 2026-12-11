---
title: "AD_LABELASSIGNMENT"
order: 72
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.363529
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# AD_LABELASSIGNMENT

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_LabelAssignment`, access level 6 - System - Client.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `ad_labelassignment_id` | numeric(10,0) | PK | yes | Label Assignment |  |  |  |
| `ad_labelassignment_uu` | character varying(36) |  |  | Label Assignment |  |  |  |
| `ad_client_id` | numeric(10,0) |  |  | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  |  | Organization |  |  |  |
| `created` | timestamp without time zone |  |  | Created |  |  |  |
| `createdby` | numeric(10,0) |  |  | Created By |  |  |  |
| `updated` | timestamp without time zone |  |  | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  |  | Updated By |  |  |  |
| `isactive` | character(1) |  |  | Active |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `ad_label_id` | numeric(10,0) |  | yes | Label | [AD_LABEL](../../../source/data-model/ad/ad_label.md) |  |  |
| `ad_table_id` | numeric(10,0) |  | yes | Table | [AD_TABLE](../../../source/data-model/ad/ad_table.md) |  |  |
| `record_id` | numeric(10,0) |  |  | Record ID |  |  |  |
| `record_uu` | character varying(36) |  |  | Record UUID |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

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

## Notes

<!-- ekos:manual id="table.ad_labelassignment.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
