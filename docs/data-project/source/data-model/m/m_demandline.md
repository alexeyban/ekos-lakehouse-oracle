---
title: "M_DEMANDLINE"
order: 25
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.a28867
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# M_DEMANDLINE

Area [M](../../../source/data-model/m/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_M_DemandLine`, access level 2 - Client.

## Columns

14 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | notes |
|---|---|---|---|---|---|
| `m_demandline_id` | Demand Line | numeric(10,0) | PK | yes | Material Demand Line |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes | User who updated this records |
| `m_demand_id` | Demand | numeric(10,0) | → [M_DEMAND](../../../source/data-model/m/m_demand.md) | yes | Material Demand |
| `c_period_id` | Period | numeric(10,0) | → [C_PERIOD](../../../source/data-model/c/c_period.md) | yes | Period of the Calendar |
| `qty` | Quantity | numeric |  | yes | Quantity; default `0` |
| `m_product_id` | Product | numeric(10,0) | → [M_PRODUCT](../../../source/data-model/m/m_product.md) | yes | Product, Service, Item |
| `qtycalculated` | Calculated Quantity | numeric |  | yes | Calculated Quantity; default `0` |
| `m_demandline_uu` | M_DemandLine_UU | character varying(36) |  |  | M_DemandLine_UU; default `NULL::character varying` |

values is given for 1 of 14 rows only: `isactive` (`Y` yes, `N` no).

## Check constraints

| name | expression |
|---|---|
| `m_demandline.m_demandline_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [C_PERIOD](../../../source/data-model/c/c_period.md) | m_demandline.c_period_id → c_period.c_period_id | NO ACTION |
| [M_DEMAND](../../../source/data-model/m/m_demand.md) | m_demandline.m_demand_id → m_demand.m_demand_id | CASCADE |
| [M_PRODUCT](../../../source/data-model/m/m_product.md) | m_demandline.m_product_id → m_product.m_product_id | CASCADE |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [M_DEMANDDETAIL](../../../source/data-model/m/m_demanddetail.md) | m_demanddetail.m_demandline_id → m_demandline.m_demandline_id | CASCADE |

```mermaid
erDiagram
  C_PERIOD ||--o{ M_DEMANDLINE : ""
  M_DEMAND ||--o{ M_DEMANDLINE : ""
  M_DEMANDLINE ||--o{ M_DEMANDDETAIL : ""
  M_PRODUCT ||--o{ M_DEMANDLINE : ""
```

## How it changes

- updates: **po_only**
- deletes: **deleted_by_cascade**
- change log: **unknown**
- evidence: 2 citation(s)
- status: **hypothesis**

## Schema history

11 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | M_DEMANDLINE_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.m_demandline.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
