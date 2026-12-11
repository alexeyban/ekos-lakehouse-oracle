---
title: "PA_GOALRESTRICTION"
order: 13
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.4aac9f
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# PA_GOALRESTRICTION

Area [PA](../../../source/data-model/pa/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_PA_GoalRestriction`, access level 6 - System - Client.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `pa_goalrestriction_id` | numeric(10,0) | PK | yes | Goal Restriction |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `name` | character varying(60) |  | yes | Name |  |  |  |
| `goalrestrictiontype` | character(1) |  | yes | Restriction Type |  |  |  |
| `pa_goal_id` | numeric(10,0) |  | yes | Goal | [PA_GOAL](../../../source/data-model/pa/pa_goal.md) |  |  |
| `c_bpartner_id` | numeric(10,0) |  |  | Business Partner | [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) |  |  |
| `m_product_id` | numeric(10,0) |  |  | Product | [M_PRODUCT](../../../source/data-model/m/m_product.md) |  |  |
| `org_id` | numeric(10,0) |  |  | Organization |  |  |  |
| `c_bp_group_id` | numeric(10,0) |  |  | Business Partner Group | [C_BP_GROUP](../../../source/data-model/c/c_bp_group.md) |  |  |
| `m_product_category_id` | numeric(10,0) |  |  | Product Category | [M_PRODUCT_CATEGORY](../../../source/data-model/m/m_product_category.md) |  |  |
| `pa_goalrestriction_uu` | character varying(36) |  |  | PA_GoalRestriction_UU |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `pa_goalrestriction.pa_goalrestriction_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_ORG](../../../source/data-model/ad/ad_org.md) | pa_goalrestriction.org_id → ad_org.ad_org_id | NO ACTION |
| [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) | pa_goalrestriction.c_bpartner_id → c_bpartner.c_bpartner_id | NO ACTION |
| [C_BP_GROUP](../../../source/data-model/c/c_bp_group.md) | pa_goalrestriction.c_bp_group_id → c_bp_group.c_bp_group_id | NO ACTION |
| [M_PRODUCT](../../../source/data-model/m/m_product.md) | pa_goalrestriction.m_product_id → m_product.m_product_id | NO ACTION |
| [M_PRODUCT_CATEGORY](../../../source/data-model/m/m_product_category.md) | pa_goalrestriction.m_product_category_id → m_product_category.m_product_category_id | NO ACTION |
| [PA_GOAL](../../../source/data-model/pa/pa_goal.md) | pa_goalrestriction.pa_goal_id → pa_goal.pa_goal_id | NO ACTION |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  AD_ORG ||--o{ PA_GOALRESTRICTION : ""
  C_BPARTNER ||--o{ PA_GOALRESTRICTION : ""
  C_BP_GROUP ||--o{ PA_GOALRESTRICTION : ""
  M_PRODUCT ||--o{ PA_GOALRESTRICTION : ""
  M_PRODUCT_CATEGORY ||--o{ PA_GOALRESTRICTION : ""
  PA_GOAL ||--o{ PA_GOALRESTRICTION : ""
```

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base` | read |  |  |

## Schema history

24 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |

## Notes

<!-- ekos:manual id="table.pa_goalrestriction.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
