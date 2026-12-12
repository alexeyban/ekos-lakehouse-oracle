---
title: "ADEMPIERE__HR_PAYROLLCONCEPT"
order: 781
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.0185a3
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__HR_PAYROLLCONCEPT

The silver table `silver_ADEMPIERE.HR_PAYROLLCONCEPT` holds the source table `ADEMPIERE.HR_PAYROLLCONCEPT` cleaned and typed for use: 17 column(s) checked by 15 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.HR_PAYROLLCONCEPT](../../../source/data-model/hr/hr_payrollconcept.md) |
| Bronze | `bronze_idem_ADEMPIERE.HR_PAYROLLCONCEPT` |
| Relation | `silver_ADEMPIERE.HR_PAYROLLCONCEPT` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__HR_PAYROLLCONCEPT.sql` |
| Materialized | table |
| Key | HR_PAYROLLCONCEPT_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `NAME` | `varchar` |  | [ADEMPIERE.HR_PAYROLLCONCEPT.NAME](../../../source/data-model/hr/hr_payrollconcept.md) | `latest."name"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.HR_PAYROLLCONCEPT.AD_ORG_ID](../../../source/data-model/hr/hr_payrollconcept.md) | `latest."ad_org_id"` |
| `AD_RULE_ID` | `bigint` | relationships → ADEMPIERE__AD_RULE."AD_RULE_ID" | [ADEMPIERE.HR_PAYROLLCONCEPT.AD_RULE_ID](../../../source/data-model/hr/hr_payrollconcept.md) | `latest."ad_rule_id"` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.HR_PAYROLLCONCEPT.CREATED](../../../source/data-model/hr/hr_payrollconcept.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.HR_PAYROLLCONCEPT.CREATEDBY](../../../source/data-model/hr/hr_payrollconcept.md) | `latest."createdby"` |
| `HR_CONCEPT_ID` | `bigint` | not_null, relationships → ADEMPIERE__HR_CONCEPT."HR_CONCEPT_ID" | [ADEMPIERE.HR_PAYROLLCONCEPT.HR_CONCEPT_ID](../../../source/data-model/hr/hr_payrollconcept.md) | `latest."hr_concept_id"` |
| `HR_PAYROLLCONCEPT_ID` | `bigint` | unique, not_null | [ADEMPIERE.HR_PAYROLLCONCEPT.HR_PAYROLLCONCEPT_ID](../../../source/data-model/hr/hr_payrollconcept.md) | `latest."hr_payrollconcept_id"` |
| `HR_PAYROLL_ID` | `bigint` | not_null, relationships → ADEMPIERE__HR_PAYROLL."HR_PAYROLL_ID" | [ADEMPIERE.HR_PAYROLLCONCEPT.HR_PAYROLL_ID](../../../source/data-model/hr/hr_payrollconcept.md) | `latest."hr_payroll_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.HR_PAYROLLCONCEPT.ISACTIVE](../../../source/data-model/hr/hr_payrollconcept.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISDISPLAYED` | `boolean` |  | [ADEMPIERE.HR_PAYROLLCONCEPT.ISDISPLAYED](../../../source/data-model/hr/hr_payrollconcept.md) | `CASE latest."isdisplayed" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISINCLUDE` | `boolean` |  | [ADEMPIERE.HR_PAYROLLCONCEPT.ISINCLUDE](../../../source/data-model/hr/hr_payrollconcept.md) | `CASE latest."isinclude" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISPRINTED` | `boolean` | not_null | [ADEMPIERE.HR_PAYROLLCONCEPT.ISPRINTED](../../../source/data-model/hr/hr_payrollconcept.md) | `CASE latest."isprinted" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `SEQNO` | `bigint` |  | [ADEMPIERE.HR_PAYROLLCONCEPT.SEQNO](../../../source/data-model/hr/hr_payrollconcept.md) | `latest."seqno"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.HR_PAYROLLCONCEPT.UPDATED](../../../source/data-model/hr/hr_payrollconcept.md) | `latest."updated"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.HR_PAYROLLCONCEPT.AD_CLIENT_ID](../../../source/data-model/hr/hr_payrollconcept.md) | `latest."ad_client_id"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.HR_PAYROLLCONCEPT.UPDATEDBY](../../../source/data-model/hr/hr_payrollconcept.md) | `latest."updatedby"` |
| `HR_PAYROLLCONCEPT_UU` | `varchar` |  | [ADEMPIERE.HR_PAYROLLCONCEPT.HR_PAYROLLCONCEPT_UU](../../../source/data-model/hr/hr_payrollconcept.md) | `latest."hr_payrollconcept_uu"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_RULE_ID` | relationships → ADEMPIERE__AD_RULE."AD_RULE_ID" | foreign-key | foreign key ADRULE_HRPAYROLLCONCEPT |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `HR_CONCEPT_ID` | not_null | not-null | the source column is NOT NULL |
| `HR_CONCEPT_ID` | relationships → ADEMPIERE__HR_CONCEPT."HR_CONCEPT_ID" | foreign-key | foreign key HRCONCEPT_HRPAYROLLCONCEPT |
| `HR_PAYROLLCONCEPT_ID` | unique | primary-key | the source's primary key |
| `HR_PAYROLLCONCEPT_ID` | not_null | not-null | the source column is NOT NULL |
| `HR_PAYROLL_ID` | not_null | not-null | the source column is NOT NULL |
| `HR_PAYROLL_ID` | relationships → ADEMPIERE__HR_PAYROLL."HR_PAYROLL_ID" | foreign-key | foreign key HRPAYROLL_HRPAYROLLCONCEPT |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `ISPRINTED` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='HR_PAYROLLCONCEPT') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'HR_PAYROLLCONCEPT') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "HR_PAYROLLCONCEPT_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "NAME",
    "AD_ORG_ID",
    "AD_RULE_ID",
    "CREATED",
    "CREATEDBY",
    "HR_CONCEPT_ID",
    "HR_PAYROLLCONCEPT_ID",
    "HR_PAYROLL_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    case "ISDISPLAYED" when 'Y' then true when 'N' then false end as "ISDISPLAYED",
    case "ISINCLUDE" when 'Y' then true when 'N' then false end as "ISINCLUDE",
    case "ISPRINTED" when 'Y' then true when 'N' then false end as "ISPRINTED",
    "SEQNO",
    "UPDATED",
    "AD_CLIENT_ID",
    "UPDATEDBY",
    "HR_PAYROLLCONCEPT_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
