---
title: "PP_ORDER_NODENEXT"
order: 12
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.11cdac
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# PP_ORDER_NODENEXT

Area [PP](../../../source/data-model/pp/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.eevolution.model.X_PP_Order_NodeNext`, access level 3 - Client - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `ad_wf_next_id` | numeric(10,0) |  |  | Next Node | [AD_WF_NODE](../../../source/data-model/ad/ad_wf_node.md) |  |  |
| `ad_wf_node_id` | numeric(10,0) |  | yes | Node | [AD_WF_NODE](../../../source/data-model/ad/ad_wf_node.md) |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  |  | Created By |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `entitytype` | character varying(40) |  | yes | Entity Type |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `isstduserworkflow` | character(1) |  |  | Std User Workflow |  |  |  |
| `pp_order_id` | numeric(10,0) |  | yes | Manufacturing Order | [PP_ORDER](../../../source/data-model/pp/pp_order.md) |  |  |
| `pp_order_next_id` | numeric(10,0) |  |  | Manufacturing Order Activity Next | [PP_ORDER_NODE](../../../source/data-model/pp/pp_order_node.md) |  |  |
| `pp_order_nodenext_id` | numeric(10,0) | PK | yes | Manufacturing Order Activity Next |  |  |  |
| `pp_order_node_id` | numeric(10,0) |  | yes | Manufacturing Order Activity | [PP_ORDER_NODE](../../../source/data-model/pp/pp_order_node.md) |  |  |
| `seqno` | numeric(10,0) |  | yes | Sequence |  |  |  |
| `transitioncode` | character varying(2000) |  |  | Transition Code |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `pp_order_nodenext_uu` | character varying(36) |  |  | PP_Order_NodeNext_UU |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `pp_order_nodenext.pp_order_nodenext_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `pp_order_nodenext.pp_order_nodenext_isstduserworkflow_check` | `isstduserworkflow = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_ENTITYTYPE](../../../source/data-model/ad/ad_entitytype.md) | pp_order_nodenext.entitytype → ad_entitytype.entitytype | NO ACTION |
| [AD_WF_NODE](../../../source/data-model/ad/ad_wf_node.md) | pp_order_nodenext.ad_wf_next_id → ad_wf_node.ad_wf_node_id | NO ACTION |
| [PP_ORDER](../../../source/data-model/pp/pp_order.md) | pp_order_nodenext.pp_order_id → pp_order.pp_order_id | NO ACTION |
| [PP_ORDER_NODE](../../../source/data-model/pp/pp_order_node.md) | pp_order_nodenext.pp_order_next_id → pp_order_node.pp_order_node_id | NO ACTION |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  AD_ENTITYTYPE ||--o{ PP_ORDER_NODENEXT : ""
  AD_WF_NODE ||--o{ PP_ORDER_NODENEXT : ""
  PP_ORDER ||--o{ PP_ORDER_NODENEXT : ""
  PP_ORDER_NODE ||--o{ PP_ORDER_NODENEXT : ""
```

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Schema history

32 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |

## Notes

<!-- ekos:manual id="table.pp_order_nodenext.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
