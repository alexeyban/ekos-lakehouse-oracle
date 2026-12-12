---
title: "AD_TABLEPARTITION"
order: 182
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.42d10c
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# AD_TABLEPARTITION

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_TablePartition`, access level 4 - System.

## Columns

16 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `ad_client_id` | Tenant | numeric(10,0) |  |  |  | Tenant for this installation.; default `NULL::numeric` |
| `ad_org_id` | Organization | numeric(10,0) |  |  |  | Organizational entity within tenant; default `NULL::numeric` |
| `ad_table_id` | Table | numeric(10,0) | → [AD_TABLE](../../../source/data-model/ad/ad_table.md) | yes |  | Database Table information |
| `ad_tablepartition_id` | Table Partition | numeric(10,0) | PK | yes |  | Database Table Partition information; default `NULL::numeric` |
| `ad_tablepartition_uu` | AD_TablePartition_UU | character varying(36) |  |  |  | AD_TablePartition_UU; default `NULL::character varying` |
| `created` | Created | timestamp without time zone |  |  |  | Date this record was created; default `statement_timestamp()` |
| `createdby` | Created By | numeric(10,0) |  |  |  | User who created this records; default `NULL::numeric` |
| `expressionpartition` | Expression | character varying(250) |  | yes |  | SQL clause for partition |
| `isactive` | Active | character(1) |  |  | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `name` | Name | character varying(63) |  | yes |  | Alphanumeric identifier of the entity |
| `updated` | Updated | timestamp without time zone |  |  |  | Date this record was updated; default `statement_timestamp()` |
| `updatedby` | Updated By | numeric(10,0) |  |  |  | User who updated this records; default `NULL::numeric` |
| `ad_column_id` | Column | numeric(10,0) | → [AD_COLUMN](../../../source/data-model/ad/ad_column.md) | yes |  | Column in the table |
| `ispartitionattached` | Attached | character(1) |  | yes | `Y` yes, `N` no | Partition attached to table; default `'Y'::bpchar` |
| `processing` | Process Now | character(1) |  |  | `Y` yes, `N` no | Process Now; default `NULL::bpchar` |
| `parent_tablepartition_id` | Parent Partition | numeric(10,0) | → [AD_TABLEPARTITION](../../../source/data-model/ad/ad_tablepartition.md) |  |  | Parent table partition; default `NULL::numeric` |

## Check constraints

| name | expression |
|---|---|
| `ad_tablepartition.ad_tablepartition_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_tablepartition.ad_tablepartition_ispartitionattached_check` | `ispartitionattached = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_COLUMN](../../../source/data-model/ad/ad_column.md) | ad_tablepartition.ad_column_id → ad_column.ad_column_id | NO ACTION |
| [AD_TABLE](../../../source/data-model/ad/ad_table.md) | ad_tablepartition.ad_table_id → ad_table.ad_table_id | NO ACTION |
| [AD_TABLEPARTITION](../../../source/data-model/ad/ad_tablepartition.md) | ad_tablepartition.parent_tablepartition_id → ad_tablepartition.ad_tablepartition_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [AD_TABLEPARTITION](../../../source/data-model/ad/ad_tablepartition.md) | ad_tablepartition.parent_tablepartition_id → ad_tablepartition.ad_tablepartition_id | NO ACTION |

```mermaid
erDiagram
  AD_COLUMN ||--o{ AD_TABLEPARTITION : ""
  AD_TABLE ||--o{ AD_TABLEPARTITION : ""
  AD_TABLEPARTITION ||--o{ AD_TABLEPARTITION : ""
```

## How it changes

- updates: **po_only**
- deletes: **deleted_by_app**
- change log: **unknown**
- evidence: 6 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared |
|---|---|---|
| component | `org.compiere.db.oracle.provider` | read, delete |
| component | `org.adempiere.base` | read |
| component | `org.compiere.db.postgresql.provider` | read |

## Schema history

18 change(s); the latest:

release: iD11 (all 15 rows).

| applied | operation | column | tickets |
|---|---|---|---|
| 2024-04-03T12:26 | `modify_column` | Name | IDEMPIERE-6064 |
| 2024-04-03T12:26 | `modify_column` | Name | IDEMPIERE-6064 |
| 2023-12-27T14:20 | `add_column` | Processing | IDEMPIERE-5963 |
| 2023-12-27T14:20 | `add_column` | Parent_TablePartition_ID | IDEMPIERE-5963 |
| 2023-12-27T14:20 | `add_column` | IsPartitionAttached | IDEMPIERE-5963 |
| 2023-12-27T14:20 | `add_constraint` |  | IDEMPIERE-5963 |
| 2023-12-26T10:50 | `add_constraint` |  | IDEMPIERE-5963 |
| 2023-12-26T10:50 | `add_column` | IsPartitionAttached | IDEMPIERE-5963 |
| 2023-12-26T10:50 | `add_column` | Processing | IDEMPIERE-5963 |
| 2023-12-26T10:50 | `add_column` | Parent_TablePartition_ID | IDEMPIERE-5963 |
| 2023-12-20T11:02 | `add_constraint` |  | IDEMPIERE-5943 |
| 2023-12-20T11:02 | `add_constraint` |  | IDEMPIERE-5943 |
| 2023-12-20T11:02 | `add_column` | AD_Column_ID | IDEMPIERE-5943 |
| 2023-12-20T11:02 | `add_column` | AD_Column_ID | IDEMPIERE-5943 |
| 2023-12-04T15:49 | `create_table` |  | IDEMPIERE-5943 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.ad_tablepartition.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
