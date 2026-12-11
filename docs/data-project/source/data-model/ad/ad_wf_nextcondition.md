---
title: "AD_WF_NEXTCONDITION"
order: 239
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.90c5b4
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# AD_WF_NEXTCONDITION

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_WF_NextCondition`, access level 6 - System - Client.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `ad_wf_nextcondition_id` | numeric(10,0) | PK | yes | Transition Condition |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `ad_wf_nodenext_id` | numeric(10,0) |  | yes | Node Transition | [AD_WF_NODENEXT](../../../source/data-model/ad/ad_wf_nodenext.md) |  |  |
| `seqno` | numeric(10,0) |  | yes | Sequence |  |  |  |
| `entitytype` | character varying(40) |  | yes | Entity Type |  |  |  |
| `andor` | character(1) |  | yes | And/Or |  |  |  |
| `ad_column_id` | numeric(10,0) |  |  | Column | [AD_COLUMN](../../../source/data-model/ad/ad_column.md) |  |  |
| `operation` | character(2) |  | yes | Operation |  |  |  |
| `value` | character varying(40) |  | yes | Search Key |  |  |  |
| `value2` | character varying(40) |  |  | Value To |  |  |  |
| `ad_wf_nextcondition_uu` | character varying(36) |  |  | AD_WF_NextCondition_UU |  |  |  |
| `sqlstatement` | character varying(4000) |  |  | SQL Expression/Statement |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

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

## Notes

<!-- ekos:manual id="table.ad_wf_nextcondition.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
