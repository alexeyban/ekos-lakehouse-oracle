---
title: "C_PROJECTLINE"
order: 141
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.0480ad
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# C_PROJECTLINE

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_ProjectLine`, access level 3 - Client - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `c_projectline_id` | numeric(10,0) | PK | yes | Project Line |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `c_project_id` | numeric(10,0) |  | yes | Project | [C_PROJECT](../../../source/data-model/c/c_project.md) |  |  |
| `line` | numeric(10,0) |  | yes | Line No |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `plannedqty` | numeric |  | yes | Planned Quantity |  |  |  |
| `plannedprice` | numeric |  | yes | Planned Price |  |  |  |
| `plannedamt` | numeric |  | yes | Planned Amount |  |  |  |
| `plannedmarginamt` | numeric |  | yes | Planned Margin |  |  |  |
| `committedamt` | numeric |  |  | Committed Amount |  |  |  |
| `m_product_id` | numeric(10,0) |  |  | Product | [M_PRODUCT](../../../source/data-model/m/m_product.md) |  |  |
| `m_product_category_id` | numeric(10,0) |  |  | Product Category | [M_PRODUCT_CATEGORY](../../../source/data-model/m/m_product_category.md) |  |  |
| `invoicedamt` | numeric |  | yes | Invoiced Amount |  |  |  |
| `invoicedqty` | numeric |  | yes | Quantity Invoiced |  |  |  |
| `committedqty` | numeric |  |  | Committed Quantity |  |  |  |
| `c_projectissue_id` | numeric(10,0) |  |  | Project Issue | [C_PROJECTISSUE](../../../source/data-model/c/c_projectissue.md) |  |  |
| `c_order_id` | numeric(10,0) |  |  | Order | [C_ORDER](../../../source/data-model/c/c_order.md) |  |  |
| `c_orderpo_id` | numeric(10,0) |  |  | Purchase Order | [C_ORDER](../../../source/data-model/c/c_order.md) |  |  |
| `isprinted` | character(1) |  | yes | Printed |  |  |  |
| `processed` | character(1) |  | yes | Processed |  |  |  |
| `dopricing` | character(1) |  |  | Pricing |  |  |  |
| `c_projectphase_id` | numeric(10,0) |  |  | Project Phase | [C_PROJECTPHASE](../../../source/data-model/c/c_projectphase.md) |  |  |
| `c_projecttask_id` | numeric(10,0) |  |  | Project Task | [C_PROJECTTASK](../../../source/data-model/c/c_projecttask.md) |  |  |
| `c_projectline_uu` | character varying(36) |  |  | C_ProjectLine_UU |  |  |  |
| `m_production_id` | numeric(10,0) |  |  | Production | [M_PRODUCTION](../../../source/data-model/m/m_production.md) |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `c_projectline.c_projectline_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [C_ORDER](../../../source/data-model/c/c_order.md) | c_projectline.c_order_id → c_order.c_order_id | NO ACTION |
| [C_PROJECT](../../../source/data-model/c/c_project.md) | c_projectline.c_project_id → c_project.c_project_id | CASCADE |
| [C_PROJECTISSUE](../../../source/data-model/c/c_projectissue.md) | c_projectline.c_projectissue_id → c_projectissue.c_projectissue_id | NO ACTION |
| [C_PROJECTPHASE](../../../source/data-model/c/c_projectphase.md) | c_projectline.c_projectphase_id → c_projectphase.c_projectphase_id | SET NULL |
| [C_PROJECTTASK](../../../source/data-model/c/c_projecttask.md) | c_projectline.c_projecttask_id → c_projecttask.c_projecttask_id | SET NULL |
| [M_PRODUCT](../../../source/data-model/m/m_product.md) | c_projectline.m_product_id → m_product.m_product_id | NO ACTION |
| [M_PRODUCTION](../../../source/data-model/m/m_production.md) | c_projectline.m_production_id → m_production.m_production_id | NO ACTION |
| [M_PRODUCT_CATEGORY](../../../source/data-model/m/m_product_category.md) | c_projectline.m_product_category_id → m_product_category.m_product_category_id | NO ACTION |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  C_ORDER ||--o{ C_PROJECTLINE : ""
  C_PROJECT ||--o{ C_PROJECTLINE : ""
  C_PROJECTISSUE ||--o{ C_PROJECTLINE : ""
  C_PROJECTPHASE ||--o{ C_PROJECTLINE : ""
  C_PROJECTTASK ||--o{ C_PROJECTLINE : ""
  M_PRODUCT ||--o{ C_PROJECTLINE : ""
  M_PRODUCTION ||--o{ C_PROJECTLINE : ""
  M_PRODUCT_CATEGORY ||--o{ C_PROJECTLINE : ""
```

## How it changes

- updates: **po_only**
- deletes: **deleted_by_cascade**
- change log: **unknown**
- evidence: 1 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base` | read |  |  |
| routine | `c_project_details_v` | read |  |  |
| routine | `c_project_details_vt` | read |  |  |
| routine | `rv_projectlineissue` | read |  |  |

## Schema history

28 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |

## Notes

<!-- ekos:manual id="table.c_projectline.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
