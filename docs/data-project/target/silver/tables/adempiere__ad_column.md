---
title: "ADEMPIERE__AD_COLUMN"
order: 224
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.b12b0b
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__AD_COLUMN

The silver table `silver_ADEMPIERE.AD_COLUMN` holds the source table `ADEMPIERE.AD_COLUMN` cleaned and typed for use: 63 column(s) checked by 45 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

AD Column definition

|  |  |
|---|---|
| Source | [ADEMPIERE.AD_COLUMN](../../../source/data-model/ad/ad_column.md) |
| Bronze | `bronze_idem_ADEMPIERE.AD_COLUMN` |
| Relation | `silver_ADEMPIERE.AD_COLUMN` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__AD_COLUMN.sql` |
| Materialized | table |
| Key | AD_COLUMN_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `AD_COLUMN_ID` | `bigint` | unique, not_null | [ADEMPIERE.AD_COLUMN.AD_COLUMN_ID](../../../source/data-model/ad/ad_column.md) | `bronze."ad_column_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" | [ADEMPIERE.AD_COLUMN.AD_CLIENT_ID](../../../source/data-model/ad/ad_column.md) | `bronze."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | [ADEMPIERE.AD_COLUMN.AD_ORG_ID](../../../source/data-model/ad/ad_column.md) | `bronze."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.AD_COLUMN.ISACTIVE](../../../source/data-model/ad/ad_column.md) | `CASE bronze."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_COLUMN.CREATED](../../../source/data-model/ad/ad_column.md) | `bronze."created"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_COLUMN.UPDATED](../../../source/data-model/ad/ad_column.md) | `bronze."updated"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.AD_COLUMN.CREATEDBY](../../../source/data-model/ad/ad_column.md) | `bronze."createdby"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.AD_COLUMN.UPDATEDBY](../../../source/data-model/ad/ad_column.md) | `bronze."updatedby"` |
| `NAME` | `varchar` | not_null | [ADEMPIERE.AD_COLUMN.NAME](../../../source/data-model/ad/ad_column.md) | `bronze."name"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.AD_COLUMN.DESCRIPTION](../../../source/data-model/ad/ad_column.md) | `bronze."description"` |
| `HELP` | `varchar` |  | [ADEMPIERE.AD_COLUMN.HELP](../../../source/data-model/ad/ad_column.md) | `bronze."help"` |
| `VERSION` | `decimal(38,1)` | not_null | [ADEMPIERE.AD_COLUMN.VERSION](../../../source/data-model/ad/ad_column.md) | `bronze."version"` |
| `ENTITYTYPE` | `varchar` | not_null, relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE" | [ADEMPIERE.AD_COLUMN.ENTITYTYPE](../../../source/data-model/ad/ad_column.md) | `bronze."entitytype"` |
| `COLUMNNAME` | `varchar` | not_null | [ADEMPIERE.AD_COLUMN.COLUMNNAME](../../../source/data-model/ad/ad_column.md) | `bronze."columnname"` |
| `AD_TABLE_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID" | [ADEMPIERE.AD_COLUMN.AD_TABLE_ID](../../../source/data-model/ad/ad_column.md) | `bronze."ad_table_id"` |
| `AD_REFERENCE_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_REFERENCE."AD_REFERENCE_ID" | [ADEMPIERE.AD_COLUMN.AD_REFERENCE_ID](../../../source/data-model/ad/ad_column.md) | `bronze."ad_reference_id"` |
| `AD_REFERENCE_VALUE_ID` | `bigint` | relationships → ADEMPIERE__AD_REFERENCE."AD_REFERENCE_ID" | [ADEMPIERE.AD_COLUMN.AD_REFERENCE_VALUE_ID](../../../source/data-model/ad/ad_column.md) | `bronze."ad_reference_value_id"` |
| `AD_VAL_RULE_ID` | `bigint` | relationships → ADEMPIERE__AD_VAL_RULE."AD_VAL_RULE_ID" | [ADEMPIERE.AD_COLUMN.AD_VAL_RULE_ID](../../../source/data-model/ad/ad_column.md) | `bronze."ad_val_rule_id"` |
| `FIELDLENGTH` | `bigint` |  | [ADEMPIERE.AD_COLUMN.FIELDLENGTH](../../../source/data-model/ad/ad_column.md) | `bronze."fieldlength"` |
| `DEFAULTVALUE` | `varchar` |  | [ADEMPIERE.AD_COLUMN.DEFAULTVALUE](../../../source/data-model/ad/ad_column.md) | `bronze."defaultvalue"` |
| `ISKEY` | `boolean` | not_null | [ADEMPIERE.AD_COLUMN.ISKEY](../../../source/data-model/ad/ad_column.md) | `CASE bronze."iskey" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISPARENT` | `boolean` | not_null | [ADEMPIERE.AD_COLUMN.ISPARENT](../../../source/data-model/ad/ad_column.md) | `CASE bronze."isparent" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISMANDATORY` | `boolean` | not_null | [ADEMPIERE.AD_COLUMN.ISMANDATORY](../../../source/data-model/ad/ad_column.md) | `CASE bronze."ismandatory" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISUPDATEABLE` | `boolean` | not_null | [ADEMPIERE.AD_COLUMN.ISUPDATEABLE](../../../source/data-model/ad/ad_column.md) | `CASE bronze."isupdateable" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `READONLYLOGIC` | `varchar` |  | [ADEMPIERE.AD_COLUMN.READONLYLOGIC](../../../source/data-model/ad/ad_column.md) | `bronze."readonlylogic"` |
| `ISIDENTIFIER` | `boolean` | not_null | [ADEMPIERE.AD_COLUMN.ISIDENTIFIER](../../../source/data-model/ad/ad_column.md) | `CASE bronze."isidentifier" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `SEQNO` | `bigint` |  | [ADEMPIERE.AD_COLUMN.SEQNO](../../../source/data-model/ad/ad_column.md) | `bronze."seqno"` |
| `ISTRANSLATED` | `boolean` | not_null | [ADEMPIERE.AD_COLUMN.ISTRANSLATED](../../../source/data-model/ad/ad_column.md) | `CASE bronze."istranslated" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISENCRYPTED` | `boolean` | not_null | [ADEMPIERE.AD_COLUMN.ISENCRYPTED](../../../source/data-model/ad/ad_column.md) | `CASE bronze."isencrypted" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CALLOUT` | `varchar` |  | [ADEMPIERE.AD_COLUMN.CALLOUT](../../../source/data-model/ad/ad_column.md) | `bronze."callout"` |
| `VFORMAT` | `varchar` |  | [ADEMPIERE.AD_COLUMN.VFORMAT](../../../source/data-model/ad/ad_column.md) | `bronze."vformat"` |
| `VALUEMIN` | `varchar` |  | [ADEMPIERE.AD_COLUMN.VALUEMIN](../../../source/data-model/ad/ad_column.md) | `bronze."valuemin"` |
| `VALUEMAX` | `varchar` |  | [ADEMPIERE.AD_COLUMN.VALUEMAX](../../../source/data-model/ad/ad_column.md) | `bronze."valuemax"` |
| `ISSELECTIONCOLUMN` | `boolean` | not_null | [ADEMPIERE.AD_COLUMN.ISSELECTIONCOLUMN](../../../source/data-model/ad/ad_column.md) | `CASE bronze."isselectioncolumn" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `AD_ELEMENT_ID` | `bigint` | relationships → ADEMPIERE__AD_ELEMENT."AD_ELEMENT_ID" | [ADEMPIERE.AD_COLUMN.AD_ELEMENT_ID](../../../source/data-model/ad/ad_column.md) | `bronze."ad_element_id"` |
| `AD_PROCESS_ID` | `bigint` | relationships → ADEMPIERE__AD_PROCESS."AD_PROCESS_ID" | [ADEMPIERE.AD_COLUMN.AD_PROCESS_ID](../../../source/data-model/ad/ad_column.md) | `bronze."ad_process_id"` |
| `ISSYNCDATABASE` | `boolean` |  | [ADEMPIERE.AD_COLUMN.ISSYNCDATABASE](../../../source/data-model/ad/ad_column.md) | `CASE bronze."issyncdatabase" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISALWAYSUPDATEABLE` | `boolean` | not_null | [ADEMPIERE.AD_COLUMN.ISALWAYSUPDATEABLE](../../../source/data-model/ad/ad_column.md) | `CASE bronze."isalwaysupdateable" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `MANDATORYLOGIC` | `varchar` |  | [ADEMPIERE.AD_COLUMN.MANDATORYLOGIC](../../../source/data-model/ad/ad_column.md) | `bronze."mandatorylogic"` |
| `INFOFACTORYCLASS` | `varchar` |  | [ADEMPIERE.AD_COLUMN.INFOFACTORYCLASS](../../../source/data-model/ad/ad_column.md) | `bronze."infofactoryclass"` |
| `ISAUTOCOMPLETE` | `boolean` | not_null | [ADEMPIERE.AD_COLUMN.ISAUTOCOMPLETE](../../../source/data-model/ad/ad_column.md) | `CASE bronze."isautocomplete" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISALLOWLOGGING` | `boolean` |  | [ADEMPIERE.AD_COLUMN.ISALLOWLOGGING](../../../source/data-model/ad/ad_column.md) | `CASE bronze."isallowlogging" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `FORMATPATTERN` | `varchar` |  | [ADEMPIERE.AD_COLUMN.FORMATPATTERN](../../../source/data-model/ad/ad_column.md) | `bronze."formatpattern"` |
| `AD_COLUMN_UU` | `varchar` |  | [ADEMPIERE.AD_COLUMN.AD_COLUMN_UU](../../../source/data-model/ad/ad_column.md) | `bronze."ad_column_uu"` |
| `ISALLOWCOPY` | `boolean` | not_null | [ADEMPIERE.AD_COLUMN.ISALLOWCOPY](../../../source/data-model/ad/ad_column.md) | `CASE bronze."isallowcopy" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `SEQNOSELECTION` | `bigint` |  | [ADEMPIERE.AD_COLUMN.SEQNOSELECTION](../../../source/data-model/ad/ad_column.md) | `bronze."seqnoselection"` |
| `ISSECURE` | `boolean` | not_null | [ADEMPIERE.AD_COLUMN.ISSECURE](../../../source/data-model/ad/ad_column.md) | `CASE bronze."issecure" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `AD_CHART_ID` | `bigint` | relationships → ADEMPIERE__AD_CHART."AD_CHART_ID" | [ADEMPIERE.AD_COLUMN.AD_CHART_ID](../../../source/data-model/ad/ad_column.md) | `bronze."ad_chart_id"` |
| `FKCONSTRAINTNAME` | `varchar` |  | [ADEMPIERE.AD_COLUMN.FKCONSTRAINTNAME](../../../source/data-model/ad/ad_column.md) | `bronze."fkconstraintname"` |
| `FKCONSTRAINTTYPE` | `varchar` | accepted values `C` Cascade, `D` Do Not Create - Ignore, `M` Model Cascade, `N` No Action - Forbid Deletion, `O` Model No Action - Forbid Deletion, `S` Set Null, `T` Model Set Null | [ADEMPIERE.AD_COLUMN.FKCONSTRAINTTYPE](../../../source/data-model/ad/ad_column.md) | `bronze."fkconstrainttype"` |
| `ISTOOLBARBUTTON` | `varchar` | accepted values `B` Both, `N` Window, `Y` Toolbar | [ADEMPIERE.AD_COLUMN.ISTOOLBARBUTTON](../../../source/data-model/ad/ad_column.md) | `bronze."istoolbarbutton"` |
| `PA_DASHBOARDCONTENT_ID` | `bigint` | relationships → ADEMPIERE__PA_DASHBOARDCONTENT."PA_DASHBOARDCONTENT_ID" | [ADEMPIERE.AD_COLUMN.PA_DASHBOARDCONTENT_ID](../../../source/data-model/ad/ad_column.md) | `bronze."pa_dashboardcontent_id"` |
| `PLACEHOLDER` | `varchar` |  | [ADEMPIERE.AD_COLUMN.PLACEHOLDER](../../../source/data-model/ad/ad_column.md) | `bronze."placeholder"` |
| `ISHTML` | `boolean` |  | [ADEMPIERE.AD_COLUMN.ISHTML](../../../source/data-model/ad/ad_column.md) | `CASE bronze."ishtml" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `COLUMNSQL` | `varchar` |  | [ADEMPIERE.AD_COLUMN.COLUMNSQL](../../../source/data-model/ad/ad_column.md) | `bronze."columnsql"` |
| `AD_VAL_RULE_LOOKUP_ID` | `bigint` | relationships → ADEMPIERE__AD_VAL_RULE."AD_VAL_RULE_ID" | [ADEMPIERE.AD_COLUMN.AD_VAL_RULE_LOOKUP_ID](../../../source/data-model/ad/ad_column.md) | `bronze."ad_val_rule_lookup_id"` |
| `AD_INFOWINDOW_ID` | `bigint` | relationships → ADEMPIERE__AD_INFOWINDOW."AD_INFOWINDOW_ID" | [ADEMPIERE.AD_COLUMN.AD_INFOWINDOW_ID](../../../source/data-model/ad/ad_column.md) | `bronze."ad_infowindow_id"` |
| `ALWAYSUPDATABLELOGIC` | `varchar` |  | [ADEMPIERE.AD_COLUMN.ALWAYSUPDATABLELOGIC](../../../source/data-model/ad/ad_column.md) | `bronze."alwaysupdatablelogic"` |
| `FKCONSTRAINTMSG_ID` | `bigint` | relationships → ADEMPIERE__AD_MESSAGE."AD_MESSAGE_ID" | [ADEMPIERE.AD_COLUMN.FKCONSTRAINTMSG_ID](../../../source/data-model/ad/ad_column.md) | `bronze."fkconstraintmsg_id"` |
| `PARTITIONINGMETHOD` | `varchar` | accepted values `L` List, `R` Range | [ADEMPIERE.AD_COLUMN.PARTITIONINGMETHOD](../../../source/data-model/ad/ad_column.md) | `bronze."partitioningmethod"` |
| `ISPARTITIONKEY` | `boolean` | not_null | [ADEMPIERE.AD_COLUMN.ISPARTITIONKEY](../../../source/data-model/ad/ad_column.md) | `CASE bronze."ispartitionkey" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `SEQNOPARTITION` | `bigint` |  | [ADEMPIERE.AD_COLUMN.SEQNOPARTITION](../../../source/data-model/ad/ad_column.md) | `bronze."seqnopartition"` |
| `RANGEPARTITIONINTERVAL` | `varchar` |  | [ADEMPIERE.AD_COLUMN.RANGEPARTITIONINTERVAL](../../../source/data-model/ad/ad_column.md) | `bronze."rangepartitioninterval"` |

Description is given for 2 of 63 rows only: `FIELDLENGTH` (Only for VARCHAR and CHAR); `AD_PROCESS_ID` (Process to start when pressing Button).

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `AD_COLUMN_ID` | unique | primary-key | the source's primary key |
| `AD_COLUMN_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" | foreign-key | foreign key COLUMNCLIENT |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | foreign-key | foreign key COLUMNORG |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `NAME` | not_null | not-null | the source column is NOT NULL |
| `VERSION` | not_null | not-null | the source column is NOT NULL |
| `ENTITYTYPE` | not_null | not-null | the source column is NOT NULL |
| `ENTITYTYPE` | relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE" | foreign-key | foreign key ENTITYT_ADCOLUMN |
| `COLUMNNAME` | not_null | not-null | the source column is NOT NULL |
| `AD_TABLE_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_TABLE_ID` | relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID" | foreign-key | foreign key AD_TABLE_COLUMN |
| `AD_REFERENCE_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_REFERENCE_ID` | relationships → ADEMPIERE__AD_REFERENCE."AD_REFERENCE_ID" | foreign-key | foreign key AD_REFERENCE_COLUMNDATATYPE |
| `AD_REFERENCE_VALUE_ID` | relationships → ADEMPIERE__AD_REFERENCE."AD_REFERENCE_ID" | foreign-key | foreign key AD_REFERENCE_COLUMNVALUE |
| `AD_VAL_RULE_ID` | relationships → ADEMPIERE__AD_VAL_RULE."AD_VAL_RULE_ID" | foreign-key | foreign key AD_VALRULE_COLUMN |
| `ISKEY` | not_null | not-null | the source column is NOT NULL |
| `ISPARENT` | not_null | not-null | the source column is NOT NULL |
| `ISMANDATORY` | not_null | not-null | the source column is NOT NULL |
| `ISUPDATEABLE` | not_null | not-null | the source column is NOT NULL |
| `ISIDENTIFIER` | not_null | not-null | the source column is NOT NULL |
| `ISTRANSLATED` | not_null | not-null | the source column is NOT NULL |
| `ISENCRYPTED` | not_null | not-null | the source column is NOT NULL |
| `ISSELECTIONCOLUMN` | not_null | not-null | the source column is NOT NULL |
| `AD_ELEMENT_ID` | relationships → ADEMPIERE__AD_ELEMENT."AD_ELEMENT_ID" | foreign-key | foreign key AD_ELEMENT_AD_COLUMN |
| `AD_PROCESS_ID` | relationships → ADEMPIERE__AD_PROCESS."AD_PROCESS_ID" | foreign-key | foreign key ADPROCESS_ADCOLUMN |
| `ISALWAYSUPDATEABLE` | not_null | not-null | the source column is NOT NULL |
| `ISAUTOCOMPLETE` | not_null | not-null | the source column is NOT NULL |
| `ISALLOWCOPY` | not_null | not-null | the source column is NOT NULL |
| `ISSECURE` | not_null | not-null | the source column is NOT NULL |
| `AD_CHART_ID` | relationships → ADEMPIERE__AD_CHART."AD_CHART_ID" | foreign-key | foreign key ADCHART_ADCOLUMN |
| `FKCONSTRAINTTYPE` | accepted values `C` Cascade, `D` Do Not Create - Ignore, `M` Model Cascade, `N` No Action - Forbid Deletion, `O` Model No Action - Forbid Deletion, `S` Set Null, `T` Model Set Null | code-list | the application model's list (code-declared; the dictionary can add values) |
| `ISTOOLBARBUTTON` | accepted values `B` Both, `N` Window, `Y` Toolbar | code-list | the application model's list (code-declared; the dictionary can add values) |
| `PA_DASHBOARDCONTENT_ID` | relationships → ADEMPIERE__PA_DASHBOARDCONTENT."PA_DASHBOARDCONTENT_ID" | foreign-key | foreign key PADASHBOARDCONTENT_ADCOLUMN |
| `AD_VAL_RULE_LOOKUP_ID` | relationships → ADEMPIERE__AD_VAL_RULE."AD_VAL_RULE_ID" | foreign-key | foreign key ADVALRULELOOKUP_ADCOLUMN |
| `AD_INFOWINDOW_ID` | relationships → ADEMPIERE__AD_INFOWINDOW."AD_INFOWINDOW_ID" | foreign-key | foreign key ADINFOWINDOW_ADCOLUMN |
| `FKCONSTRAINTMSG_ID` | relationships → ADEMPIERE__AD_MESSAGE."AD_MESSAGE_ID" | foreign-key | foreign key FKCONSTRAINTMSG_ADCOLUMN |
| `PARTITIONINGMETHOD` | accepted values `L` List, `R` Range | code-list | the application model's list (code-declared; the dictionary can add values) |
| `ISPARTITIONKEY` | not_null | not-null | the source column is NOT NULL |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='AD_COLUMN') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'AD_COLUMN') }}
)

select
    "AD_COLUMN_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "UPDATED",
    "CREATEDBY",
    "UPDATEDBY",
    "NAME",
    "DESCRIPTION",
    "HELP",
    "VERSION",
    "ENTITYTYPE",
    "COLUMNNAME",
    "AD_TABLE_ID",
    "AD_REFERENCE_ID",
    "AD_REFERENCE_VALUE_ID",
    "AD_VAL_RULE_ID",
    "FIELDLENGTH",
    "DEFAULTVALUE",
    case "ISKEY" when 'Y' then true when 'N' then false end as "ISKEY",
    case "ISPARENT" when 'Y' then true when 'N' then false end as "ISPARENT",
    case "ISMANDATORY" when 'Y' then true when 'N' then false end as "ISMANDATORY",
    case "ISUPDATEABLE" when 'Y' then true when 'N' then false end as "ISUPDATEABLE",
    "READONLYLOGIC",
    case "ISIDENTIFIER" when 'Y' then true when 'N' then false end as "ISIDENTIFIER",
    "SEQNO",
    case "ISTRANSLATED" when 'Y' then true when 'N' then false end as "ISTRANSLATED",
    case "ISENCRYPTED" when 'Y' then true when 'N' then false end as "ISENCRYPTED",
    "CALLOUT",
    "VFORMAT",
    "VALUEMIN",
    "VALUEMAX",
    case "ISSELECTIONCOLUMN" when 'Y' then true when 'N' then false end as "ISSELECTIONCOLUMN",
    "AD_ELEMENT_ID",
    "AD_PROCESS_ID",
    case "ISSYNCDATABASE" when 'Y' then true when 'N' then false end as "ISSYNCDATABASE",
    case "ISALWAYSUPDATEABLE" when 'Y' then true when 'N' then false end as "ISALWAYSUPDATEABLE",
    "MANDATORYLOGIC",
    "INFOFACTORYCLASS",
    case "ISAUTOCOMPLETE" when 'Y' then true when 'N' then false end as "ISAUTOCOMPLETE",
    case "ISALLOWLOGGING" when 'Y' then true when 'N' then false end as "ISALLOWLOGGING",
    "FORMATPATTERN",
    "AD_COLUMN_UU",
    case "ISALLOWCOPY" when 'Y' then true when 'N' then false end as "ISALLOWCOPY",
    "SEQNOSELECTION",
    case "ISSECURE" when 'Y' then true when 'N' then false end as "ISSECURE",
    "AD_CHART_ID",
    "FKCONSTRAINTNAME",
    "FKCONSTRAINTTYPE",
    "ISTOOLBARBUTTON",
    "PA_DASHBOARDCONTENT_ID",
    "PLACEHOLDER",
    case "ISHTML" when 'Y' then true when 'N' then false end as "ISHTML",
    "COLUMNSQL",
    "AD_VAL_RULE_LOOKUP_ID",
    "AD_INFOWINDOW_ID",
    "ALWAYSUPDATABLELOGIC",
    "FKCONSTRAINTMSG_ID",
    "PARTITIONINGMETHOD",
    case "ISPARTITIONKEY" when 'Y' then true when 'N' then false end as "ISPARTITIONKEY",
    "SEQNOPARTITION",
    "RANGEPARTITIONINTERVAL",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from bronze
```
