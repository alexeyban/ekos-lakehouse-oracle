---
title: "ADEMPIERE__AD_USERDEF_INFO_COLUMN"
order: 399
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.e5f063
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__AD_USERDEF_INFO_COLUMN

The silver table `silver_ADEMPIERE.AD_USERDEF_INFO_COLUMN` holds the source table `ADEMPIERE.AD_USERDEF_INFO_COLUMN` cleaned and typed for use: 32 column(s) checked by 24 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.AD_USERDEF_INFO_COLUMN](../../../source/data-model/ad/ad_userdef_info_column.md) |
| Bronze | `bronze_idem_ADEMPIERE.AD_USERDEF_INFO_COLUMN` |
| Relation | `silver_ADEMPIERE.AD_USERDEF_INFO_COLUMN` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__AD_USERDEF_INFO_COLUMN.sql` |
| Materialized | table |
| Key | AD_USERDEF_INFO_COLUMN_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `AD_USERDEF_INFO_COLUMN_ID` | `bigint` | unique, not_null | [ADEMPIERE.AD_USERDEF_INFO_COLUMN.AD_USERDEF_INFO_COLUMN_ID](../../../source/data-model/ad/ad_userdef_info_column.md) | `latest."ad_userdef_info_column_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.AD_USERDEF_INFO_COLUMN.AD_CLIENT_ID](../../../source/data-model/ad/ad_userdef_info_column.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.AD_USERDEF_INFO_COLUMN.AD_ORG_ID](../../../source/data-model/ad/ad_userdef_info_column.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.AD_USERDEF_INFO_COLUMN.ISACTIVE](../../../source/data-model/ad/ad_userdef_info_column.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_USERDEF_INFO_COLUMN.CREATED](../../../source/data-model/ad/ad_userdef_info_column.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.AD_USERDEF_INFO_COLUMN.CREATEDBY](../../../source/data-model/ad/ad_userdef_info_column.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_USERDEF_INFO_COLUMN.UPDATED](../../../source/data-model/ad/ad_userdef_info_column.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.AD_USERDEF_INFO_COLUMN.UPDATEDBY](../../../source/data-model/ad/ad_userdef_info_column.md) | `latest."updatedby"` |
| `AD_INFOCOLUMN_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_INFOCOLUMN."AD_INFOCOLUMN_ID" | [ADEMPIERE.AD_USERDEF_INFO_COLUMN.AD_INFOCOLUMN_ID](../../../source/data-model/ad/ad_userdef_info_column.md) | `latest."ad_infocolumn_id"` |
| `NAME` | `varchar` |  | [ADEMPIERE.AD_USERDEF_INFO_COLUMN.NAME](../../../source/data-model/ad/ad_userdef_info_column.md) | `latest."name"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.AD_USERDEF_INFO_COLUMN.DESCRIPTION](../../../source/data-model/ad/ad_userdef_info_column.md) | `latest."description"` |
| `HELP` | `varchar` |  | [ADEMPIERE.AD_USERDEF_INFO_COLUMN.HELP](../../../source/data-model/ad/ad_userdef_info_column.md) | `latest."help"` |
| `AD_USERDEF_INFO_COLUMN_UU` | `varchar` |  | [ADEMPIERE.AD_USERDEF_INFO_COLUMN.AD_USERDEF_INFO_COLUMN_UU](../../../source/data-model/ad/ad_userdef_info_column.md) | `latest."ad_userdef_info_column_uu"` |
| `SEQNO` | `bigint` |  | [ADEMPIERE.AD_USERDEF_INFO_COLUMN.SEQNO](../../../source/data-model/ad/ad_userdef_info_column.md) | `latest."seqno"` |
| `ISDISPLAYED` | `varchar` | accepted values `N` No, `Y` Yes | [ADEMPIERE.AD_USERDEF_INFO_COLUMN.ISDISPLAYED](../../../source/data-model/ad/ad_userdef_info_column.md) | `latest."isdisplayed"` |
| `ISQUERYCRITERIA` | `varchar` | accepted values `N` No, `Y` Yes | [ADEMPIERE.AD_USERDEF_INFO_COLUMN.ISQUERYCRITERIA](../../../source/data-model/ad/ad_userdef_info_column.md) | `latest."isquerycriteria"` |
| `AD_REFERENCE_ID` | `bigint` | relationships → ADEMPIERE__AD_REFERENCE."AD_REFERENCE_ID" | [ADEMPIERE.AD_USERDEF_INFO_COLUMN.AD_REFERENCE_ID](../../../source/data-model/ad/ad_userdef_info_column.md) | `latest."ad_reference_id"` |
| `AD_REFERENCE_VALUE_ID` | `bigint` | relationships → ADEMPIERE__AD_REFERENCE."AD_REFERENCE_ID" | [ADEMPIERE.AD_USERDEF_INFO_COLUMN.AD_REFERENCE_VALUE_ID](../../../source/data-model/ad/ad_userdef_info_column.md) | `latest."ad_reference_value_id"` |
| `AD_VAL_RULE_ID` | `bigint` | relationships → ADEMPIERE__AD_VAL_RULE."AD_VAL_RULE_ID" | [ADEMPIERE.AD_USERDEF_INFO_COLUMN.AD_VAL_RULE_ID](../../../source/data-model/ad/ad_userdef_info_column.md) | `latest."ad_val_rule_id"` |
| `DISPLAYLOGIC` | `varchar` |  | [ADEMPIERE.AD_USERDEF_INFO_COLUMN.DISPLAYLOGIC](../../../source/data-model/ad/ad_userdef_info_column.md) | `latest."displaylogic"` |
| `QUERYOPERATOR` | `varchar` | accepted values `!=` !=, `<` &lt;, `<=` &lt;=, `=` =, `>` &gt;, `>=` &gt;=, `LIKE` Full Like, `Like` Like | [ADEMPIERE.AD_USERDEF_INFO_COLUMN.QUERYOPERATOR](../../../source/data-model/ad/ad_userdef_info_column.md) | `latest."queryoperator"` |
| `QUERYFUNCTION` | `varchar` |  | [ADEMPIERE.AD_USERDEF_INFO_COLUMN.QUERYFUNCTION](../../../source/data-model/ad/ad_userdef_info_column.md) | `latest."queryfunction"` |
| `SEQNOSELECTION` | `bigint` |  | [ADEMPIERE.AD_USERDEF_INFO_COLUMN.SEQNOSELECTION](../../../source/data-model/ad/ad_userdef_info_column.md) | `latest."seqnoselection"` |
| `DEFAULTVALUE` | `varchar` |  | [ADEMPIERE.AD_USERDEF_INFO_COLUMN.DEFAULTVALUE](../../../source/data-model/ad/ad_userdef_info_column.md) | `latest."defaultvalue"` |
| `ISMANDATORY` | `varchar` | accepted values `N` No, `Y` Yes | [ADEMPIERE.AD_USERDEF_INFO_COLUMN.ISMANDATORY](../../../source/data-model/ad/ad_userdef_info_column.md) | `latest."ismandatory"` |
| `ISREADONLY` | `varchar` | accepted values `N` No, `Y` Yes | [ADEMPIERE.AD_USERDEF_INFO_COLUMN.ISREADONLY](../../../source/data-model/ad/ad_userdef_info_column.md) | `latest."isreadonly"` |
| `PLACEHOLDER` | `varchar` |  | [ADEMPIERE.AD_USERDEF_INFO_COLUMN.PLACEHOLDER](../../../source/data-model/ad/ad_userdef_info_column.md) | `latest."placeholder"` |
| `INPUTFIELDVALIDATION` | `varchar` |  | [ADEMPIERE.AD_USERDEF_INFO_COLUMN.INPUTFIELDVALIDATION](../../../source/data-model/ad/ad_userdef_info_column.md) | `latest."inputfieldvalidation"` |
| `AD_FIELDSTYLE_ID` | `bigint` | relationships → ADEMPIERE__AD_STYLE."AD_STYLE_ID" | [ADEMPIERE.AD_USERDEF_INFO_COLUMN.AD_FIELDSTYLE_ID](../../../source/data-model/ad/ad_userdef_info_column.md) | `latest."ad_fieldstyle_id"` |
| `ISAUTOCOMPLETE` | `varchar` | accepted values `N` No, `Y` Yes | [ADEMPIERE.AD_USERDEF_INFO_COLUMN.ISAUTOCOMPLETE](../../../source/data-model/ad/ad_userdef_info_column.md) | `latest."isautocomplete"` |
| `AD_USERDEF_INFO_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_USERDEF_INFO."AD_USERDEF_INFO_ID" | [ADEMPIERE.AD_USERDEF_INFO_COLUMN.AD_USERDEF_INFO_ID](../../../source/data-model/ad/ad_userdef_info_column.md) | `latest."ad_userdef_info_id"` |
| `ISQUERYAFTERCHANGE` | `varchar` | accepted values `N` No, `Y` Yes | [ADEMPIERE.AD_USERDEF_INFO_COLUMN.ISQUERYAFTERCHANGE](../../../source/data-model/ad/ad_userdef_info_column.md) | `latest."isqueryafterchange"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `AD_USERDEF_INFO_COLUMN_ID` | unique | primary-key | the source's primary key |
| `AD_USERDEF_INFO_COLUMN_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `AD_INFOCOLUMN_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_INFOCOLUMN_ID` | relationships → ADEMPIERE__AD_INFOCOLUMN."AD_INFOCOLUMN_ID" | foreign-key | foreign key ADINFOCOLUMN_ADUSERDEFINFOCOLU |
| `ISDISPLAYED` | accepted values `N` No, `Y` Yes | code-list | the application model's list (code-declared; the dictionary can add values) |
| `ISQUERYCRITERIA` | accepted values `N` No, `Y` Yes | code-list | the application model's list (code-declared; the dictionary can add values) |
| `AD_REFERENCE_ID` | relationships → ADEMPIERE__AD_REFERENCE."AD_REFERENCE_ID" | foreign-key | foreign key ADREFERENCE_ADUSERDEFCOLUMN |
| `AD_REFERENCE_VALUE_ID` | relationships → ADEMPIERE__AD_REFERENCE."AD_REFERENCE_ID" | foreign-key | foreign key ADREFERENCEVALUE_ADUSERDEFINFO |
| `AD_VAL_RULE_ID` | relationships → ADEMPIERE__AD_VAL_RULE."AD_VAL_RULE_ID" | foreign-key | foreign key ADVALRULE_ADUSERDEFINFOCOLUMN |
| `QUERYOPERATOR` | accepted values `!=` !=, `<` &lt;, `<=` &lt;=, `=` =, `>` &gt;, `>=` &gt;=, `LIKE` Full Like, `Like` Like | code-list | the application model's list (code-declared; the dictionary can add values) |
| `ISMANDATORY` | accepted values `N` No, `Y` Yes | code-list | the application model's list (code-declared; the dictionary can add values) |
| `ISREADONLY` | accepted values `N` No, `Y` Yes | code-list | the application model's list (code-declared; the dictionary can add values) |
| `AD_FIELDSTYLE_ID` | relationships → ADEMPIERE__AD_STYLE."AD_STYLE_ID" | foreign-key | foreign key ADFIELDSTYLE_ADUSERDEFINFOCOLU |
| `ISAUTOCOMPLETE` | accepted values `N` No, `Y` Yes | code-list | the application model's list (code-declared; the dictionary can add values) |
| `AD_USERDEF_INFO_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_USERDEF_INFO_ID` | relationships → ADEMPIERE__AD_USERDEF_INFO."AD_USERDEF_INFO_ID" | foreign-key | foreign key ADUSERDEFINFO_ADUSERDEFINFOCOL |
| `ISQUERYAFTERCHANGE` | accepted values `N` No, `Y` Yes | code-list | the application model's list (code-declared; the dictionary can add values) |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='AD_USERDEF_INFO_COLUMN') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'AD_USERDEF_INFO_COLUMN') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "AD_USERDEF_INFO_COLUMN_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "AD_USERDEF_INFO_COLUMN_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "AD_INFOCOLUMN_ID",
    "NAME",
    "DESCRIPTION",
    "HELP",
    "AD_USERDEF_INFO_COLUMN_UU",
    "SEQNO",
    "ISDISPLAYED",
    "ISQUERYCRITERIA",
    "AD_REFERENCE_ID",
    "AD_REFERENCE_VALUE_ID",
    "AD_VAL_RULE_ID",
    "DISPLAYLOGIC",
    "QUERYOPERATOR",
    "QUERYFUNCTION",
    "SEQNOSELECTION",
    "DEFAULTVALUE",
    "ISMANDATORY",
    "ISREADONLY",
    "PLACEHOLDER",
    "INPUTFIELDVALIDATION",
    "AD_FIELDSTYLE_ID",
    "ISAUTOCOMPLETE",
    "AD_USERDEF_INFO_ID",
    "ISQUERYAFTERCHANGE",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
