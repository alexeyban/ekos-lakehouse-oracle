---
title: "ADEMPIERE__AD_REFERENCE"
order: 327
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.d410ce
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__AD_REFERENCE

The silver table `silver_ADEMPIERE.AD_REFERENCE` holds the source table `ADEMPIERE.AD_REFERENCE` cleaned and typed for use: 18 column(s) checked by 19 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.AD_REFERENCE](../../../source/data-model/ad/ad_reference.md) |
| Bronze | `bronze_idem_ADEMPIERE.AD_REFERENCE` |
| Relation | `silver_ADEMPIERE.AD_REFERENCE` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__AD_REFERENCE.sql` |
| Materialized | table |
| Key | AD_REFERENCE_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `AD_REFERENCE_ID` | `bigint` | unique, not_null | [ADEMPIERE.AD_REFERENCE.AD_REFERENCE_ID](../../../source/data-model/ad/ad_reference.md) | `latest."ad_reference_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" | [ADEMPIERE.AD_REFERENCE.AD_CLIENT_ID](../../../source/data-model/ad/ad_reference.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | [ADEMPIERE.AD_REFERENCE.AD_ORG_ID](../../../source/data-model/ad/ad_reference.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.AD_REFERENCE.ISACTIVE](../../../source/data-model/ad/ad_reference.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_REFERENCE.CREATED](../../../source/data-model/ad/ad_reference.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.AD_REFERENCE.CREATEDBY](../../../source/data-model/ad/ad_reference.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_REFERENCE.UPDATED](../../../source/data-model/ad/ad_reference.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.AD_REFERENCE.UPDATEDBY](../../../source/data-model/ad/ad_reference.md) | `latest."updatedby"` |
| `NAME` | `varchar` | not_null | [ADEMPIERE.AD_REFERENCE.NAME](../../../source/data-model/ad/ad_reference.md) | `latest."name"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.AD_REFERENCE.DESCRIPTION](../../../source/data-model/ad/ad_reference.md) | `latest."description"` |
| `HELP` | `varchar` |  | [ADEMPIERE.AD_REFERENCE.HELP](../../../source/data-model/ad/ad_reference.md) | `latest."help"` |
| `VALIDATIONTYPE` | `varchar` | not_null, accepted values `D` DataType, `L` List Validation, `T` Table Validation | [ADEMPIERE.AD_REFERENCE.VALIDATIONTYPE](../../../source/data-model/ad/ad_reference.md) | `latest."validationtype"` |
| `VFORMAT` | `varchar` |  | [ADEMPIERE.AD_REFERENCE.VFORMAT](../../../source/data-model/ad/ad_reference.md) | `latest."vformat"` |
| `ENTITYTYPE` | `varchar` | not_null, relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE" | [ADEMPIERE.AD_REFERENCE.ENTITYTYPE](../../../source/data-model/ad/ad_reference.md) | `latest."entitytype"` |
| `ISORDERBYVALUE` | `boolean` |  | [ADEMPIERE.AD_REFERENCE.ISORDERBYVALUE](../../../source/data-model/ad/ad_reference.md) | `CASE latest."isorderbyvalue" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `AD_REFERENCE_UU` | `varchar` |  | [ADEMPIERE.AD_REFERENCE.AD_REFERENCE_UU](../../../source/data-model/ad/ad_reference.md) | `latest."ad_reference_uu"` |
| `AD_ELEMENT_ID` | `bigint` | relationships → ADEMPIERE__AD_ELEMENT."AD_ELEMENT_ID" | [ADEMPIERE.AD_REFERENCE.AD_ELEMENT_ID](../../../source/data-model/ad/ad_reference.md) | `latest."ad_element_id"` |
| `SHOWINACTIVE` | `varchar` | not_null, accepted values `N` No, `Y` Yes | [ADEMPIERE.AD_REFERENCE.SHOWINACTIVE](../../../source/data-model/ad/ad_reference.md) | `latest."showinactive"` |

Description is given for 1 of 18 rows only: `VALIDATIONTYPE` (I = Independent).

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `AD_REFERENCE_ID` | unique | primary-key | the source's primary key |
| `AD_REFERENCE_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" | foreign-key | foreign key REFERENCECLIENT |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | foreign-key | foreign key REFERENCEORG |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `NAME` | not_null | not-null | the source column is NOT NULL |
| `VALIDATIONTYPE` | not_null | not-null | the source column is NOT NULL |
| `VALIDATIONTYPE` | accepted values `D` DataType, `L` List Validation, `T` Table Validation | code-list | the application model's list (code-declared; the dictionary can add values) |
| `ENTITYTYPE` | not_null | not-null | the source column is NOT NULL |
| `ENTITYTYPE` | relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE" | foreign-key | foreign key ENTITYT_ADREFERENCE |
| `AD_ELEMENT_ID` | relationships → ADEMPIERE__AD_ELEMENT."AD_ELEMENT_ID" | foreign-key | foreign key ADELEMENT_ADREFERENCE |
| `SHOWINACTIVE` | not_null | not-null | the source column is NOT NULL |
| `SHOWINACTIVE` | accepted values `N` No, `Y` Yes | code-list | the application model's list (code-declared; the dictionary can add values) |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='AD_REFERENCE') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'AD_REFERENCE') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "AD_REFERENCE_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "AD_REFERENCE_ID",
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
    "VALIDATIONTYPE",
    "VFORMAT",
    "ENTITYTYPE",
    case "ISORDERBYVALUE" when 'Y' then true when 'N' then false end as "ISORDERBYVALUE",
    "AD_REFERENCE_UU",
    "AD_ELEMENT_ID",
    "SHOWINACTIVE",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
