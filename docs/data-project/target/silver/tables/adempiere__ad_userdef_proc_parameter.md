---
title: "ADEMPIERE__AD_USERDEF_PROC_PARAMETER"
order: 402
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.8638ae
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__AD_USERDEF_PROC_PARAMETER

The silver table `silver_ADEMPIERE.AD_USERDEF_PROC_PARAMETER` holds the source table `ADEMPIERE.AD_USERDEF_PROC_PARAMETER` cleaned and typed for use: 32 column(s) checked by 18 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.AD_USERDEF_PROC_PARAMETER](../../../source/data-model/ad/ad_userdef_proc_parameter.md) |
| Bronze | `bronze_idem_ADEMPIERE.AD_USERDEF_PROC_PARAMETER` |
| Relation | `silver_ADEMPIERE.AD_USERDEF_PROC_PARAMETER` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__AD_USERDEF_PROC_PARAMETER.sql` |
| Materialized | table |
| Key | AD_USERDEF_PROC_PARAMETER_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `AD_USERDEF_PROC_PARAMETER_ID` | `bigint` | unique, not_null | [ADEMPIERE.AD_USERDEF_PROC_PARAMETER.AD_USERDEF_PROC_PARAMETER_ID](../../../source/data-model/ad/ad_userdef_proc_parameter.md) | `latest."ad_userdef_proc_parameter_id"` |
| `AD_USERDEF_PROC_PARAMETER_UU` | `varchar` |  | [ADEMPIERE.AD_USERDEF_PROC_PARAMETER.AD_USERDEF_PROC_PARAMETER_UU](../../../source/data-model/ad/ad_userdef_proc_parameter.md) | `latest."ad_userdef_proc_parameter_uu"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.AD_USERDEF_PROC_PARAMETER.AD_CLIENT_ID](../../../source/data-model/ad/ad_userdef_proc_parameter.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.AD_USERDEF_PROC_PARAMETER.AD_ORG_ID](../../../source/data-model/ad/ad_userdef_proc_parameter.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.AD_USERDEF_PROC_PARAMETER.ISACTIVE](../../../source/data-model/ad/ad_userdef_proc_parameter.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_USERDEF_PROC_PARAMETER.CREATED](../../../source/data-model/ad/ad_userdef_proc_parameter.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.AD_USERDEF_PROC_PARAMETER.CREATEDBY](../../../source/data-model/ad/ad_userdef_proc_parameter.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_USERDEF_PROC_PARAMETER.UPDATED](../../../source/data-model/ad/ad_userdef_proc_parameter.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.AD_USERDEF_PROC_PARAMETER.UPDATEDBY](../../../source/data-model/ad/ad_userdef_proc_parameter.md) | `latest."updatedby"` |
| `AD_USERDEF_PROC_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_USERDEF_PROC."AD_USERDEF_PROC_ID" | [ADEMPIERE.AD_USERDEF_PROC_PARAMETER.AD_USERDEF_PROC_ID](../../../source/data-model/ad/ad_userdef_proc_parameter.md) | `latest."ad_userdef_proc_id"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.AD_USERDEF_PROC_PARAMETER.DESCRIPTION](../../../source/data-model/ad/ad_userdef_proc_parameter.md) | `latest."description"` |
| `HELP` | `varchar` |  | [ADEMPIERE.AD_USERDEF_PROC_PARAMETER.HELP](../../../source/data-model/ad/ad_userdef_proc_parameter.md) | `latest."help"` |
| `ISDISPLAYED` | `boolean` |  | [ADEMPIERE.AD_USERDEF_PROC_PARAMETER.ISDISPLAYED](../../../source/data-model/ad/ad_userdef_proc_parameter.md) | `CASE latest."isdisplayed" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `DISPLAYLOGIC` | `varchar` |  | [ADEMPIERE.AD_USERDEF_PROC_PARAMETER.DISPLAYLOGIC](../../../source/data-model/ad/ad_userdef_proc_parameter.md) | `latest."displaylogic"` |
| `DEFAULTVALUE` | `varchar` |  | [ADEMPIERE.AD_USERDEF_PROC_PARAMETER.DEFAULTVALUE](../../../source/data-model/ad/ad_userdef_proc_parameter.md) | `latest."defaultvalue"` |
| `AD_PROCESS_PARA_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_PROCESS_PARA."AD_PROCESS_PARA_ID" | [ADEMPIERE.AD_USERDEF_PROC_PARAMETER.AD_PROCESS_PARA_ID](../../../source/data-model/ad/ad_userdef_proc_parameter.md) | `latest."ad_process_para_id"` |
| `NAME` | `varchar` |  | [ADEMPIERE.AD_USERDEF_PROC_PARAMETER.NAME](../../../source/data-model/ad/ad_userdef_proc_parameter.md) | `latest."name"` |
| `READONLYLOGIC` | `varchar` |  | [ADEMPIERE.AD_USERDEF_PROC_PARAMETER.READONLYLOGIC](../../../source/data-model/ad/ad_userdef_proc_parameter.md) | `latest."readonlylogic"` |
| `MANDATORYLOGIC` | `varchar` |  | [ADEMPIERE.AD_USERDEF_PROC_PARAMETER.MANDATORYLOGIC](../../../source/data-model/ad/ad_userdef_proc_parameter.md) | `latest."mandatorylogic"` |
| `AD_REFERENCE_ID` | `bigint` | relationships → ADEMPIERE__AD_REFERENCE."AD_REFERENCE_ID" | [ADEMPIERE.AD_USERDEF_PROC_PARAMETER.AD_REFERENCE_ID](../../../source/data-model/ad/ad_userdef_proc_parameter.md) | `latest."ad_reference_id"` |
| `AD_REFERENCE_VALUE_ID` | `bigint` | relationships → ADEMPIERE__AD_REFERENCE."AD_REFERENCE_ID" | [ADEMPIERE.AD_USERDEF_PROC_PARAMETER.AD_REFERENCE_VALUE_ID](../../../source/data-model/ad/ad_userdef_proc_parameter.md) | `latest."ad_reference_value_id"` |
| `AD_VAL_RULE_ID` | `bigint` | relationships → ADEMPIERE__AD_VAL_RULE."AD_VAL_RULE_ID" | [ADEMPIERE.AD_USERDEF_PROC_PARAMETER.AD_VAL_RULE_ID](../../../source/data-model/ad/ad_userdef_proc_parameter.md) | `latest."ad_val_rule_id"` |
| `DEFAULTVALUE2` | `varchar` |  | [ADEMPIERE.AD_USERDEF_PROC_PARAMETER.DEFAULTVALUE2](../../../source/data-model/ad/ad_userdef_proc_parameter.md) | `latest."defaultvalue2"` |
| `PLACEHOLDER` | `varchar` |  | [ADEMPIERE.AD_USERDEF_PROC_PARAMETER.PLACEHOLDER](../../../source/data-model/ad/ad_userdef_proc_parameter.md) | `latest."placeholder"` |
| `PLACEHOLDER2` | `varchar` |  | [ADEMPIERE.AD_USERDEF_PROC_PARAMETER.PLACEHOLDER2](../../../source/data-model/ad/ad_userdef_proc_parameter.md) | `latest."placeholder2"` |
| `ISRANGE` | `boolean` |  | [ADEMPIERE.AD_USERDEF_PROC_PARAMETER.ISRANGE](../../../source/data-model/ad/ad_userdef_proc_parameter.md) | `CASE latest."isrange" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISMANDATORY` | `varchar` | accepted values `N` No, `Y` Yes | [ADEMPIERE.AD_USERDEF_PROC_PARAMETER.ISMANDATORY](../../../source/data-model/ad/ad_userdef_proc_parameter.md) | `latest."ismandatory"` |
| `VALUEMIN` | `varchar` |  | [ADEMPIERE.AD_USERDEF_PROC_PARAMETER.VALUEMIN](../../../source/data-model/ad/ad_userdef_proc_parameter.md) | `latest."valuemin"` |
| `VALUEMAX` | `varchar` |  | [ADEMPIERE.AD_USERDEF_PROC_PARAMETER.VALUEMAX](../../../source/data-model/ad/ad_userdef_proc_parameter.md) | `latest."valuemax"` |
| `SEQNO` | `bigint` |  | [ADEMPIERE.AD_USERDEF_PROC_PARAMETER.SEQNO](../../../source/data-model/ad/ad_userdef_proc_parameter.md) | `latest."seqno"` |
| `VFORMAT` | `varchar` |  | [ADEMPIERE.AD_USERDEF_PROC_PARAMETER.VFORMAT](../../../source/data-model/ad/ad_userdef_proc_parameter.md) | `latest."vformat"` |
| `AD_FIELDGROUP_ID` | `bigint` | relationships → ADEMPIERE__AD_FIELDGROUP."AD_FIELDGROUP_ID" | [ADEMPIERE.AD_USERDEF_PROC_PARAMETER.AD_FIELDGROUP_ID](../../../source/data-model/ad/ad_userdef_proc_parameter.md) | `latest."ad_fieldgroup_id"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `AD_USERDEF_PROC_PARAMETER_ID` | unique | primary-key | the source's primary key |
| `AD_USERDEF_PROC_PARAMETER_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `AD_USERDEF_PROC_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_USERDEF_PROC_ID` | relationships → ADEMPIERE__AD_USERDEF_PROC."AD_USERDEF_PROC_ID" | foreign-key | foreign key ADUSERDEFPROC_ADUSERDEFPROCPAR |
| `AD_PROCESS_PARA_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_PROCESS_PARA_ID` | relationships → ADEMPIERE__AD_PROCESS_PARA."AD_PROCESS_PARA_ID" | foreign-key | foreign key ADPROCESSPARA_ADUSERDEFPROCPAR |
| `AD_REFERENCE_ID` | relationships → ADEMPIERE__AD_REFERENCE."AD_REFERENCE_ID" | foreign-key | foreign key ADREFERENCE_ADUSERDEFPROCPARAM |
| `AD_REFERENCE_VALUE_ID` | relationships → ADEMPIERE__AD_REFERENCE."AD_REFERENCE_ID" | foreign-key | foreign key ADREFERENCEVALUE_ADUSERDEFPROC |
| `AD_VAL_RULE_ID` | relationships → ADEMPIERE__AD_VAL_RULE."AD_VAL_RULE_ID" | foreign-key | foreign key ADVALRULE_ADUSERDEFPROCPARAMET |
| `ISMANDATORY` | accepted values `N` No, `Y` Yes | code-list | the application model's list (code-declared; the dictionary can add values) |
| `AD_FIELDGROUP_ID` | relationships → ADEMPIERE__AD_FIELDGROUP."AD_FIELDGROUP_ID" | foreign-key | foreign key ADFIELDGROUP_ADUSERDEFPROCPARA |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='AD_USERDEF_PROC_PARAMETER') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'AD_USERDEF_PROC_PARAMETER') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "AD_USERDEF_PROC_PARAMETER_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "AD_USERDEF_PROC_PARAMETER_ID",
    "AD_USERDEF_PROC_PARAMETER_UU",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "AD_USERDEF_PROC_ID",
    "DESCRIPTION",
    "HELP",
    case "ISDISPLAYED" when 'Y' then true when 'N' then false end as "ISDISPLAYED",
    "DISPLAYLOGIC",
    "DEFAULTVALUE",
    "AD_PROCESS_PARA_ID",
    "NAME",
    "READONLYLOGIC",
    "MANDATORYLOGIC",
    "AD_REFERENCE_ID",
    "AD_REFERENCE_VALUE_ID",
    "AD_VAL_RULE_ID",
    "DEFAULTVALUE2",
    "PLACEHOLDER",
    "PLACEHOLDER2",
    case "ISRANGE" when 'Y' then true when 'N' then false end as "ISRANGE",
    "ISMANDATORY",
    "VALUEMIN",
    "VALUEMAX",
    "SEQNO",
    "VFORMAT",
    "AD_FIELDGROUP_ID",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
