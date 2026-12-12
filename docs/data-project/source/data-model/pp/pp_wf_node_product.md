---
title: "PP_WF_NODE_PRODUCT"
order: 24
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.e07598
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# PP_WF_NODE_PRODUCT

Area [PP](../../../source/data-model/pp/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.eevolution.model.X_PP_WF_Node_Product`, access level 3 - Client - Org.

## Columns

17 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `entitytype` | Entity Type | character varying(40) | → [AD_ENTITYTYPE](../../../source/data-model/ad/ad_entitytype.md) | yes |  | Dictionary Entity Type; Determines ownership and synchronization; default `'U'::character varying` |
| `configurationlevel` | Configuration Level | character(1) |  |  | `C` Client, `O` Organization, `S` System | Configuration Level for this parameter; default `'S'::bpchar` |
| `ad_wf_node_id` | Node | numeric(10,0) | → [AD_WF_NODE](../../../source/data-model/ad/ad_wf_node.md) | yes |  | Workflow Node (activity), step or process |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `statement_timestamp()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system |
| `m_product_id` | Product | numeric(10,0) | → [M_PRODUCT](../../../source/data-model/m/m_product.md) | yes |  | Product, Service, Item |
| `pp_wf_node_product_id` | Workflow Node Product | numeric(10,0) | PK | yes |  | Workflow Node Product |
| `qty` | Quantity | numeric |  |  |  | Quantity |
| `seqno` | Sequence | numeric(10,0) |  |  |  | Method of ordering records; lowest number comes first |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `statement_timestamp()` |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `issubcontracting` | Is Subcontracting | character(1) |  |  | `Y` yes, `N` no | Is Subcontracting; default `'N'::bpchar` |
| `yield` |  | numeric(10,0) |  |  |  |  |
| `pp_wf_node_product_uu` | PP_WF_Node_Product_UU | character varying(36) |  |  |  | PP_WF_Node_Product_UU; default `NULL::character varying` |

## Check constraints

| name | expression |
|---|---|
| `pp_wf_node_product.pp_wf_node_product_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `pp_wf_node_product.pp_wf_node_product_issubcontracting_check` | `issubcontracting = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_ENTITYTYPE](../../../source/data-model/ad/ad_entitytype.md) | pp_wf_node_product.entitytype → ad_entitytype.entitytype | NO ACTION |
| [AD_WF_NODE](../../../source/data-model/ad/ad_wf_node.md) | pp_wf_node_product.ad_wf_node_id → ad_wf_node.ad_wf_node_id | NO ACTION |
| [M_PRODUCT](../../../source/data-model/m/m_product.md) | pp_wf_node_product.m_product_id → m_product.m_product_id | NO ACTION |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  AD_ENTITYTYPE ||--o{ PP_WF_NODE_PRODUCT : ""
  AD_WF_NODE ||--o{ PP_WF_NODE_PRODUCT : ""
  M_PRODUCT ||--o{ PP_WF_NODE_PRODUCT : ""
```

## Codes

The values the application's code names for 1 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `CONFIGURATIONLEVEL` | `C` | Client |
| `CONFIGURATIONLEVEL` | `O` | Organization |
| `CONFIGURATIONLEVEL` | `S` | System |

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Schema history

20 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | PP_WF_NODE_PRODUCT_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | ENTITYTYPE | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2014-05-02T10:09 | i2.0 | `modify_column` | created | IDEMPIERE-709 |
| 2014-05-02T10:09 | i2.0 | `modify_column` | updated | IDEMPIERE-709 |
| 2014-04-17T15:00 | i2.0 | `modify_column` | created | IDEMPIERE-709 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.pp_wf_node_product.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
