---
title: "AD_TABLEPARTITION"
order: 182
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.210de1
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# AD_TABLEPARTITION

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_TablePartition`, access level 4 - System.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `ad_client_id` | numeric(10,0) |  |  | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  |  | Organization |  |  |  |
| `ad_table_id` | numeric(10,0) |  | yes | Table | [AD_TABLE](../../../source/data-model/ad/ad_table.md) |  |  |
| `ad_tablepartition_id` | numeric(10,0) | PK | yes | Table Partition |  |  |  |
| `ad_tablepartition_uu` | character varying(36) |  |  | AD_TablePartition_UU |  |  |  |
| `created` | timestamp without time zone |  |  | Created |  |  |  |
| `createdby` | numeric(10,0) |  |  | Created By |  |  |  |
| `expressionpartition` | character varying(250) |  | yes | Expression |  |  |  |
| `isactive` | character(1) |  |  | Active |  |  |  |
| `name` | character varying(63) |  | yes | Name |  |  |  |
| `updated` | timestamp without time zone |  |  | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  |  | Updated By |  |  |  |
| `ad_column_id` | numeric(10,0) |  | yes | Column | [AD_COLUMN](../../../source/data-model/ad/ad_column.md) |  |  |
| `ispartitionattached` | character(1) |  | yes | Attached |  |  |  |
| `processing` | character(1) |  |  | Process Now |  |  |  |
| `parent_tablepartition_id` | numeric(10,0) |  |  | Parent Partition | [AD_TABLEPARTITION](../../../source/data-model/ad/ad_tablepartition.md) |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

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

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.compiere.db.oracle.provider` | read, delete |  |  |
| component | `org.adempiere.base` | read |  |  |
| component | `org.compiere.db.postgresql.provider` | read |  |  |

## Schema history

18 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2024-04-03T12:26 | iD11 | `modify_column` | Name | IDEMPIERE-6064 |
| 2024-04-03T12:26 | iD11 | `modify_column` | Name | IDEMPIERE-6064 |
| 2023-12-27T14:20 | iD11 | `add_column` | Processing | IDEMPIERE-5963 |
| 2023-12-27T14:20 | iD11 | `add_column` | Parent_TablePartition_ID | IDEMPIERE-5963 |
| 2023-12-27T14:20 | iD11 | `add_column` | IsPartitionAttached | IDEMPIERE-5963 |
| 2023-12-27T14:20 | iD11 | `add_constraint` |  | IDEMPIERE-5963 |
| 2023-12-26T10:50 | iD11 | `add_constraint` |  | IDEMPIERE-5963 |
| 2023-12-26T10:50 | iD11 | `add_column` | IsPartitionAttached | IDEMPIERE-5963 |
| 2023-12-26T10:50 | iD11 | `add_column` | Processing | IDEMPIERE-5963 |
| 2023-12-26T10:50 | iD11 | `add_column` | Parent_TablePartition_ID | IDEMPIERE-5963 |
| 2023-12-20T11:02 | iD11 | `add_constraint` |  | IDEMPIERE-5943 |
| 2023-12-20T11:02 | iD11 | `add_constraint` |  | IDEMPIERE-5943 |
| 2023-12-20T11:02 | iD11 | `add_column` | AD_Column_ID | IDEMPIERE-5943 |
| 2023-12-20T11:02 | iD11 | `add_column` | AD_Column_ID | IDEMPIERE-5943 |
| 2023-12-04T15:49 | iD11 | `create_table` |  | IDEMPIERE-5943 |

## Notes

<!-- ekos:manual id="table.ad_tablepartition.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
