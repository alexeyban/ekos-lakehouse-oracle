---
title: "AD_SEARCHDEFINITION"
order: 164
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.899984
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# AD_SEARCHDEFINITION

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_SearchDefinition`, access level 4 - System.

## Columns

23 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation.; default `NULL::numeric` |
| `ad_column_id` | Column | numeric(10,0) | → [AD_COLUMN](../../../source/data-model/ad/ad_column.md) |  |  | Column in the table |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant; default `NULL::numeric` |
| `ad_searchdefinition_id` | Search Definition | numeric(10,0) | PK | yes |  | Search Definition |
| `ad_table_id` | Table | numeric(10,0) | → [AD_TABLE](../../../source/data-model/ad/ad_table.md) | yes |  | Database Table information |
| `ad_window_id` | Window | numeric(10,0) | → [AD_WINDOW](../../../source/data-model/ad/ad_window.md) | yes |  | Data entry or display window |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `statement_timestamp()` |
| `createdby` | Created By | numeric(10,0) |  |  |  | User who created this records |
| `datatype` | Data Type | character varying(1) |  | yes |  | Type of data |
| `description` | Description | character varying(255) |  |  |  | Optional short description of the record |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `name` | Name | character varying(60) |  |  |  | Alphanumeric identifier of the entity |
| `query` | Query | character varying(2000) |  |  |  | SQL |
| `searchtype` | Search Type | character varying(1) |  | yes | `Q` Query, `T` Table | Which kind of search is used (Query or Table) |
| `transactioncode` | Transaction Code | character varying(8) |  |  |  | The transaction code represents the search definition |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `statement_timestamp()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `po_window_id` | PO Window | numeric(10,0) | → [AD_WINDOW](../../../source/data-model/ad/ad_window.md) (code) |  |  | Purchase Order Window |
| `isdefault` | Default | character(1) |  | yes | `Y` yes, `N` no | Default value; default `'N'::bpchar` |
| `ad_searchdefinition_uu` | AD_SearchDefinition_UU | character varying(36) |  |  |  | AD_SearchDefinition_UU; default `NULL::character varying` |
| `entitytype` | Entity Type | character varying(40) | → [AD_ENTITYTYPE](../../../source/data-model/ad/ad_entitytype.md) | yes |  | Dictionary Entity Type; Determines ownership and synchronization; default `'U'::character varying` |
| `ad_message_id` | Message | numeric(10,0) | → [AD_MESSAGE](../../../source/data-model/ad/ad_message.md) |  |  | System Message; default `NULL::numeric` |
| `ad_style_id` | Style | numeric(10,0) | → [AD_STYLE](../../../source/data-model/ad/ad_style.md) |  |  | CSS style for field and label; default `NULL::numeric` |

## Check constraints

| name | expression |
|---|---|
| `ad_searchdefinition.ad_searchdefinition_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_searchdefinition.ad_searchdefinition_isdefault_check` | `isdefault = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

on delete: NO ACTION (all 6 rows).

| table | columns |
|---|---|
| [AD_COLUMN](../../../source/data-model/ad/ad_column.md) | ad_searchdefinition.ad_column_id → ad_column.ad_column_id |
| [AD_ENTITYTYPE](../../../source/data-model/ad/ad_entitytype.md) | ad_searchdefinition.entitytype → ad_entitytype.entitytype |
| [AD_MESSAGE](../../../source/data-model/ad/ad_message.md) | ad_searchdefinition.ad_message_id → ad_message.ad_message_id |
| [AD_STYLE](../../../source/data-model/ad/ad_style.md) | ad_searchdefinition.ad_style_id → ad_style.ad_style_id |
| [AD_TABLE](../../../source/data-model/ad/ad_table.md) | ad_searchdefinition.ad_table_id → ad_table.ad_table_id |
| [AD_WINDOW](../../../source/data-model/ad/ad_window.md) | ad_searchdefinition.ad_window_id → ad_window.ad_window_id |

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

## Codes

The values the application's code names for 1 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `SEARCHTYPE` | `Q` | Query |
| `SEARCHTYPE` | `T` | Table |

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

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.ad_searchdefinition.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
