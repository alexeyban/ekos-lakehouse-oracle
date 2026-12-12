---
title: "C_PHASE"
order: 132
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.1a1287
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# C_PHASE

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_Phase`, access level 3 - Client - Org.

## Columns

16 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | notes |
|---|---|---|---|---|---|
| `ad_client_id` | Tenant | numeric(10,0) |  | yes | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes | User who updated this records |
| `seqno` | Sequence | numeric(10,0) |  | yes | Method of ordering records; lowest number comes first |
| `name` | Name | character varying(60) |  | yes | Alphanumeric identifier of the entity |
| `description` | Description | character varying(255) |  |  | Optional short description of the record |
| `help` | Comment/Help | character varying(2000) |  |  | Comment or Hint |
| `c_projecttype_id` | Project Type | numeric(10,0) | → [C_PROJECTTYPE](../../../source/data-model/c/c_projecttype.md) | yes | Type of the project |
| `standardqty` | Standard Quantity | numeric |  | yes | Standard Quantity; default `0` |
| `c_phase_id` | Standard Phase | numeric(10,0) | PK | yes | Standard Phase of the Project Type |
| `m_product_id` | Product | numeric(10,0) | → [M_PRODUCT](../../../source/data-model/m/m_product.md) |  | Product, Service, Item |
| `c_phase_uu` | C_Phase_UU | character varying(36) |  |  | C_Phase_UU; default `NULL::character varying` |

values is given for 1 of 16 rows only: `isactive` (`Y` yes, `N` no).

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [C_PROJECTTYPE](../../../source/data-model/c/c_projecttype.md) | c_phase.c_projecttype_id → c_projecttype.c_projecttype_id | CASCADE |
| [M_PRODUCT](../../../source/data-model/m/m_product.md) | c_phase.m_product_id → m_product.m_product_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [C_CYCLEPHASE](../../../source/data-model/c/c_cyclephase.md) | c_cyclephase.c_phase_id → c_phase.c_phase_id | CASCADE |
| [C_PROJECT](../../../source/data-model/c/c_project.md) | c_project.c_phase_id → c_phase.c_phase_id | NO ACTION |
| [C_PROJECTPHASE](../../../source/data-model/c/c_projectphase.md) | c_projectphase.c_phase_id → c_phase.c_phase_id | NO ACTION |
| [C_TASK](../../../source/data-model/c/c_task.md) | c_task.c_phase_id → c_phase.c_phase_id | CASCADE |

```mermaid
erDiagram
  C_PHASE ||--o{ C_CYCLEPHASE : ""
  C_PHASE ||--o{ C_PROJECT : ""
  C_PHASE ||--o{ C_PROJECTPHASE : ""
  C_PHASE ||--o{ C_TASK : ""
  C_PROJECTTYPE ||--o{ C_PHASE : ""
  M_PRODUCT ||--o{ C_PHASE : ""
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
| routine | `c_project_header_v` | read |
| routine | `c_project_header_vt` | read |
| routine | `rv_projectcycle` | read |

## Schema history

20 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_4_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | C_PHASE_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | HELP | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_4_tmp | IDEMPIERE-3862 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.c_phase.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
