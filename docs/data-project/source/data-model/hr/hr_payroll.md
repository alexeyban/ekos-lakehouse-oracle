---
title: "HR_PAYROLL"
order: 14
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.8580bc
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# HR_PAYROLL

Area [HR](../../../source/data-model/hr/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.eevolution.model.X_HR_Payroll`, access level 3 - Client - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `name` | character varying(60) |  | yes | Name |  |  |  |
| `value` | character varying(40) |  |  | Search Key |  |  |  |
| `ad_printformat_id` | numeric(10,0) |  |  | Print Format | [AD_PRINTFORMAT](../../../source/data-model/ad/ad_printformat.md) |  |  |
| `c_charge_id` | numeric(10,0) |  |  | Charge | [C_CHARGE](../../../source/data-model/c/c_charge.md) |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `hr_contract_id` | numeric(10,0) |  | yes | Payroll Contract | [HR_CONTRACT](../../../source/data-model/hr/hr_contract.md) |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `paymentrule` | character(1) |  | yes | Payment Rule |  |  |  |
| `processed` | character(1) |  |  | Processed |  |  |  |
| `processing` | character(1) |  |  | Process Now |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `hr_payroll_id` | numeric(10,0) | PK | yes | Payroll |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `hr_payroll_uu` | character varying(36) |  |  | HR_Payroll_UU |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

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

| table | columns | on delete |
|---|---|---|
| [HR_ATTRIBUTE](../../../source/data-model/hr/hr_attribute.md) | hr_attribute.hr_payroll_id → hr_payroll.hr_payroll_id | NO ACTION |
| [HR_CONCEPT](../../../source/data-model/hr/hr_concept.md) | hr_concept.hr_payroll_id → hr_payroll.hr_payroll_id | NO ACTION |
| [HR_EMPLOYEE](../../../source/data-model/hr/hr_employee.md) | hr_employee.hr_payroll_id → hr_payroll.hr_payroll_id | NO ACTION |
| [HR_LIST](../../../source/data-model/hr/hr_list.md) | hr_list.hr_payroll_id → hr_payroll.hr_payroll_id | NO ACTION |
| [HR_PAYROLLCONCEPT](../../../source/data-model/hr/hr_payrollconcept.md) | hr_payrollconcept.hr_payroll_id → hr_payroll.hr_payroll_id | NO ACTION |
| [HR_PERIOD](../../../source/data-model/hr/hr_period.md) | hr_period.hr_payroll_id → hr_payroll.hr_payroll_id | NO ACTION |
| [HR_PROCESS](../../../source/data-model/hr/hr_process.md) | hr_process.hr_payroll_id → hr_payroll.hr_payroll_id | NO ACTION |
| [HR_YEAR](../../../source/data-model/hr/hr_year.md) | hr_year.hr_payroll_id → hr_payroll.hr_payroll_id | NO ACTION |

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

## Notes

<!-- ekos:manual id="table.hr_payroll.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
