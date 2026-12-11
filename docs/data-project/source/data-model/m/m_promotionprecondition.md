---
title: "M_PROMOTIONPRECONDITION"
order: 91
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.22b984
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# M_PROMOTIONPRECONDITION

Area [M](../../../source/data-model/m/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `ad_client_id` | numeric(10,0) |  | yes |  |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes |  |  |  |  |
| `c_bp_group_id` | numeric(10,0) |  |  |  |  |  |  |
| `c_bpartner_id` | numeric(10,0) |  |  |  |  |  |  |
| `created` | timestamp without time zone |  | yes |  |  |  |  |
| `createdby` | numeric(10,0) |  | yes |  |  |  |  |
| `enddate` | timestamp without time zone |  |  |  |  |  |  |
| `isactive` | character(1) |  | yes |  |  |  |  |
| `m_pricelist_id` | numeric(10,0) |  |  |  |  |  |  |
| `m_promotionprecondition_id` | numeric(10,0) | PK | yes |  |  |  |  |
| `m_promotion_id` | numeric(10,0) |  | yes |  |  |  |  |
| `m_warehouse_id` | numeric(10,0) |  |  |  |  |  |  |
| `promotioncode` | character varying(30) |  |  |  |  |  |  |
| `promotioncounter` | numeric(10,0) |  |  |  |  |  |  |
| `promotionusagelimit` | numeric(10,0) |  |  |  |  |  |  |
| `seqno` | numeric(10,0) |  | yes |  |  |  |  |
| `startdate` | timestamp without time zone |  | yes |  |  |  |  |
| `updated` | timestamp without time zone |  | yes |  |  |  |  |
| `updatedby` | numeric(10,0) |  | yes |  |  |  |  |
| `c_activity_id` | numeric(10,0) |  |  |  |  |  |  |
| `m_promotionprecondition_uu` | character varying(36) |  |  |  |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `m_promotionprecondition.m_promotionprecondition_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [C_ACTIVITY](../../../source/data-model/c/c_activity.md) | m_promotionprecondition.c_activity_id → c_activity.c_activity_id | NO ACTION |
| [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) | m_promotionprecondition.c_bpartner_id → c_bpartner.c_bpartner_id | NO ACTION |
| [C_BP_GROUP](../../../source/data-model/c/c_bp_group.md) | m_promotionprecondition.c_bp_group_id → c_bp_group.c_bp_group_id | NO ACTION |
| [M_PRICELIST](../../../source/data-model/m/m_pricelist.md) | m_promotionprecondition.m_pricelist_id → m_pricelist.m_pricelist_id | NO ACTION |
| [M_PROMOTION](../../../source/data-model/m/m_promotion.md) | m_promotionprecondition.m_promotion_id → m_promotion.m_promotion_id | NO ACTION |
| [M_WAREHOUSE](../../../source/data-model/m/m_warehouse.md) | m_promotionprecondition.m_warehouse_id → m_warehouse.m_warehouse_id | NO ACTION |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  C_ACTIVITY ||--o{ M_PROMOTIONPRECONDITION : ""
  C_BPARTNER ||--o{ M_PROMOTIONPRECONDITION : ""
  C_BP_GROUP ||--o{ M_PROMOTIONPRECONDITION : ""
  M_PRICELIST ||--o{ M_PROMOTIONPRECONDITION : ""
  M_PROMOTION ||--o{ M_PROMOTIONPRECONDITION : ""
  M_WAREHOUSE ||--o{ M_PROMOTIONPRECONDITION : ""
```

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Schema history

28 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | M_PROMOTIONPRECONDITION_UU | IDEMPIERE-3862 |

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `table_without_model` | `model_class` | unexplained |

## Notes

<!-- ekos:manual id="table.m_promotionprecondition.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
