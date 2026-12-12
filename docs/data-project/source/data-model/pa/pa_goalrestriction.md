---
title: "PA_GOALRESTRICTION"
order: 13
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.75892c
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# PA_GOALRESTRICTION

Area [PA](../../../source/data-model/pa/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_PA_GoalRestriction`, access level 6 - System - Client.

## Columns

17 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `pa_goalrestriction_id` | Goal Restriction | numeric(10,0) | PK | yes |  | Performance Goal Restriction |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `name` | Name | character varying(60) |  | yes |  | Alphanumeric identifier of the entity |
| `goalrestrictiontype` | Restriction Type | character(1) |  | yes | `B` Business Partner, `C` Product Category, `G` Bus.Partner Group, [2 more](#codes) | Goal Restriction Type |
| `pa_goal_id` | Goal | numeric(10,0) | → [PA_GOAL](../../../source/data-model/pa/pa_goal.md) | yes |  | Performance Goal |
| `c_bpartner_id` | Business Partner | numeric(10,0) | → [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) |  |  | Identifies a Business Partner |
| `m_product_id` | Product | numeric(10,0) | → [M_PRODUCT](../../../source/data-model/m/m_product.md) |  |  | Product, Service, Item |
| `org_id` | Organization | numeric(10,0) | → [AD_ORG](../../../source/data-model/ad/ad_org.md) |  |  | Organizational entity within tenant |
| `c_bp_group_id` | Business Partner Group | numeric(10,0) | → [C_BP_GROUP](../../../source/data-model/c/c_bp_group.md) |  |  | Business Partner Group |
| `m_product_category_id` | Product Category | numeric(10,0) | → [M_PRODUCT_CATEGORY](../../../source/data-model/m/m_product_category.md) |  |  | Category of a Product |
| `pa_goalrestriction_uu` | PA_GoalRestriction_UU | character varying(36) |  |  |  | PA_GoalRestriction_UU; default `NULL::character varying` |

## Check constraints

| name | expression |
|---|---|
| `pa_goalrestriction.pa_goalrestriction_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

on delete: NO ACTION (all 6 rows).

| table | columns |
|---|---|
| [AD_ORG](../../../source/data-model/ad/ad_org.md) | pa_goalrestriction.org_id → ad_org.ad_org_id |
| [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) | pa_goalrestriction.c_bpartner_id → c_bpartner.c_bpartner_id |
| [C_BP_GROUP](../../../source/data-model/c/c_bp_group.md) | pa_goalrestriction.c_bp_group_id → c_bp_group.c_bp_group_id |
| [M_PRODUCT](../../../source/data-model/m/m_product.md) | pa_goalrestriction.m_product_id → m_product.m_product_id |
| [M_PRODUCT_CATEGORY](../../../source/data-model/m/m_product_category.md) | pa_goalrestriction.m_product_category_id → m_product_category.m_product_category_id |
| [PA_GOAL](../../../source/data-model/pa/pa_goal.md) | pa_goalrestriction.pa_goal_id → pa_goal.pa_goal_id |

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

## Codes

The values the application's code names for 1 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `GOALRESTRICTIONTYPE` | `B` | Business Partner |
| `GOALRESTRICTIONTYPE` | `C` | Product Category |
| `GOALRESTRICTIONTYPE` | `G` | Bus.Partner Group |
| `GOALRESTRICTIONTYPE` | `O` | Organization |
| `GOALRESTRICTIONTYPE` | `P` | Product |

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

| applied | release | operation | tickets |
|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.pa_goalrestriction.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
