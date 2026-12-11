---
title: "ADEMPIERE__AD_INFOCOLUMN"
order: 255
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.491a3f
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__AD_INFOCOLUMN

|  |  |
|---|---|
| Source | [ADEMPIERE.AD_INFOCOLUMN](../../../source/tables/adempiere.ad_infocolumn.md) |
| Bronze | `bronze_idem_ADEMPIERE.AD_INFOCOLUMN` |
| Relation | `silver_ADEMPIERE.AD_INFOCOLUMN` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__AD_INFOCOLUMN.sql` |
| Materialized | table |
| Key | AD_INFOCOLUMN_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `AD_INFOCOLUMN_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.AD_INFOCOLUMN.AD_INFOCOLUMN_ID](../../../source/tables/adempiere.ad_infocolumn.md) | `bronze."ad_infocolumn_id"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.AD_INFOCOLUMN.AD_CLIENT_ID](../../../source/tables/adempiere.ad_infocolumn.md) | `bronze."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.AD_INFOCOLUMN.AD_ORG_ID](../../../source/tables/adempiere.ad_infocolumn.md) | `bronze."ad_org_id"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.AD_INFOCOLUMN.ISACTIVE](../../../source/tables/adempiere.ad_infocolumn.md) | `CASE bronze."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.AD_INFOCOLUMN.CREATED](../../../source/tables/adempiere.ad_infocolumn.md) | `bronze."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.AD_INFOCOLUMN.CREATEDBY](../../../source/tables/adempiere.ad_infocolumn.md) | `bronze."createdby"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.AD_INFOCOLUMN.UPDATED](../../../source/tables/adempiere.ad_infocolumn.md) | `bronze."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.AD_INFOCOLUMN.UPDATEDBY](../../../source/tables/adempiere.ad_infocolumn.md) | `bronze."updatedby"` |
| `NAME` | `varchar` |  | not_null | [ADEMPIERE.AD_INFOCOLUMN.NAME](../../../source/tables/adempiere.ad_infocolumn.md) | `bronze."name"` |
| `DESCRIPTION` | `varchar` |  |  | [ADEMPIERE.AD_INFOCOLUMN.DESCRIPTION](../../../source/tables/adempiere.ad_infocolumn.md) | `bronze."description"` |
| `HELP` | `varchar` |  |  | [ADEMPIERE.AD_INFOCOLUMN.HELP](../../../source/tables/adempiere.ad_infocolumn.md) | `bronze."help"` |
| `AD_INFOWINDOW_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__AD_INFOWINDOW."AD_INFOWINDOW_ID" | [ADEMPIERE.AD_INFOCOLUMN.AD_INFOWINDOW_ID](../../../source/tables/adempiere.ad_infocolumn.md) | `bronze."ad_infowindow_id"` |
| `ENTITYTYPE` | `varchar` |  | not_null, relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE" | [ADEMPIERE.AD_INFOCOLUMN.ENTITYTYPE](../../../source/tables/adempiere.ad_infocolumn.md) | `bronze."entitytype"` |
| `SELECTCLAUSE` | `varchar` |  | not_null | [ADEMPIERE.AD_INFOCOLUMN.SELECTCLAUSE](../../../source/tables/adempiere.ad_infocolumn.md) | `bronze."selectclause"` |
| `SEQNO` | `bigint` |  | not_null | [ADEMPIERE.AD_INFOCOLUMN.SEQNO](../../../source/tables/adempiere.ad_infocolumn.md) | `bronze."seqno"` |
| `ISDISPLAYED` | `boolean` |  | not_null | [ADEMPIERE.AD_INFOCOLUMN.ISDISPLAYED](../../../source/tables/adempiere.ad_infocolumn.md) | `CASE bronze."isdisplayed" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISQUERYCRITERIA` | `boolean` |  | not_null | [ADEMPIERE.AD_INFOCOLUMN.ISQUERYCRITERIA](../../../source/tables/adempiere.ad_infocolumn.md) | `CASE bronze."isquerycriteria" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `AD_ELEMENT_ID` | `bigint` |  | relationships → ADEMPIERE__AD_ELEMENT."AD_ELEMENT_ID" | [ADEMPIERE.AD_INFOCOLUMN.AD_ELEMENT_ID](../../../source/tables/adempiere.ad_infocolumn.md) | `bronze."ad_element_id"` |
| `AD_REFERENCE_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__AD_REFERENCE."AD_REFERENCE_ID" | [ADEMPIERE.AD_INFOCOLUMN.AD_REFERENCE_ID](../../../source/tables/adempiere.ad_infocolumn.md) | `bronze."ad_reference_id"` |
| `AD_INFOCOLUMN_UU` | `varchar` |  |  | [ADEMPIERE.AD_INFOCOLUMN.AD_INFOCOLUMN_UU](../../../source/tables/adempiere.ad_infocolumn.md) | `bronze."ad_infocolumn_uu"` |
| `AD_REFERENCE_VALUE_ID` | `bigint` |  | relationships → ADEMPIERE__AD_REFERENCE."AD_REFERENCE_ID" | [ADEMPIERE.AD_INFOCOLUMN.AD_REFERENCE_VALUE_ID](../../../source/tables/adempiere.ad_infocolumn.md) | `bronze."ad_reference_value_id"` |
| `AD_VAL_RULE_ID` | `bigint` |  | relationships → ADEMPIERE__AD_VAL_RULE."AD_VAL_RULE_ID" | [ADEMPIERE.AD_INFOCOLUMN.AD_VAL_RULE_ID](../../../source/tables/adempiere.ad_infocolumn.md) | `bronze."ad_val_rule_id"` |
| `ISCENTRALLYMAINTAINED` | `boolean` |  | not_null | [ADEMPIERE.AD_INFOCOLUMN.ISCENTRALLYMAINTAINED](../../../source/tables/adempiere.ad_infocolumn.md) | `CASE bronze."iscentrallymaintained" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `DISPLAYLOGIC` | `varchar` |  |  | [ADEMPIERE.AD_INFOCOLUMN.DISPLAYLOGIC](../../../source/tables/adempiere.ad_infocolumn.md) | `bronze."displaylogic"` |
| `COLUMNNAME` | `varchar` |  | not_null | [ADEMPIERE.AD_INFOCOLUMN.COLUMNNAME](../../../source/tables/adempiere.ad_infocolumn.md) | `bronze."columnname"` |
| `QUERYOPERATOR` | `varchar` |  | accepted_values ['!=', '<', '<=', '=', '>', '>=', 'LIKE', 'Like'] | [ADEMPIERE.AD_INFOCOLUMN.QUERYOPERATOR](../../../source/tables/adempiere.ad_infocolumn.md) | `bronze."queryoperator"` |
| `QUERYFUNCTION` | `varchar` |  |  | [ADEMPIERE.AD_INFOCOLUMN.QUERYFUNCTION](../../../source/tables/adempiere.ad_infocolumn.md) | `bronze."queryfunction"` |
| `ISIDENTIFIER` | `boolean` |  | not_null | [ADEMPIERE.AD_INFOCOLUMN.ISIDENTIFIER](../../../source/tables/adempiere.ad_infocolumn.md) | `CASE bronze."isidentifier" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `SEQNOSELECTION` | `bigint` |  |  | [ADEMPIERE.AD_INFOCOLUMN.SEQNOSELECTION](../../../source/tables/adempiere.ad_infocolumn.md) | `bronze."seqnoselection"` |
| `DEFAULTVALUE` | `varchar` |  |  | [ADEMPIERE.AD_INFOCOLUMN.DEFAULTVALUE](../../../source/tables/adempiere.ad_infocolumn.md) | `bronze."defaultvalue"` |
| `ISMANDATORY` | `boolean` |  | not_null | [ADEMPIERE.AD_INFOCOLUMN.ISMANDATORY](../../../source/tables/adempiere.ad_infocolumn.md) | `CASE bronze."ismandatory" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISKEY` | `boolean` |  |  | [ADEMPIERE.AD_INFOCOLUMN.ISKEY](../../../source/tables/adempiere.ad_infocolumn.md) | `CASE bronze."iskey" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISREADONLY` | `boolean` |  | not_null | [ADEMPIERE.AD_INFOCOLUMN.ISREADONLY](../../../source/tables/adempiere.ad_infocolumn.md) | `CASE bronze."isreadonly" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `PLACEHOLDER` | `varchar` |  |  | [ADEMPIERE.AD_INFOCOLUMN.PLACEHOLDER](../../../source/tables/adempiere.ad_infocolumn.md) | `bronze."placeholder"` |
| `INPUTFIELDVALIDATION` | `varchar` |  |  | [ADEMPIERE.AD_INFOCOLUMN.INPUTFIELDVALIDATION](../../../source/tables/adempiere.ad_infocolumn.md) | `bronze."inputfieldvalidation"` |
| `AD_FIELDSTYLE_ID` | `bigint` |  | relationships → ADEMPIERE__AD_STYLE."AD_STYLE_ID" | [ADEMPIERE.AD_INFOCOLUMN.AD_FIELDSTYLE_ID](../../../source/tables/adempiere.ad_infocolumn.md) | `bronze."ad_fieldstyle_id"` |
| `ISAUTOCOMPLETE` | `boolean` |  | not_null | [ADEMPIERE.AD_INFOCOLUMN.ISAUTOCOMPLETE](../../../source/tables/adempiere.ad_infocolumn.md) | `CASE bronze."isautocomplete" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISQUERYAFTERCHANGE` | `boolean` |  | not_null | [ADEMPIERE.AD_INFOCOLUMN.ISQUERYAFTERCHANGE](../../../source/tables/adempiere.ad_infocolumn.md) | `CASE bronze."isqueryafterchange" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISRANGE` | `boolean` |  | not_null | [ADEMPIERE.AD_INFOCOLUMN.ISRANGE](../../../source/tables/adempiere.ad_infocolumn.md) | `CASE bronze."isrange" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `DEFAULTVALUE2` | `varchar` |  |  | [ADEMPIERE.AD_INFOCOLUMN.DEFAULTVALUE2](../../../source/tables/adempiere.ad_infocolumn.md) | `bronze."defaultvalue2"` |
| `PLACEHOLDER2` | `varchar` |  |  | [ADEMPIERE.AD_INFOCOLUMN.PLACEHOLDER2](../../../source/tables/adempiere.ad_infocolumn.md) | `bronze."placeholder2"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `AD_INFOCOLUMN_ID` | unique | primary-key | the source's primary key | — |
| `AD_INFOCOLUMN_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `NAME` | not_null | not-null | the source column is NOT NULL | — |
| `AD_INFOWINDOW_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_INFOWINDOW_ID` | relationships → ADEMPIERE__AD_INFOWINDOW."AD_INFOWINDOW_ID" | foreign-key | foreign key ADINFOWINDOW_ADINFOCOLUMN | — |
| `ENTITYTYPE` | not_null | not-null | the source column is NOT NULL | — |
| `ENTITYTYPE` | relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE" | foreign-key | foreign key ENTITYT_ADINFOCOLUMN | — |
| `SELECTCLAUSE` | not_null | not-null | the source column is NOT NULL | — |
| `SEQNO` | not_null | not-null | the source column is NOT NULL | — |
| `ISDISPLAYED` | not_null | not-null | the source column is NOT NULL | — |
| `ISQUERYCRITERIA` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ELEMENT_ID` | relationships → ADEMPIERE__AD_ELEMENT."AD_ELEMENT_ID" | foreign-key | foreign key ADELEMENT_ADINFOCOLUMN | — |
| `AD_REFERENCE_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_REFERENCE_ID` | relationships → ADEMPIERE__AD_REFERENCE."AD_REFERENCE_ID" | foreign-key | foreign key ADREFERENCE_ADINFOCOLUMN | — |
| `AD_REFERENCE_VALUE_ID` | relationships → ADEMPIERE__AD_REFERENCE."AD_REFERENCE_ID" | foreign-key | foreign key ADREFERENCEVALUE_ADINFOCOLUMN | — |
| `AD_VAL_RULE_ID` | relationships → ADEMPIERE__AD_VAL_RULE."AD_VAL_RULE_ID" | foreign-key | foreign key ADVALRULE_ADINFOCOLUMN | — |
| `ISCENTRALLYMAINTAINED` | not_null | not-null | the source column is NOT NULL | — |
| `COLUMNNAME` | not_null | not-null | the source column is NOT NULL | — |
| `QUERYOPERATOR` | accepted_values ['!=', '<', '<=', '=', '>', '>=', 'LIKE', 'Like'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `ISIDENTIFIER` | not_null | not-null | the source column is NOT NULL | — |
| `ISMANDATORY` | not_null | not-null | the source column is NOT NULL | — |
| `ISREADONLY` | not_null | not-null | the source column is NOT NULL | — |
| `AD_FIELDSTYLE_ID` | relationships → ADEMPIERE__AD_STYLE."AD_STYLE_ID" | foreign-key | foreign key ADFIELDSTYLE_ADINFOCOLUMN | — |
| `ISAUTOCOMPLETE` | not_null | not-null | the source column is NOT NULL | — |
| `ISQUERYAFTERCHANGE` | not_null | not-null | the source column is NOT NULL | — |
| `ISRANGE` | not_null | not-null | the source column is NOT NULL | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='AD_INFOCOLUMN') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'AD_INFOCOLUMN') }}
)

select
    "AD_INFOCOLUMN_ID",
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
    "AD_INFOWINDOW_ID",
    "ENTITYTYPE",
    "SELECTCLAUSE",
    "SEQNO",
    case "ISDISPLAYED" when 'Y' then true when 'N' then false end as "ISDISPLAYED",
    case "ISQUERYCRITERIA" when 'Y' then true when 'N' then false end as "ISQUERYCRITERIA",
    "AD_ELEMENT_ID",
    "AD_REFERENCE_ID",
    "AD_INFOCOLUMN_UU",
    "AD_REFERENCE_VALUE_ID",
    "AD_VAL_RULE_ID",
    case "ISCENTRALLYMAINTAINED" when 'Y' then true when 'N' then false end as "ISCENTRALLYMAINTAINED",
    "DISPLAYLOGIC",
    "COLUMNNAME",
    "QUERYOPERATOR",
    "QUERYFUNCTION",
    case "ISIDENTIFIER" when 'Y' then true when 'N' then false end as "ISIDENTIFIER",
    "SEQNOSELECTION",
    "DEFAULTVALUE",
    case "ISMANDATORY" when 'Y' then true when 'N' then false end as "ISMANDATORY",
    case "ISKEY" when 'Y' then true when 'N' then false end as "ISKEY",
    case "ISREADONLY" when 'Y' then true when 'N' then false end as "ISREADONLY",
    "PLACEHOLDER",
    "INPUTFIELDVALIDATION",
    "AD_FIELDSTYLE_ID",
    case "ISAUTOCOMPLETE" when 'Y' then true when 'N' then false end as "ISAUTOCOMPLETE",
    case "ISQUERYAFTERCHANGE" when 'Y' then true when 'N' then false end as "ISQUERYAFTERCHANGE",
    case "ISRANGE" when 'Y' then true when 'N' then false end as "ISRANGE",
    "DEFAULTVALUE2",
    "PLACEHOLDER2",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from bronze
```
