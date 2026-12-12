---
title: "C_YEAR"
order: 198
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.a7beaa
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# C_YEAR

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_Year`, access level 2 - Client.

## Columns

13 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `c_year_id` | Year | numeric(10,0) | PK | yes |  | Calendar Year |
| `ad_client_id` | Tenant | numeric(10,0) | → [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) | → [AD_ORG](../../../source/data-model/ad/ad_org.md) | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `fiscalyear` | Year | character varying(10) |  | yes |  | The Fiscal Year |
| `description` | Description | character varying(255) |  |  |  | Optional short description of the record |
| `c_calendar_id` | Calendar | numeric(10,0) | → [C_CALENDAR](../../../source/data-model/c/c_calendar.md) | yes |  | Accounting Calendar Name |
| `processing` | Process Now | character(1) |  |  | `Y` yes, `N` no | Process Now |
| `c_year_uu` | C_Year_UU | character varying(36) |  |  |  | C_Year_UU; default `NULL::character varying` |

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

| actor | name | declared |
|---|---|---|
| component | `org.adempiere.base` | read |
| component | `org.adempiere.base.callout` | read |
| component | `org.adempiere.base.process` | read |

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

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.c_year.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
