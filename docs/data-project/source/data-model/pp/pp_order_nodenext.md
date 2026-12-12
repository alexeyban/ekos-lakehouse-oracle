---
title: "PP_ORDER_NODENEXT"
order: 12
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.5b07f4
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# PP_ORDER_NODENEXT

Area [PP](../../../source/data-model/pp/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.eevolution.model.X_PP_Order_NodeNext`, access level 3 - Client - Org.

## Columns

19 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `ad_wf_next_id` | Next Node | numeric(10,0) | → [AD_WF_NODE](../../../source/data-model/ad/ad_wf_node.md) |  |  | Next Node in workflow |
| `ad_wf_node_id` | Node | numeric(10,0) | → [AD_WF_NODE](../../../source/data-model/ad/ad_wf_node.md) (code) | yes |  | Workflow Node (activity), step or process |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `statement_timestamp()` |
| `createdby` | Created By | numeric(10,0) |  |  |  | User who created this records |
| `description` | Description | character varying(255) |  |  |  | Optional short description of the record |
| `entitytype` | Entity Type | character varying(40) | → [AD_ENTITYTYPE](../../../source/data-model/ad/ad_entitytype.md) | yes |  | Dictionary Entity Type; Determines ownership and synchronization; default `'U'::character varying` |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system |
| `isstduserworkflow` | Std User Workflow | character(1) |  |  | `Y` yes, `N` no | Standard Manual User Approval Workflow |
| `pp_order_id` | Manufacturing Order | numeric(10,0) | → [PP_ORDER](../../../source/data-model/pp/pp_order.md) | yes |  | Manufacturing Order |
| `pp_order_next_id` | Manufacturing Order Activity Next | numeric(10,0) | → [PP_ORDER_NODE](../../../source/data-model/pp/pp_order_node.md) |  |  | Manufacturing Order Activity Next |
| `pp_order_nodenext_id` | Manufacturing Order Activity Next | numeric(10,0) | PK | yes |  | Manufacturing Order Activity Next |
| `pp_order_node_id` | Manufacturing Order Activity | numeric(10,0) | → [PP_ORDER_NODE](../../../source/data-model/pp/pp_order_node.md) (code) | yes |  | Workflow Node (activity), step or process |
| `seqno` | Sequence | numeric(10,0) |  | yes |  | Method of ordering records; lowest number comes first; default `(10)::numeric` |
| `transitioncode` | Transition Code | character varying(2000) |  |  |  | Code resulting in TRUE of FALSE |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `statement_timestamp()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `pp_order_nodenext_uu` | PP_Order_NodeNext_UU | character varying(36) |  |  |  | PP_Order_NodeNext_UU; default `NULL::character varying` |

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

| applied | release | operation | tickets |
|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `add_column` | IDEMPIERE-3862 |

column is given for 1 of 15 rows only: 2020-08-04T01:00 i7.1z (tmp_col_1_tmp).

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.pp_order_nodenext.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
