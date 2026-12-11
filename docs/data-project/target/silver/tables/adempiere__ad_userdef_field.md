---
title: "ADEMPIERE__AD_USERDEF_FIELD"
order: 397
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.7c1f32
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__AD_USERDEF_FIELD

|  |  |
|---|---|
| Source | [ADEMPIERE.AD_USERDEF_FIELD](../../../source/tables/adempiere.ad_userdef_field.md) |
| Bronze | `bronze_idem_ADEMPIERE.AD_USERDEF_FIELD` |
| Relation | `silver_ADEMPIERE.AD_USERDEF_FIELD` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__AD_USERDEF_FIELD.sql` |
| Materialized | table |
| Key | AD_USERDEF_FIELD_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `AD_USERDEF_FIELD_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.AD_USERDEF_FIELD.AD_USERDEF_FIELD_ID](../../../source/tables/adempiere.ad_userdef_field.md) | `latest."ad_userdef_field_id"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.AD_USERDEF_FIELD.AD_CLIENT_ID](../../../source/tables/adempiere.ad_userdef_field.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.AD_USERDEF_FIELD.AD_ORG_ID](../../../source/tables/adempiere.ad_userdef_field.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.AD_USERDEF_FIELD.ISACTIVE](../../../source/tables/adempiere.ad_userdef_field.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.AD_USERDEF_FIELD.CREATED](../../../source/tables/adempiere.ad_userdef_field.md) | `latest."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.AD_USERDEF_FIELD.CREATEDBY](../../../source/tables/adempiere.ad_userdef_field.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.AD_USERDEF_FIELD.UPDATED](../../../source/tables/adempiere.ad_userdef_field.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.AD_USERDEF_FIELD.UPDATEDBY](../../../source/tables/adempiere.ad_userdef_field.md) | `latest."updatedby"` |
| `AD_USERDEF_TAB_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__AD_USERDEF_TAB."AD_USERDEF_TAB_ID" | [ADEMPIERE.AD_USERDEF_FIELD.AD_USERDEF_TAB_ID](../../../source/tables/adempiere.ad_userdef_field.md) | `latest."ad_userdef_tab_id"` |
| `AD_FIELD_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__AD_FIELD."AD_FIELD_ID" | [ADEMPIERE.AD_USERDEF_FIELD.AD_FIELD_ID](../../../source/tables/adempiere.ad_userdef_field.md) | `latest."ad_field_id"` |
| `NAME` | `varchar` |  |  | [ADEMPIERE.AD_USERDEF_FIELD.NAME](../../../source/tables/adempiere.ad_userdef_field.md) | `latest."name"` |
| `DESCRIPTION` | `varchar` |  |  | [ADEMPIERE.AD_USERDEF_FIELD.DESCRIPTION](../../../source/tables/adempiere.ad_userdef_field.md) | `latest."description"` |
| `HELP` | `varchar` |  |  | [ADEMPIERE.AD_USERDEF_FIELD.HELP](../../../source/tables/adempiere.ad_userdef_field.md) | `latest."help"` |
| `ISDISPLAYED` | `boolean` |  |  | [ADEMPIERE.AD_USERDEF_FIELD.ISDISPLAYED](../../../source/tables/adempiere.ad_userdef_field.md) | `CASE latest."isdisplayed" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISREADONLY` | `boolean` |  |  | [ADEMPIERE.AD_USERDEF_FIELD.ISREADONLY](../../../source/tables/adempiere.ad_userdef_field.md) | `CASE latest."isreadonly" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISSAMELINE` | `boolean` |  |  | [ADEMPIERE.AD_USERDEF_FIELD.ISSAMELINE](../../../source/tables/adempiere.ad_userdef_field.md) | `CASE latest."issameline" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISUPDATEABLE` | `boolean` |  |  | [ADEMPIERE.AD_USERDEF_FIELD.ISUPDATEABLE](../../../source/tables/adempiere.ad_userdef_field.md) | `CASE latest."isupdateable" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `DISPLAYLENGTH` | `bigint` |  | not_null | [ADEMPIERE.AD_USERDEF_FIELD.DISPLAYLENGTH](../../../source/tables/adempiere.ad_userdef_field.md) | `latest."displaylength"` |
| `DISPLAYLOGIC` | `varchar` |  |  | [ADEMPIERE.AD_USERDEF_FIELD.DISPLAYLOGIC](../../../source/tables/adempiere.ad_userdef_field.md) | `latest."displaylogic"` |
| `DEFAULTVALUE` | `varchar` |  |  | [ADEMPIERE.AD_USERDEF_FIELD.DEFAULTVALUE](../../../source/tables/adempiere.ad_userdef_field.md) | `latest."defaultvalue"` |
| `SORTNO` | `bigint` |  | not_null | [ADEMPIERE.AD_USERDEF_FIELD.SORTNO](../../../source/tables/adempiere.ad_userdef_field.md) | `latest."sortno"` |
| `SEQNO` | `bigint` |  | not_null | [ADEMPIERE.AD_USERDEF_FIELD.SEQNO](../../../source/tables/adempiere.ad_userdef_field.md) | `latest."seqno"` |
| `AD_USERDEF_FIELD_UU` | `varchar` |  |  | [ADEMPIERE.AD_USERDEF_FIELD.AD_USERDEF_FIELD_UU](../../../source/tables/adempiere.ad_userdef_field.md) | `latest."ad_userdef_field_uu"` |
| `ISALWAYSUPDATEABLE` | `varchar` |  | accepted_values ['N', 'Y'] | [ADEMPIERE.AD_USERDEF_FIELD.ISALWAYSUPDATEABLE](../../../source/tables/adempiere.ad_userdef_field.md) | `latest."isalwaysupdateable"` |
| `MANDATORYLOGIC` | `varchar` |  |  | [ADEMPIERE.AD_USERDEF_FIELD.MANDATORYLOGIC](../../../source/tables/adempiere.ad_userdef_field.md) | `latest."mandatorylogic"` |
| `READONLYLOGIC` | `varchar` |  |  | [ADEMPIERE.AD_USERDEF_FIELD.READONLYLOGIC](../../../source/tables/adempiere.ad_userdef_field.md) | `latest."readonlylogic"` |
| `AD_REFERENCE_VALUE_ID` | `bigint` |  | relationships → ADEMPIERE__AD_REFERENCE."AD_REFERENCE_ID" | [ADEMPIERE.AD_USERDEF_FIELD.AD_REFERENCE_VALUE_ID](../../../source/tables/adempiere.ad_userdef_field.md) | `latest."ad_reference_value_id"` |
| `ISMANDATORY` | `varchar` |  | accepted_values ['N', 'Y'] | [ADEMPIERE.AD_USERDEF_FIELD.ISMANDATORY](../../../source/tables/adempiere.ad_userdef_field.md) | `latest."ismandatory"` |
| `XPOSITION` | `bigint` |  |  | [ADEMPIERE.AD_USERDEF_FIELD.XPOSITION](../../../source/tables/adempiere.ad_userdef_field.md) | `latest."xposition"` |
| `NUMLINES` | `bigint` |  |  | [ADEMPIERE.AD_USERDEF_FIELD.NUMLINES](../../../source/tables/adempiere.ad_userdef_field.md) | `latest."numlines"` |
| `COLUMNSPAN` | `bigint` |  |  | [ADEMPIERE.AD_USERDEF_FIELD.COLUMNSPAN](../../../source/tables/adempiere.ad_userdef_field.md) | `latest."columnspan"` |
| `ISTOOLBARBUTTON` | `varchar` |  | accepted_values ['B', 'N', 'Y'] | [ADEMPIERE.AD_USERDEF_FIELD.ISTOOLBARBUTTON](../../../source/tables/adempiere.ad_userdef_field.md) | `latest."istoolbarbutton"` |
| `AD_REFERENCE_ID` | `bigint` |  | relationships → ADEMPIERE__AD_REFERENCE."AD_REFERENCE_ID" | [ADEMPIERE.AD_USERDEF_FIELD.AD_REFERENCE_ID](../../../source/tables/adempiere.ad_userdef_field.md) | `latest."ad_reference_id"` |
| `AD_VAL_RULE_ID` | `bigint` |  | relationships → ADEMPIERE__AD_VAL_RULE."AD_VAL_RULE_ID" | [ADEMPIERE.AD_USERDEF_FIELD.AD_VAL_RULE_ID](../../../source/tables/adempiere.ad_userdef_field.md) | `latest."ad_val_rule_id"` |
| `VFORMAT` | `varchar` |  |  | [ADEMPIERE.AD_USERDEF_FIELD.VFORMAT](../../../source/tables/adempiere.ad_userdef_field.md) | `latest."vformat"` |
| `AD_LABELSTYLE_ID` | `bigint` |  | relationships → ADEMPIERE__AD_STYLE."AD_STYLE_ID" | [ADEMPIERE.AD_USERDEF_FIELD.AD_LABELSTYLE_ID](../../../source/tables/adempiere.ad_userdef_field.md) | `latest."ad_labelstyle_id"` |
| `AD_FIELDSTYLE_ID` | `bigint` |  | relationships → ADEMPIERE__AD_STYLE."AD_STYLE_ID" | [ADEMPIERE.AD_USERDEF_FIELD.AD_FIELDSTYLE_ID](../../../source/tables/adempiere.ad_userdef_field.md) | `latest."ad_fieldstyle_id"` |
| `PA_DASHBOARDCONTENT_ID` | `bigint` |  | relationships → ADEMPIERE__PA_DASHBOARDCONTENT."PA_DASHBOARDCONTENT_ID" | [ADEMPIERE.AD_USERDEF_FIELD.PA_DASHBOARDCONTENT_ID](../../../source/tables/adempiere.ad_userdef_field.md) | `latest."pa_dashboardcontent_id"` |
| `PLACEHOLDER` | `varchar` |  |  | [ADEMPIERE.AD_USERDEF_FIELD.PLACEHOLDER](../../../source/tables/adempiere.ad_userdef_field.md) | `latest."placeholder"` |
| `ISAUTOCOMPLETE` | `boolean` |  |  | [ADEMPIERE.AD_USERDEF_FIELD.ISAUTOCOMPLETE](../../../source/tables/adempiere.ad_userdef_field.md) | `CASE latest."isautocomplete" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `AD_VAL_RULE_LOOKUP_ID` | `bigint` |  | relationships → ADEMPIERE__AD_VAL_RULE."AD_VAL_RULE_ID" | [ADEMPIERE.AD_USERDEF_FIELD.AD_VAL_RULE_LOOKUP_ID](../../../source/tables/adempiere.ad_userdef_field.md) | `latest."ad_val_rule_lookup_id"` |
| `AD_FIELDGROUP_ID` | `bigint` |  | relationships → ADEMPIERE__AD_FIELDGROUP."AD_FIELDGROUP_ID" | [ADEMPIERE.AD_USERDEF_FIELD.AD_FIELDGROUP_ID](../../../source/tables/adempiere.ad_userdef_field.md) | `latest."ad_fieldgroup_id"` |
| `SEQNOGRID` | `bigint` |  | not_null | [ADEMPIERE.AD_USERDEF_FIELD.SEQNOGRID](../../../source/tables/adempiere.ad_userdef_field.md) | `latest."seqnogrid"` |
| `ISDISPLAYEDGRID` | `varchar` |  | accepted_values ['N', 'Y'] | [ADEMPIERE.AD_USERDEF_FIELD.ISDISPLAYEDGRID](../../../source/tables/adempiere.ad_userdef_field.md) | `latest."isdisplayedgrid"` |
| `AD_CHART_ID` | `bigint` |  | relationships → ADEMPIERE__AD_CHART."AD_CHART_ID" | [ADEMPIERE.AD_USERDEF_FIELD.AD_CHART_ID](../../../source/tables/adempiere.ad_userdef_field.md) | `latest."ad_chart_id"` |
| `ALWAYSUPDATABLELOGIC` | `varchar` |  |  | [ADEMPIERE.AD_USERDEF_FIELD.ALWAYSUPDATABLELOGIC](../../../source/tables/adempiere.ad_userdef_field.md) | `latest."alwaysupdatablelogic"` |
| `ISHTML` | `varchar` |  | accepted_values ['N', 'Y'] | [ADEMPIERE.AD_USERDEF_FIELD.ISHTML](../../../source/tables/adempiere.ad_userdef_field.md) | `latest."ishtml"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `AD_USERDEF_FIELD_ID` | unique | primary-key | the source's primary key | — |
| `AD_USERDEF_FIELD_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `AD_USERDEF_TAB_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_USERDEF_TAB_ID` | relationships → ADEMPIERE__AD_USERDEF_TAB."AD_USERDEF_TAB_ID" | foreign-key | foreign key ADUSERDEFTAB_ADUSERDEFFIELD | — |
| `AD_FIELD_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_FIELD_ID` | relationships → ADEMPIERE__AD_FIELD."AD_FIELD_ID" | foreign-key | foreign key ADFIELD_ADUSERDEFFIELD | — |
| `DISPLAYLENGTH` | not_null | not-null | the source column is NOT NULL | — |
| `SORTNO` | not_null | not-null | the source column is NOT NULL | — |
| `SEQNO` | not_null | not-null | the source column is NOT NULL | — |
| `ISALWAYSUPDATEABLE` | accepted_values ['N', 'Y'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `AD_REFERENCE_VALUE_ID` | relationships → ADEMPIERE__AD_REFERENCE."AD_REFERENCE_ID" | foreign-key | foreign key ADREFERENCEVALUE_ADUSERDEFFIEL | — |
| `ISMANDATORY` | accepted_values ['N', 'Y'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `ISTOOLBARBUTTON` | accepted_values ['B', 'N', 'Y'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `AD_REFERENCE_ID` | relationships → ADEMPIERE__AD_REFERENCE."AD_REFERENCE_ID" | foreign-key | foreign key ADREFERENCE_ADUSERDEFFIELD | — |
| `AD_VAL_RULE_ID` | relationships → ADEMPIERE__AD_VAL_RULE."AD_VAL_RULE_ID" | foreign-key | foreign key ADVALRULE_ADUSERDEFFIELD | — |
| `AD_LABELSTYLE_ID` | relationships → ADEMPIERE__AD_STYLE."AD_STYLE_ID" | foreign-key | foreign key ADLABELSTYLE_ADUSERDEFFIELD | — |
| `AD_FIELDSTYLE_ID` | relationships → ADEMPIERE__AD_STYLE."AD_STYLE_ID" | foreign-key | foreign key ADFIELDSTYLE_ADUSERDEFFIELD | — |
| `PA_DASHBOARDCONTENT_ID` | relationships → ADEMPIERE__PA_DASHBOARDCONTENT."PA_DASHBOARDCONTENT_ID" | foreign-key | foreign key PADASHBOARDCONTENT_ADUSERDEFFI | — |
| `AD_VAL_RULE_LOOKUP_ID` | relationships → ADEMPIERE__AD_VAL_RULE."AD_VAL_RULE_ID" | foreign-key | foreign key ADVALRULELOOKUP_ADUSERDEFFIELD | — |
| `AD_FIELDGROUP_ID` | relationships → ADEMPIERE__AD_FIELDGROUP."AD_FIELDGROUP_ID" | foreign-key | foreign key ADFIELDGROUP_ADUSERDEFFIELD | — |
| `SEQNOGRID` | not_null | not-null | the source column is NOT NULL | — |
| `ISDISPLAYEDGRID` | accepted_values ['N', 'Y'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `AD_CHART_ID` | relationships → ADEMPIERE__AD_CHART."AD_CHART_ID" | foreign-key | foreign key ADCHART_ADUSERDEFFIELD | — |
| `ISHTML` | accepted_values ['N', 'Y'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='AD_USERDEF_FIELD') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'AD_USERDEF_FIELD') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "AD_USERDEF_FIELD_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "AD_USERDEF_FIELD_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "AD_USERDEF_TAB_ID",
    "AD_FIELD_ID",
    "NAME",
    "DESCRIPTION",
    "HELP",
    case "ISDISPLAYED" when 'Y' then true when 'N' then false end as "ISDISPLAYED",
    case "ISREADONLY" when 'Y' then true when 'N' then false end as "ISREADONLY",
    case "ISSAMELINE" when 'Y' then true when 'N' then false end as "ISSAMELINE",
    case "ISUPDATEABLE" when 'Y' then true when 'N' then false end as "ISUPDATEABLE",
    "DISPLAYLENGTH",
    "DISPLAYLOGIC",
    "DEFAULTVALUE",
    "SORTNO",
    "SEQNO",
    "AD_USERDEF_FIELD_UU",
    "ISALWAYSUPDATEABLE",
    "MANDATORYLOGIC",
    "READONLYLOGIC",
    "AD_REFERENCE_VALUE_ID",
    "ISMANDATORY",
    "XPOSITION",
    "NUMLINES",
    "COLUMNSPAN",
    "ISTOOLBARBUTTON",
    "AD_REFERENCE_ID",
    "AD_VAL_RULE_ID",
    "VFORMAT",
    "AD_LABELSTYLE_ID",
    "AD_FIELDSTYLE_ID",
    "PA_DASHBOARDCONTENT_ID",
    "PLACEHOLDER",
    case "ISAUTOCOMPLETE" when 'Y' then true when 'N' then false end as "ISAUTOCOMPLETE",
    "AD_VAL_RULE_LOOKUP_ID",
    "AD_FIELDGROUP_ID",
    "SEQNOGRID",
    "ISDISPLAYEDGRID",
    "AD_CHART_ID",
    "ALWAYSUPDATABLELOGIC",
    "ISHTML",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
