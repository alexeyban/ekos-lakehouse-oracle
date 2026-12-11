---
title: "ADEMPIERE__HR_EMPLOYEE"
order: 773
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.b1f253
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__HR_EMPLOYEE

|  |  |
|---|---|
| Source | [ADEMPIERE.HR_EMPLOYEE](../../../source/tables/adempiere.hr_employee.md) |
| Bronze | `bronze_idem_ADEMPIERE.HR_EMPLOYEE` |
| Relation | `silver_ADEMPIERE.HR_EMPLOYEE` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__HR_EMPLOYEE.sql` |
| Materialized | table |
| Key | HR_EMPLOYEE_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `CODE` | `varchar` |  |  | [ADEMPIERE.HR_EMPLOYEE.CODE](../../../source/tables/adempiere.hr_employee.md) | `latest."code"` |
| `NAME` | `varchar` |  |  | [ADEMPIERE.HR_EMPLOYEE.NAME](../../../source/tables/adempiere.hr_employee.md) | `latest."name"` |
| `C_ACTIVITY_ID` | `bigint` |  | relationships → ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID" | [ADEMPIERE.HR_EMPLOYEE.C_ACTIVITY_ID](../../../source/tables/adempiere.hr_employee.md) | `latest."c_activity_id"` |
| `C_BPARTNER_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | [ADEMPIERE.HR_EMPLOYEE.C_BPARTNER_ID](../../../source/tables/adempiere.hr_employee.md) | `latest."c_bpartner_id"` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.HR_EMPLOYEE.CREATED](../../../source/tables/adempiere.hr_employee.md) | `latest."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.HR_EMPLOYEE.CREATEDBY](../../../source/tables/adempiere.hr_employee.md) | `latest."createdby"` |
| `ENDDATE` | `timestamp(6)` |  |  | [ADEMPIERE.HR_EMPLOYEE.ENDDATE](../../../source/tables/adempiere.hr_employee.md) | `latest."enddate"` |
| `HR_DEPARTMENT_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__HR_DEPARTMENT."HR_DEPARTMENT_ID" | [ADEMPIERE.HR_EMPLOYEE.HR_DEPARTMENT_ID](../../../source/tables/adempiere.hr_employee.md) | `latest."hr_department_id"` |
| `HR_EMPLOYEE_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.HR_EMPLOYEE.HR_EMPLOYEE_ID](../../../source/tables/adempiere.hr_employee.md) | `latest."hr_employee_id"` |
| `HR_JOB_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__HR_JOB."HR_JOB_ID" | [ADEMPIERE.HR_EMPLOYEE.HR_JOB_ID](../../../source/tables/adempiere.hr_employee.md) | `latest."hr_job_id"` |
| `HR_PAYROLL_ID` | `bigint` |  | relationships → ADEMPIERE__HR_PAYROLL."HR_PAYROLL_ID" | [ADEMPIERE.HR_EMPLOYEE.HR_PAYROLL_ID](../../../source/tables/adempiere.hr_employee.md) | `latest."hr_payroll_id"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.HR_EMPLOYEE.ISACTIVE](../../../source/tables/adempiere.hr_employee.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `NAME2` | `varchar` |  |  | [ADEMPIERE.HR_EMPLOYEE.NAME2](../../../source/tables/adempiere.hr_employee.md) | `latest."name2"` |
| `NATIONALCODE` | `varchar` |  |  | [ADEMPIERE.HR_EMPLOYEE.NATIONALCODE](../../../source/tables/adempiere.hr_employee.md) | `latest."nationalcode"` |
| `SSCODE` | `varchar` |  |  | [ADEMPIERE.HR_EMPLOYEE.SSCODE](../../../source/tables/adempiere.hr_employee.md) | `latest."sscode"` |
| `STARTDATE` | `timestamp(6)` |  | not_null | [ADEMPIERE.HR_EMPLOYEE.STARTDATE](../../../source/tables/adempiere.hr_employee.md) | `latest."startdate"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.HR_EMPLOYEE.UPDATED](../../../source/tables/adempiere.hr_employee.md) | `latest."updated"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.HR_EMPLOYEE.AD_CLIENT_ID](../../../source/tables/adempiere.hr_employee.md) | `latest."ad_client_id"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.HR_EMPLOYEE.UPDATEDBY](../../../source/tables/adempiere.hr_employee.md) | `latest."updatedby"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.HR_EMPLOYEE.AD_ORG_ID](../../../source/tables/adempiere.hr_employee.md) | `latest."ad_org_id"` |
| `IMAGEURL` | `varchar` |  |  | [ADEMPIERE.HR_EMPLOYEE.IMAGEURL](../../../source/tables/adempiere.hr_employee.md) | `latest."imageurl"` |
| `HR_EMPLOYEE_UU` | `varchar` |  |  | [ADEMPIERE.HR_EMPLOYEE.HR_EMPLOYEE_UU](../../../source/tables/adempiere.hr_employee.md) | `latest."hr_employee_uu"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `C_ACTIVITY_ID` | relationships → ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID" | foreign-key | foreign key CACTIVITY_HREMPLOYEE | — |
| `C_BPARTNER_ID` | not_null | not-null | the source column is NOT NULL | — |
| `C_BPARTNER_ID` | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | foreign-key | foreign key CBPARTNER_HREMPLOYEE | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `HR_DEPARTMENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `HR_DEPARTMENT_ID` | relationships → ADEMPIERE__HR_DEPARTMENT."HR_DEPARTMENT_ID" | foreign-key | foreign key HRDEPARTMENT_HREMPLOYEE | — |
| `HR_EMPLOYEE_ID` | unique | primary-key | the source's primary key | — |
| `HR_EMPLOYEE_ID` | not_null | not-null | the source column is NOT NULL | — |
| `HR_JOB_ID` | not_null | not-null | the source column is NOT NULL | — |
| `HR_JOB_ID` | relationships → ADEMPIERE__HR_JOB."HR_JOB_ID" | foreign-key | foreign key HRJOB_HREMPLOYEE | — |
| `HR_PAYROLL_ID` | relationships → ADEMPIERE__HR_PAYROLL."HR_PAYROLL_ID" | foreign-key | foreign key HRPAYROLL_HREMPLOYEE | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `STARTDATE` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='HR_EMPLOYEE') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'HR_EMPLOYEE') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "HR_EMPLOYEE_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "CODE",
    "NAME",
    "C_ACTIVITY_ID",
    "C_BPARTNER_ID",
    "CREATED",
    "CREATEDBY",
    "ENDDATE",
    "HR_DEPARTMENT_ID",
    "HR_EMPLOYEE_ID",
    "HR_JOB_ID",
    "HR_PAYROLL_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "NAME2",
    "NATIONALCODE",
    "SSCODE",
    "STARTDATE",
    "UPDATED",
    "AD_CLIENT_ID",
    "UPDATEDBY",
    "AD_ORG_ID",
    "IMAGEURL",
    "HR_EMPLOYEE_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
