---
title: "ADEMPIERE__M_ATTRIBUTE"
order: 805
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.3f5e41
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__M_ATTRIBUTE

|  |  |
|---|---|
| Source | [ADEMPIERE.M_ATTRIBUTE](../../../source/tables/adempiere.m_attribute.md) |
| Bronze | `bronze_idem_ADEMPIERE.M_ATTRIBUTE` |
| Relation | `silver_ADEMPIERE.M_ATTRIBUTE` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__M_ATTRIBUTE.sql` |
| Materialized | table |
| Key | M_ATTRIBUTE_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `M_ATTRIBUTE_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.M_ATTRIBUTE.M_ATTRIBUTE_ID](../../../source/tables/adempiere.m_attribute.md) | `latest."m_attribute_id"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.M_ATTRIBUTE.AD_CLIENT_ID](../../../source/tables/adempiere.m_attribute.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.M_ATTRIBUTE.AD_ORG_ID](../../../source/tables/adempiere.m_attribute.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.M_ATTRIBUTE.ISACTIVE](../../../source/tables/adempiere.m_attribute.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.M_ATTRIBUTE.CREATED](../../../source/tables/adempiere.m_attribute.md) | `latest."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.M_ATTRIBUTE.CREATEDBY](../../../source/tables/adempiere.m_attribute.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.M_ATTRIBUTE.UPDATED](../../../source/tables/adempiere.m_attribute.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.M_ATTRIBUTE.UPDATEDBY](../../../source/tables/adempiere.m_attribute.md) | `latest."updatedby"` |
| `NAME` | `varchar` |  | not_null | [ADEMPIERE.M_ATTRIBUTE.NAME](../../../source/tables/adempiere.m_attribute.md) | `latest."name"` |
| `DESCRIPTION` | `varchar` |  |  | [ADEMPIERE.M_ATTRIBUTE.DESCRIPTION](../../../source/tables/adempiere.m_attribute.md) | `latest."description"` |
| `ISMANDATORY` | `boolean` |  | not_null | [ADEMPIERE.M_ATTRIBUTE.ISMANDATORY](../../../source/tables/adempiere.m_attribute.md) | `CASE latest."ismandatory" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISINSTANCEATTRIBUTE` | `boolean` |  | not_null | [ADEMPIERE.M_ATTRIBUTE.ISINSTANCEATTRIBUTE](../../../source/tables/adempiere.m_attribute.md) | `CASE latest."isinstanceattribute" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `M_ATTRIBUTESEARCH_ID` | `bigint` |  | relationships → ADEMPIERE__M_ATTRIBUTESEARCH."M_ATTRIBUTESEARCH_ID" | [ADEMPIERE.M_ATTRIBUTE.M_ATTRIBUTESEARCH_ID](../../../source/tables/adempiere.m_attribute.md) | `latest."m_attributesearch_id"` |
| `ATTRIBUTEVALUETYPE` | `varchar` |  | not_null, accepted_values ['C', 'D', 'L', 'N', 'R', 'S'] | [ADEMPIERE.M_ATTRIBUTE.ATTRIBUTEVALUETYPE](../../../source/tables/adempiere.m_attribute.md) | `latest."attributevaluetype"` |
| `M_ATTRIBUTE_UU` | `varchar` |  |  | [ADEMPIERE.M_ATTRIBUTE.M_ATTRIBUTE_UU](../../../source/tables/adempiere.m_attribute.md) | `latest."m_attribute_uu"` |
| `DATEFORMAT` | `varchar` |  |  | [ADEMPIERE.M_ATTRIBUTE.DATEFORMAT](../../../source/tables/adempiere.m_attribute.md) | `latest."dateformat"` |
| `AD_REFERENCE_ID` | `bigint` |  | relationships → ADEMPIERE__AD_REFERENCE."AD_REFERENCE_ID" | [ADEMPIERE.M_ATTRIBUTE.AD_REFERENCE_ID](../../../source/tables/adempiere.m_attribute.md) | `latest."ad_reference_id"` |
| `AD_REFERENCE_VALUE_ID` | `bigint` |  | relationships → ADEMPIERE__AD_REFERENCE."AD_REFERENCE_ID" | [ADEMPIERE.M_ATTRIBUTE.AD_REFERENCE_VALUE_ID](../../../source/tables/adempiere.m_attribute.md) | `latest."ad_reference_value_id"` |
| `AD_VAL_RULE_ID` | `bigint` |  | relationships → ADEMPIERE__AD_VAL_RULE."AD_VAL_RULE_ID" | [ADEMPIERE.M_ATTRIBUTE.AD_VAL_RULE_ID](../../../source/tables/adempiere.m_attribute.md) | `latest."ad_val_rule_id"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `M_ATTRIBUTE_ID` | unique | primary-key | the source's primary key | — |
| `M_ATTRIBUTE_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `NAME` | not_null | not-null | the source column is NOT NULL | — |
| `ISMANDATORY` | not_null | not-null | the source column is NOT NULL | — |
| `ISINSTANCEATTRIBUTE` | not_null | not-null | the source column is NOT NULL | — |
| `M_ATTRIBUTESEARCH_ID` | relationships → ADEMPIERE__M_ATTRIBUTESEARCH."M_ATTRIBUTESEARCH_ID" | foreign-key | foreign key MATTRIBUTESEARCH_MATTRIBUTE | — |
| `ATTRIBUTEVALUETYPE` | not_null | not-null | the source column is NOT NULL | — |
| `ATTRIBUTEVALUETYPE` | accepted_values ['C', 'D', 'L', 'N', 'R', 'S'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `AD_REFERENCE_ID` | relationships → ADEMPIERE__AD_REFERENCE."AD_REFERENCE_ID" | foreign-key | foreign key ADREFERENCE_MATTRIBUTE | — |
| `AD_REFERENCE_VALUE_ID` | relationships → ADEMPIERE__AD_REFERENCE."AD_REFERENCE_ID" | foreign-key | foreign key ADREFERENCEVALUE_MATTRIBUTE | — |
| `AD_VAL_RULE_ID` | relationships → ADEMPIERE__AD_VAL_RULE."AD_VAL_RULE_ID" | foreign-key | foreign key ADVALRULE_MATTRIBUTE | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='M_ATTRIBUTE') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'M_ATTRIBUTE') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "M_ATTRIBUTE_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "M_ATTRIBUTE_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "NAME",
    "DESCRIPTION",
    case "ISMANDATORY" when 'Y' then true when 'N' then false end as "ISMANDATORY",
    case "ISINSTANCEATTRIBUTE" when 'Y' then true when 'N' then false end as "ISINSTANCEATTRIBUTE",
    "M_ATTRIBUTESEARCH_ID",
    "ATTRIBUTEVALUETYPE",
    "M_ATTRIBUTE_UU",
    "DATEFORMAT",
    "AD_REFERENCE_ID",
    "AD_REFERENCE_VALUE_ID",
    "AD_VAL_RULE_ID",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
