---
title: "HR_YEAR"
order: 18
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.206715
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# HR_YEAR

Area [HR](../../../source/data-model/hr/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.eevolution.model.X_HR_Year`, access level 3 - Client - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `c_year_id` | numeric(10,0) |  | yes | Year | [C_YEAR](../../../source/data-model/c/c_year.md) |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `hr_payroll_id` | numeric(10,0) |  | yes | Payroll | [HR_PAYROLL](../../../source/data-model/hr/hr_payroll.md) |  |  |
| `hr_year_id` | numeric(10,0) | PK | yes | Payroll Year |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `netdays` | numeric(10,0) |  | yes | Net Days |  |  |  |
| `processed` | character(1) |  |  | Processed |  |  |  |
| `processing` | character(1) |  |  | Process Now |  |  |  |
| `qty` | numeric(10,0) |  | yes | Quantity |  |  |  |
| `startdate` | timestamp without time zone |  | yes | Start Date |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `hr_year_uu` | character varying(36) |  |  | HR_Year_UU |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `hr_year.hr_year_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `hr_year.hr_year_processed_check` | `processed = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [C_YEAR](../../../source/data-model/c/c_year.md) | hr_year.c_year_id → c_year.c_year_id | NO ACTION |
| [HR_PAYROLL](../../../source/data-model/hr/hr_payroll.md) | hr_year.hr_payroll_id → hr_payroll.hr_payroll_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [HR_PERIOD](../../../source/data-model/hr/hr_period.md) | hr_period.hr_year_id → hr_year.hr_year_id | NO ACTION |

```mermaid
erDiagram
  C_YEAR ||--o{ HR_YEAR : ""
  HR_PAYROLL ||--o{ HR_YEAR : ""
  HR_YEAR ||--o{ HR_PERIOD : ""
```

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Schema history

17 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | HR_YEAR_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2014-05-02T10:09 | i2.0 | `modify_column` | created | IDEMPIERE-709 |
| 2014-05-02T10:09 | i2.0 | `modify_column` | updated | IDEMPIERE-709 |
| 2014-04-17T15:00 | i2.0 | `modify_column` | created | IDEMPIERE-709 |
| 2014-04-17T15:00 | i2.0 | `modify_column` | updated | IDEMPIERE-709 |
| 2014-04-17T15:00 | i2.0 | `modify_column` | created | IDEMPIERE-709 |
| 2014-04-17T15:00 | i2.0 | `modify_column` | created | IDEMPIERE-709 |

## Notes

<!-- ekos:manual id="table.hr_year.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
