---
title: "ADEMPIERE__HR_MOVEMENT"
order: 779
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.806017
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__HR_MOVEMENT

|  |  |
|---|---|
| Source | [ADEMPIERE.HR_MOVEMENT](../../../source/tables/adempiere.hr_movement.md) |
| Bronze | `bronze_idem_ADEMPIERE.HR_MOVEMENT` |
| Relation | `silver_ADEMPIERE.HR_MOVEMENT` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__HR_MOVEMENT.sql` |
| Materialized | table |
| Key | HR_MOVEMENT_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `ISREGISTERED` | `boolean` |  |  | [ADEMPIERE.HR_MOVEMENT.ISREGISTERED](../../../source/tables/adempiere.hr_movement.md) | `CASE latest."isregistered" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `HR_CONCEPT_CATEGORY_ID` | `bigint` |  | relationships → ADEMPIERE__HR_CONCEPT_CATEGORY."HR_CONCEPT_CATEGORY_ID" | [ADEMPIERE.HR_MOVEMENT.HR_CONCEPT_CATEGORY_ID](../../../source/tables/adempiere.hr_movement.md) | `latest."hr_concept_category_id"` |
| `HR_PROCESS_ID` | `bigint` |  | relationships → ADEMPIERE__HR_PROCESS."HR_PROCESS_ID" | [ADEMPIERE.HR_MOVEMENT.HR_PROCESS_ID](../../../source/tables/adempiere.hr_movement.md) | `latest."hr_process_id"` |
| `C_BPARTNER_ID` | `bigint` |  | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | [ADEMPIERE.HR_MOVEMENT.C_BPARTNER_ID](../../../source/tables/adempiere.hr_movement.md) | `latest."c_bpartner_id"` |
| `HR_CONCEPT_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__HR_CONCEPT."HR_CONCEPT_ID" | [ADEMPIERE.HR_MOVEMENT.HR_CONCEPT_ID](../../../source/tables/adempiere.hr_movement.md) | `latest."hr_concept_id"` |
| `COLUMNTYPE` | `varchar` |  | accepted_values ['A', 'D', 'Q', 'T'] | [ADEMPIERE.HR_MOVEMENT.COLUMNTYPE](../../../source/tables/adempiere.hr_movement.md) | `latest."columntype"` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.HR_MOVEMENT.CREATED](../../../source/tables/adempiere.hr_movement.md) | `latest."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.HR_MOVEMENT.CREATEDBY](../../../source/tables/adempiere.hr_movement.md) | `latest."createdby"` |
| `DESCRIPTION` | `varchar` |  |  | [ADEMPIERE.HR_MOVEMENT.DESCRIPTION](../../../source/tables/adempiere.hr_movement.md) | `latest."description"` |
| `HR_DEPARTMENT_ID` | `bigint` |  | relationships → ADEMPIERE__HR_DEPARTMENT."HR_DEPARTMENT_ID" | [ADEMPIERE.HR_MOVEMENT.HR_DEPARTMENT_ID](../../../source/tables/adempiere.hr_movement.md) | `latest."hr_department_id"` |
| `HR_JOB_ID` | `bigint` |  | relationships → ADEMPIERE__HR_JOB."HR_JOB_ID" | [ADEMPIERE.HR_MOVEMENT.HR_JOB_ID](../../../source/tables/adempiere.hr_movement.md) | `latest."hr_job_id"` |
| `HR_MOVEMENT_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.HR_MOVEMENT.HR_MOVEMENT_ID](../../../source/tables/adempiere.hr_movement.md) | `latest."hr_movement_id"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.HR_MOVEMENT.ISACTIVE](../../../source/tables/adempiere.hr_movement.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISPRINTED` | `boolean` |  |  | [ADEMPIERE.HR_MOVEMENT.ISPRINTED](../../../source/tables/adempiere.hr_movement.md) | `CASE latest."isprinted" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `PROCESSED` | `boolean` |  | not_null | [ADEMPIERE.HR_MOVEMENT.PROCESSED](../../../source/tables/adempiere.hr_movement.md) | `CASE latest."processed" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `QTY` | `decimal(38,10)` |  |  | [ADEMPIERE.HR_MOVEMENT.QTY](../../../source/tables/adempiere.hr_movement.md) | `latest."qty"` |
| `SERVICEDATE` | `timestamp(6)` |  |  | [ADEMPIERE.HR_MOVEMENT.SERVICEDATE](../../../source/tables/adempiere.hr_movement.md) | `latest."servicedate"` |
| `TEXTMSG` | `varchar` |  |  | [ADEMPIERE.HR_MOVEMENT.TEXTMSG](../../../source/tables/adempiere.hr_movement.md) | `latest."textmsg"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.HR_MOVEMENT.UPDATED](../../../source/tables/adempiere.hr_movement.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.HR_MOVEMENT.UPDATEDBY](../../../source/tables/adempiere.hr_movement.md) | `latest."updatedby"` |
| `VALIDFROM` | `timestamp(6)` |  | not_null | [ADEMPIERE.HR_MOVEMENT.VALIDFROM](../../../source/tables/adempiere.hr_movement.md) | `latest."validfrom"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.HR_MOVEMENT.AD_CLIENT_ID](../../../source/tables/adempiere.hr_movement.md) | `latest."ad_client_id"` |
| `VALIDTO` | `timestamp(6)` |  |  | [ADEMPIERE.HR_MOVEMENT.VALIDTO](../../../source/tables/adempiere.hr_movement.md) | `latest."validto"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.HR_MOVEMENT.AD_ORG_ID](../../../source/tables/adempiere.hr_movement.md) | `latest."ad_org_id"` |
| `AD_RULE_ID` | `bigint` |  | relationships → ADEMPIERE__AD_RULE."AD_RULE_ID" | [ADEMPIERE.HR_MOVEMENT.AD_RULE_ID](../../../source/tables/adempiere.hr_movement.md) | `latest."ad_rule_id"` |
| `AMOUNT` | `decimal(38,10)` |  |  | [ADEMPIERE.HR_MOVEMENT.AMOUNT](../../../source/tables/adempiere.hr_movement.md) | `latest."amount"` |
| `C_ACTIVITY_ID` | `bigint` |  | relationships → ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID" | [ADEMPIERE.HR_MOVEMENT.C_ACTIVITY_ID](../../../source/tables/adempiere.hr_movement.md) | `latest."c_activity_id"` |
| `C_CAMPAIGN_ID` | `bigint` |  | relationships → ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID" | [ADEMPIERE.HR_MOVEMENT.C_CAMPAIGN_ID](../../../source/tables/adempiere.hr_movement.md) | `latest."c_campaign_id"` |
| `AD_ORGTRX_ID` | `bigint` |  | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | [ADEMPIERE.HR_MOVEMENT.AD_ORGTRX_ID](../../../source/tables/adempiere.hr_movement.md) | `latest."ad_orgtrx_id"` |
| `C_PROJECTPHASE_ID` | `bigint` |  | relationships → ADEMPIERE__C_PROJECTPHASE."C_PROJECTPHASE_ID" | [ADEMPIERE.HR_MOVEMENT.C_PROJECTPHASE_ID](../../../source/tables/adempiere.hr_movement.md) | `latest."c_projectphase_id"` |
| `C_PROJECTTASK_ID` | `bigint` |  | relationships → ADEMPIERE__C_PROJECTTASK."C_PROJECTTASK_ID" | [ADEMPIERE.HR_MOVEMENT.C_PROJECTTASK_ID](../../../source/tables/adempiere.hr_movement.md) | `latest."c_projecttask_id"` |
| `C_PROJECT_ID` | `bigint` |  | relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID" | [ADEMPIERE.HR_MOVEMENT.C_PROJECT_ID](../../../source/tables/adempiere.hr_movement.md) | `latest."c_project_id"` |
| `USER1_ID` | `bigint` |  | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID" | [ADEMPIERE.HR_MOVEMENT.USER1_ID](../../../source/tables/adempiere.hr_movement.md) | `latest."user1_id"` |
| `USER2_ID` | `bigint` |  | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID" | [ADEMPIERE.HR_MOVEMENT.USER2_ID](../../../source/tables/adempiere.hr_movement.md) | `latest."user2_id"` |
| `PP_COST_COLLECTOR_ID` | `bigint` |  | relationships → ADEMPIERE__PP_COST_COLLECTOR."PP_COST_COLLECTOR_ID" | [ADEMPIERE.HR_MOVEMENT.PP_COST_COLLECTOR_ID](../../../source/tables/adempiere.hr_movement.md) | `latest."pp_cost_collector_id"` |
| `C_BP_GROUP_ID` | `bigint` |  | relationships → ADEMPIERE__C_BP_GROUP."C_BP_GROUP_ID" | [ADEMPIERE.HR_MOVEMENT.C_BP_GROUP_ID](../../../source/tables/adempiere.hr_movement.md) | `latest."c_bp_group_id"` |
| `C_BP_BANKACCOUNT_ID` | `bigint` |  | relationships → ADEMPIERE__C_BP_BANKACCOUNT."C_BP_BANKACCOUNT_ID" | [ADEMPIERE.HR_MOVEMENT.C_BP_BANKACCOUNT_ID](../../../source/tables/adempiere.hr_movement.md) | `latest."c_bp_bankaccount_id"` |
| `ACCOUNTSIGN` | `varchar` |  | accepted_values ['C', 'D', 'N'] | [ADEMPIERE.HR_MOVEMENT.ACCOUNTSIGN](../../../source/tables/adempiere.hr_movement.md) | `latest."accountsign"` |
| `HR_MOVEMENT_UU` | `varchar` |  |  | [ADEMPIERE.HR_MOVEMENT.HR_MOVEMENT_UU](../../../source/tables/adempiere.hr_movement.md) | `latest."hr_movement_uu"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `HR_CONCEPT_CATEGORY_ID` | relationships → ADEMPIERE__HR_CONCEPT_CATEGORY."HR_CONCEPT_CATEGORY_ID" | foreign-key | foreign key HRCONCEPTCATEGORY_HRMOVEMENT | — |
| `HR_PROCESS_ID` | relationships → ADEMPIERE__HR_PROCESS."HR_PROCESS_ID" | foreign-key | foreign key HRPROCESS_HRMOVEMENT | — |
| `C_BPARTNER_ID` | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | foreign-key | foreign key CBPARTNER_HRMOVEMENT | — |
| `HR_CONCEPT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `HR_CONCEPT_ID` | relationships → ADEMPIERE__HR_CONCEPT."HR_CONCEPT_ID" | foreign-key | foreign key HRCONCEPT_HRMOVEMENT | — |
| `COLUMNTYPE` | accepted_values ['A', 'D', 'Q', 'T'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `HR_DEPARTMENT_ID` | relationships → ADEMPIERE__HR_DEPARTMENT."HR_DEPARTMENT_ID" | foreign-key | foreign key HRDEPARTMENT_HRMOVEMENT | — |
| `HR_JOB_ID` | relationships → ADEMPIERE__HR_JOB."HR_JOB_ID" | foreign-key | foreign key HRJOB_HRMOVEMENT | — |
| `HR_MOVEMENT_ID` | unique | primary-key | the source's primary key | — |
| `HR_MOVEMENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `PROCESSED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `VALIDFROM` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_RULE_ID` | relationships → ADEMPIERE__AD_RULE."AD_RULE_ID" | foreign-key | foreign key ADRULE_HRMOVEMENT | — |
| `C_ACTIVITY_ID` | relationships → ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID" | foreign-key | foreign key CACTIVITY_HRMOVEMENT | — |
| `C_CAMPAIGN_ID` | relationships → ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID" | foreign-key | foreign key CCAMPAIGN_HRMOVEMENT | — |
| `AD_ORGTRX_ID` | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | foreign-key | foreign key ADORGTRX_HRMOVEMENT | — |
| `C_PROJECTPHASE_ID` | relationships → ADEMPIERE__C_PROJECTPHASE."C_PROJECTPHASE_ID" | foreign-key | foreign key CPROJECTPHASE_HRMOVEMENT | — |
| `C_PROJECTTASK_ID` | relationships → ADEMPIERE__C_PROJECTTASK."C_PROJECTTASK_ID" | foreign-key | foreign key CPROJECTTASK_HRMOVEMENT | — |
| `C_PROJECT_ID` | relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID" | foreign-key | foreign key CPROJECT_HRMOVEMENT | — |
| `USER1_ID` | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID" | foreign-key | foreign key USER1_HRMOVEMENT | — |
| `USER2_ID` | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID" | foreign-key | foreign key USER2_HRMOVEMENT | — |
| `PP_COST_COLLECTOR_ID` | relationships → ADEMPIERE__PP_COST_COLLECTOR."PP_COST_COLLECTOR_ID" | foreign-key | foreign key PPCOSTCOLLECTOR_HRMOVEMENT | — |
| `C_BP_GROUP_ID` | relationships → ADEMPIERE__C_BP_GROUP."C_BP_GROUP_ID" | foreign-key | foreign key CBPGROUP_HRMOVEMENT | — |
| `C_BP_BANKACCOUNT_ID` | relationships → ADEMPIERE__C_BP_BANKACCOUNT."C_BP_BANKACCOUNT_ID" | foreign-key | foreign key CBPBANKACCOUNT_HRMOVEMENT | — |
| `ACCOUNTSIGN` | accepted_values ['C', 'D', 'N'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='HR_MOVEMENT') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'HR_MOVEMENT') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "HR_MOVEMENT_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    case "ISREGISTERED" when 'Y' then true when 'N' then false end as "ISREGISTERED",
    "HR_CONCEPT_CATEGORY_ID",
    "HR_PROCESS_ID",
    "C_BPARTNER_ID",
    "HR_CONCEPT_ID",
    "COLUMNTYPE",
    "CREATED",
    "CREATEDBY",
    "DESCRIPTION",
    "HR_DEPARTMENT_ID",
    "HR_JOB_ID",
    "HR_MOVEMENT_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    case "ISPRINTED" when 'Y' then true when 'N' then false end as "ISPRINTED",
    case "PROCESSED" when 'Y' then true when 'N' then false end as "PROCESSED",
    "QTY",
    "SERVICEDATE",
    "TEXTMSG",
    "UPDATED",
    "UPDATEDBY",
    "VALIDFROM",
    "AD_CLIENT_ID",
    "VALIDTO",
    "AD_ORG_ID",
    "AD_RULE_ID",
    "AMOUNT",
    "C_ACTIVITY_ID",
    "C_CAMPAIGN_ID",
    "AD_ORGTRX_ID",
    "C_PROJECTPHASE_ID",
    "C_PROJECTTASK_ID",
    "C_PROJECT_ID",
    "USER1_ID",
    "USER2_ID",
    "PP_COST_COLLECTOR_ID",
    "C_BP_GROUP_ID",
    "C_BP_BANKACCOUNT_ID",
    "ACCOUNTSIGN",
    "HR_MOVEMENT_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
