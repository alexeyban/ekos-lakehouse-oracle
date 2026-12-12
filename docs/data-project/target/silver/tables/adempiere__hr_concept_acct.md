---
title: "ADEMPIERE__HR_CONCEPT_ACCT"
order: 769
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.8d69fd
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__HR_CONCEPT_ACCT

The silver table `silver_ADEMPIERE.HR_CONCEPT_ACCT` holds the source table `ADEMPIERE.HR_CONCEPT_ACCT` cleaned and typed for use: 17 column(s) checked by 20 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.HR_CONCEPT_ACCT](../../../source/data-model/hr/hr_concept_acct.md) |
| Bronze | `bronze_idem_ADEMPIERE.HR_CONCEPT_ACCT` |
| Relation | `silver_ADEMPIERE.HR_CONCEPT_ACCT` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__HR_CONCEPT_ACCT.sql` |
| Materialized | table |
| Key | HR_CONCEPT_ACCT_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `C_BP_GROUP_ID` | `bigint` | relationships → ADEMPIERE__C_BP_GROUP."C_BP_GROUP_ID" | [ADEMPIERE.HR_CONCEPT_ACCT.C_BP_GROUP_ID](../../../source/data-model/hr/hr_concept_acct.md) | `latest."c_bp_group_id"` |
| `ISBALANCING` | `boolean` |  | [ADEMPIERE.HR_CONCEPT_ACCT.ISBALANCING](../../../source/data-model/hr/hr_concept_acct.md) | `CASE latest."isbalancing" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `USER1_ID` | `bigint` | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID" | [ADEMPIERE.HR_CONCEPT_ACCT.USER1_ID](../../../source/data-model/hr/hr_concept_acct.md) | `latest."user1_id"` |
| `USER2_ID` | `bigint` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.HR_CONCEPT_ACCT.USER2_ID](../../../source/data-model/hr/hr_concept_acct.md) | `latest."user2_id"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.HR_CONCEPT_ACCT.CREATEDBY](../../../source/data-model/hr/hr_concept_acct.md) | `latest."createdby"` |
| `HR_CONCEPT_ACCT_ID` | `bigint` | unique, not_null | [ADEMPIERE.HR_CONCEPT_ACCT.HR_CONCEPT_ACCT_ID](../../../source/data-model/hr/hr_concept_acct.md) | `latest."hr_concept_acct_id"` |
| `HR_CONCEPT_ID` | `bigint` | not_null, relationships → ADEMPIERE__HR_CONCEPT."HR_CONCEPT_ID" | [ADEMPIERE.HR_CONCEPT_ACCT.HR_CONCEPT_ID](../../../source/data-model/hr/hr_concept_acct.md) | `latest."hr_concept_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.HR_CONCEPT_ACCT.AD_CLIENT_ID](../../../source/data-model/hr/hr_concept_acct.md) | `latest."ad_client_id"` |
| `HR_REVENUE_ACCT` | `bigint` | not_null, relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.HR_CONCEPT_ACCT.HR_REVENUE_ACCT](../../../source/data-model/hr/hr_concept_acct.md) | `latest."hr_revenue_acct"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.HR_CONCEPT_ACCT.ISACTIVE](../../../source/data-model/hr/hr_concept_acct.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.HR_CONCEPT_ACCT.UPDATED](../../../source/data-model/hr/hr_concept_acct.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.HR_CONCEPT_ACCT.UPDATEDBY](../../../source/data-model/hr/hr_concept_acct.md) | `latest."updatedby"` |
| `HR_EXPENSE_ACCT` | `bigint` | not_null, relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.HR_CONCEPT_ACCT.HR_EXPENSE_ACCT](../../../source/data-model/hr/hr_concept_acct.md) | `latest."hr_expense_acct"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.HR_CONCEPT_ACCT.AD_ORG_ID](../../../source/data-model/hr/hr_concept_acct.md) | `latest."ad_org_id"` |
| `C_ACCTSCHEMA_ID` | `bigint` | not_null, relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID" | [ADEMPIERE.HR_CONCEPT_ACCT.C_ACCTSCHEMA_ID](../../../source/data-model/hr/hr_concept_acct.md) | `latest."c_acctschema_id"` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.HR_CONCEPT_ACCT.CREATED](../../../source/data-model/hr/hr_concept_acct.md) | `latest."created"` |
| `HR_CONCEPT_ACCT_UU` | `varchar` |  | [ADEMPIERE.HR_CONCEPT_ACCT.HR_CONCEPT_ACCT_UU](../../../source/data-model/hr/hr_concept_acct.md) | `latest."hr_concept_acct_uu"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `C_BP_GROUP_ID` | relationships → ADEMPIERE__C_BP_GROUP."C_BP_GROUP_ID" | foreign-key | foreign key CBPGROUP_HRCONCEPTACCT |
| `USER1_ID` | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID" | foreign-key | foreign key USER1_HRCONCEPTACCT |
| `USER2_ID` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key USE_HRCONCEPTACCT |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `HR_CONCEPT_ACCT_ID` | unique | primary-key | the source's primary key |
| `HR_CONCEPT_ACCT_ID` | not_null | not-null | the source column is NOT NULL |
| `HR_CONCEPT_ID` | not_null | not-null | the source column is NOT NULL |
| `HR_CONCEPT_ID` | relationships → ADEMPIERE__HR_CONCEPT."HR_CONCEPT_ID" | foreign-key | foreign key HRCONCEPT_HRCONCEPTACCT |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `HR_REVENUE_ACCT` | not_null | not-null | the source column is NOT NULL |
| `HR_REVENUE_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key HRREVENUE_HRCONCEPTACCT |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `HR_EXPENSE_ACCT` | not_null | not-null | the source column is NOT NULL |
| `HR_EXPENSE_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key HREXPENSE_HRCONCEPTACCT |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `C_ACCTSCHEMA_ID` | not_null | not-null | the source column is NOT NULL |
| `C_ACCTSCHEMA_ID` | relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID" | foreign-key | foreign key CACCTSCHEMA_HRCONCEPTACCT |
| `CREATED` | not_null | not-null | the source column is NOT NULL |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='HR_CONCEPT_ACCT') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'HR_CONCEPT_ACCT') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "HR_CONCEPT_ACCT_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "C_BP_GROUP_ID",
    case "ISBALANCING" when 'Y' then true when 'N' then false end as "ISBALANCING",
    "USER1_ID",
    "USER2_ID",
    "CREATEDBY",
    "HR_CONCEPT_ACCT_ID",
    "HR_CONCEPT_ID",
    "AD_CLIENT_ID",
    "HR_REVENUE_ACCT",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "UPDATED",
    "UPDATEDBY",
    "HR_EXPENSE_ACCT",
    "AD_ORG_ID",
    "C_ACCTSCHEMA_ID",
    "CREATED",
    "HR_CONCEPT_ACCT_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
