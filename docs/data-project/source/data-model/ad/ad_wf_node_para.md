---
title: "AD_WF_NODE_PARA"
order: 242
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.8c77aa
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# AD_WF_NODE_PARA

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_WF_Node_Para`, access level 6 - System - Client.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `ad_wf_node_para_id` | numeric(10,0) | PK | yes | Workflow Node Parameter |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `ad_wf_node_id` | numeric(10,0) |  | yes | Node | [AD_WF_NODE](../../../source/data-model/ad/ad_wf_node.md) |  |  |
| `attributename` | character varying(60) |  |  | Attribute Name |  |  |  |
| `ad_process_para_id` | numeric(10,0) |  |  | Process Parameter | [AD_PROCESS_PARA](../../../source/data-model/ad/ad_process_para.md) |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `attributevalue` | character varying(60) |  |  | Attribute Value |  |  |  |
| `entitytype` | character varying(40) |  | yes | Entity Type |  |  |  |
| `ad_wf_node_para_uu` | character varying(36) |  |  | AD_WF_Node_Para_UU |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `ad_wf_node_para.ad_wf_node_para_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_ENTITYTYPE](../../../source/data-model/ad/ad_entitytype.md) | ad_wf_node_para.entitytype → ad_entitytype.entitytype | NO ACTION |
| [AD_PROCESS_PARA](../../../source/data-model/ad/ad_process_para.md) | ad_wf_node_para.ad_process_para_id → ad_process_para.ad_process_para_id | CASCADE |
| [AD_WF_NODE](../../../source/data-model/ad/ad_wf_node.md) | ad_wf_node_para.ad_wf_node_id → ad_wf_node.ad_wf_node_id | NO ACTION |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  AD_ENTITYTYPE ||--o{ AD_WF_NODE_PARA : ""
  AD_PROCESS_PARA ||--o{ AD_WF_NODE_PARA : ""
  AD_WF_NODE ||--o{ AD_WF_NODE_PARA : ""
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

21 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | ATTRIBUTEVALUE | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | ATTRIBUTENAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | AD_WF_NODE_PARA_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_4_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | ENTITYTYPE | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_2_tmp | IDEMPIERE-3862 |

## Notes

<!-- ekos:manual id="table.ad_wf_node_para.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
