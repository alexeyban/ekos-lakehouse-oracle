---
title: "HR_PAYROLL"
order: 14
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.c60d3c
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# HR_PAYROLL

Area [HR](../../../source/data-model/hr/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.eevolution.model.X_HR_Payroll`, access level 3 - Client - Org.

## Columns

18 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `name` | Name | character varying(60) |  | yes |  | Alphanumeric identifier of the entity |
| `value` | Search Key | character varying(40) |  |  |  | Search key for the record in the format required - must be unique |
| `ad_printformat_id` | Print Format | numeric(10,0) | → [AD_PRINTFORMAT](../../../source/data-model/ad/ad_printformat.md) |  |  | Data Print Format |
| `c_charge_id` | Charge | numeric(10,0) | → [C_CHARGE](../../../source/data-model/c/c_charge.md) |  |  | Additional document charges |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `statement_timestamp()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `description` | Description | character varying(255) |  |  |  | Optional short description of the record |
| `hr_contract_id` | Payroll Contract | numeric(10,0) | → [HR_CONTRACT](../../../source/data-model/hr/hr_contract.md) | yes |  | Payroll Contract |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system |
| `paymentrule` | Payment Rule | character(1) |  | yes | `A` Direct Deposit, `C` Credit Card, `D` Direct Debit, [3 more](#codes) | How you pay the invoice |
| `processed` | Processed | character(1) |  |  | `Y` yes, `N` no | The document has been processed |
| `processing` | Process Now | character(1) |  |  | `Y` yes, `N` no | Process Now |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `statement_timestamp()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `hr_payroll_id` | Payroll | numeric(10,0) | PK | yes |  | Payroll |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `hr_payroll_uu` | HR_Payroll_UU | character varying(36) |  |  |  | HR_Payroll_UU; default `NULL::character varying` |

## Check constraints

| name | expression |
|---|---|
| `hr_payroll.hr_payroll_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `hr_payroll.hr_payroll_processed_check` | `processed = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_PRINTFORMAT](../../../source/data-model/ad/ad_printformat.md) | hr_payroll.ad_printformat_id → ad_printformat.ad_printformat_id | NO ACTION |
| [C_CHARGE](../../../source/data-model/c/c_charge.md) | hr_payroll.c_charge_id → c_charge.c_charge_id | NO ACTION |
| [HR_CONTRACT](../../../source/data-model/hr/hr_contract.md) | hr_payroll.hr_contract_id → hr_contract.hr_contract_id | NO ACTION |

**Declared — referenced by**

on delete: NO ACTION (all 8 rows).

| table | columns |
|---|---|
| [HR_ATTRIBUTE](../../../source/data-model/hr/hr_attribute.md) | hr_attribute.hr_payroll_id → hr_payroll.hr_payroll_id |
| [HR_CONCEPT](../../../source/data-model/hr/hr_concept.md) | hr_concept.hr_payroll_id → hr_payroll.hr_payroll_id |
| [HR_EMPLOYEE](../../../source/data-model/hr/hr_employee.md) | hr_employee.hr_payroll_id → hr_payroll.hr_payroll_id |
| [HR_LIST](../../../source/data-model/hr/hr_list.md) | hr_list.hr_payroll_id → hr_payroll.hr_payroll_id |
| [HR_PAYROLLCONCEPT](../../../source/data-model/hr/hr_payrollconcept.md) | hr_payrollconcept.hr_payroll_id → hr_payroll.hr_payroll_id |
| [HR_PERIOD](../../../source/data-model/hr/hr_period.md) | hr_period.hr_payroll_id → hr_payroll.hr_payroll_id |
| [HR_PROCESS](../../../source/data-model/hr/hr_process.md) | hr_process.hr_payroll_id → hr_payroll.hr_payroll_id |
| [HR_YEAR](../../../source/data-model/hr/hr_year.md) | hr_year.hr_payroll_id → hr_payroll.hr_payroll_id |

```mermaid
erDiagram
  AD_PRINTFORMAT ||--o{ HR_PAYROLL : ""
  C_CHARGE ||--o{ HR_PAYROLL : ""
  HR_CONTRACT ||--o{ HR_PAYROLL : ""
  HR_PAYROLL ||--o{ HR_ATTRIBUTE : ""
  HR_PAYROLL ||--o{ HR_CONCEPT : ""
  HR_PAYROLL ||--o{ HR_EMPLOYEE : ""
  HR_PAYROLL ||--o{ HR_LIST : ""
  HR_PAYROLL ||--o{ HR_PAYROLLCONCEPT : ""
  HR_PAYROLL ||--o{ HR_PERIOD : ""
  HR_PAYROLL ||--o{ HR_PROCESS : ""
  HR_PAYROLL ||--o{ HR_YEAR : ""
```

## Codes

The values the application's code names for 1 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `PAYMENTRULE` | `A` | Direct Deposit |
| `PAYMENTRULE` | `C` | Credit Card |
| `PAYMENTRULE` | `D` | Direct Debit |
| `PAYMENTRULE` | `K` | Check |
| `PAYMENTRULE` | `T` | Account |
| `PAYMENTRULE` | `X` | Cash |

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Schema history

30 change(s); the latest:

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
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_4_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_4_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | DESCRIPTION | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | HR_PAYROLL_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_3_tmp | IDEMPIERE-3862 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.hr_payroll.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
