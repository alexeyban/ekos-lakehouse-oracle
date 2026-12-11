---
title: "AD_TABLEINDEX"
order: 181
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.5e977d
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# AD_TABLEINDEX

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_TableIndex`, access level 4 - System.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `ad_table_id` | numeric(10,0) |  | yes | Table | [AD_TABLE](../../../source/data-model/ad/ad_table.md) |  |  |
| `ad_tableindex_id` | numeric(10,0) | PK | yes | Table Index |  |  |  |
| `ad_tableindex_uu` | character varying(36) |  |  | AD_TableIndex_UU |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `entitytype` | character varying(40) |  | yes | Entity Type |  |  |  |
| `help` | character varying(2000) |  |  | Comment/Help |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `iscreateconstraint` | character(1) |  | yes | Create Constraint |  |  |  |
| `isunique` | character(1) |  | yes | Unique |  |  |  |
| `name` | character varying(63) |  | yes | Name |  |  |  |
| `processing` | character(1) |  |  | Process Now |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `ad_message_id` | numeric(10,0) |  |  | Message | [AD_MESSAGE](../../../source/data-model/ad/ad_message.md) |  |  |
| `tableindexdrop` | character(1) |  |  | Drop table index |  |  |  |
| `iskey` | character(1) |  | yes | Key column |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `ad_tableindex.ad_tableindex_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_tableindex.ad_tableindex_iscreateconstraint_check` | `iscreateconstraint = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_tableindex.ad_tableindex_iskey_check` | `iskey = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_tableindex.ad_tableindex_isunique_check` | `isunique = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_ENTITYTYPE](../../../source/data-model/ad/ad_entitytype.md) | ad_tableindex.entitytype → ad_entitytype.entitytype | NO ACTION |
| [AD_MESSAGE](../../../source/data-model/ad/ad_message.md) | ad_tableindex.ad_message_id → ad_message.ad_message_id | NO ACTION |
| [AD_TABLE](../../../source/data-model/ad/ad_table.md) | ad_tableindex.ad_table_id → ad_table.ad_table_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [AD_INDEXCOLUMN](../../../source/data-model/ad/ad_indexcolumn.md) | ad_indexcolumn.ad_tableindex_id → ad_tableindex.ad_tableindex_id | NO ACTION |

```mermaid
erDiagram
  AD_ENTITYTYPE ||--o{ AD_TABLEINDEX : ""
  AD_MESSAGE ||--o{ AD_TABLEINDEX : ""
  AD_TABLE ||--o{ AD_TABLEINDEX : ""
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
| component | `org.adempiere.pipo.handlers` | read |  |  |

## Schema history

46 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2024-04-03T12:26 | iD11 | `modify_column` | Name | IDEMPIERE-6064 |
| 2024-04-03T12:26 | iD11 | `create_index` |  | IDEMPIERE-6064 |
| 2024-04-03T12:26 | iD11 | `modify_column` | Name | IDEMPIERE-6064 |
| 2022-03-16T13:42 | i9 | `create_index` |  | IDEMPIERE-5221 |
| 2022-03-16T13:42 | i9 | `modify_column` | Name | IDEMPIERE-5221 |
| 2022-03-16T13:42 | i9 | `modify_column` | Name | IDEMPIERE-5221 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | AD_TABLEINDEX_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_4_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_2_tmp | IDEMPIERE-3862 |

## Notes

<!-- ekos:manual id="table.ad_tableindex.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
