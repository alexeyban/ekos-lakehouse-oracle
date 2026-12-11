---
title: "M_DEMANDDETAIL"
order: 24
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.6c3dd4
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# M_DEMANDDETAIL

Area [M](../../../source/data-model/m/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_M_DemandDetail`, access level 2 - Client.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `m_demanddetail_id` | numeric(10,0) | PK | yes | Demand Detail |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `m_demandline_id` | numeric(10,0) |  | yes | Demand Line | [M_DEMANDLINE](../../../source/data-model/m/m_demandline.md) |  |  |
| `m_forecastline_id` | numeric(10,0) |  |  | Forecast Line | [M_FORECASTLINE](../../../source/data-model/m/m_forecastline.md) |  |  |
| `m_requisitionline_id` | numeric(10,0) |  |  | Requisition Line | [M_REQUISITIONLINE](../../../source/data-model/m/m_requisitionline.md) |  |  |
| `c_orderline_id` | numeric(10,0) |  |  | Sales Order Line | [C_ORDERLINE](../../../source/data-model/c/c_orderline.md) |  |  |
| `m_demanddetail_uu` | character varying(36) |  |  | M_DemandDetail_UU |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `m_demanddetail.m_demanddetail_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [C_ORDERLINE](../../../source/data-model/c/c_orderline.md) | m_demanddetail.c_orderline_id → c_orderline.c_orderline_id | CASCADE |
| [M_DEMANDLINE](../../../source/data-model/m/m_demandline.md) | m_demanddetail.m_demandline_id → m_demandline.m_demandline_id | CASCADE |
| [M_FORECASTLINE](../../../source/data-model/m/m_forecastline.md) | m_demanddetail.m_forecastline_id → m_forecastline.m_forecastline_id | CASCADE |
| [M_REQUISITIONLINE](../../../source/data-model/m/m_requisitionline.md) | m_demanddetail.m_requisitionline_id → m_requisitionline.m_requisitionline_id | CASCADE |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  C_ORDERLINE ||--o{ M_DEMANDDETAIL : ""
  M_DEMANDLINE ||--o{ M_DEMANDDETAIL : ""
  M_FORECASTLINE ||--o{ M_DEMANDDETAIL : ""
  M_REQUISITIONLINE ||--o{ M_DEMANDDETAIL : ""
```

## How it changes

- updates: **po_only**
- deletes: **deleted_by_cascade**
- change log: **unknown**
- evidence: 4 citation(s)
- status: **hypothesis**

## Schema history

13 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | M_DEMANDDETAIL_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |

## Notes

<!-- ekos:manual id="table.m_demanddetail.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
