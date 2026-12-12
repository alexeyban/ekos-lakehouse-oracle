---
title: "C_CALENDAR"
order: 38
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.d86f9b
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# C_CALENDAR

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_Calendar`, access level 2 - Client.

## Columns

11 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | notes |
|---|---|---|---|---|---|
| `c_calendar_id` | Calendar | numeric(10,0) | PK | yes | Accounting Calendar Name |
| `ad_client_id` | Tenant | numeric(10,0) | → [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | yes | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) | → [AD_ORG](../../../source/data-model/ad/ad_org.md) | yes | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes | User who updated this records |
| `name` | Name | character varying(60) |  | yes | Alphanumeric identifier of the entity |
| `description` | Description | character varying(255) |  |  | Optional short description of the record |
| `c_calendar_uu` | C_Calendar_UU | character varying(36) |  |  | C_Calendar_UU; default `NULL::character varying` |

values is given for 1 of 11 rows only: `isactive` (`Y` yes, `N` no).

## Check constraints

| name | expression |
|---|---|
| `c_calendar.c_calendar_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | c_calendar.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [AD_ORG](../../../source/data-model/ad/ad_org.md) | c_calendar.ad_org_id → ad_org.ad_org_id | NO ACTION |

**Declared — referenced by**

on delete: NO ACTION (all 8 rows).

| table | columns |
|---|---|
| [AD_CLIENTINFO](../../../source/data-model/ad/ad_clientinfo.md) | ad_clientinfo.c_calendar_id → c_calendar.c_calendar_id |
| [AD_ORGINFO](../../../source/data-model/ad/ad_orginfo.md) | ad_orginfo.c_calendar_id → c_calendar.c_calendar_id |
| [C_NONBUSINESSDAY](../../../source/data-model/c/c_nonbusinessday.md) | c_nonbusinessday.c_calendar_id → c_calendar.c_calendar_id |
| [C_YEAR](../../../source/data-model/c/c_year.md) | c_year.c_calendar_id → c_calendar.c_calendar_id |
| [M_DEMAND](../../../source/data-model/m/m_demand.md) | m_demand.c_calendar_id → c_calendar.c_calendar_id |
| [M_FORECAST](../../../source/data-model/m/m_forecast.md) | m_forecast.c_calendar_id → c_calendar.c_calendar_id |
| [PA_REPORT](../../../source/data-model/pa/pa_report.md) | pa_report.c_calendar_id → c_calendar.c_calendar_id |
| [PA_REPORTCUBE](../../../source/data-model/pa/pa_reportcube.md) | pa_reportcube.c_calendar_id → c_calendar.c_calendar_id |

```mermaid
erDiagram
  AD_CLIENT ||--o{ C_CALENDAR : ""
  AD_ORG ||--o{ C_CALENDAR : ""
  C_CALENDAR ||--o{ AD_CLIENTINFO : ""
  C_CALENDAR ||--o{ AD_ORGINFO : ""
  C_CALENDAR ||--o{ C_NONBUSINESSDAY : ""
  C_CALENDAR ||--o{ C_YEAR : ""
  C_CALENDAR ||--o{ M_DEMAND : ""
  C_CALENDAR ||--o{ M_FORECAST : ""
  C_CALENDAR ||--o{ PA_REPORT : ""
  C_CALENDAR ||--o{ PA_REPORTCUBE : ""
```

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Schema history

18 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | DESCRIPTION | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | C_CALENDAR_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `create_index` |  | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.c_calendar.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
