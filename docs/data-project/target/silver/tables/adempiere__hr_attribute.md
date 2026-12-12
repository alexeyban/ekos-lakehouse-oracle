---
title: "ADEMPIERE__HR_ATTRIBUTE"
order: 767
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.e22a74
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__HR_ATTRIBUTE

The silver table `silver_ADEMPIERE.HR_ATTRIBUTE` holds the source table `ADEMPIERE.HR_ATTRIBUTE` cleaned and typed for use: 28 column(s) checked by 20 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.HR_ATTRIBUTE](../../../source/data-model/hr/hr_attribute.md) |
| Bronze | `bronze_idem_ADEMPIERE.HR_ATTRIBUTE` |
| Relation | `silver_ADEMPIERE.HR_ATTRIBUTE` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__HR_ATTRIBUTE.sql` |
| Materialized | table |
| Key | HR_ATTRIBUTE_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.HR_ATTRIBUTE.AD_CLIENT_ID](../../../source/data-model/hr/hr_attribute.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.HR_ATTRIBUTE.AD_ORG_ID](../../../source/data-model/hr/hr_attribute.md) | `latest."ad_org_id"` |
| `AD_RULE_ID` | `bigint` | relationships → ADEMPIERE__AD_RULE."AD_RULE_ID" | [ADEMPIERE.HR_ATTRIBUTE.AD_RULE_ID](../../../source/data-model/hr/hr_attribute.md) | `latest."ad_rule_id"` |
| `AMOUNT` | `decimal(38,10)` |  | [ADEMPIERE.HR_ATTRIBUTE.AMOUNT](../../../source/data-model/hr/hr_attribute.md) | `latest."amount"` |
| `C_BPARTNER_ID` | `bigint` | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | [ADEMPIERE.HR_ATTRIBUTE.C_BPARTNER_ID](../../../source/data-model/hr/hr_attribute.md) | `latest."c_bpartner_id"` |
| `COLUMNTYPE` | `varchar` | accepted values `A` Amount, `D` Date, `Q` Quantity, `T` Text | [ADEMPIERE.HR_ATTRIBUTE.COLUMNTYPE](../../../source/data-model/hr/hr_attribute.md) | `latest."columntype"` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.HR_ATTRIBUTE.CREATED](../../../source/data-model/hr/hr_attribute.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.HR_ATTRIBUTE.CREATEDBY](../../../source/data-model/hr/hr_attribute.md) | `latest."createdby"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.HR_ATTRIBUTE.DESCRIPTION](../../../source/data-model/hr/hr_attribute.md) | `latest."description"` |
| `HR_ATTRIBUTE_ACCT` | `bigint` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.HR_ATTRIBUTE.HR_ATTRIBUTE_ACCT](../../../source/data-model/hr/hr_attribute.md) | `latest."hr_attribute_acct"` |
| `HR_ATTRIBUTE_ID` | `bigint` | unique, not_null | [ADEMPIERE.HR_ATTRIBUTE.HR_ATTRIBUTE_ID](../../../source/data-model/hr/hr_attribute.md) | `latest."hr_attribute_id"` |
| `HR_CONCEPT_ID` | `bigint` | not_null, relationships → ADEMPIERE__HR_CONCEPT."HR_CONCEPT_ID" | [ADEMPIERE.HR_ATTRIBUTE.HR_CONCEPT_ID](../../../source/data-model/hr/hr_attribute.md) | `latest."hr_concept_id"` |
| `HR_DEPARTMENT_ID` | `bigint` | relationships → ADEMPIERE__HR_DEPARTMENT."HR_DEPARTMENT_ID" | [ADEMPIERE.HR_ATTRIBUTE.HR_DEPARTMENT_ID](../../../source/data-model/hr/hr_attribute.md) | `latest."hr_department_id"` |
| `HR_EMPLOYEE_ID` | `bigint` | relationships → ADEMPIERE__HR_EMPLOYEE."HR_EMPLOYEE_ID" | [ADEMPIERE.HR_ATTRIBUTE.HR_EMPLOYEE_ID](../../../source/data-model/hr/hr_attribute.md) | `latest."hr_employee_id"` |
| `HR_JOB_ID` | `bigint` | relationships → ADEMPIERE__HR_JOB."HR_JOB_ID" | [ADEMPIERE.HR_ATTRIBUTE.HR_JOB_ID](../../../source/data-model/hr/hr_attribute.md) | `latest."hr_job_id"` |
| `HR_PAYROLL_ID` | `bigint` | relationships → ADEMPIERE__HR_PAYROLL."HR_PAYROLL_ID" | [ADEMPIERE.HR_ATTRIBUTE.HR_PAYROLL_ID](../../../source/data-model/hr/hr_attribute.md) | `latest."hr_payroll_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.HR_ATTRIBUTE.ISACTIVE](../../../source/data-model/hr/hr_attribute.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISPRINTED` | `boolean` |  | [ADEMPIERE.HR_ATTRIBUTE.ISPRINTED](../../../source/data-model/hr/hr_attribute.md) | `CASE latest."isprinted" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `MAXVALUE` | `bigint` |  | [ADEMPIERE.HR_ATTRIBUTE.MAXVALUE](../../../source/data-model/hr/hr_attribute.md) | `latest."maxvalue"` |
| `MINVALUE` | `bigint` |  | [ADEMPIERE.HR_ATTRIBUTE.MINVALUE](../../../source/data-model/hr/hr_attribute.md) | `latest."minvalue"` |
| `QTY` | `decimal(38,10)` |  | [ADEMPIERE.HR_ATTRIBUTE.QTY](../../../source/data-model/hr/hr_attribute.md) | `latest."qty"` |
| `SERVICEDATE` | `timestamp(6)` |  | [ADEMPIERE.HR_ATTRIBUTE.SERVICEDATE](../../../source/data-model/hr/hr_attribute.md) | `latest."servicedate"` |
| `TEXTMSG` | `varchar` |  | [ADEMPIERE.HR_ATTRIBUTE.TEXTMSG](../../../source/data-model/hr/hr_attribute.md) | `latest."textmsg"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.HR_ATTRIBUTE.UPDATED](../../../source/data-model/hr/hr_attribute.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.HR_ATTRIBUTE.UPDATEDBY](../../../source/data-model/hr/hr_attribute.md) | `latest."updatedby"` |
| `VALIDFROM` | `timestamp(6)` | not_null | [ADEMPIERE.HR_ATTRIBUTE.VALIDFROM](../../../source/data-model/hr/hr_attribute.md) | `latest."validfrom"` |
| `VALIDTO` | `timestamp(6)` |  | [ADEMPIERE.HR_ATTRIBUTE.VALIDTO](../../../source/data-model/hr/hr_attribute.md) | `latest."validto"` |
| `HR_ATTRIBUTE_UU` | `varchar` |  | [ADEMPIERE.HR_ATTRIBUTE.HR_ATTRIBUTE_UU](../../../source/data-model/hr/hr_attribute.md) | `latest."hr_attribute_uu"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_RULE_ID` | relationships → ADEMPIERE__AD_RULE."AD_RULE_ID" | foreign-key | foreign key ADRULE_HRATTRIBUTE |
| `C_BPARTNER_ID` | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | foreign-key | foreign key CBPARTNER_HRATTRIBUTE |
| `COLUMNTYPE` | accepted values `A` Amount, `D` Date, `Q` Quantity, `T` Text | code-list | the application model's list (code-declared; the dictionary can add values) |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `HR_ATTRIBUTE_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key HRATTRIBUTE_HRATTRIBUTE |
| `HR_ATTRIBUTE_ID` | unique | primary-key | the source's primary key |
| `HR_ATTRIBUTE_ID` | not_null | not-null | the source column is NOT NULL |
| `HR_CONCEPT_ID` | not_null | not-null | the source column is NOT NULL |
| `HR_CONCEPT_ID` | relationships → ADEMPIERE__HR_CONCEPT."HR_CONCEPT_ID" | foreign-key | foreign key HRCONCEPT_HRATTRIBUTE |
| `HR_DEPARTMENT_ID` | relationships → ADEMPIERE__HR_DEPARTMENT."HR_DEPARTMENT_ID" | foreign-key | foreign key HRDEPARTMENT_HRATTRIBUTE |
| `HR_EMPLOYEE_ID` | relationships → ADEMPIERE__HR_EMPLOYEE."HR_EMPLOYEE_ID" | foreign-key | foreign key HREMPLOYEE_HRATTRIBUTE |
| `HR_JOB_ID` | relationships → ADEMPIERE__HR_JOB."HR_JOB_ID" | foreign-key | foreign key HRJOB_HRATTRIBUTE |
| `HR_PAYROLL_ID` | relationships → ADEMPIERE__HR_PAYROLL."HR_PAYROLL_ID" | foreign-key | foreign key HRPAYROLL_HRATTRIBUTE |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `VALIDFROM` | not_null | not-null | the source column is NOT NULL |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='HR_ATTRIBUTE') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'HR_ATTRIBUTE') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "HR_ATTRIBUTE_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    "AD_RULE_ID",
    "AMOUNT",
    "C_BPARTNER_ID",
    "COLUMNTYPE",
    "CREATED",
    "CREATEDBY",
    "DESCRIPTION",
    "HR_ATTRIBUTE_ACCT",
    "HR_ATTRIBUTE_ID",
    "HR_CONCEPT_ID",
    "HR_DEPARTMENT_ID",
    "HR_EMPLOYEE_ID",
    "HR_JOB_ID",
    "HR_PAYROLL_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    case "ISPRINTED" when 'Y' then true when 'N' then false end as "ISPRINTED",
    "MAXVALUE",
    "MINVALUE",
    "QTY",
    "SERVICEDATE",
    "TEXTMSG",
    "UPDATED",
    "UPDATEDBY",
    "VALIDFROM",
    "VALIDTO",
    "HR_ATTRIBUTE_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
