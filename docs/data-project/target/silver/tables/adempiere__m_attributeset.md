---
title: "ADEMPIERE__M_ATTRIBUTESET"
order: 809
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.98ed27
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__M_ATTRIBUTESET

The silver table `silver_ADEMPIERE.M_ATTRIBUTESET` holds the source table `ADEMPIERE.M_ATTRIBUTESET` cleaned and typed for use: 29 column(s) checked by 22 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.M_ATTRIBUTESET](../../../source/data-model/m/m_attributeset.md) |
| Bronze | `bronze_idem_ADEMPIERE.M_ATTRIBUTESET` |
| Relation | `silver_ADEMPIERE.M_ATTRIBUTESET` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__M_ATTRIBUTESET.sql` |
| Materialized | table |
| Key | M_ATTRIBUTESET_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `M_ATTRIBUTESET_ID` | `bigint` | unique, not_null | [ADEMPIERE.M_ATTRIBUTESET.M_ATTRIBUTESET_ID](../../../source/data-model/m/m_attributeset.md) | `bronze."m_attributeset_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.M_ATTRIBUTESET.AD_CLIENT_ID](../../../source/data-model/m/m_attributeset.md) | `bronze."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.M_ATTRIBUTESET.AD_ORG_ID](../../../source/data-model/m/m_attributeset.md) | `bronze."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.M_ATTRIBUTESET.ISACTIVE](../../../source/data-model/m/m_attributeset.md) | `CASE bronze."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.M_ATTRIBUTESET.CREATED](../../../source/data-model/m/m_attributeset.md) | `bronze."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.M_ATTRIBUTESET.CREATEDBY](../../../source/data-model/m/m_attributeset.md) | `bronze."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.M_ATTRIBUTESET.UPDATED](../../../source/data-model/m/m_attributeset.md) | `bronze."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.M_ATTRIBUTESET.UPDATEDBY](../../../source/data-model/m/m_attributeset.md) | `bronze."updatedby"` |
| `NAME` | `varchar` | not_null | [ADEMPIERE.M_ATTRIBUTESET.NAME](../../../source/data-model/m/m_attributeset.md) | `bronze."name"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.M_ATTRIBUTESET.DESCRIPTION](../../../source/data-model/m/m_attributeset.md) | `bronze."description"` |
| `ISSERNO` | `boolean` | not_null | [ADEMPIERE.M_ATTRIBUTESET.ISSERNO](../../../source/data-model/m/m_attributeset.md) | `CASE bronze."isserno" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `M_SERNOCTL_ID` | `bigint` | relationships → ADEMPIERE__M_SERNOCTL."M_SERNOCTL_ID" | [ADEMPIERE.M_ATTRIBUTESET.M_SERNOCTL_ID](../../../source/data-model/m/m_attributeset.md) | `bronze."m_sernoctl_id"` |
| `ISLOT` | `boolean` | not_null | [ADEMPIERE.M_ATTRIBUTESET.ISLOT](../../../source/data-model/m/m_attributeset.md) | `CASE bronze."islot" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `M_LOTCTL_ID` | `bigint` | relationships → ADEMPIERE__M_LOTCTL."M_LOTCTL_ID" | [ADEMPIERE.M_ATTRIBUTESET.M_LOTCTL_ID](../../../source/data-model/m/m_attributeset.md) | `bronze."m_lotctl_id"` |
| `ISGUARANTEEDATE` | `boolean` | not_null | [ADEMPIERE.M_ATTRIBUTESET.ISGUARANTEEDATE](../../../source/data-model/m/m_attributeset.md) | `CASE bronze."isguaranteedate" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `GUARANTEEDAYS` | `bigint` |  | [ADEMPIERE.M_ATTRIBUTESET.GUARANTEEDAYS](../../../source/data-model/m/m_attributeset.md) | `bronze."guaranteedays"` |
| `ISINSTANCEATTRIBUTE` | `boolean` | not_null | [ADEMPIERE.M_ATTRIBUTESET.ISINSTANCEATTRIBUTE](../../../source/data-model/m/m_attributeset.md) | `CASE bronze."isinstanceattribute" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `MANDATORYTYPE` | `varchar` | not_null, accepted values `N` Not Mandatory, `S` When Shipping, `Y` Always Mandatory | [ADEMPIERE.M_ATTRIBUTESET.MANDATORYTYPE](../../../source/data-model/m/m_attributeset.md) | `bronze."mandatorytype"` |
| `ISGUARANTEEDATEMANDATORY` | `boolean` | not_null | [ADEMPIERE.M_ATTRIBUTESET.ISGUARANTEEDATEMANDATORY](../../../source/data-model/m/m_attributeset.md) | `CASE bronze."isguaranteedatemandatory" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISLOTMANDATORY` | `boolean` | not_null | [ADEMPIERE.M_ATTRIBUTESET.ISLOTMANDATORY](../../../source/data-model/m/m_attributeset.md) | `CASE bronze."islotmandatory" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISSERNOMANDATORY` | `boolean` | not_null | [ADEMPIERE.M_ATTRIBUTESET.ISSERNOMANDATORY](../../../source/data-model/m/m_attributeset.md) | `CASE bronze."issernomandatory" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `SERNOCHARSOVERWRITE` | `varchar` |  | [ADEMPIERE.M_ATTRIBUTESET.SERNOCHARSOVERWRITE](../../../source/data-model/m/m_attributeset.md) | `bronze."sernocharsoverwrite"` |
| `LOTCHARSOVERWRITE` | `varchar` |  | [ADEMPIERE.M_ATTRIBUTESET.LOTCHARSOVERWRITE](../../../source/data-model/m/m_attributeset.md) | `bronze."lotcharsoverwrite"` |
| `LOTCHAREOVERWRITE` | `varchar` |  | [ADEMPIERE.M_ATTRIBUTESET.LOTCHAREOVERWRITE](../../../source/data-model/m/m_attributeset.md) | `bronze."lotchareoverwrite"` |
| `SERNOCHAREOVERWRITE` | `varchar` |  | [ADEMPIERE.M_ATTRIBUTESET.SERNOCHAREOVERWRITE](../../../source/data-model/m/m_attributeset.md) | `bronze."sernochareoverwrite"` |
| `M_ATTRIBUTESET_UU` | `varchar` |  | [ADEMPIERE.M_ATTRIBUTESET.M_ATTRIBUTESET_UU](../../../source/data-model/m/m_attributeset.md) | `bronze."m_attributeset_uu"` |
| `USEGUARANTEEDATEFORMPOLICY` | `boolean` |  | [ADEMPIERE.M_ATTRIBUTESET.USEGUARANTEEDATEFORMPOLICY](../../../source/data-model/m/m_attributeset.md) | `CASE bronze."useguaranteedateformpolicy" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISAUTOGENERATELOT` | `boolean` |  | [ADEMPIERE.M_ATTRIBUTESET.ISAUTOGENERATELOT](../../../source/data-model/m/m_attributeset.md) | `CASE bronze."isautogeneratelot" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `M_ATTRIBUTESET_TYPE` | `varchar` | accepted values `MMS` Material Management System, `TA` Table Attribute | [ADEMPIERE.M_ATTRIBUTESET.M_ATTRIBUTESET_TYPE](../../../source/data-model/m/m_attributeset.md) | `bronze."m_attributeset_type"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `M_ATTRIBUTESET_ID` | unique | primary-key | the source's primary key |
| `M_ATTRIBUTESET_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `NAME` | not_null | not-null | the source column is NOT NULL |
| `ISSERNO` | not_null | not-null | the source column is NOT NULL |
| `M_SERNOCTL_ID` | relationships → ADEMPIERE__M_SERNOCTL."M_SERNOCTL_ID" | foreign-key | foreign key MSERNOCTL_ATTRIBUTESET |
| `ISLOT` | not_null | not-null | the source column is NOT NULL |
| `M_LOTCTL_ID` | relationships → ADEMPIERE__M_LOTCTL."M_LOTCTL_ID" | foreign-key | foreign key MLOTCTL_MATTRIBUTESET |
| `ISGUARANTEEDATE` | not_null | not-null | the source column is NOT NULL |
| `ISINSTANCEATTRIBUTE` | not_null | not-null | the source column is NOT NULL |
| `MANDATORYTYPE` | not_null | not-null | the source column is NOT NULL |
| `MANDATORYTYPE` | accepted values `N` Not Mandatory, `S` When Shipping, `Y` Always Mandatory | code-list | the application model's list (code-declared; the dictionary can add values) |
| `ISGUARANTEEDATEMANDATORY` | not_null | not-null | the source column is NOT NULL |
| `ISLOTMANDATORY` | not_null | not-null | the source column is NOT NULL |
| `ISSERNOMANDATORY` | not_null | not-null | the source column is NOT NULL |
| `M_ATTRIBUTESET_TYPE` | accepted values `MMS` Material Management System, `TA` Table Attribute | code-list | the application model's list (code-declared; the dictionary can add values) |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='M_ATTRIBUTESET') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'M_ATTRIBUTESET') }}
)

select
    "M_ATTRIBUTESET_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "NAME",
    "DESCRIPTION",
    case "ISSERNO" when 'Y' then true when 'N' then false end as "ISSERNO",
    "M_SERNOCTL_ID",
    case "ISLOT" when 'Y' then true when 'N' then false end as "ISLOT",
    "M_LOTCTL_ID",
    case "ISGUARANTEEDATE" when 'Y' then true when 'N' then false end as "ISGUARANTEEDATE",
    "GUARANTEEDAYS",
    case "ISINSTANCEATTRIBUTE" when 'Y' then true when 'N' then false end as "ISINSTANCEATTRIBUTE",
    "MANDATORYTYPE",
    case "ISGUARANTEEDATEMANDATORY" when 'Y' then true when 'N' then false end as "ISGUARANTEEDATEMANDATORY",
    case "ISLOTMANDATORY" when 'Y' then true when 'N' then false end as "ISLOTMANDATORY",
    case "ISSERNOMANDATORY" when 'Y' then true when 'N' then false end as "ISSERNOMANDATORY",
    "SERNOCHARSOVERWRITE",
    "LOTCHARSOVERWRITE",
    "LOTCHAREOVERWRITE",
    "SERNOCHAREOVERWRITE",
    "M_ATTRIBUTESET_UU",
    case "USEGUARANTEEDATEFORMPOLICY" when 'Y' then true when 'N' then false end as "USEGUARANTEEDATEFORMPOLICY",
    case "ISAUTOGENERATELOT" when 'Y' then true when 'N' then false end as "ISAUTOGENERATELOT",
    "M_ATTRIBUTESET_TYPE",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from bronze
```
