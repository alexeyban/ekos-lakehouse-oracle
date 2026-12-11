---
title: "M_FORECAST"
order: 35
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.c33654
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# M_FORECAST

Area [M](../../../source/data-model/m/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_M_Forecast`, access level 3 - Client - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `m_forecast_id` | numeric(10,0) | PK | yes | Forecast |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `name` | character varying(60) |  | yes | Name |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `help` | character varying(2000) |  |  | Comment/Help |  |  |  |
| `isdefault` | character(1) |  | yes | Default |  |  |  |
| `c_calendar_id` | numeric(10,0) |  | yes | Calendar | [C_CALENDAR](../../../source/data-model/c/c_calendar.md) |  |  |
| `c_year_id` | numeric(10,0) |  | yes | Year | [C_YEAR](../../../source/data-model/c/c_year.md) |  |  |
| `processing` | character(1) |  |  | Process Now |  |  |  |
| `m_pricelist_id` | numeric(10,0) |  |  | Price List | [M_PRICELIST](../../../source/data-model/m/m_pricelist.md) |  |  |
| `m_forecast_uu` | character varying(36) |  |  | M_Forecast_UU |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `m_forecast.m_forecast_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `m_forecast.m_forecast_isdefault_check` | `isdefault = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [C_CALENDAR](../../../source/data-model/c/c_calendar.md) | m_forecast.c_calendar_id → c_calendar.c_calendar_id | NO ACTION |
| [C_YEAR](../../../source/data-model/c/c_year.md) | m_forecast.c_year_id → c_year.c_year_id | NO ACTION |
| [M_PRICELIST](../../../source/data-model/m/m_pricelist.md) | m_forecast.m_pricelist_id → m_pricelist.m_pricelist_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| `I_PRODUCTPLANNING` | i_productplanning.m_forecast_id → m_forecast.m_forecast_id | NO ACTION |
| [M_FORECASTLINE](../../../source/data-model/m/m_forecastline.md) | m_forecastline.m_forecast_id → m_forecast.m_forecast_id | CASCADE |
| [PP_MRP](../../../source/data-model/pp/pp_mrp.md) | pp_mrp.m_forecast_id → m_forecast.m_forecast_id | NO ACTION |

```mermaid
erDiagram
  C_CALENDAR ||--o{ M_FORECAST : ""
  C_YEAR ||--o{ M_FORECAST : ""
  M_FORECAST ||--o{ I_PRODUCTPLANNING : ""
  M_FORECAST ||--o{ M_FORECASTLINE : ""
  M_FORECAST ||--o{ PP_MRP : ""
  M_PRICELIST ||--o{ M_FORECAST : ""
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
| routine | [documentNo](../../../source/logic/documentno.md) | read |  |  |
| routine | `rv_m_forecast` | read |  |  |

## Schema history

22 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | M_FORECAST_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |

## Notes

<!-- ekos:manual id="table.m_forecast.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
