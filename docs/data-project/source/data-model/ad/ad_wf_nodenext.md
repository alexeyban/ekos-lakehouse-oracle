---
title: "AD_WF_NODENEXT"
order: 241
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.0a35ca
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# AD_WF_NODENEXT

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_WF_NodeNext`, access level 6 - System - Client.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `ad_wf_nodenext_id` | numeric(10,0) | PK | yes | Node Transition |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `ad_wf_node_id` | numeric(10,0) |  | yes | Node | [AD_WF_NODE](../../../source/data-model/ad/ad_wf_node.md) |  |  |
| `ad_wf_next_id` | numeric(10,0) |  | yes | Next Node | [AD_WF_NODE](../../../source/data-model/ad/ad_wf_node.md) |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `seqno` | numeric(10,0) |  | yes | Sequence |  |  |  |
| `entitytype` | character varying(40) |  | yes | Entity Type |  |  |  |
| `transitioncode` | character varying(2000) |  |  | Transition Code |  |  |  |
| `isstduserworkflow` | character(1) |  | yes | Std User Workflow |  |  |  |
| `ad_wf_nodenext_uu` | character varying(36) |  |  | AD_WF_NodeNext_UU |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `ad_wf_nodenext.ad_wf_nodenext_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | ad_wf_nodenext.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [AD_ENTITYTYPE](../../../source/data-model/ad/ad_entitytype.md) | ad_wf_nodenext.entitytype → ad_entitytype.entitytype | NO ACTION |
| [AD_ORG](../../../source/data-model/ad/ad_org.md) | ad_wf_nodenext.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [AD_WF_NODE](../../../source/data-model/ad/ad_wf_node.md) | ad_wf_nodenext.ad_wf_node_id → ad_wf_node.ad_wf_node_id | CASCADE |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [AD_WF_NEXTCONDITION](../../../source/data-model/ad/ad_wf_nextcondition.md) | ad_wf_nextcondition.ad_wf_nodenext_id → ad_wf_nodenext.ad_wf_nodenext_id | CASCADE |

```mermaid
erDiagram
  AD_CLIENT ||--o{ AD_WF_NODENEXT : ""
  AD_ENTITYTYPE ||--o{ AD_WF_NODENEXT : ""
  AD_ORG ||--o{ AD_WF_NODENEXT : ""
  AD_WF_NODE ||--o{ AD_WF_NODENEXT : ""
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

22 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | ENTITYTYPE | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | TRANSITIONCODE | IDEMPIERE-3862 |

## Notes

<!-- ekos:manual id="table.ad_wf_nodenext.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
