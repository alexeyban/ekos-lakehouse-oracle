---
title: "HR_PERIOD"
order: 16
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.98740c
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# HR_PERIOD

Area [HR](../../../source/data-model/hr/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.eevolution.model.X_HR_Period`, access level 3 - Client - Org.

## Columns

23 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `name` | Name | character varying(40) |  | yes |  | Alphanumeric identifier of the entity |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `c_period_id` | Period | numeric(10,0) | → [C_PERIOD](../../../source/data-model/c/c_period.md) | yes |  | Period of the Calendar |
| `c_year_id` | Year | numeric(10,0) | → [C_YEAR](../../../source/data-model/c/c_year.md) | yes |  | Calendar Year |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `statement_timestamp()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `dateacct` | Account Date | timestamp without time zone |  | yes |  | Accounting Date |
| `description` | Description | character varying(255) |  |  |  | Optional short description of the record |
| `enddate` | End Date | timestamp without time zone |  |  |  | Last effective date (inclusive) |
| `hr_payroll_id` | Payroll | numeric(10,0) | → [HR_PAYROLL](../../../source/data-model/hr/hr_payroll.md) | yes |  | Payroll |
| `hr_period_id` | Payroll Period | numeric(10,0) | PK | yes |  | Payroll Period |
| `hr_year_id` | Payroll Year | numeric(10,0) | → [HR_YEAR](../../../source/data-model/hr/hr_year.md) |  |  | Payroll Year |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system |
| `periodaction` | Period Action | character varying(1) |  |  |  | Action taken for this period |
| `periodno` | Period No | numeric(10,0) |  | yes |  | Unique Period Number |
| `periodstatus` | Period Status | character varying(1) |  |  |  | Current state of this period |
| `processed` | Processed | character(1) |  |  | `Y` yes, `N` no | The document has been processed |
| `processing` | Process Now | character varying(1) |  |  | `Y` yes, `N` no | Process Now |
| `startdate` | Start Date | timestamp without time zone |  | yes |  | First effective day (inclusive) |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `statement_timestamp()` |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `hr_period_uu` | HR_Period_UU | character varying(36) |  |  |  | HR_Period_UU; default `NULL::character varying` |

## Check constraints

| name | expression |
|---|---|
| `hr_period.hr_period_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `hr_period.hr_period_processed_check` | `processed = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [C_PERIOD](../../../source/data-model/c/c_period.md) | hr_period.c_period_id → c_period.c_period_id | NO ACTION |
| [C_YEAR](../../../source/data-model/c/c_year.md) | hr_period.c_year_id → c_year.c_year_id | NO ACTION |
| [HR_PAYROLL](../../../source/data-model/hr/hr_payroll.md) | hr_period.hr_payroll_id → hr_payroll.hr_payroll_id | NO ACTION |
| [HR_YEAR](../../../source/data-model/hr/hr_year.md) | hr_period.hr_year_id → hr_year.hr_year_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [HR_PROCESS](../../../source/data-model/hr/hr_process.md) | hr_process.hr_period_id → hr_period.hr_period_id | NO ACTION |

```mermaid
erDiagram
  C_PERIOD ||--o{ HR_PERIOD : ""
  C_YEAR ||--o{ HR_PERIOD : ""
  HR_PAYROLL ||--o{ HR_PERIOD : ""
  HR_PERIOD ||--o{ HR_PROCESS : ""
  HR_YEAR ||--o{ HR_PERIOD : ""
```

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Schema history

38 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | PERIODACTION | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_4_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | PROCESSING | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_4_tmp | IDEMPIERE-3862 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.hr_period.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
