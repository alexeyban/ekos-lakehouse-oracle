---
title: "ADEMPIERE__HR_CONCEPT"
order: 768
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.9d83fe
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__HR_CONCEPT

The silver table `silver_ADEMPIERE.HR_CONCEPT` holds the source table `ADEMPIERE.HR_CONCEPT` cleaned and typed for use: 30 column(s) checked by 20 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.HR_CONCEPT](../../../source/data-model/hr/hr_concept.md) |
| Bronze | `bronze_idem_ADEMPIERE.HR_CONCEPT` |
| Relation | `silver_ADEMPIERE.HR_CONCEPT` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__HR_CONCEPT.sql` |
| Materialized | table |
| Key | HR_CONCEPT_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `ACCOUNTSIGN` | `varchar` | accepted values `C` Credit, `D` Debit, `N` Natural | [ADEMPIERE.HR_CONCEPT.ACCOUNTSIGN](../../../source/data-model/hr/hr_concept.md) | `latest."accountsign"` |
| `ISREADWRITE` | `boolean` |  | [ADEMPIERE.HR_CONCEPT.ISREADWRITE](../../../source/data-model/hr/hr_concept.md) | `CASE latest."isreadwrite" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISRECEIPT` | `boolean` |  | [ADEMPIERE.HR_CONCEPT.ISRECEIPT](../../../source/data-model/hr/hr_concept.md) | `CASE latest."isreceipt" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISPAID` | `boolean` |  | [ADEMPIERE.HR_CONCEPT.ISPAID](../../../source/data-model/hr/hr_concept.md) | `CASE latest."ispaid" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `VALUE` | `varchar` |  | [ADEMPIERE.HR_CONCEPT.VALUE](../../../source/data-model/hr/hr_concept.md) | `latest."value"` |
| `NAME` | `varchar` | not_null | [ADEMPIERE.HR_CONCEPT.NAME](../../../source/data-model/hr/hr_concept.md) | `latest."name"` |
| `HR_CONCEPT_CATEGORY_ID` | `bigint` | relationships → ADEMPIERE__HR_CONCEPT_CATEGORY."HR_CONCEPT_CATEGORY_ID" | [ADEMPIERE.HR_CONCEPT.HR_CONCEPT_CATEGORY_ID](../../../source/data-model/hr/hr_concept.md) | `latest."hr_concept_category_id"` |
| `HR_CONCEPT_ID` | `bigint` | unique, not_null | [ADEMPIERE.HR_CONCEPT.HR_CONCEPT_ID](../../../source/data-model/hr/hr_concept.md) | `latest."hr_concept_id"` |
| `HR_DEPARTMENT_ID` | `bigint` | relationships → ADEMPIERE__HR_DEPARTMENT."HR_DEPARTMENT_ID" | [ADEMPIERE.HR_CONCEPT.HR_DEPARTMENT_ID](../../../source/data-model/hr/hr_concept.md) | `latest."hr_department_id"` |
| `HR_JOB_ID` | `bigint` | relationships → ADEMPIERE__HR_JOB."HR_JOB_ID" | [ADEMPIERE.HR_CONCEPT.HR_JOB_ID](../../../source/data-model/hr/hr_concept.md) | `latest."hr_job_id"` |
| `HR_PAYROLL_ID` | `bigint` | relationships → ADEMPIERE__HR_PAYROLL."HR_PAYROLL_ID" | [ADEMPIERE.HR_CONCEPT.HR_PAYROLL_ID](../../../source/data-model/hr/hr_concept.md) | `latest."hr_payroll_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.HR_CONCEPT.ISACTIVE](../../../source/data-model/hr/hr_concept.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.HR_CONCEPT.AD_CLIENT_ID](../../../source/data-model/hr/hr_concept.md) | `latest."ad_client_id"` |
| `ISEMPLOYEE` | `boolean` |  | [ADEMPIERE.HR_CONCEPT.ISEMPLOYEE](../../../source/data-model/hr/hr_concept.md) | `CASE latest."isemployee" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISPRINTED` | `boolean` |  | [ADEMPIERE.HR_CONCEPT.ISPRINTED](../../../source/data-model/hr/hr_concept.md) | `CASE latest."isprinted" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISREGISTERED` | `boolean` |  | [ADEMPIERE.HR_CONCEPT.ISREGISTERED](../../../source/data-model/hr/hr_concept.md) | `CASE latest."isregistered" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `TYPE` | `varchar` | not_null, accepted values `C` Concept, `E` Rule Engine, `I` Information, `R` Reference | [ADEMPIERE.HR_CONCEPT.TYPE](../../../source/data-model/hr/hr_concept.md) | `latest."type"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.HR_CONCEPT.UPDATED](../../../source/data-model/hr/hr_concept.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.HR_CONCEPT.UPDATEDBY](../../../source/data-model/hr/hr_concept.md) | `latest."updatedby"` |
| `VALIDFROM` | `timestamp(6)` |  | [ADEMPIERE.HR_CONCEPT.VALIDFROM](../../../source/data-model/hr/hr_concept.md) | `latest."validfrom"` |
| `VALIDTO` | `timestamp(6)` |  | [ADEMPIERE.HR_CONCEPT.VALIDTO](../../../source/data-model/hr/hr_concept.md) | `latest."validto"` |
| `ISDEFAULT` | `boolean` |  | [ADEMPIERE.HR_CONCEPT.ISDEFAULT](../../../source/data-model/hr/hr_concept.md) | `CASE latest."isdefault" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.HR_CONCEPT.AD_ORG_ID](../../../source/data-model/hr/hr_concept.md) | `latest."ad_org_id"` |
| `COLUMNTYPE` | `varchar` | not_null, accepted values `A` Amount, `D` Date, `Q` Quantity, `T` Text | [ADEMPIERE.HR_CONCEPT.COLUMNTYPE](../../../source/data-model/hr/hr_concept.md) | `latest."columntype"` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.HR_CONCEPT.CREATED](../../../source/data-model/hr/hr_concept.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.HR_CONCEPT.CREATEDBY](../../../source/data-model/hr/hr_concept.md) | `latest."createdby"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.HR_CONCEPT.DESCRIPTION](../../../source/data-model/hr/hr_concept.md) | `latest."description"` |
| `AD_REFERENCE_ID` | `bigint` | relationships → ADEMPIERE__AD_REFERENCE."AD_REFERENCE_ID" | [ADEMPIERE.HR_CONCEPT.AD_REFERENCE_ID](../../../source/data-model/hr/hr_concept.md) | `latest."ad_reference_id"` |
| `SEQNO` | `bigint` |  | [ADEMPIERE.HR_CONCEPT.SEQNO](../../../source/data-model/hr/hr_concept.md) | `latest."seqno"` |
| `HR_CONCEPT_UU` | `varchar` |  | [ADEMPIERE.HR_CONCEPT.HR_CONCEPT_UU](../../../source/data-model/hr/hr_concept.md) | `latest."hr_concept_uu"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `ACCOUNTSIGN` | accepted values `C` Credit, `D` Debit, `N` Natural | code-list | the application model's list (code-declared; the dictionary can add values) |
| `NAME` | not_null | not-null | the source column is NOT NULL |
| `HR_CONCEPT_CATEGORY_ID` | relationships → ADEMPIERE__HR_CONCEPT_CATEGORY."HR_CONCEPT_CATEGORY_ID" | foreign-key | foreign key HRCONCEPTCATEGORY_HRCONCEPT |
| `HR_CONCEPT_ID` | unique | primary-key | the source's primary key |
| `HR_CONCEPT_ID` | not_null | not-null | the source column is NOT NULL |
| `HR_DEPARTMENT_ID` | relationships → ADEMPIERE__HR_DEPARTMENT."HR_DEPARTMENT_ID" | foreign-key | foreign key HRDEPARTMENT_HRCONCEPT |
| `HR_JOB_ID` | relationships → ADEMPIERE__HR_JOB."HR_JOB_ID" | foreign-key | foreign key HRJOB_HRCONCEPT |
| `HR_PAYROLL_ID` | relationships → ADEMPIERE__HR_PAYROLL."HR_PAYROLL_ID" | foreign-key | foreign key HRPAYROLL_HRCONCEPT |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `TYPE` | not_null | not-null | the source column is NOT NULL |
| `TYPE` | accepted values `C` Concept, `E` Rule Engine, `I` Information, `R` Reference | code-list | the application model's list (code-declared; the dictionary can add values) |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `COLUMNTYPE` | not_null | not-null | the source column is NOT NULL |
| `COLUMNTYPE` | accepted values `A` Amount, `D` Date, `Q` Quantity, `T` Text | code-list | the application model's list (code-declared; the dictionary can add values) |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `AD_REFERENCE_ID` | relationships → ADEMPIERE__AD_REFERENCE."AD_REFERENCE_ID" | foreign-key | foreign key ADREFERENCE_HRCONCEPT |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='HR_CONCEPT') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'HR_CONCEPT') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "HR_CONCEPT_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "ACCOUNTSIGN",
    case "ISREADWRITE" when 'Y' then true when 'N' then false end as "ISREADWRITE",
    case "ISRECEIPT" when 'Y' then true when 'N' then false end as "ISRECEIPT",
    case "ISPAID" when 'Y' then true when 'N' then false end as "ISPAID",
    "VALUE",
    "NAME",
    "HR_CONCEPT_CATEGORY_ID",
    "HR_CONCEPT_ID",
    "HR_DEPARTMENT_ID",
    "HR_JOB_ID",
    "HR_PAYROLL_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "AD_CLIENT_ID",
    case "ISEMPLOYEE" when 'Y' then true when 'N' then false end as "ISEMPLOYEE",
    case "ISPRINTED" when 'Y' then true when 'N' then false end as "ISPRINTED",
    case "ISREGISTERED" when 'Y' then true when 'N' then false end as "ISREGISTERED",
    "TYPE",
    "UPDATED",
    "UPDATEDBY",
    "VALIDFROM",
    "VALIDTO",
    case "ISDEFAULT" when 'Y' then true when 'N' then false end as "ISDEFAULT",
    "AD_ORG_ID",
    "COLUMNTYPE",
    "CREATED",
    "CREATEDBY",
    "DESCRIPTION",
    "AD_REFERENCE_ID",
    "SEQNO",
    "HR_CONCEPT_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
