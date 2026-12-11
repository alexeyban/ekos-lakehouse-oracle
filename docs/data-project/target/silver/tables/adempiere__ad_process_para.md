---
title: "ADEMPIERE__AD_PROCESS_PARA"
order: 322
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.6d2ad9
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__AD_PROCESS_PARA

|  |  |
|---|---|
| Source | [ADEMPIERE.AD_PROCESS_PARA](../../../source/tables/adempiere.ad_process_para.md) |
| Bronze | `bronze_idem_ADEMPIERE.AD_PROCESS_PARA` |
| Relation | `silver_ADEMPIERE.AD_PROCESS_PARA` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__AD_PROCESS_PARA.sql` |
| Materialized | table |
| Key | AD_PROCESS_PARA_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `AD_PROCESS_PARA_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.AD_PROCESS_PARA.AD_PROCESS_PARA_ID](../../../source/tables/adempiere.ad_process_para.md) | `bronze."ad_process_para_id"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.AD_PROCESS_PARA.AD_CLIENT_ID](../../../source/tables/adempiere.ad_process_para.md) | `bronze."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.AD_PROCESS_PARA.AD_ORG_ID](../../../source/tables/adempiere.ad_process_para.md) | `bronze."ad_org_id"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.AD_PROCESS_PARA.ISACTIVE](../../../source/tables/adempiere.ad_process_para.md) | `CASE bronze."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.AD_PROCESS_PARA.CREATED](../../../source/tables/adempiere.ad_process_para.md) | `bronze."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.AD_PROCESS_PARA.CREATEDBY](../../../source/tables/adempiere.ad_process_para.md) | `bronze."createdby"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.AD_PROCESS_PARA.UPDATED](../../../source/tables/adempiere.ad_process_para.md) | `bronze."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.AD_PROCESS_PARA.UPDATEDBY](../../../source/tables/adempiere.ad_process_para.md) | `bronze."updatedby"` |
| `NAME` | `varchar` |  | not_null | [ADEMPIERE.AD_PROCESS_PARA.NAME](../../../source/tables/adempiere.ad_process_para.md) | `bronze."name"` |
| `DESCRIPTION` | `varchar` |  |  | [ADEMPIERE.AD_PROCESS_PARA.DESCRIPTION](../../../source/tables/adempiere.ad_process_para.md) | `bronze."description"` |
| `HELP` | `varchar` |  |  | [ADEMPIERE.AD_PROCESS_PARA.HELP](../../../source/tables/adempiere.ad_process_para.md) | `bronze."help"` |
| `AD_PROCESS_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__AD_PROCESS."AD_PROCESS_ID" | [ADEMPIERE.AD_PROCESS_PARA.AD_PROCESS_ID](../../../source/tables/adempiere.ad_process_para.md) | `bronze."ad_process_id"` |
| `SEQNO` | `bigint` |  | not_null | [ADEMPIERE.AD_PROCESS_PARA.SEQNO](../../../source/tables/adempiere.ad_process_para.md) | `bronze."seqno"` |
| `AD_REFERENCE_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__AD_REFERENCE."AD_REFERENCE_ID" | [ADEMPIERE.AD_PROCESS_PARA.AD_REFERENCE_ID](../../../source/tables/adempiere.ad_process_para.md) | `bronze."ad_reference_id"` |
| `AD_REFERENCE_VALUE_ID` | `bigint` |  | relationships → ADEMPIERE__AD_REFERENCE."AD_REFERENCE_ID" | [ADEMPIERE.AD_PROCESS_PARA.AD_REFERENCE_VALUE_ID](../../../source/tables/adempiere.ad_process_para.md) | `bronze."ad_reference_value_id"` |
| `AD_VAL_RULE_ID` | `bigint` |  | relationships → ADEMPIERE__AD_VAL_RULE."AD_VAL_RULE_ID" | [ADEMPIERE.AD_PROCESS_PARA.AD_VAL_RULE_ID](../../../source/tables/adempiere.ad_process_para.md) | `bronze."ad_val_rule_id"` |
| `COLUMNNAME` | `varchar` |  | not_null | [ADEMPIERE.AD_PROCESS_PARA.COLUMNNAME](../../../source/tables/adempiere.ad_process_para.md) | `bronze."columnname"` |
| `ISCENTRALLYMAINTAINED` | `boolean` |  | not_null | [ADEMPIERE.AD_PROCESS_PARA.ISCENTRALLYMAINTAINED](../../../source/tables/adempiere.ad_process_para.md) | `CASE bronze."iscentrallymaintained" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `FIELDLENGTH` | `bigint` |  | not_null | [ADEMPIERE.AD_PROCESS_PARA.FIELDLENGTH](../../../source/tables/adempiere.ad_process_para.md) | `bronze."fieldlength"` |
| `ISMANDATORY` | `boolean` |  | not_null | [ADEMPIERE.AD_PROCESS_PARA.ISMANDATORY](../../../source/tables/adempiere.ad_process_para.md) | `CASE bronze."ismandatory" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISRANGE` | `boolean` |  | not_null | [ADEMPIERE.AD_PROCESS_PARA.ISRANGE](../../../source/tables/adempiere.ad_process_para.md) | `CASE bronze."isrange" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `DEFAULTVALUE` | `varchar` |  |  | [ADEMPIERE.AD_PROCESS_PARA.DEFAULTVALUE](../../../source/tables/adempiere.ad_process_para.md) | `bronze."defaultvalue"` |
| `DEFAULTVALUE2` | `varchar` |  |  | [ADEMPIERE.AD_PROCESS_PARA.DEFAULTVALUE2](../../../source/tables/adempiere.ad_process_para.md) | `bronze."defaultvalue2"` |
| `VFORMAT` | `varchar` |  |  | [ADEMPIERE.AD_PROCESS_PARA.VFORMAT](../../../source/tables/adempiere.ad_process_para.md) | `bronze."vformat"` |
| `VALUEMIN` | `varchar` |  |  | [ADEMPIERE.AD_PROCESS_PARA.VALUEMIN](../../../source/tables/adempiere.ad_process_para.md) | `bronze."valuemin"` |
| `VALUEMAX` | `varchar` |  |  | [ADEMPIERE.AD_PROCESS_PARA.VALUEMAX](../../../source/tables/adempiere.ad_process_para.md) | `bronze."valuemax"` |
| `AD_ELEMENT_ID` | `bigint` |  | relationships → ADEMPIERE__AD_ELEMENT."AD_ELEMENT_ID" | [ADEMPIERE.AD_PROCESS_PARA.AD_ELEMENT_ID](../../../source/tables/adempiere.ad_process_para.md) | `bronze."ad_element_id"` |
| `ENTITYTYPE` | `varchar` |  | not_null, relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE" | [ADEMPIERE.AD_PROCESS_PARA.ENTITYTYPE](../../../source/tables/adempiere.ad_process_para.md) | `bronze."entitytype"` |
| `READONLYLOGIC` | `varchar` |  |  | [ADEMPIERE.AD_PROCESS_PARA.READONLYLOGIC](../../../source/tables/adempiere.ad_process_para.md) | `bronze."readonlylogic"` |
| `DISPLAYLOGIC` | `varchar` |  |  | [ADEMPIERE.AD_PROCESS_PARA.DISPLAYLOGIC](../../../source/tables/adempiere.ad_process_para.md) | `bronze."displaylogic"` |
| `AD_PROCESS_PARA_UU` | `varchar` |  |  | [ADEMPIERE.AD_PROCESS_PARA.AD_PROCESS_PARA_UU](../../../source/tables/adempiere.ad_process_para.md) | `bronze."ad_process_para_uu"` |
| `ISENCRYPTED` | `boolean` |  | not_null | [ADEMPIERE.AD_PROCESS_PARA.ISENCRYPTED](../../../source/tables/adempiere.ad_process_para.md) | `CASE bronze."isencrypted" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `MANDATORYLOGIC` | `varchar` |  |  | [ADEMPIERE.AD_PROCESS_PARA.MANDATORYLOGIC](../../../source/tables/adempiere.ad_process_para.md) | `bronze."mandatorylogic"` |
| `PLACEHOLDER` | `varchar` |  |  | [ADEMPIERE.AD_PROCESS_PARA.PLACEHOLDER](../../../source/tables/adempiere.ad_process_para.md) | `bronze."placeholder"` |
| `PLACEHOLDER2` | `varchar` |  |  | [ADEMPIERE.AD_PROCESS_PARA.PLACEHOLDER2](../../../source/tables/adempiere.ad_process_para.md) | `bronze."placeholder2"` |
| `ISAUTOCOMPLETE` | `boolean` |  | not_null | [ADEMPIERE.AD_PROCESS_PARA.ISAUTOCOMPLETE](../../../source/tables/adempiere.ad_process_para.md) | `CASE bronze."isautocomplete" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `AD_FIELDGROUP_ID` | `bigint` |  | relationships → ADEMPIERE__AD_FIELDGROUP."AD_FIELDGROUP_ID" | [ADEMPIERE.AD_PROCESS_PARA.AD_FIELDGROUP_ID](../../../source/tables/adempiere.ad_process_para.md) | `bronze."ad_fieldgroup_id"` |
| `QUERY` | `varchar` |  |  | [ADEMPIERE.AD_PROCESS_PARA.QUERY](../../../source/tables/adempiere.ad_process_para.md) | `bronze."query"` |
| `DATERANGEOPTION` | `varchar` |  | not_null, accepted_values ['D', 'T'] | [ADEMPIERE.AD_PROCESS_PARA.DATERANGEOPTION](../../../source/tables/adempiere.ad_process_para.md) | `bronze."daterangeoption"` |
| `ISSHOWNEGATEBUTTON` | `boolean` |  | not_null | [ADEMPIERE.AD_PROCESS_PARA.ISSHOWNEGATEBUTTON](../../../source/tables/adempiere.ad_process_para.md) | `CASE bronze."isshownegatebutton" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `AD_PROCESS_PARA_ID` | unique | primary-key | the source's primary key | — |
| `AD_PROCESS_PARA_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `NAME` | not_null | not-null | the source column is NOT NULL | — |
| `AD_PROCESS_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_PROCESS_ID` | relationships → ADEMPIERE__AD_PROCESS."AD_PROCESS_ID" | foreign-key | foreign key ADPROCESS_ADPROCESSPARA | — |
| `SEQNO` | not_null | not-null | the source column is NOT NULL | — |
| `AD_REFERENCE_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_REFERENCE_ID` | relationships → ADEMPIERE__AD_REFERENCE."AD_REFERENCE_ID" | foreign-key | foreign key ADREFERENCE_ADPROCESSPARA | — |
| `AD_REFERENCE_VALUE_ID` | relationships → ADEMPIERE__AD_REFERENCE."AD_REFERENCE_ID" | foreign-key | foreign key ADREFERENCEVALUE_ADPROCPARA | — |
| `AD_VAL_RULE_ID` | relationships → ADEMPIERE__AD_VAL_RULE."AD_VAL_RULE_ID" | foreign-key | foreign key ADVALRULE_AD_PROCESSPARA | — |
| `COLUMNNAME` | not_null | not-null | the source column is NOT NULL | — |
| `ISCENTRALLYMAINTAINED` | not_null | not-null | the source column is NOT NULL | — |
| `FIELDLENGTH` | not_null | not-null | the source column is NOT NULL | — |
| `ISMANDATORY` | not_null | not-null | the source column is NOT NULL | — |
| `ISRANGE` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ELEMENT_ID` | relationships → ADEMPIERE__AD_ELEMENT."AD_ELEMENT_ID" | foreign-key | foreign key ADELEMENT_ADPROCESSPARA | — |
| `ENTITYTYPE` | not_null | not-null | the source column is NOT NULL | — |
| `ENTITYTYPE` | relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE" | foreign-key | foreign key ENTITYT_ADPROCESSPARA | — |
| `ISENCRYPTED` | not_null | not-null | the source column is NOT NULL | — |
| `ISAUTOCOMPLETE` | not_null | not-null | the source column is NOT NULL | — |
| `AD_FIELDGROUP_ID` | relationships → ADEMPIERE__AD_FIELDGROUP."AD_FIELDGROUP_ID" | foreign-key | foreign key ADFIELDGROUP_ADPROCESSPARA | — |
| `DATERANGEOPTION` | not_null | not-null | the source column is NOT NULL | — |
| `DATERANGEOPTION` | accepted_values ['D', 'T'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `ISSHOWNEGATEBUTTON` | not_null | not-null | the source column is NOT NULL | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='AD_PROCESS_PARA') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'AD_PROCESS_PARA') }}
)

select
    "AD_PROCESS_PARA_ID",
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
    "AD_PROCESS_ID",
    "SEQNO",
    "AD_REFERENCE_ID",
    "AD_REFERENCE_VALUE_ID",
    "AD_VAL_RULE_ID",
    "COLUMNNAME",
    case "ISCENTRALLYMAINTAINED" when 'Y' then true when 'N' then false end as "ISCENTRALLYMAINTAINED",
    "FIELDLENGTH",
    case "ISMANDATORY" when 'Y' then true when 'N' then false end as "ISMANDATORY",
    case "ISRANGE" when 'Y' then true when 'N' then false end as "ISRANGE",
    "DEFAULTVALUE",
    "DEFAULTVALUE2",
    "VFORMAT",
    "VALUEMIN",
    "VALUEMAX",
    "AD_ELEMENT_ID",
    "ENTITYTYPE",
    "READONLYLOGIC",
    "DISPLAYLOGIC",
    "AD_PROCESS_PARA_UU",
    case "ISENCRYPTED" when 'Y' then true when 'N' then false end as "ISENCRYPTED",
    "MANDATORYLOGIC",
    "PLACEHOLDER",
    "PLACEHOLDER2",
    case "ISAUTOCOMPLETE" when 'Y' then true when 'N' then false end as "ISAUTOCOMPLETE",
    "AD_FIELDGROUP_ID",
    "QUERY",
    "DATERANGEOPTION",
    case "ISSHOWNEGATEBUTTON" when 'Y' then true when 'N' then false end as "ISSHOWNEGATEBUTTON",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from bronze
```
