---
title: "C_PROJECTLINE"
order: 141
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.938bff
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# C_PROJECTLINE

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_ProjectLine`, access level 3 - Client - Org.

## Columns

31 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | notes |
|---|---|---|---|---|---|
| `c_projectline_id` | Project Line | numeric(10,0) | PK | yes | Task or step in a project |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes | User who updated this records |
| `c_project_id` | Project | numeric(10,0) | → [C_PROJECT](../../../source/data-model/c/c_project.md) | yes | Financial Project |
| `line` | Line No | numeric(10,0) |  | yes | Unique line for this document |
| `description` | Description | character varying(255) |  |  | Optional short description of the record |
| `plannedqty` | Planned Quantity | numeric |  | yes | Planned quantity for this project; default `0` |
| `plannedprice` | Planned Price | numeric |  | yes | Planned price for this project line; default `0` |
| `plannedamt` | Planned Amount | numeric |  | yes | Planned amount for this project; default `0` |
| `plannedmarginamt` | Planned Margin | numeric |  | yes | Project&#039;s planned margin amount; default `0` |
| `committedamt` | Committed Amount | numeric |  |  | The (legal) commitment amount; default `0` |
| `m_product_id` | Product | numeric(10,0) | → [M_PRODUCT](../../../source/data-model/m/m_product.md) |  | Product, Service, Item |
| `m_product_category_id` | Product Category | numeric(10,0) | → [M_PRODUCT_CATEGORY](../../../source/data-model/m/m_product_category.md) |  | Category of a Product |
| `invoicedamt` | Invoiced Amount | numeric |  | yes | The amount invoiced; default `0` |
| `invoicedqty` | Quantity Invoiced | numeric |  | yes | The quantity invoiced; default `0` |
| `committedqty` | Committed Quantity | numeric |  |  | The (legal) commitment Quantity; default `0` |
| `c_projectissue_id` | Project Issue | numeric(10,0) | → [C_PROJECTISSUE](../../../source/data-model/c/c_projectissue.md) |  | Project Issues (Material, Labor) |
| `c_order_id` | Order | numeric(10,0) | → [C_ORDER](../../../source/data-model/c/c_order.md) |  | Order |
| `c_orderpo_id` | Purchase Order | numeric(10,0) | → [C_ORDER](../../../source/data-model/c/c_order.md) (code) |  | Purchase Order |
| `isprinted` | Printed | character(1) |  | yes | Indicates if this document / line is printed; default `'Y'::bpchar` |
| `processed` | Processed | character(1) |  | yes | The document has been processed; default `'N'::bpchar` |
| `dopricing` | Pricing | character(1) |  |  | Pricing; default `'Y'::bpchar` |
| `c_projectphase_id` | Project Phase | numeric(10,0) | → [C_PROJECTPHASE](../../../source/data-model/c/c_projectphase.md) |  | Phase of a Project |
| `c_projecttask_id` | Project Task | numeric(10,0) | → [C_PROJECTTASK](../../../source/data-model/c/c_projecttask.md) |  | Actual Project Task in a Phase |
| `c_projectline_uu` | C_ProjectLine_UU | character varying(36) |  |  | C_ProjectLine_UU; default `NULL::character varying` |
| `m_production_id` | Production | numeric(10,0) | → [M_PRODUCTION](../../../source/data-model/m/m_production.md) |  | Plan for producing a product; default `NULL::numeric` |

values is given for 3 of 31 rows only: `isactive` (`Y` yes, `N` no); `isprinted` (`Y` yes, `N` no); `processed` (`Y` yes, `N` no).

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

| actor | name | declared |
|---|---|---|
| component | `org.adempiere.base` | read |
| routine | `c_project_details_v` | read |
| routine | `c_project_details_vt` | read |
| routine | `rv_projectlineissue` | read |

## Schema history

28 change(s); the latest:

| applied | release | operation | tickets |
|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.c_projectline.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
