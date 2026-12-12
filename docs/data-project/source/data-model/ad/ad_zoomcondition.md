---
title: "AD_ZOOMCONDITION"
order: 260
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.f6312f
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# AD_ZOOMCONDITION

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_ZoomCondition`, access level 6 - System - Client.

## Columns

17 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | notes |
|---|---|---|---|---|---|
| `ad_client_id` | Tenant | numeric(10,0) |  | yes | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes | Organizational entity within tenant |
| `ad_table_id` | Table | numeric(10,0) | → [AD_TABLE](../../../source/data-model/ad/ad_table.md) | yes | Database Table information |
| `ad_window_id` | Window | numeric(10,0) | → [AD_WINDOW](../../../source/data-model/ad/ad_window.md) |  | Data entry or display window; default `NULL::numeric` |
| `ad_zoomcondition_id` | Zoom condition | numeric(10,0) | PK | yes | Zoom condition |
| `created` | Created | timestamp without time zone |  | yes | Date this record was created; default `statement_timestamp()` |
| `createdby` | Created By | numeric(10,0) |  | yes | User who created this records |
| `description` | Description | character varying(255) |  |  | Optional short description of the record; default `NULL::character varying` |
| `isactive` | Active | character(1) |  | yes | The record is active in the system; default `'Y'::bpchar` |
| `updated` | Updated | timestamp without time zone |  | yes | Date this record was updated; default `statement_timestamp()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes | User who updated this records |
| `seqno` | Sequence | numeric(10,0) |  |  | Method of ordering records; lowest number comes first; default `NULL::numeric` |
| `whereclause` | Sql WHERE | character varying(2000) |  |  | Fully qualified SQL WHERE clause |
| `name` | Name | character varying(60) |  | yes | Alphanumeric identifier of the entity |
| `ad_zoomcondition_uu` | AD_ZoomCondition_UU | character varying(36) |  |  | AD_ZoomCondition_UU; default `NULL::character varying` |
| `zoomlogic` | Zoom Logic | character varying(2000) |  |  | the result determines if the zoom condition is applied; default `NULL::character varying` |
| `entitytype` | Entity Type | character varying(40) | → [AD_ENTITYTYPE](../../../source/data-model/ad/ad_entitytype.md) | yes | Dictionary Entity Type; Determines ownership and synchronization; default `'U'::character varying` |

values is given for 1 of 17 rows only: `isactive` (`Y` yes, `N` no).

## Check constraints

| name | expression |
|---|---|
| `ad_zoomcondition.ad_zoomcondition_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_ENTITYTYPE](../../../source/data-model/ad/ad_entitytype.md) | ad_zoomcondition.entitytype → ad_entitytype.entitytype | NO ACTION |
| [AD_TABLE](../../../source/data-model/ad/ad_table.md) | ad_zoomcondition.ad_table_id → ad_table.ad_table_id | NO ACTION |
| [AD_WINDOW](../../../source/data-model/ad/ad_window.md) | ad_zoomcondition.ad_window_id → ad_window.ad_window_id | NO ACTION |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  AD_ENTITYTYPE ||--o{ AD_ZOOMCONDITION : ""
  AD_TABLE ||--o{ AD_ZOOMCONDITION : ""
  AD_WINDOW ||--o{ AD_ZOOMCONDITION : ""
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

## Schema history

56 change(s); the latest:

release: i7.1z (all 15 rows).

tickets: IDEMPIERE-3862 (all 15 rows).

| applied | operation | column |
|---|---|---|
| 2020-08-04T01:00 | `add_column` | tmp_col_3_tmp |
| 2020-08-04T01:00 | `drop_column` | tmp_col_5_tmp |
| 2020-08-04T01:00 | `modify_column` | NAME |
| 2020-08-04T01:00 | `modify_column` | AD_ZOOMCONDITION_UU |
| 2020-08-04T01:00 | `modify_column` | DESCRIPTION |
| 2020-08-04T01:00 | `drop_column` | tmp_col_3_tmp |
| 2020-08-04T01:00 | `modify_column` | WHERECLAUSE |
| 2020-08-04T01:00 | `drop_column` | tmp_col_2_tmp |
| 2020-08-04T01:00 | `drop_column` | tmp_col_4_tmp |
| 2020-08-04T01:00 | `drop_column` | tmp_col_1_tmp |
| 2020-08-04T01:00 | `modify_column` | ENTITYTYPE |
| 2020-08-04T01:00 | `modify_column` | NAME |
| 2020-08-04T01:00 | `modify_column` | NAME |
| 2020-08-04T01:00 | `modify_column` | ZOOMLOGIC |
| 2020-08-04T01:00 | `add_column` | tmp_col_4_tmp |

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `mandatory_but_nullable` | `columns.AD_Window_ID.nullable` | unexplained |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.ad_zoomcondition.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
