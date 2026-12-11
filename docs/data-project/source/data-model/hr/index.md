---
title: "Area HR"
order: 12
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.aa2a86
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# Area HR

18 table(s), 18 in scope.

```mermaid
erDiagram
  HR_CONCEPT ||--o{ HR_ATTRIBUTE : ""
  HR_CONCEPT ||--o{ HR_CONCEPT_ACCT : ""
  HR_CONCEPT ||--o{ HR_MOVEMENT : ""
  HR_CONCEPT ||--o{ HR_PAYROLLCONCEPT : ""
  HR_CONCEPT_CATEGORY ||--o{ HR_CONCEPT : ""
  HR_CONCEPT_CATEGORY ||--o{ HR_MOVEMENT : ""
  HR_CONTRACT ||--o{ HR_PAYROLL : ""
  HR_DEPARTMENT ||--o{ HR_ATTRIBUTE : ""
  HR_DEPARTMENT ||--o{ HR_CONCEPT : ""
  HR_DEPARTMENT ||--o{ HR_EMPLOYEE : ""
  HR_DEPARTMENT ||--o{ HR_JOB : ""
  HR_DEPARTMENT ||--o{ HR_LIST : ""
  HR_DEPARTMENT ||--o{ HR_MOVEMENT : ""
  HR_DEPARTMENT ||--o{ HR_PROCESS : ""
  HR_EMPLOYEE ||--o{ HR_ATTRIBUTE : ""
  HR_EMPLOYEE ||--o{ HR_LIST : ""
  HR_EMPLOYEE ||--o{ HR_PROCESS : ""
  HR_JOB ||--o{ HR_ATTRIBUTE : ""
  HR_JOB ||--o{ HR_CONCEPT : ""
  HR_JOB ||--o{ HR_EMPLOYEE : ""
  HR_JOB ||--o{ HR_JOB : ""
  HR_JOB ||--o{ HR_MOVEMENT : ""
  HR_JOB ||--o{ HR_PROCESS : ""
  HR_LIST ||--o{ HR_LISTVERSION : ""
  HR_LISTTYPE ||--o{ HR_LIST : ""
  HR_LISTVERSION ||--o{ HR_LISTLINE : ""
  HR_PAYROLL ||--o{ HR_ATTRIBUTE : ""
  HR_PAYROLL ||--o{ HR_CONCEPT : ""
  HR_PAYROLL ||--o{ HR_EMPLOYEE : ""
  HR_PAYROLL ||--o{ HR_LIST : ""
  HR_PAYROLL ||--o{ HR_PAYROLLCONCEPT : ""
  HR_PAYROLL ||--o{ HR_PERIOD : ""
  HR_PAYROLL ||--o{ HR_PROCESS : ""
  HR_PAYROLL ||--o{ HR_YEAR : ""
  HR_PERIOD ||--o{ HR_PROCESS : ""
  HR_PROCESS ||--o{ HR_MOVEMENT : ""
  HR_PROCESS ||--o{ HR_PROCESS : ""
  HR_YEAR ||--o{ HR_PERIOD : ""
```

| table | class | scope | rows | description |
|---|---|---|---|---|
| [HR_ATTRIBUTE](../../../source/data-model/hr/hr_attribute.md) | business | in |  |  |
| [HR_CONCEPT](../../../source/data-model/hr/hr_concept.md) | business | in |  |  |
| [HR_CONCEPT_ACCT](../../../source/data-model/hr/hr_concept_acct.md) | business | in |  |  |
| [HR_CONCEPT_CATEGORY](../../../source/data-model/hr/hr_concept_category.md) | business | in |  |  |
| [HR_CONTRACT](../../../source/data-model/hr/hr_contract.md) | business | in |  |  |
| [HR_DEPARTMENT](../../../source/data-model/hr/hr_department.md) | business | in |  |  |
| [HR_EMPLOYEE](../../../source/data-model/hr/hr_employee.md) | business | in |  |  |
| [HR_JOB](../../../source/data-model/hr/hr_job.md) | business | in |  |  |
| [HR_LIST](../../../source/data-model/hr/hr_list.md) | business | in |  |  |
| [HR_LISTLINE](../../../source/data-model/hr/hr_listline.md) | business | in |  |  |
| [HR_LISTTYPE](../../../source/data-model/hr/hr_listtype.md) | business | in |  |  |
| [HR_LISTVERSION](../../../source/data-model/hr/hr_listversion.md) | business | in |  |  |
| [HR_MOVEMENT](../../../source/data-model/hr/hr_movement.md) | business | in |  |  |
| [HR_PAYROLL](../../../source/data-model/hr/hr_payroll.md) | business | in |  |  |
| [HR_PAYROLLCONCEPT](../../../source/data-model/hr/hr_payrollconcept.md) | business | in |  |  |
| [HR_PERIOD](../../../source/data-model/hr/hr_period.md) | business | in |  |  |
| [HR_PROCESS](../../../source/data-model/hr/hr_process.md) | business | in |  |  |
| [HR_YEAR](../../../source/data-model/hr/hr_year.md) | business | in |  |  |
