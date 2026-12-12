---
title: "M_DISTRIBUTIONRUNLINE"
order: 32
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.2f7774
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# M_DISTRIBUTIONRUNLINE

Area [M](../../../source/data-model/m/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_M_DistributionRunLine`, access level 3 - Client - Org.

## Columns

16 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | notes |
|---|---|---|---|---|---|
| `m_distributionrunline_id` | Distribution Run Line | numeric(10,0) | PK | yes | Distribution Run Lines define Distribution List, the Product and Quantities |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes | User who updated this records |
| `m_distributionrun_id` | Distribution Run | numeric(10,0) | → [M_DISTRIBUTIONRUN](../../../source/data-model/m/m_distributionrun.md) | yes | Distribution Run create Orders to distribute products to a selected list of partners |
| `line` | Line No | numeric(10,0) |  | yes | Unique line for this document |
| `description` | Description | character varying(255) |  |  | Optional short description of the record |
| `m_distributionlist_id` | Distribution List | numeric(10,0) | → [M_DISTRIBUTIONLIST](../../../source/data-model/m/m_distributionlist.md) | yes | Distribution Lists allow to distribute products to a selected list of partners |
| `m_product_id` | Product | numeric(10,0) | → [M_PRODUCT](../../../source/data-model/m/m_product.md) | yes | Product, Service, Item |
| `totalqty` | Total Quantity | numeric |  | yes | Total Quantity; default `0` |
| `minqty` | Minimum Quantity | numeric |  | yes | Minimum quantity for the business partner; default `0` |
| `m_distributionrunline_uu` | M_DistributionRunLine_UU | character varying(36) |  |  | M_DistributionRunLine_UU; default `NULL::character varying` |

values is given for 1 of 16 rows only: `isactive` (`Y` yes, `N` no).

## Check constraints

| name | expression |
|---|---|
| `m_distributionrunline.m_distributionrunline_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [M_DISTRIBUTIONLIST](../../../source/data-model/m/m_distributionlist.md) | m_distributionrunline.m_distributionlist_id → m_distributionlist.m_distributionlist_id | CASCADE |
| [M_DISTRIBUTIONRUN](../../../source/data-model/m/m_distributionrun.md) | m_distributionrunline.m_distributionrun_id → m_distributionrun.m_distributionrun_id | CASCADE |
| [M_PRODUCT](../../../source/data-model/m/m_product.md) | m_distributionrunline.m_product_id → m_product.m_product_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| `T_DISTRIBUTIONRUNDETAIL` | t_distributionrundetail.m_distributionrunline_id → m_distributionrunline.m_distributionrunline_id | CASCADE |

```mermaid
erDiagram
  M_DISTRIBUTIONLIST ||--o{ M_DISTRIBUTIONRUNLINE : ""
  M_DISTRIBUTIONRUN ||--o{ M_DISTRIBUTIONRUNLINE : ""
  M_DISTRIBUTIONRUNLINE ||--o{ T_DISTRIBUTIONRUNDETAIL : ""
  M_PRODUCT ||--o{ M_DISTRIBUTIONRUNLINE : ""
```

## How it changes

- updates: **raw_sql_skips_updated**
- deletes: **deleted_by_cascade**
- change log: **unknown**
- evidence: 5 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base.process` | read, update |  |  |
| component | `org.adempiere.base` | read |  |  |

## Schema history

14 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | DESCRIPTION | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | M_DISTRIBUTIONRUNLINE_UU | IDEMPIERE-3862 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.m_distributionrunline.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
