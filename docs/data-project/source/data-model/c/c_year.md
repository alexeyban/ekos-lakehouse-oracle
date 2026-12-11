---
title: "C_YEAR"
order: 198
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.c47350
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# C_YEAR

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_Year`, access level 2 - Client.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `c_year_id` | numeric(10,0) | PK | yes | Year |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `fiscalyear` | character varying(10) |  | yes | Year |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `c_calendar_id` | numeric(10,0) |  | yes | Calendar | [C_CALENDAR](../../../source/data-model/c/c_calendar.md) |  |  |
| `processing` | character(1) |  |  | Process Now |  |  |  |
| `c_year_uu` | character varying(36) |  |  | C_Year_UU |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `c_year.c_year_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | c_year.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [AD_ORG](../../../source/data-model/ad/ad_org.md) | c_year.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [C_CALENDAR](../../../source/data-model/c/c_calendar.md) | c_year.c_calendar_id → c_calendar.c_calendar_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [C_PERIOD](../../../source/data-model/c/c_period.md) | c_period.c_year_id → c_year.c_year_id | NO ACTION |
| [HR_PERIOD](../../../source/data-model/hr/hr_period.md) | hr_period.c_year_id → c_year.c_year_id | NO ACTION |
| [HR_YEAR](../../../source/data-model/hr/hr_year.md) | hr_year.c_year_id → c_year.c_year_id | NO ACTION |
| [M_DEMAND](../../../source/data-model/m/m_demand.md) | m_demand.c_year_id → c_year.c_year_id | NO ACTION |
| [M_FORECAST](../../../source/data-model/m/m_forecast.md) | m_forecast.c_year_id → c_year.c_year_id | NO ACTION |

```mermaid
erDiagram
  AD_CLIENT ||--o{ C_YEAR : ""
  AD_ORG ||--o{ C_YEAR : ""
  C_CALENDAR ||--o{ C_YEAR : ""
  C_YEAR ||--o{ C_PERIOD : ""
  C_YEAR ||--o{ HR_PERIOD : ""
  C_YEAR ||--o{ HR_YEAR : ""
  C_YEAR ||--o{ M_DEMAND : ""
  C_YEAR ||--o{ M_FORECAST : ""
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
| component | `org.adempiere.base.callout` | read |  |  |
| component | `org.adempiere.base.process` | read |  |  |

## Schema history

15 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | FISCALYEAR | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | DESCRIPTION | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | C_YEAR_UU | IDEMPIERE-3862 |

## Notes

<!-- ekos:manual id="table.c_year.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
