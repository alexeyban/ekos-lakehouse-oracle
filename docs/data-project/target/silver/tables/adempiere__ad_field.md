---
title: "ADEMPIERE__AD_FIELD"
order: 239
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.fa1553
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__AD_FIELD

|  |  |
|---|---|
| Source | [ADEMPIERE.AD_FIELD](../../../source/tables/adempiere.ad_field.md) |
| Bronze | `bronze_idem_ADEMPIERE.AD_FIELD` |
| Relation | `silver_ADEMPIERE.AD_FIELD` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__AD_FIELD.sql` |
| Materialized | table |
| Key | AD_FIELD_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `AD_FIELD_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.AD_FIELD.AD_FIELD_ID](../../../source/tables/adempiere.ad_field.md) | `bronze."ad_field_id"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" | [ADEMPIERE.AD_FIELD.AD_CLIENT_ID](../../../source/tables/adempiere.ad_field.md) | `bronze."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | [ADEMPIERE.AD_FIELD.AD_ORG_ID](../../../source/tables/adempiere.ad_field.md) | `bronze."ad_org_id"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.AD_FIELD.ISACTIVE](../../../source/tables/adempiere.ad_field.md) | `CASE bronze."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.AD_FIELD.CREATED](../../../source/tables/adempiere.ad_field.md) | `bronze."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.AD_FIELD.CREATEDBY](../../../source/tables/adempiere.ad_field.md) | `bronze."createdby"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.AD_FIELD.UPDATED](../../../source/tables/adempiere.ad_field.md) | `bronze."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.AD_FIELD.UPDATEDBY](../../../source/tables/adempiere.ad_field.md) | `bronze."updatedby"` |
| `NAME` | `varchar` |  | not_null | [ADEMPIERE.AD_FIELD.NAME](../../../source/tables/adempiere.ad_field.md) | `bronze."name"` |
| `DESCRIPTION` | `varchar` |  |  | [ADEMPIERE.AD_FIELD.DESCRIPTION](../../../source/tables/adempiere.ad_field.md) | `bronze."description"` |
| `HELP` | `varchar` |  |  | [ADEMPIERE.AD_FIELD.HELP](../../../source/tables/adempiere.ad_field.md) | `bronze."help"` |
| `ISCENTRALLYMAINTAINED` | `boolean` |  | not_null | [ADEMPIERE.AD_FIELD.ISCENTRALLYMAINTAINED](../../../source/tables/adempiere.ad_field.md) | `CASE bronze."iscentrallymaintained" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `AD_TAB_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__AD_TAB."AD_TAB_ID" | [ADEMPIERE.AD_FIELD.AD_TAB_ID](../../../source/tables/adempiere.ad_field.md) | `bronze."ad_tab_id"` |
| `AD_COLUMN_ID` | `bigint` |  | relationships → ADEMPIERE__AD_COLUMN."AD_COLUMN_ID" | [ADEMPIERE.AD_FIELD.AD_COLUMN_ID](../../../source/tables/adempiere.ad_field.md) | `bronze."ad_column_id"` |
| `AD_FIELDGROUP_ID` | `bigint` |  | relationships → ADEMPIERE__AD_FIELDGROUP."AD_FIELDGROUP_ID" | [ADEMPIERE.AD_FIELD.AD_FIELDGROUP_ID](../../../source/tables/adempiere.ad_field.md) | `bronze."ad_fieldgroup_id"` |
| `ISDISPLAYED` | `boolean` | N = is displayed | not_null | [ADEMPIERE.AD_FIELD.ISDISPLAYED](../../../source/tables/adempiere.ad_field.md) | `CASE bronze."isdisplayed" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `DISPLAYLOGIC` | `varchar` |  |  | [ADEMPIERE.AD_FIELD.DISPLAYLOGIC](../../../source/tables/adempiere.ad_field.md) | `bronze."displaylogic"` |
| `DISPLAYLENGTH` | `bigint` |  |  | [ADEMPIERE.AD_FIELD.DISPLAYLENGTH](../../../source/tables/adempiere.ad_field.md) | `bronze."displaylength"` |
| `ISREADONLY` | `boolean` |  | not_null | [ADEMPIERE.AD_FIELD.ISREADONLY](../../../source/tables/adempiere.ad_field.md) | `CASE bronze."isreadonly" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `SEQNO` | `bigint` |  |  | [ADEMPIERE.AD_FIELD.SEQNO](../../../source/tables/adempiere.ad_field.md) | `bronze."seqno"` |
| `SORTNO` | `bigint` |  |  | [ADEMPIERE.AD_FIELD.SORTNO](../../../source/tables/adempiere.ad_field.md) | `bronze."sortno"` |
| `ISSAMELINE` | `boolean` |  | not_null | [ADEMPIERE.AD_FIELD.ISSAMELINE](../../../source/tables/adempiere.ad_field.md) | `CASE bronze."issameline" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISHEADING` | `boolean` |  | not_null | [ADEMPIERE.AD_FIELD.ISHEADING](../../../source/tables/adempiere.ad_field.md) | `CASE bronze."isheading" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISFIELDONLY` | `boolean` |  | not_null | [ADEMPIERE.AD_FIELD.ISFIELDONLY](../../../source/tables/adempiere.ad_field.md) | `CASE bronze."isfieldonly" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISENCRYPTED` | `boolean` |  | not_null | [ADEMPIERE.AD_FIELD.ISENCRYPTED](../../../source/tables/adempiere.ad_field.md) | `CASE bronze."isencrypted" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ENTITYTYPE` | `varchar` |  | not_null, relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE" | [ADEMPIERE.AD_FIELD.ENTITYTYPE](../../../source/tables/adempiere.ad_field.md) | `bronze."entitytype"` |
| `OBSCURETYPE` | `varchar` |  | accepted_values ['904', '944', 'A04', 'A44'] | [ADEMPIERE.AD_FIELD.OBSCURETYPE](../../../source/tables/adempiere.ad_field.md) | `bronze."obscuretype"` |
| `AD_REFERENCE_ID` | `bigint` |  | relationships → ADEMPIERE__AD_REFERENCE."AD_REFERENCE_ID" | [ADEMPIERE.AD_FIELD.AD_REFERENCE_ID](../../../source/tables/adempiere.ad_field.md) | `bronze."ad_reference_id"` |
| `ISMANDATORY` | `varchar` |  | accepted_values ['N', 'Y'] | [ADEMPIERE.AD_FIELD.ISMANDATORY](../../../source/tables/adempiere.ad_field.md) | `bronze."ismandatory"` |
| `INCLUDED_TAB_ID` | `bigint` |  | relationships → ADEMPIERE__AD_TAB."AD_TAB_ID" | [ADEMPIERE.AD_FIELD.INCLUDED_TAB_ID](../../../source/tables/adempiere.ad_field.md) | `bronze."included_tab_id"` |
| `DEFAULTVALUE` | `varchar` |  |  | [ADEMPIERE.AD_FIELD.DEFAULTVALUE](../../../source/tables/adempiere.ad_field.md) | `bronze."defaultvalue"` |
| `AD_REFERENCE_VALUE_ID` | `bigint` |  | relationships → ADEMPIERE__AD_REFERENCE."AD_REFERENCE_ID" | [ADEMPIERE.AD_FIELD.AD_REFERENCE_VALUE_ID](../../../source/tables/adempiere.ad_field.md) | `bronze."ad_reference_value_id"` |
| `AD_VAL_RULE_ID` | `bigint` |  | relationships → ADEMPIERE__AD_VAL_RULE."AD_VAL_RULE_ID" | [ADEMPIERE.AD_FIELD.AD_VAL_RULE_ID](../../../source/tables/adempiere.ad_field.md) | `bronze."ad_val_rule_id"` |
| `INFOFACTORYCLASS` | `varchar` |  |  | [ADEMPIERE.AD_FIELD.INFOFACTORYCLASS](../../../source/tables/adempiere.ad_field.md) | `bronze."infofactoryclass"` |
| `AD_FIELD_UU` | `varchar` |  |  | [ADEMPIERE.AD_FIELD.AD_FIELD_UU](../../../source/tables/adempiere.ad_field.md) | `bronze."ad_field_uu"` |
| `ISALLOWCOPY` | `varchar` |  | accepted_values ['N', 'Y'] | [ADEMPIERE.AD_FIELD.ISALLOWCOPY](../../../source/tables/adempiere.ad_field.md) | `bronze."isallowcopy"` |
| `SEQNOGRID` | `bigint` |  |  | [ADEMPIERE.AD_FIELD.SEQNOGRID](../../../source/tables/adempiere.ad_field.md) | `bronze."seqnogrid"` |
| `ISDISPLAYEDGRID` | `boolean` |  |  | [ADEMPIERE.AD_FIELD.ISDISPLAYEDGRID](../../../source/tables/adempiere.ad_field.md) | `CASE bronze."isdisplayedgrid" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `XPOSITION` | `bigint` |  |  | [ADEMPIERE.AD_FIELD.XPOSITION](../../../source/tables/adempiere.ad_field.md) | `bronze."xposition"` |
| `NUMLINES` | `bigint` |  |  | [ADEMPIERE.AD_FIELD.NUMLINES](../../../source/tables/adempiere.ad_field.md) | `bronze."numlines"` |
| `COLUMNSPAN` | `bigint` |  |  | [ADEMPIERE.AD_FIELD.COLUMNSPAN](../../../source/tables/adempiere.ad_field.md) | `bronze."columnspan"` |
| `ISQUICKENTRY` | `boolean` |  | not_null | [ADEMPIERE.AD_FIELD.ISQUICKENTRY](../../../source/tables/adempiere.ad_field.md) | `CASE bronze."isquickentry" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISUPDATEABLE` | `varchar` |  | accepted_values ['N', 'Y'] | [ADEMPIERE.AD_FIELD.ISUPDATEABLE](../../../source/tables/adempiere.ad_field.md) | `bronze."isupdateable"` |
| `ISALWAYSUPDATEABLE` | `varchar` |  | accepted_values ['N', 'Y'] | [ADEMPIERE.AD_FIELD.ISALWAYSUPDATEABLE](../../../source/tables/adempiere.ad_field.md) | `bronze."isalwaysupdateable"` |
| `MANDATORYLOGIC` | `varchar` |  |  | [ADEMPIERE.AD_FIELD.MANDATORYLOGIC](../../../source/tables/adempiere.ad_field.md) | `bronze."mandatorylogic"` |
| `READONLYLOGIC` | `varchar` |  |  | [ADEMPIERE.AD_FIELD.READONLYLOGIC](../../../source/tables/adempiere.ad_field.md) | `bronze."readonlylogic"` |
| `ISTOOLBARBUTTON` | `varchar` |  | accepted_values ['B', 'N', 'Y'] | [ADEMPIERE.AD_FIELD.ISTOOLBARBUTTON](../../../source/tables/adempiere.ad_field.md) | `bronze."istoolbarbutton"` |
| `ISADVANCEDFIELD` | `boolean` |  |  | [ADEMPIERE.AD_FIELD.ISADVANCEDFIELD](../../../source/tables/adempiere.ad_field.md) | `CASE bronze."isadvancedfield" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISDEFAULTFOCUS` | `boolean` |  | not_null | [ADEMPIERE.AD_FIELD.ISDEFAULTFOCUS](../../../source/tables/adempiere.ad_field.md) | `CASE bronze."isdefaultfocus" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `VFORMAT` | `varchar` |  |  | [ADEMPIERE.AD_FIELD.VFORMAT](../../../source/tables/adempiere.ad_field.md) | `bronze."vformat"` |
| `AD_LABELSTYLE_ID` | `bigint` |  | relationships → ADEMPIERE__AD_STYLE."AD_STYLE_ID" | [ADEMPIERE.AD_FIELD.AD_LABELSTYLE_ID](../../../source/tables/adempiere.ad_field.md) | `bronze."ad_labelstyle_id"` |
| `AD_FIELDSTYLE_ID` | `bigint` |  | relationships → ADEMPIERE__AD_STYLE."AD_STYLE_ID" | [ADEMPIERE.AD_FIELD.AD_FIELDSTYLE_ID](../../../source/tables/adempiere.ad_field.md) | `bronze."ad_fieldstyle_id"` |
| `PLACEHOLDER` | `varchar` |  |  | [ADEMPIERE.AD_FIELD.PLACEHOLDER](../../../source/tables/adempiere.ad_field.md) | `bronze."placeholder"` |
| `ISQUICKFORM` | `boolean` |  | not_null | [ADEMPIERE.AD_FIELD.ISQUICKFORM](../../../source/tables/adempiere.ad_field.md) | `CASE bronze."isquickform" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISSELECTIONCOLUMN` | `varchar` |  | accepted_values ['N', 'Y'] | [ADEMPIERE.AD_FIELD.ISSELECTIONCOLUMN](../../../source/tables/adempiere.ad_field.md) | `bronze."isselectioncolumn"` |
| `AD_VAL_RULE_LOOKUP_ID` | `bigint` |  | relationships → ADEMPIERE__AD_VAL_RULE."AD_VAL_RULE_ID" | [ADEMPIERE.AD_FIELD.AD_VAL_RULE_LOOKUP_ID](../../../source/tables/adempiere.ad_field.md) | `bronze."ad_val_rule_lookup_id"` |
| `COLUMNSQL` | `varchar` |  |  | [ADEMPIERE.AD_FIELD.COLUMNSQL](../../../source/tables/adempiere.ad_field.md) | `bronze."columnsql"` |
| `AD_CHART_ID` | `bigint` |  | relationships → ADEMPIERE__AD_CHART."AD_CHART_ID" | [ADEMPIERE.AD_FIELD.AD_CHART_ID](../../../source/tables/adempiere.ad_field.md) | `bronze."ad_chart_id"` |
| `ALWAYSUPDATABLELOGIC` | `varchar` |  |  | [ADEMPIERE.AD_FIELD.ALWAYSUPDATABLELOGIC](../../../source/tables/adempiere.ad_field.md) | `bronze."alwaysupdatablelogic"` |
| `ISHTML` | `varchar` |  | accepted_values ['N', 'Y'] | [ADEMPIERE.AD_FIELD.ISHTML](../../../source/tables/adempiere.ad_field.md) | `bronze."ishtml"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `AD_FIELD_ID` | unique | primary-key | the source's primary key | — |
| `AD_FIELD_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" | foreign-key | foreign key FIELDCLIENT | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | foreign-key | foreign key FIELDORG | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `NAME` | not_null | not-null | the source column is NOT NULL | — |
| `ISCENTRALLYMAINTAINED` | not_null | not-null | the source column is NOT NULL | — |
| `AD_TAB_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_TAB_ID` | relationships → ADEMPIERE__AD_TAB."AD_TAB_ID" | foreign-key | foreign key AD_TAB_FIELD | — |
| `AD_COLUMN_ID` | relationships → ADEMPIERE__AD_COLUMN."AD_COLUMN_ID" | foreign-key | foreign key AD_COLUMN_FIELD | — |
| `AD_FIELDGROUP_ID` | relationships → ADEMPIERE__AD_FIELDGROUP."AD_FIELDGROUP_ID" | foreign-key | foreign key ADFIELDGROUP_ADFIELD | — |
| `ISDISPLAYED` | not_null | not-null | the source column is NOT NULL | — |
| `ISREADONLY` | not_null | not-null | the source column is NOT NULL | — |
| `ISSAMELINE` | not_null | not-null | the source column is NOT NULL | — |
| `ISHEADING` | not_null | not-null | the source column is NOT NULL | — |
| `ISFIELDONLY` | not_null | not-null | the source column is NOT NULL | — |
| `ISENCRYPTED` | not_null | not-null | the source column is NOT NULL | — |
| `ENTITYTYPE` | not_null | not-null | the source column is NOT NULL | — |
| `ENTITYTYPE` | relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE" | foreign-key | foreign key ENTITYT_ADFIELD | — |
| `OBSCURETYPE` | accepted_values ['904', '944', 'A04', 'A44'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `AD_REFERENCE_ID` | relationships → ADEMPIERE__AD_REFERENCE."AD_REFERENCE_ID" | foreign-key | foreign key ADREFERENCE_ADFIELD | — |
| `ISMANDATORY` | accepted_values ['N', 'Y'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `INCLUDED_TAB_ID` | relationships → ADEMPIERE__AD_TAB."AD_TAB_ID" | foreign-key | foreign key INCLUDEDTAB_ADFIELD | — |
| `AD_REFERENCE_VALUE_ID` | relationships → ADEMPIERE__AD_REFERENCE."AD_REFERENCE_ID" | foreign-key | foreign key ADREFERENCEVALUE_ADFIELD | — |
| `AD_VAL_RULE_ID` | relationships → ADEMPIERE__AD_VAL_RULE."AD_VAL_RULE_ID" | foreign-key | foreign key ADVALRULE_ADFIELD | — |
| `ISALLOWCOPY` | accepted_values ['N', 'Y'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `ISQUICKENTRY` | not_null | not-null | the source column is NOT NULL | — |
| `ISUPDATEABLE` | accepted_values ['N', 'Y'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `ISALWAYSUPDATEABLE` | accepted_values ['N', 'Y'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `ISTOOLBARBUTTON` | accepted_values ['B', 'N', 'Y'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `ISDEFAULTFOCUS` | not_null | not-null | the source column is NOT NULL | — |
| `AD_LABELSTYLE_ID` | relationships → ADEMPIERE__AD_STYLE."AD_STYLE_ID" | foreign-key | foreign key ADLABELSTYLE_ADFIELD | — |
| `AD_FIELDSTYLE_ID` | relationships → ADEMPIERE__AD_STYLE."AD_STYLE_ID" | foreign-key | foreign key ADFIELDSTYLE_ADFIELD | — |
| `ISQUICKFORM` | not_null | not-null | the source column is NOT NULL | — |
| `ISSELECTIONCOLUMN` | accepted_values ['N', 'Y'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `AD_VAL_RULE_LOOKUP_ID` | relationships → ADEMPIERE__AD_VAL_RULE."AD_VAL_RULE_ID" | foreign-key | foreign key ADVALRULELOOKUP_ADFIELD | — |
| `AD_CHART_ID` | relationships → ADEMPIERE__AD_CHART."AD_CHART_ID" | foreign-key | foreign key ADCHART_ADFIELD | — |
| `ISHTML` | accepted_values ['N', 'Y'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='AD_FIELD') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'AD_FIELD') }}
)

select
    "AD_FIELD_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "NAME",
    "DESCRIPTION",
    "HELP",
    case "ISCENTRALLYMAINTAINED" when 'Y' then true when 'N' then false end as "ISCENTRALLYMAINTAINED",
    "AD_TAB_ID",
    "AD_COLUMN_ID",
    "AD_FIELDGROUP_ID",
    case "ISDISPLAYED" when 'Y' then true when 'N' then false end as "ISDISPLAYED",
    "DISPLAYLOGIC",
    "DISPLAYLENGTH",
    case "ISREADONLY" when 'Y' then true when 'N' then false end as "ISREADONLY",
    "SEQNO",
    "SORTNO",
    case "ISSAMELINE" when 'Y' then true when 'N' then false end as "ISSAMELINE",
    case "ISHEADING" when 'Y' then true when 'N' then false end as "ISHEADING",
    case "ISFIELDONLY" when 'Y' then true when 'N' then false end as "ISFIELDONLY",
    case "ISENCRYPTED" when 'Y' then true when 'N' then false end as "ISENCRYPTED",
    "ENTITYTYPE",
    "OBSCURETYPE",
    "AD_REFERENCE_ID",
    "ISMANDATORY",
    "INCLUDED_TAB_ID",
    "DEFAULTVALUE",
    "AD_REFERENCE_VALUE_ID",
    "AD_VAL_RULE_ID",
    "INFOFACTORYCLASS",
    "AD_FIELD_UU",
    "ISALLOWCOPY",
    "SEQNOGRID",
    case "ISDISPLAYEDGRID" when 'Y' then true when 'N' then false end as "ISDISPLAYEDGRID",
    "XPOSITION",
    "NUMLINES",
    "COLUMNSPAN",
    case "ISQUICKENTRY" when 'Y' then true when 'N' then false end as "ISQUICKENTRY",
    "ISUPDATEABLE",
    "ISALWAYSUPDATEABLE",
    "MANDATORYLOGIC",
    "READONLYLOGIC",
    "ISTOOLBARBUTTON",
    case "ISADVANCEDFIELD" when 'Y' then true when 'N' then false end as "ISADVANCEDFIELD",
    case "ISDEFAULTFOCUS" when 'Y' then true when 'N' then false end as "ISDEFAULTFOCUS",
    "VFORMAT",
    "AD_LABELSTYLE_ID",
    "AD_FIELDSTYLE_ID",
    "PLACEHOLDER",
    case "ISQUICKFORM" when 'Y' then true when 'N' then false end as "ISQUICKFORM",
    "ISSELECTIONCOLUMN",
    "AD_VAL_RULE_LOOKUP_ID",
    "COLUMNSQL",
    "AD_CHART_ID",
    "ALWAYSUPDATABLELOGIC",
    "ISHTML",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from bronze
```
