---
title: "AD_WF_NODENEXT"
order: 241
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.aba988
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# AD_WF_NODENEXT

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_WF_NodeNext`, access level 6 - System - Client.

## Columns

16 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `ad_wf_nodenext_id` | Node Transition | numeric(10,0) | PK | yes |  | Workflow Node Transition |
| `ad_client_id` | Tenant | numeric(10,0) | → [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) | → [AD_ORG](../../../source/data-model/ad/ad_org.md) | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `ad_wf_node_id` | Node | numeric(10,0) | → [AD_WF_NODE](../../../source/data-model/ad/ad_wf_node.md) | yes |  | Workflow Node (activity), step or process |
| `ad_wf_next_id` | Next Node | numeric(10,0) | → [AD_WF_NODE](../../../source/data-model/ad/ad_wf_node.md) (code) | yes |  | Next Node in workflow |
| `description` | Description | character varying(255) |  |  |  | Optional short description of the record |
| `seqno` | Sequence | numeric(10,0) |  | yes |  | Method of ordering records; lowest number comes first |
| `entitytype` | Entity Type | character varying(40) | → [AD_ENTITYTYPE](../../../source/data-model/ad/ad_entitytype.md) | yes |  | Dictionary Entity Type; Determines ownership and synchronization; default `'D'::character varying` |
| `transitioncode` | Transition Code | character varying(2000) |  |  |  | Code resulting in TRUE of FALSE |
| `isstduserworkflow` | Std User Workflow | character(1) |  | yes | `Y` yes, `N` no | Standard Manual User Approval Workflow; default `'N'::bpchar` |
| `ad_wf_nodenext_uu` | AD_WF_NodeNext_UU | character varying(36) |  |  |  | AD_WF_NodeNext_UU; default `NULL::character varying` |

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

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.ad_wf_nodenext.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
