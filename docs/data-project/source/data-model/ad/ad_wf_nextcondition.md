---
title: "AD_WF_NEXTCONDITION"
order: 239
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.0cafe4
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# AD_WF_NEXTCONDITION

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_WF_NextCondition`, access level 6 - System - Client.

## Columns

18 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `ad_wf_nextcondition_id` | Transition Condition | numeric(10,0) | PK | yes |  | Workflow Node Transition Condition |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `ad_wf_nodenext_id` | Node Transition | numeric(10,0) | → [AD_WF_NODENEXT](../../../source/data-model/ad/ad_wf_nodenext.md) | yes |  | Workflow Node Transition |
| `seqno` | Sequence | numeric(10,0) |  | yes |  | Method of ordering records; lowest number comes first |
| `entitytype` | Entity Type | character varying(40) | → [AD_ENTITYTYPE](../../../source/data-model/ad/ad_entitytype.md) | yes |  | Dictionary Entity Type; Determines ownership and synchronization; default `'D'::character varying` |
| `andor` | And/Or | character(1) |  | yes | `A` And, `O` Or | Logical operation: AND or OR |
| `ad_column_id` | Column | numeric(10,0) | → [AD_COLUMN](../../../source/data-model/ad/ad_column.md) |  |  | Column in the table |
| `operation` | Operation | character(2) |  | yes | `!=` !=, `<<` &lt;, `<=` &lt;=, [6 more](#codes) | Compare Operation |
| `value` | Search Key | character varying(40) |  | yes |  | Search key for the record in the format required - must be unique |
| `value2` | Value To | character varying(40) |  |  |  | Value To |
| `ad_wf_nextcondition_uu` | AD_WF_NextCondition_UU | character varying(36) |  |  |  | AD_WF_NextCondition_UU; default `NULL::character varying` |
| `sqlstatement` | SQL Expression/Statement | character varying(4000) |  |  |  | SQL Expression/Statement; default `NULL::character varying` |

## Check constraints

| name | expression |
|---|---|
| `ad_wf_nextcondition.ad_wf_nextcondition_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_COLUMN](../../../source/data-model/ad/ad_column.md) | ad_wf_nextcondition.ad_column_id → ad_column.ad_column_id | NO ACTION |
| [AD_ENTITYTYPE](../../../source/data-model/ad/ad_entitytype.md) | ad_wf_nextcondition.entitytype → ad_entitytype.entitytype | NO ACTION |
| [AD_WF_NODENEXT](../../../source/data-model/ad/ad_wf_nodenext.md) | ad_wf_nextcondition.ad_wf_nodenext_id → ad_wf_nodenext.ad_wf_nodenext_id | CASCADE |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  AD_COLUMN ||--o{ AD_WF_NEXTCONDITION : ""
  AD_ENTITYTYPE ||--o{ AD_WF_NEXTCONDITION : ""
  AD_WF_NODENEXT ||--o{ AD_WF_NEXTCONDITION : ""
```

## Codes

The values the application's code names for 2 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `ANDOR` | `A` | And |
| `ANDOR` | `O` | Or |
| `OPERATION` | `!=` | != |
| `OPERATION` | `<<` | &lt; |
| `OPERATION` | `<=` | &lt;= |
| `OPERATION` | `==` | = |
| `OPERATION` | `>=` | &gt;= |
| `OPERATION` | `>>` | &gt; |
| `OPERATION` | `AB` | \|&lt;x&gt;\| |
| `OPERATION` | `SQ` | sql |
| `OPERATION` | `~~` | ~ |

## How it changes

- updates: **raw_sql_skips_updated**
- deletes: **deleted_by_cascade**
- change log: **unknown**
- evidence: 2 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base` | read, update |  |  |
| component | `org.adempiere.pipo.handlers` | read |  |  |

## Schema history

26 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-11-14T14:00 | i8.2z | `add_column` | SQLStatement | IDEMPIERE-4900 |
| 2021-11-14T14:00 | i8.2z | `add_column` | SQLStatement | IDEMPIERE-4900 |
| 2021-11-14T14:00 | i8.2z | `modify_column` | AD_Column_ID | IDEMPIERE-4900 |
| 2021-11-14T14:00 | i8.2z | `modify_column` | AD_Column_ID | IDEMPIERE-4900 |
| 2021-11-14T14:00 | i8.2z | `modify_column` | AD_Column_ID | IDEMPIERE-4900 |
| 2021-11-14T14:00 | i8.2z | `modify_column` | AD_Column_ID | IDEMPIERE-4900 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.ad_wf_nextcondition.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
