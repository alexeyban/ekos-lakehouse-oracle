---
title: "AD_SEARCHDEFINITION"
order: 164
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.a651d6
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# AD_SEARCHDEFINITION

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_SearchDefinition`, access level 4 - System.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_column_id` | numeric(10,0) |  |  | Column | [AD_COLUMN](../../../source/data-model/ad/ad_column.md) |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `ad_searchdefinition_id` | numeric(10,0) | PK | yes | Search Definition |  |  |  |
| `ad_table_id` | numeric(10,0) |  | yes | Table | [AD_TABLE](../../../source/data-model/ad/ad_table.md) |  |  |
| `ad_window_id` | numeric(10,0) |  | yes | Window | [AD_WINDOW](../../../source/data-model/ad/ad_window.md) |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  |  | Created By |  |  |  |
| `datatype` | character varying(1) |  | yes | Data Type |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `name` | character varying(60) |  |  | Name |  |  |  |
| `query` | character varying(2000) |  |  | Query |  |  |  |
| `searchtype` | character varying(1) |  | yes | Search Type |  |  |  |
| `transactioncode` | character varying(8) |  |  | Transaction Code |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `po_window_id` | numeric(10,0) |  |  | PO Window | [AD_WINDOW](../../../source/data-model/ad/ad_window.md) |  |  |
| `isdefault` | character(1) |  | yes | Default |  |  |  |
| `ad_searchdefinition_uu` | character varying(36) |  |  | AD_SearchDefinition_UU |  |  |  |
| `entitytype` | character varying(40) |  | yes | Entity Type |  |  |  |
| `ad_message_id` | numeric(10,0) |  |  | Message | [AD_MESSAGE](../../../source/data-model/ad/ad_message.md) |  |  |
| `ad_style_id` | numeric(10,0) |  |  | Style | [AD_STYLE](../../../source/data-model/ad/ad_style.md) |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `ad_searchdefinition.ad_searchdefinition_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_searchdefinition.ad_searchdefinition_isdefault_check` | `isdefault = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_COLUMN](../../../source/data-model/ad/ad_column.md) | ad_searchdefinition.ad_column_id → ad_column.ad_column_id | NO ACTION |
| [AD_ENTITYTYPE](../../../source/data-model/ad/ad_entitytype.md) | ad_searchdefinition.entitytype → ad_entitytype.entitytype | NO ACTION |
| [AD_MESSAGE](../../../source/data-model/ad/ad_message.md) | ad_searchdefinition.ad_message_id → ad_message.ad_message_id | NO ACTION |
| [AD_STYLE](../../../source/data-model/ad/ad_style.md) | ad_searchdefinition.ad_style_id → ad_style.ad_style_id | NO ACTION |
| [AD_TABLE](../../../source/data-model/ad/ad_table.md) | ad_searchdefinition.ad_table_id → ad_table.ad_table_id | NO ACTION |
| [AD_WINDOW](../../../source/data-model/ad/ad_window.md) | ad_searchdefinition.ad_window_id → ad_window.ad_window_id | NO ACTION |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  AD_COLUMN ||--o{ AD_SEARCHDEFINITION : ""
  AD_ENTITYTYPE ||--o{ AD_SEARCHDEFINITION : ""
  AD_MESSAGE ||--o{ AD_SEARCHDEFINITION : ""
  AD_STYLE ||--o{ AD_SEARCHDEFINITION : ""
  AD_TABLE ||--o{ AD_SEARCHDEFINITION : ""
  AD_WINDOW ||--o{ AD_SEARCHDEFINITION : ""
```

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base` | read |  |  |
| component | `org.adempiere.ui.zk` | read |  |  |

## Schema history

62 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2026-01-08T14:11 | iD13 | `modify_column` | SearchType | IDEMPIERE-6810 |
| 2026-01-08T14:11 | iD13 | `modify_column` | SearchType | IDEMPIERE-6810 |
| 2024-11-08T16:38 | iD12 | `add_constraint` |  | IDEMPIERE-6253 |
| 2024-11-08T16:38 | iD12 | `add_column` | AD_Style_ID | IDEMPIERE-6253 |
| 2024-11-08T16:38 | iD12 | `add_column` | AD_Style_ID | IDEMPIERE-6253 |
| 2024-11-08T16:38 | iD12 | `add_constraint` |  | IDEMPIERE-6253 |
| 2024-11-07T15:01 | iD12 | `add_column` | AD_Message_ID | IDEMPIERE-6253 |
| 2024-11-07T15:01 | iD12 | `add_constraint` |  | IDEMPIERE-6253 |
| 2024-11-07T15:01 | iD12 | `add_column` | AD_Message_ID | IDEMPIERE-6253 |
| 2024-11-07T15:01 | iD12 | `add_constraint` |  | IDEMPIERE-6253 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |

## Notes

<!-- ekos:manual id="table.ad_searchdefinition.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
