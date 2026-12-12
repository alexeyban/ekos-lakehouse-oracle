---
title: "ADEMPIERE__CM_CONTAINER_ELEMENT_TRL"
order: 526
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.f40967
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__CM_CONTAINER_ELEMENT_TRL

The silver table `silver_ADEMPIERE.CM_CONTAINER_ELEMENT_TRL` holds the source table `ADEMPIERE.CM_CONTAINER_ELEMENT_TRL` cleaned and typed for use: 15 column(s) checked by 14 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.CM_CONTAINER_ELEMENT_TRL](../../../source/data-model/cm/cm_container_element_trl.md) |
| Bronze | `bronze_idem_ADEMPIERE.CM_CONTAINER_ELEMENT_TRL` |
| Relation | `silver_ADEMPIERE.CM_CONTAINER_ELEMENT_TRL` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__CM_CONTAINER_ELEMENT_TRL.sql` |
| Materialized | table |
| Key | CM_CONTAINER_ELEMENT_ID, AD_LANGUAGE |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `CM_CONTAINER_ELEMENT_ID` | `bigint` | not_null, relationships → ADEMPIERE__CM_CONTAINER_ELEMENT."CM_CONTAINER_ELEMENT_ID" | [ADEMPIERE.CM_CONTAINER_ELEMENT_TRL.CM_CONTAINER_ELEMENT_ID](../../../source/data-model/cm/cm_container_element_trl.md) | `latest."cm_container_element_id"` |
| `AD_LANGUAGE` | `varchar` | not_null, relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE" | [ADEMPIERE.CM_CONTAINER_ELEMENT_TRL.AD_LANGUAGE](../../../source/data-model/cm/cm_container_element_trl.md) | `latest."ad_language"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.CM_CONTAINER_ELEMENT_TRL.AD_CLIENT_ID](../../../source/data-model/cm/cm_container_element_trl.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.CM_CONTAINER_ELEMENT_TRL.AD_ORG_ID](../../../source/data-model/cm/cm_container_element_trl.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.CM_CONTAINER_ELEMENT_TRL.ISACTIVE](../../../source/data-model/cm/cm_container_element_trl.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.CM_CONTAINER_ELEMENT_TRL.CREATED](../../../source/data-model/cm/cm_container_element_trl.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.CM_CONTAINER_ELEMENT_TRL.CREATEDBY](../../../source/data-model/cm/cm_container_element_trl.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.CM_CONTAINER_ELEMENT_TRL.UPDATED](../../../source/data-model/cm/cm_container_element_trl.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.CM_CONTAINER_ELEMENT_TRL.UPDATEDBY](../../../source/data-model/cm/cm_container_element_trl.md) | `latest."updatedby"` |
| `ISTRANSLATED` | `boolean` | not_null | [ADEMPIERE.CM_CONTAINER_ELEMENT_TRL.ISTRANSLATED](../../../source/data-model/cm/cm_container_element_trl.md) | `CASE latest."istranslated" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CONTENTHTML` | `varchar` |  | [ADEMPIERE.CM_CONTAINER_ELEMENT_TRL.CONTENTHTML](../../../source/data-model/cm/cm_container_element_trl.md) | `latest."contenthtml"` |
| `NAME` | `varchar` | not_null | [ADEMPIERE.CM_CONTAINER_ELEMENT_TRL.NAME](../../../source/data-model/cm/cm_container_element_trl.md) | `latest."name"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.CM_CONTAINER_ELEMENT_TRL.DESCRIPTION](../../../source/data-model/cm/cm_container_element_trl.md) | `latest."description"` |
| `HELP` | `varchar` |  | [ADEMPIERE.CM_CONTAINER_ELEMENT_TRL.HELP](../../../source/data-model/cm/cm_container_element_trl.md) | `latest."help"` |
| `CM_CONTAINER_ELEMENT_TRL_UU` | `varchar` |  | [ADEMPIERE.CM_CONTAINER_ELEMENT_TRL.CM_CONTAINER_ELEMENT_TRL_UU](../../../source/data-model/cm/cm_container_element_trl.md) | `latest."cm_container_element_trl_uu"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| _model_ | unique combination (CM_CONTAINER_ELEMENT_ID, AD_LANGUAGE) | primary-key | the source's primary key |
| `CM_CONTAINER_ELEMENT_ID` | not_null | not-null | the source column is NOT NULL |
| `CM_CONTAINER_ELEMENT_ID` | relationships → ADEMPIERE__CM_CONTAINER_ELEMENT."CM_CONTAINER_ELEMENT_ID" | foreign-key | foreign key CMCONTAINERELEMENT_CMCETRL |
| `AD_LANGUAGE` | not_null | not-null | the source column is NOT NULL |
| `AD_LANGUAGE` | relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE" | foreign-key | foreign key ADLANGUAGE_CMCONTAINERELETRL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `ISTRANSLATED` | not_null | not-null | the source column is NOT NULL |
| `NAME` | not_null | not-null | the source column is NOT NULL |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='CM_CONTAINER_ELEMENT_TRL') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'CM_CONTAINER_ELEMENT_TRL') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "CM_CONTAINER_ELEMENT_ID", "AD_LANGUAGE"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "CM_CONTAINER_ELEMENT_ID",
    "AD_LANGUAGE",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    case "ISTRANSLATED" when 'Y' then true when 'N' then false end as "ISTRANSLATED",
    "CONTENTHTML",
    "NAME",
    "DESCRIPTION",
    "HELP",
    "CM_CONTAINER_ELEMENT_TRL_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
