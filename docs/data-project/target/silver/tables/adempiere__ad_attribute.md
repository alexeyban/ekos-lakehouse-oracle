---
title: "ADEMPIERE__AD_ATTRIBUTE"
order: 207
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.04acd7
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__AD_ATTRIBUTE

The silver table `silver_ADEMPIERE.AD_ATTRIBUTE` holds the source table `ADEMPIERE.AD_ATTRIBUTE` cleaned and typed for use: 32 column(s) checked by 23 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

User Defined Attributes

|  |  |
|---|---|
| Source | [ADEMPIERE.AD_ATTRIBUTE](../../../source/data-model/ad/ad_attribute.md) |
| Bronze | `bronze_idem_ADEMPIERE.AD_ATTRIBUTE` |
| Relation | `silver_ADEMPIERE.AD_ATTRIBUTE` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__AD_ATTRIBUTE.sql` |
| Materialized | table |
| Key | AD_ATTRIBUTE_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `AD_ATTRIBUTE_ID` | `bigint` | unique, not_null | [ADEMPIERE.AD_ATTRIBUTE.AD_ATTRIBUTE_ID](../../../source/data-model/ad/ad_attribute.md) | `latest."ad_attribute_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.AD_ATTRIBUTE.AD_CLIENT_ID](../../../source/data-model/ad/ad_attribute.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.AD_ATTRIBUTE.AD_ORG_ID](../../../source/data-model/ad/ad_attribute.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.AD_ATTRIBUTE.ISACTIVE](../../../source/data-model/ad/ad_attribute.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_ATTRIBUTE.CREATED](../../../source/data-model/ad/ad_attribute.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.AD_ATTRIBUTE.CREATEDBY](../../../source/data-model/ad/ad_attribute.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_ATTRIBUTE.UPDATED](../../../source/data-model/ad/ad_attribute.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.AD_ATTRIBUTE.UPDATEDBY](../../../source/data-model/ad/ad_attribute.md) | `latest."updatedby"` |
| `NAME` | `varchar` | not_null | [ADEMPIERE.AD_ATTRIBUTE.NAME](../../../source/data-model/ad/ad_attribute.md) | `latest."name"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.AD_ATTRIBUTE.DESCRIPTION](../../../source/data-model/ad/ad_attribute.md) | `latest."description"` |
| `HELP` | `varchar` |  | [ADEMPIERE.AD_ATTRIBUTE.HELP](../../../source/data-model/ad/ad_attribute.md) | `latest."help"` |
| `AD_TABLE_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID" | [ADEMPIERE.AD_ATTRIBUTE.AD_TABLE_ID](../../../source/data-model/ad/ad_attribute.md) | `latest."ad_table_id"` |
| `AD_REFERENCE_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_REFERENCE."AD_REFERENCE_ID" | [ADEMPIERE.AD_ATTRIBUTE.AD_REFERENCE_ID](../../../source/data-model/ad/ad_attribute.md) | `latest."ad_reference_id"` |
| `AD_REFERENCE_VALUE_ID` | `bigint` | relationships → ADEMPIERE__AD_REFERENCE."AD_REFERENCE_ID" | [ADEMPIERE.AD_ATTRIBUTE.AD_REFERENCE_VALUE_ID](../../../source/data-model/ad/ad_attribute.md) | `latest."ad_reference_value_id"` |
| `AD_VAL_RULE_ID` | `bigint` | relationships → ADEMPIERE__AD_VAL_RULE."AD_VAL_RULE_ID" | [ADEMPIERE.AD_ATTRIBUTE.AD_VAL_RULE_ID](../../../source/data-model/ad/ad_attribute.md) | `latest."ad_val_rule_id"` |
| `CALLOUT` | `varchar` |  | [ADEMPIERE.AD_ATTRIBUTE.CALLOUT](../../../source/data-model/ad/ad_attribute.md) | `latest."callout"` |
| `VALUEMIN` | `varchar` |  | [ADEMPIERE.AD_ATTRIBUTE.VALUEMIN](../../../source/data-model/ad/ad_attribute.md) | `latest."valuemin"` |
| `VALUEMAX` | `varchar` |  | [ADEMPIERE.AD_ATTRIBUTE.VALUEMAX](../../../source/data-model/ad/ad_attribute.md) | `latest."valuemax"` |
| `DEFAULTVALUE` | `varchar` |  | [ADEMPIERE.AD_ATTRIBUTE.DEFAULTVALUE](../../../source/data-model/ad/ad_attribute.md) | `latest."defaultvalue"` |
| `ISREADONLY` | `boolean` | not_null | [ADEMPIERE.AD_ATTRIBUTE.ISREADONLY](../../../source/data-model/ad/ad_attribute.md) | `CASE latest."isreadonly" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISUPDATEABLE` | `boolean` | not_null | [ADEMPIERE.AD_ATTRIBUTE.ISUPDATEABLE](../../../source/data-model/ad/ad_attribute.md) | `CASE latest."isupdateable" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISMANDATORY` | `boolean` | not_null | [ADEMPIERE.AD_ATTRIBUTE.ISMANDATORY](../../../source/data-model/ad/ad_attribute.md) | `CASE latest."ismandatory" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISENCRYPTED` | `boolean` | not_null | [ADEMPIERE.AD_ATTRIBUTE.ISENCRYPTED](../../../source/data-model/ad/ad_attribute.md) | `CASE latest."isencrypted" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `FIELDLENGTH` | `bigint` |  | [ADEMPIERE.AD_ATTRIBUTE.FIELDLENGTH](../../../source/data-model/ad/ad_attribute.md) | `latest."fieldlength"` |
| `DISPLAYLENGTH` | `bigint` |  | [ADEMPIERE.AD_ATTRIBUTE.DISPLAYLENGTH](../../../source/data-model/ad/ad_attribute.md) | `latest."displaylength"` |
| `DISPLAYLOGIC` | `varchar` |  | [ADEMPIERE.AD_ATTRIBUTE.DISPLAYLOGIC](../../../source/data-model/ad/ad_attribute.md) | `latest."displaylogic"` |
| `VFORMAT` | `varchar` |  | [ADEMPIERE.AD_ATTRIBUTE.VFORMAT](../../../source/data-model/ad/ad_attribute.md) | `latest."vformat"` |
| `ISSAMELINE` | `boolean` | not_null | [ADEMPIERE.AD_ATTRIBUTE.ISSAMELINE](../../../source/data-model/ad/ad_attribute.md) | `CASE latest."issameline" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISHEADING` | `boolean` | not_null | [ADEMPIERE.AD_ATTRIBUTE.ISHEADING](../../../source/data-model/ad/ad_attribute.md) | `CASE latest."isheading" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISFIELDONLY` | `boolean` | not_null | [ADEMPIERE.AD_ATTRIBUTE.ISFIELDONLY](../../../source/data-model/ad/ad_attribute.md) | `CASE latest."isfieldonly" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `SEQNO` | `bigint` |  | [ADEMPIERE.AD_ATTRIBUTE.SEQNO](../../../source/data-model/ad/ad_attribute.md) | `latest."seqno"` |
| `AD_ATTRIBUTE_UU` | `varchar` |  | [ADEMPIERE.AD_ATTRIBUTE.AD_ATTRIBUTE_UU](../../../source/data-model/ad/ad_attribute.md) | `latest."ad_attribute_uu"` |

Description is given for 2 of 32 rows only: `AD_TABLE_ID` (AD_Table_ID Definition); `FIELDLENGTH` (Only for VARCHAR and CHAR).

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `AD_ATTRIBUTE_ID` | unique | primary-key | the source's primary key |
| `AD_ATTRIBUTE_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `NAME` | not_null | not-null | the source column is NOT NULL |
| `AD_TABLE_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_TABLE_ID` | relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID" | foreign-key | foreign key ADTABLE_ADATTRIBUTE |
| `AD_REFERENCE_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_REFERENCE_ID` | relationships → ADEMPIERE__AD_REFERENCE."AD_REFERENCE_ID" | foreign-key | foreign key ADREFERENCE_ADATTRIBUTE |
| `AD_REFERENCE_VALUE_ID` | relationships → ADEMPIERE__AD_REFERENCE."AD_REFERENCE_ID" | foreign-key | foreign key ADREFERENCEVALUE_ADATTRIBUTE |
| `AD_VAL_RULE_ID` | relationships → ADEMPIERE__AD_VAL_RULE."AD_VAL_RULE_ID" | foreign-key | foreign key ADVALRULE_ADATTRIBUTE |
| `ISREADONLY` | not_null | not-null | the source column is NOT NULL |
| `ISUPDATEABLE` | not_null | not-null | the source column is NOT NULL |
| `ISMANDATORY` | not_null | not-null | the source column is NOT NULL |
| `ISENCRYPTED` | not_null | not-null | the source column is NOT NULL |
| `ISSAMELINE` | not_null | not-null | the source column is NOT NULL |
| `ISHEADING` | not_null | not-null | the source column is NOT NULL |
| `ISFIELDONLY` | not_null | not-null | the source column is NOT NULL |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='AD_ATTRIBUTE') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'AD_ATTRIBUTE') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "AD_ATTRIBUTE_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "AD_ATTRIBUTE_ID",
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
    "AD_TABLE_ID",
    "AD_REFERENCE_ID",
    "AD_REFERENCE_VALUE_ID",
    "AD_VAL_RULE_ID",
    "CALLOUT",
    "VALUEMIN",
    "VALUEMAX",
    "DEFAULTVALUE",
    case "ISREADONLY" when 'Y' then true when 'N' then false end as "ISREADONLY",
    case "ISUPDATEABLE" when 'Y' then true when 'N' then false end as "ISUPDATEABLE",
    case "ISMANDATORY" when 'Y' then true when 'N' then false end as "ISMANDATORY",
    case "ISENCRYPTED" when 'Y' then true when 'N' then false end as "ISENCRYPTED",
    "FIELDLENGTH",
    "DISPLAYLENGTH",
    "DISPLAYLOGIC",
    "VFORMAT",
    case "ISSAMELINE" when 'Y' then true when 'N' then false end as "ISSAMELINE",
    case "ISHEADING" when 'Y' then true when 'N' then false end as "ISHEADING",
    case "ISFIELDONLY" when 'Y' then true when 'N' then false end as "ISFIELDONLY",
    "SEQNO",
    "AD_ATTRIBUTE_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
