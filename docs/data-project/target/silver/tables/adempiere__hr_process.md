---
title: "ADEMPIERE__HR_PROCESS"
order: 783
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.610f71
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__HR_PROCESS

The silver table `silver_ADEMPIERE.HR_PROCESS` holds the source table `ADEMPIERE.HR_PROCESS` cleaned and typed for use: 32 column(s) checked by 32 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.HR_PROCESS](../../../source/data-model/hr/hr_process.md) |
| Bronze | `bronze_idem_ADEMPIERE.HR_PROCESS` |
| Relation | `silver_ADEMPIERE.HR_PROCESS` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__HR_PROCESS.sql` |
| Materialized | table |
| Key | HR_PROCESS_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `HR_JOB_ID` | `bigint` | relationships → ADEMPIERE__HR_JOB."HR_JOB_ID" | [ADEMPIERE.HR_PROCESS.HR_JOB_ID](../../../source/data-model/hr/hr_process.md) | `latest."hr_job_id"` |
| `C_DOCTYPE_ID` | `bigint` | relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID" | [ADEMPIERE.HR_PROCESS.C_DOCTYPE_ID](../../../source/data-model/hr/hr_process.md) | `latest."c_doctype_id"` |
| `C_PAYSELECTION_ID` | `bigint` | relationships → ADEMPIERE__C_PAYSELECTION."C_PAYSELECTION_ID" | [ADEMPIERE.HR_PROCESS.C_PAYSELECTION_ID](../../../source/data-model/hr/hr_process.md) | `latest."c_payselection_id"` |
| `HR_PROCESS_ID` | `bigint` | unique, not_null | [ADEMPIERE.HR_PROCESS.HR_PROCESS_ID](../../../source/data-model/hr/hr_process.md) | `latest."hr_process_id"` |
| `HR_EMPLOYEE_ID` | `bigint` | relationships → ADEMPIERE__HR_EMPLOYEE."HR_EMPLOYEE_ID" | [ADEMPIERE.HR_PROCESS.HR_EMPLOYEE_ID](../../../source/data-model/hr/hr_process.md) | `latest."hr_employee_id"` |
| `NAME` | `varchar` | not_null | [ADEMPIERE.HR_PROCESS.NAME](../../../source/data-model/hr/hr_process.md) | `latest."name"` |
| `C_DOCTYPETARGET_ID` | `bigint` | not_null, relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID" | [ADEMPIERE.HR_PROCESS.C_DOCTYPETARGET_ID](../../../source/data-model/hr/hr_process.md) | `latest."c_doctypetarget_id"` |
| `COLUMNSQL` | `varchar` |  | [ADEMPIERE.HR_PROCESS.COLUMNSQL](../../../source/data-model/hr/hr_process.md) | `latest."columnsql"` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.HR_PROCESS.CREATED](../../../source/data-model/hr/hr_process.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.HR_PROCESS.CREATEDBY](../../../source/data-model/hr/hr_process.md) | `latest."createdby"` |
| `DATEACCT` | `timestamp(6)` | not_null | [ADEMPIERE.HR_PROCESS.DATEACCT](../../../source/data-model/hr/hr_process.md) | `latest."dateacct"` |
| `DOCACTION` | `varchar` | not_null, accepted values `--` &lt;None&gt;, `AP` Approve, `CL` Close, `CO` Complete, `IN` Invalidate, `PO` Post, `PR` Prepare, `RA` Reverse - Accrual, `RC` Reverse - Correct, `RE` Re-activate, `RJ` Reject, `VO` Void, `WC` Wait Complete, `XL` Unlock | [ADEMPIERE.HR_PROCESS.DOCACTION](../../../source/data-model/hr/hr_process.md) | `latest."docaction"` |
| `DOCSTATUS` | `varchar` | not_null, accepted values `??` Unknown, `AP` Approved, `CL` Closed, `CO` Completed, `DR` Drafted, `IN` Invalid, `IP` In Progress, `NA` Not Approved, `RE` Reversed, `VO` Voided, `WC` Waiting Confirmation, `WP` Waiting Payment | [ADEMPIERE.HR_PROCESS.DOCSTATUS](../../../source/data-model/hr/hr_process.md) | `latest."docstatus"` |
| `DOCUMENTNO` | `varchar` |  | [ADEMPIERE.HR_PROCESS.DOCUMENTNO](../../../source/data-model/hr/hr_process.md) | `latest."documentno"` |
| `HR_DEPARTMENT_ID` | `bigint` | relationships → ADEMPIERE__HR_DEPARTMENT."HR_DEPARTMENT_ID" | [ADEMPIERE.HR_PROCESS.HR_DEPARTMENT_ID](../../../source/data-model/hr/hr_process.md) | `latest."hr_department_id"` |
| `HR_PAYROLL_ID` | `bigint` | not_null, relationships → ADEMPIERE__HR_PAYROLL."HR_PAYROLL_ID" | [ADEMPIERE.HR_PROCESS.HR_PAYROLL_ID](../../../source/data-model/hr/hr_process.md) | `latest."hr_payroll_id"` |
| `HR_PERIOD_ID` | `bigint` | relationships → ADEMPIERE__HR_PERIOD."HR_PERIOD_ID" | [ADEMPIERE.HR_PROCESS.HR_PERIOD_ID](../../../source/data-model/hr/hr_process.md) | `latest."hr_period_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.HR_PROCESS.ISACTIVE](../../../source/data-model/hr/hr_process.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `POSTED` | `boolean` | not_null | [ADEMPIERE.HR_PROCESS.POSTED](../../../source/data-model/hr/hr_process.md) | `CASE latest."posted" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `PROCESSED` | `boolean` | not_null | [ADEMPIERE.HR_PROCESS.PROCESSED](../../../source/data-model/hr/hr_process.md) | `CASE latest."processed" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `PROCESSING` | `boolean` |  | [ADEMPIERE.HR_PROCESS.PROCESSING](../../../source/data-model/hr/hr_process.md) | `CASE latest."processing" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.HR_PROCESS.UPDATED](../../../source/data-model/hr/hr_process.md) | `latest."updated"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.HR_PROCESS.AD_CLIENT_ID](../../../source/data-model/hr/hr_process.md) | `latest."ad_client_id"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.HR_PROCESS.UPDATEDBY](../../../source/data-model/hr/hr_process.md) | `latest."updatedby"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.HR_PROCESS.AD_ORG_ID](../../../source/data-model/hr/hr_process.md) | `latest."ad_org_id"` |
| `AD_PRINTFORMAT_ID` | `bigint` | relationships → ADEMPIERE__AD_PRINTFORMAT."AD_PRINTFORMAT_ID" | [ADEMPIERE.HR_PROCESS.AD_PRINTFORMAT_ID](../../../source/data-model/hr/hr_process.md) | `latest."ad_printformat_id"` |
| `AD_WORKFLOW_ID` | `bigint` | relationships → ADEMPIERE__AD_WORKFLOW."AD_WORKFLOW_ID" | [ADEMPIERE.HR_PROCESS.AD_WORKFLOW_ID](../../../source/data-model/hr/hr_process.md) | `latest."ad_workflow_id"` |
| `C_BPARTNER_ID` | `bigint` | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | [ADEMPIERE.HR_PROCESS.C_BPARTNER_ID](../../../source/data-model/hr/hr_process.md) | `latest."c_bpartner_id"` |
| `C_CHARGE_ID` | `bigint` | relationships → ADEMPIERE__C_CHARGE."C_CHARGE_ID" | [ADEMPIERE.HR_PROCESS.C_CHARGE_ID](../../../source/data-model/hr/hr_process.md) | `latest."c_charge_id"` |
| `REVERSAL_ID` | `bigint` | relationships → ADEMPIERE__HR_PROCESS."HR_PROCESS_ID" | [ADEMPIERE.HR_PROCESS.REVERSAL_ID](../../../source/data-model/hr/hr_process.md) | `latest."reversal_id"` |
| `PROCESSEDON` | `decimal(38,10)` |  | [ADEMPIERE.HR_PROCESS.PROCESSEDON](../../../source/data-model/hr/hr_process.md) | `latest."processedon"` |
| `HR_PROCESS_UU` | `varchar` |  | [ADEMPIERE.HR_PROCESS.HR_PROCESS_UU](../../../source/data-model/hr/hr_process.md) | `latest."hr_process_uu"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `HR_JOB_ID` | relationships → ADEMPIERE__HR_JOB."HR_JOB_ID" | foreign-key | foreign key HRJOB_HRPROCESS |
| `C_DOCTYPE_ID` | relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID" | foreign-key | foreign key CDOCTYPE_HRPROCESS |
| `C_PAYSELECTION_ID` | relationships → ADEMPIERE__C_PAYSELECTION."C_PAYSELECTION_ID" | foreign-key | foreign key CPAYSELECTION_HRPROCESS |
| `HR_PROCESS_ID` | unique | primary-key | the source's primary key |
| `HR_PROCESS_ID` | not_null | not-null | the source column is NOT NULL |
| `HR_EMPLOYEE_ID` | relationships → ADEMPIERE__HR_EMPLOYEE."HR_EMPLOYEE_ID" | foreign-key | foreign key HREMPLOYEE_HRPROCESS |
| `NAME` | not_null | not-null | the source column is NOT NULL |
| `C_DOCTYPETARGET_ID` | not_null | not-null | the source column is NOT NULL |
| `C_DOCTYPETARGET_ID` | relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID" | foreign-key | foreign key CDOCTYPETARGET_HRPROCESS |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `DATEACCT` | not_null | not-null | the source column is NOT NULL |
| `DOCACTION` | not_null | not-null | the source column is NOT NULL |
| `DOCACTION` | accepted values `--` &lt;None&gt;, `AP` Approve, `CL` Close, `CO` Complete, `IN` Invalidate, `PO` Post, `PR` Prepare, `RA` Reverse - Accrual, `RC` Reverse - Correct, `RE` Re-activate, `RJ` Reject, `VO` Void, `WC` Wait Complete, `XL` Unlock | code-list | the application model's list (code-declared; the dictionary can add values) |
| `DOCSTATUS` | not_null | not-null | the source column is NOT NULL |
| `DOCSTATUS` | accepted values `??` Unknown, `AP` Approved, `CL` Closed, `CO` Completed, `DR` Drafted, `IN` Invalid, `IP` In Progress, `NA` Not Approved, `RE` Reversed, `VO` Voided, `WC` Waiting Confirmation, `WP` Waiting Payment | code-list | the application model's list (code-declared; the dictionary can add values) |
| `HR_DEPARTMENT_ID` | relationships → ADEMPIERE__HR_DEPARTMENT."HR_DEPARTMENT_ID" | foreign-key | foreign key HRDEPARTMENT_HRPROCESS |
| `HR_PAYROLL_ID` | not_null | not-null | the source column is NOT NULL |
| `HR_PAYROLL_ID` | relationships → ADEMPIERE__HR_PAYROLL."HR_PAYROLL_ID" | foreign-key | foreign key HRPAYROLL_HRPROCESS |
| `HR_PERIOD_ID` | relationships → ADEMPIERE__HR_PERIOD."HR_PERIOD_ID" | foreign-key | foreign key HRPERIOD_HRPROCESS |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `POSTED` | not_null | not-null | the source column is NOT NULL |
| `PROCESSED` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_PRINTFORMAT_ID` | relationships → ADEMPIERE__AD_PRINTFORMAT."AD_PRINTFORMAT_ID" | foreign-key | foreign key ADPRINTFORMAT_HRPROCESS |
| `AD_WORKFLOW_ID` | relationships → ADEMPIERE__AD_WORKFLOW."AD_WORKFLOW_ID" | foreign-key | foreign key ADWORKFLOW_HRPROCESS |
| `C_BPARTNER_ID` | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | foreign-key | foreign key CBPARTNER_HRPROCESS |
| `C_CHARGE_ID` | relationships → ADEMPIERE__C_CHARGE."C_CHARGE_ID" | foreign-key | foreign key CCHARGE_HRPROCESS |
| `REVERSAL_ID` | relationships → ADEMPIERE__HR_PROCESS."HR_PROCESS_ID" | foreign-key | foreign key REVERSAL_HRPROCESS |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='HR_PROCESS') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'HR_PROCESS') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "HR_PROCESS_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "HR_JOB_ID",
    "C_DOCTYPE_ID",
    "C_PAYSELECTION_ID",
    "HR_PROCESS_ID",
    "HR_EMPLOYEE_ID",
    "NAME",
    "C_DOCTYPETARGET_ID",
    "COLUMNSQL",
    "CREATED",
    "CREATEDBY",
    "DATEACCT",
    "DOCACTION",
    "DOCSTATUS",
    "DOCUMENTNO",
    "HR_DEPARTMENT_ID",
    "HR_PAYROLL_ID",
    "HR_PERIOD_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    case "POSTED" when 'Y' then true when 'N' then false end as "POSTED",
    case "PROCESSED" when 'Y' then true when 'N' then false end as "PROCESSED",
    case "PROCESSING" when 'Y' then true when 'N' then false end as "PROCESSING",
    "UPDATED",
    "AD_CLIENT_ID",
    "UPDATEDBY",
    "AD_ORG_ID",
    "AD_PRINTFORMAT_ID",
    "AD_WORKFLOW_ID",
    "C_BPARTNER_ID",
    "C_CHARGE_ID",
    "REVERSAL_ID",
    "PROCESSEDON",
    "HR_PROCESS_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
