---
title: "AD_INDEXCOLUMN"
order: 62
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.6b4090
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# AD_INDEXCOLUMN

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_IndexColumn`, access level 4 - System.

## Columns

14 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | notes |
|---|---|---|---|---|---|
| `ad_client_id` | Tenant | numeric(10,0) |  | yes | Tenant for this installation. |
| `ad_column_id` | Column | numeric(10,0) | → [AD_COLUMN](../../../source/data-model/ad/ad_column.md) |  | Column in the table |
| `ad_indexcolumn_id` | Table Index Column | numeric(10,0) | PK | yes | Table Index Column |
| `ad_indexcolumn_uu` | AD_IndexColumn_UU | character varying(36) |  |  | AD_IndexColumn_UU; default `NULL::character varying` |
| `ad_org_id` | Organization | numeric(10,0) |  | yes | Organizational entity within tenant |
| `ad_tableindex_id` | Table Index | numeric(10,0) | → [AD_TABLEINDEX](../../../source/data-model/ad/ad_tableindex.md) | yes | Table Index |
| `columnsql` | Column SQL | character varying(255) |  |  | Virtual Column (r/o); default `NULL::character varying` |
| `created` | Created | timestamp without time zone |  | yes | Date this record was created; default `statement_timestamp()` |
| `createdby` | Created By | numeric(10,0) |  | yes | User who created this records |
| `entitytype` | Entity Type | character varying(40) | → [AD_ENTITYTYPE](../../../source/data-model/ad/ad_entitytype.md) | yes | Dictionary Entity Type; Determines ownership and synchronization; default `'U'::character varying` |
| `isactive` | Active | character(1) |  | yes | The record is active in the system |
| `seqno` | Sequence | numeric(10,0) |  |  | Method of ordering records; lowest number comes first; default `NULL::numeric` |
| `updated` | Updated | timestamp without time zone |  | yes | Date this record was updated; default `statement_timestamp()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes | User who updated this records |

values is given for 1 of 14 rows only: `isactive` (`Y` yes, `N` no).

## Check constraints

| name | expression |
|---|---|
| `ad_indexcolumn.ad_indexcolumn_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_COLUMN](../../../source/data-model/ad/ad_column.md) | ad_indexcolumn.ad_column_id → ad_column.ad_column_id | NO ACTION |
| [AD_ENTITYTYPE](../../../source/data-model/ad/ad_entitytype.md) | ad_indexcolumn.entitytype → ad_entitytype.entitytype | NO ACTION |
| [AD_TABLEINDEX](../../../source/data-model/ad/ad_tableindex.md) | ad_indexcolumn.ad_tableindex_id → ad_tableindex.ad_tableindex_id | NO ACTION |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  AD_COLUMN ||--o{ AD_INDEXCOLUMN : ""
  AD_ENTITYTYPE ||--o{ AD_INDEXCOLUMN : ""
  AD_TABLEINDEX ||--o{ AD_INDEXCOLUMN : ""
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

27 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | COLUMNSQL | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | ENTITYTYPE | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | AD_INDEXCOLUMN_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2014-05-02T10:09 | i2.0 | `modify_column` | created | IDEMPIERE-709 |
| 2014-05-02T10:09 | i2.0 | `modify_column` | updated | IDEMPIERE-709 |
| 2014-04-17T15:00 | i2.0 | `modify_column` | created | IDEMPIERE-709 |
| 2014-04-17T15:00 | i2.0 | `modify_column` | updated | IDEMPIERE-709 |
| 2014-04-17T15:00 | i2.0 | `modify_column` | created | IDEMPIERE-709 |
| 2014-04-17T15:00 | i2.0 | `modify_column` | created | IDEMPIERE-709 |
| 2014-04-17T15:00 | i2.0 | `modify_column` | updated | IDEMPIERE-709 |
| 2014-04-17T15:00 | i2.0 | `modify_column` | updated | IDEMPIERE-709 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.ad_indexcolumn.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
