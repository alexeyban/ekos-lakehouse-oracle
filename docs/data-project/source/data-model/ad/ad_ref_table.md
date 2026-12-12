---
title: "AD_REF_TABLE"
order: 142
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.2d99c0
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# AD_REF_TABLE

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_Ref_Table`, access level 4 - System.

## Columns

18 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `ad_reference_id` | Reference | numeric(10,0) | PK → [AD_REFERENCE](../../../source/data-model/ad/ad_reference.md) | yes |  | System Reference and Validation |
| `ad_client_id` | Tenant | numeric(10,0) | → [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) | → [AD_ORG](../../../source/data-model/ad/ad_org.md) | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `ad_table_id` | Table | numeric(10,0) | → [AD_TABLE](../../../source/data-model/ad/ad_table.md) | yes |  | Database Table information |
| `ad_key` | Key column | numeric(10,0) |  | yes |  | Unique identifier of a record |
| `ad_display` | Display column | numeric(10,0) | → [AD_COLUMN](../../../source/data-model/ad/ad_column.md) | yes |  | Column that will display |
| `isvaluedisplayed` | Display Value | character(1) |  | yes | `Y` yes, `N` no | Displays Value column with the Display column; default `'N'::bpchar` |
| `whereclause` | Sql WHERE | character varying(2000) |  |  |  | Fully qualified SQL WHERE clause |
| `orderbyclause` | Sql ORDER BY | character varying(2000) |  |  |  | Fully qualified ORDER BY clause |
| `entitytype` | Entity Type | character varying(40) | → [AD_ENTITYTYPE](../../../source/data-model/ad/ad_entitytype.md) | yes |  | Dictionary Entity Type; Determines ownership and synchronization; default `'D'::character varying` |
| `ad_window_id` | Window | numeric(10,0) | → [AD_WINDOW](../../../source/data-model/ad/ad_window.md) |  |  | Data entry or display window |
| `ad_ref_table_uu` | AD_Ref_Table_UU | character varying(36) |  |  |  | AD_Ref_Table_UU; default `NULL::character varying` |
| `ad_infowindow_id` | Info Window | numeric(10,0) | → [AD_INFOWINDOW](../../../source/data-model/ad/ad_infowindow.md) |  |  | Info and search/select Window; default `NULL::numeric` |

## Check constraints

| name | expression |
|---|---|
| `ad_ref_table.ad_ref_table_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_ref_table.ad_ref_table_isvaluedisplayed_check` | `isvaluedisplayed = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | ad_ref_table.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [AD_COLUMN](../../../source/data-model/ad/ad_column.md) | ad_ref_table.ad_display → ad_column.ad_column_id | NO ACTION |
| [AD_ENTITYTYPE](../../../source/data-model/ad/ad_entitytype.md) | ad_ref_table.entitytype → ad_entitytype.entitytype | NO ACTION |
| [AD_INFOWINDOW](../../../source/data-model/ad/ad_infowindow.md) | ad_ref_table.ad_infowindow_id → ad_infowindow.ad_infowindow_id | NO ACTION |
| [AD_ORG](../../../source/data-model/ad/ad_org.md) | ad_ref_table.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [AD_REFERENCE](../../../source/data-model/ad/ad_reference.md) | ad_ref_table.ad_reference_id → ad_reference.ad_reference_id | CASCADE |
| [AD_TABLE](../../../source/data-model/ad/ad_table.md) | ad_ref_table.ad_table_id → ad_table.ad_table_id | NO ACTION |
| [AD_WINDOW](../../../source/data-model/ad/ad_window.md) | ad_ref_table.ad_window_id → ad_window.ad_window_id | NO ACTION |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  AD_CLIENT ||--o{ AD_REF_TABLE : ""
  AD_COLUMN ||--o{ AD_REF_TABLE : ""
  AD_ENTITYTYPE ||--o{ AD_REF_TABLE : ""
  AD_INFOWINDOW ||--o{ AD_REF_TABLE : ""
  AD_ORG ||--o{ AD_REF_TABLE : ""
  AD_REFERENCE ||--o{ AD_REF_TABLE : ""
  AD_TABLE ||--o{ AD_REF_TABLE : ""
  AD_WINDOW ||--o{ AD_REF_TABLE : ""
```

## How it changes

- updates: **po_only**
- deletes: **deleted_by_cascade**
- change log: **unknown**
- evidence: 1 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared |
|---|---|---|
| component | `org.adempiere.base` | read |
| component | `org.adempiere.ui` | read |
| component | `org.idempiere.webservices` | read |

## Schema history

36 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2024-06-06T06:55 | iD13 | `add_column` | IsDisplayIdentifier | IDEMPIERE-6163 |
| 2024-06-06T06:55 | iD13 | `add_column` | DisplaySQL | IDEMPIERE-6163 |
| 2024-06-06T06:55 | iD13 | `add_column` | IsDisplayIdentifier | IDEMPIERE-6163 |
| 2024-06-06T06:55 | iD13 | `add_column` | DisplaySQL | IDEMPIERE-6163 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `model_column_missing` | `columns.DisplaySQL` | unexplained |
| `model_column_missing` | `columns.IsDisplayIdentifier` | unexplained |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.ad_ref_table.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
