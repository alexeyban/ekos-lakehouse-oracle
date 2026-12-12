---
title: "ADEMPIERE__C_ELEMENT"
order: 629
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.795a9d
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__C_ELEMENT

The silver table `silver_ADEMPIERE.C_ELEMENT` holds the source table `ADEMPIERE.C_ELEMENT` cleaned and typed for use: 16 column(s) checked by 17 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

Defines the element of an account key

|  |  |
|---|---|
| Source | [ADEMPIERE.C_ELEMENT](../../../source/data-model/c/c_element.md) |
| Bronze | `bronze_idem_ADEMPIERE.C_ELEMENT` |
| Relation | `silver_ADEMPIERE.C_ELEMENT` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__C_ELEMENT.sql` |
| Materialized | table |
| Key | C_ELEMENT_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `C_ELEMENT_ID` | `bigint` | unique, not_null | [ADEMPIERE.C_ELEMENT.C_ELEMENT_ID](../../../source/data-model/c/c_element.md) | `latest."c_element_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" | [ADEMPIERE.C_ELEMENT.AD_CLIENT_ID](../../../source/data-model/c/c_element.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | [ADEMPIERE.C_ELEMENT.AD_ORG_ID](../../../source/data-model/c/c_element.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.C_ELEMENT.ISACTIVE](../../../source/data-model/c/c_element.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.C_ELEMENT.CREATED](../../../source/data-model/c/c_element.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.C_ELEMENT.CREATEDBY](../../../source/data-model/c/c_element.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.C_ELEMENT.UPDATED](../../../source/data-model/c/c_element.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.C_ELEMENT.UPDATEDBY](../../../source/data-model/c/c_element.md) | `latest."updatedby"` |
| `NAME` | `varchar` | not_null | [ADEMPIERE.C_ELEMENT.NAME](../../../source/data-model/c/c_element.md) | `latest."name"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.C_ELEMENT.DESCRIPTION](../../../source/data-model/c/c_element.md) | `latest."description"` |
| `VFORMAT` | `varchar` |  | [ADEMPIERE.C_ELEMENT.VFORMAT](../../../source/data-model/c/c_element.md) | `latest."vformat"` |
| `ELEMENTTYPE` | `varchar` | not_null, accepted values `A` Account, `U` User defined | [ADEMPIERE.C_ELEMENT.ELEMENTTYPE](../../../source/data-model/c/c_element.md) | `latest."elementtype"` |
| `ISBALANCING` | `boolean` | not_null | [ADEMPIERE.C_ELEMENT.ISBALANCING](../../../source/data-model/c/c_element.md) | `CASE latest."isbalancing" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISNATURALACCOUNT` | `boolean` | not_null | [ADEMPIERE.C_ELEMENT.ISNATURALACCOUNT](../../../source/data-model/c/c_element.md) | `CASE latest."isnaturalaccount" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `AD_TREE_ID` | `bigint` | relationships → ADEMPIERE__AD_TREE."AD_TREE_ID" | [ADEMPIERE.C_ELEMENT.AD_TREE_ID](../../../source/data-model/c/c_element.md) | `latest."ad_tree_id"` |
| `C_ELEMENT_UU` | `varchar` |  | [ADEMPIERE.C_ELEMENT.C_ELEMENT_UU](../../../source/data-model/c/c_element.md) | `latest."c_element_uu"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `C_ELEMENT_ID` | unique | primary-key | the source's primary key |
| `C_ELEMENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" | foreign-key | foreign key ADCLIENT_CELEMENT |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | foreign-key | foreign key C_ELEMENTORG |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `NAME` | not_null | not-null | the source column is NOT NULL |
| `ELEMENTTYPE` | not_null | not-null | the source column is NOT NULL |
| `ELEMENTTYPE` | accepted values `A` Account, `U` User defined | code-list | the application model's list (code-declared; the dictionary can add values) |
| `ISBALANCING` | not_null | not-null | the source column is NOT NULL |
| `ISNATURALACCOUNT` | not_null | not-null | the source column is NOT NULL |
| `AD_TREE_ID` | relationships → ADEMPIERE__AD_TREE."AD_TREE_ID" | foreign-key | foreign key ADTREE_CELEMENT |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='C_ELEMENT') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'C_ELEMENT') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "C_ELEMENT_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "C_ELEMENT_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "NAME",
    "DESCRIPTION",
    "VFORMAT",
    "ELEMENTTYPE",
    case "ISBALANCING" when 'Y' then true when 'N' then false end as "ISBALANCING",
    case "ISNATURALACCOUNT" when 'Y' then true when 'N' then false end as "ISNATURALACCOUNT",
    "AD_TREE_ID",
    "C_ELEMENT_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
