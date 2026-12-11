---
title: "M_PROMOTIONREWARD"
order: 92
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.0978ad
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# M_PROMOTIONREWARD

Area [M](../../../source/data-model/m/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `ad_client_id` | numeric(10,0) |  | yes |  |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes |  |  |  |  |
| `amount` | numeric |  |  |  |  |  |  |
| `c_charge_id` | numeric(10,0) |  |  |  |  |  |  |
| `created` | timestamp without time zone |  | yes |  |  |  |  |
| `createdby` | numeric(10,0) |  | yes |  |  |  |  |
| `distributionsorting` | character(1) |  |  |  |  |  |  |
| `isactive` | character(1) |  | yes |  |  |  |  |
| `isforalldistribution` | character(1) |  | yes |  |  |  |  |
| `issamedistribution` | character(1) |  | yes |  |  |  |  |
| `m_promotiondistribution_id` | numeric(10,0) |  |  |  |  |  |  |
| `m_promotionreward_id` | numeric(10,0) | PK | yes |  |  |  |  |
| `m_promotion_id` | numeric(10,0) |  | yes |  |  |  |  |
| `m_targetdistribution_id` | numeric(10,0) |  |  |  |  |  |  |
| `qty` | numeric |  |  |  |  |  |  |
| `rewardtype` | character(1) |  | yes |  |  |  |  |
| `seqno` | numeric(10,0) |  | yes |  |  |  |  |
| `updated` | timestamp without time zone |  | yes |  |  |  |  |
| `updatedby` | numeric(10,0) |  | yes |  |  |  |  |
| `m_promotionreward_uu` | character varying(36) |  |  |  |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `m_promotionreward.m_promotionreward_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `m_promotionreward.m_promotionreward_isforalldistribution_check` | `isforalldistribution = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `m_promotionreward.m_promotionreward_issamedistribution_check` | `issamedistribution = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [C_CHARGE](../../../source/data-model/c/c_charge.md) | m_promotionreward.c_charge_id → c_charge.c_charge_id | NO ACTION |
| [M_PROMOTION](../../../source/data-model/m/m_promotion.md) | m_promotionreward.m_promotion_id → m_promotion.m_promotion_id | NO ACTION |
| [M_PROMOTIONDISTRIBUTION](../../../source/data-model/m/m_promotiondistribution.md) | m_promotionreward.m_promotiondistribution_id → m_promotiondistribution.m_promotiondistribution_id | NO ACTION |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  C_CHARGE ||--o{ M_PROMOTIONREWARD : ""
  M_PROMOTION ||--o{ M_PROMOTIONREWARD : ""
  M_PROMOTIONDISTRIBUTION ||--o{ M_PROMOTIONREWARD : ""
```

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Schema history

25 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2024-06-17T13:22 | iD12 | `modify_column` | IsSameDistribution | IDEMPIERE-2826 |
| 2024-06-17T13:22 | iD12 | `modify_column` | IsSameDistribution | IDEMPIERE-2826 |
| 2024-06-17T13:22 | iD12 | `modify_column` | IsSameDistribution | IDEMPIERE-2826 |
| 2024-06-17T13:22 | iD12 | `modify_column` | IsSameDistribution | IDEMPIERE-2826 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `table_without_model` | `model_class` | unexplained |

## Notes

<!-- ekos:manual id="table.m_promotionreward.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
