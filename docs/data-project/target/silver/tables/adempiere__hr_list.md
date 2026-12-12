---
title: "ADEMPIERE__HR_LIST"
order: 775
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.307be9
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__HR_LIST

The silver table `silver_ADEMPIERE.HR_LIST` holds the source table `ADEMPIERE.HR_LIST` cleaned and typed for use: 18 column(s) checked by 14 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.HR_LIST](../../../source/data-model/hr/hr_list.md) |
| Bronze | `bronze_idem_ADEMPIERE.HR_LIST` |
| Relation | `silver_ADEMPIERE.HR_LIST` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__HR_LIST.sql` |
| Materialized | table |
| Key | HR_LIST_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `NAME` | `varchar` | not_null | [ADEMPIERE.HR_LIST.NAME](../../../source/data-model/hr/hr_list.md) | `latest."name"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.HR_LIST.AD_ORG_ID](../../../source/data-model/hr/hr_list.md) | `latest."ad_org_id"` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.HR_LIST.CREATED](../../../source/data-model/hr/hr_list.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.HR_LIST.CREATEDBY](../../../source/data-model/hr/hr_list.md) | `latest."createdby"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.HR_LIST.DESCRIPTION](../../../source/data-model/hr/hr_list.md) | `latest."description"` |
| `HR_DEPARTMENT_ID` | `bigint` | relationships → ADEMPIERE__HR_DEPARTMENT."HR_DEPARTMENT_ID" | [ADEMPIERE.HR_LIST.HR_DEPARTMENT_ID](../../../source/data-model/hr/hr_list.md) | `latest."hr_department_id"` |
| `HR_EMPLOYEE_ID` | `bigint` | relationships → ADEMPIERE__HR_EMPLOYEE."HR_EMPLOYEE_ID" | [ADEMPIERE.HR_LIST.HR_EMPLOYEE_ID](../../../source/data-model/hr/hr_list.md) | `latest."hr_employee_id"` |
| `HR_LISTTYPE_ID` | `bigint` | relationships → ADEMPIERE__HR_LISTTYPE."HR_LISTTYPE_ID" | [ADEMPIERE.HR_LIST.HR_LISTTYPE_ID](../../../source/data-model/hr/hr_list.md) | `latest."hr_listtype_id"` |
| `HR_LIST_ID` | `bigint` | unique, not_null | [ADEMPIERE.HR_LIST.HR_LIST_ID](../../../source/data-model/hr/hr_list.md) | `latest."hr_list_id"` |
| `HR_PAYROLL_ID` | `bigint` | relationships → ADEMPIERE__HR_PAYROLL."HR_PAYROLL_ID" | [ADEMPIERE.HR_LIST.HR_PAYROLL_ID](../../../source/data-model/hr/hr_list.md) | `latest."hr_payroll_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.HR_LIST.ISACTIVE](../../../source/data-model/hr/hr_list.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISEMPLOYEE` | `boolean` |  | [ADEMPIERE.HR_LIST.ISEMPLOYEE](../../../source/data-model/hr/hr_list.md) | `CASE latest."isemployee" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.HR_LIST.UPDATED](../../../source/data-model/hr/hr_list.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.HR_LIST.UPDATEDBY](../../../source/data-model/hr/hr_list.md) | `latest."updatedby"` |
| `VALIDFROM` | `timestamp(6)` |  | [ADEMPIERE.HR_LIST.VALIDFROM](../../../source/data-model/hr/hr_list.md) | `latest."validfrom"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.HR_LIST.AD_CLIENT_ID](../../../source/data-model/hr/hr_list.md) | `latest."ad_client_id"` |
| `VALUE` | `varchar` |  | [ADEMPIERE.HR_LIST.VALUE](../../../source/data-model/hr/hr_list.md) | `latest."value"` |
| `HR_LIST_UU` | `varchar` |  | [ADEMPIERE.HR_LIST.HR_LIST_UU](../../../source/data-model/hr/hr_list.md) | `latest."hr_list_uu"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `NAME` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `HR_DEPARTMENT_ID` | relationships → ADEMPIERE__HR_DEPARTMENT."HR_DEPARTMENT_ID" | foreign-key | foreign key HRDEPARTMENT_HRLIST |
| `HR_EMPLOYEE_ID` | relationships → ADEMPIERE__HR_EMPLOYEE."HR_EMPLOYEE_ID" | foreign-key | foreign key HREMPLOYEE_HRLIST |
| `HR_LISTTYPE_ID` | relationships → ADEMPIERE__HR_LISTTYPE."HR_LISTTYPE_ID" | foreign-key | foreign key HRLISTTYPE_HRLIST |
| `HR_LIST_ID` | unique | primary-key | the source's primary key |
| `HR_LIST_ID` | not_null | not-null | the source column is NOT NULL |
| `HR_PAYROLL_ID` | relationships → ADEMPIERE__HR_PAYROLL."HR_PAYROLL_ID" | foreign-key | foreign key HRPAYROLL_HRLIST |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='HR_LIST') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'HR_LIST') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "HR_LIST_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "NAME",
    "AD_ORG_ID",
    "CREATED",
    "CREATEDBY",
    "DESCRIPTION",
    "HR_DEPARTMENT_ID",
    "HR_EMPLOYEE_ID",
    "HR_LISTTYPE_ID",
    "HR_LIST_ID",
    "HR_PAYROLL_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    case "ISEMPLOYEE" when 'Y' then true when 'N' then false end as "ISEMPLOYEE",
    "UPDATED",
    "UPDATEDBY",
    "VALIDFROM",
    "AD_CLIENT_ID",
    "VALUE",
    "HR_LIST_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
