---
title: "ADEMPIERE__C_ELEMENT"
order: 629
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.45b098
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__C_ELEMENT

Defines the element of an account key

|  |  |
|---|---|
| Source | [ADEMPIERE.C_ELEMENT](../../../source/tables/adempiere.c_element.md) |
| Bronze | `bronze_idem_ADEMPIERE.C_ELEMENT` |
| Relation | `silver_ADEMPIERE.C_ELEMENT` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__C_ELEMENT.sql` |
| Materialized | table |
| Key | C_ELEMENT_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `C_ELEMENT_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.C_ELEMENT.C_ELEMENT_ID](../../../source/tables/adempiere.c_element.md) | `latest."c_element_id"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" | [ADEMPIERE.C_ELEMENT.AD_CLIENT_ID](../../../source/tables/adempiere.c_element.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | [ADEMPIERE.C_ELEMENT.AD_ORG_ID](../../../source/tables/adempiere.c_element.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.C_ELEMENT.ISACTIVE](../../../source/tables/adempiere.c_element.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.C_ELEMENT.CREATED](../../../source/tables/adempiere.c_element.md) | `latest."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.C_ELEMENT.CREATEDBY](../../../source/tables/adempiere.c_element.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.C_ELEMENT.UPDATED](../../../source/tables/adempiere.c_element.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.C_ELEMENT.UPDATEDBY](../../../source/tables/adempiere.c_element.md) | `latest."updatedby"` |
| `NAME` | `varchar` |  | not_null | [ADEMPIERE.C_ELEMENT.NAME](../../../source/tables/adempiere.c_element.md) | `latest."name"` |
| `DESCRIPTION` | `varchar` |  |  | [ADEMPIERE.C_ELEMENT.DESCRIPTION](../../../source/tables/adempiere.c_element.md) | `latest."description"` |
| `VFORMAT` | `varchar` |  |  | [ADEMPIERE.C_ELEMENT.VFORMAT](../../../source/tables/adempiere.c_element.md) | `latest."vformat"` |
| `ELEMENTTYPE` | `varchar` |  | not_null, accepted_values ['A', 'U'] | [ADEMPIERE.C_ELEMENT.ELEMENTTYPE](../../../source/tables/adempiere.c_element.md) | `latest."elementtype"` |
| `ISBALANCING` | `boolean` |  | not_null | [ADEMPIERE.C_ELEMENT.ISBALANCING](../../../source/tables/adempiere.c_element.md) | `CASE latest."isbalancing" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISNATURALACCOUNT` | `boolean` |  | not_null | [ADEMPIERE.C_ELEMENT.ISNATURALACCOUNT](../../../source/tables/adempiere.c_element.md) | `CASE latest."isnaturalaccount" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `AD_TREE_ID` | `bigint` |  | relationships → ADEMPIERE__AD_TREE."AD_TREE_ID" | [ADEMPIERE.C_ELEMENT.AD_TREE_ID](../../../source/tables/adempiere.c_element.md) | `latest."ad_tree_id"` |
| `C_ELEMENT_UU` | `varchar` |  |  | [ADEMPIERE.C_ELEMENT.C_ELEMENT_UU](../../../source/tables/adempiere.c_element.md) | `latest."c_element_uu"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `C_ELEMENT_ID` | unique | primary-key | the source's primary key | — |
| `C_ELEMENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" | foreign-key | foreign key ADCLIENT_CELEMENT | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | foreign-key | foreign key C_ELEMENTORG | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `NAME` | not_null | not-null | the source column is NOT NULL | — |
| `ELEMENTTYPE` | not_null | not-null | the source column is NOT NULL | — |
| `ELEMENTTYPE` | accepted_values ['A', 'U'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `ISBALANCING` | not_null | not-null | the source column is NOT NULL | — |
| `ISNATURALACCOUNT` | not_null | not-null | the source column is NOT NULL | — |
| `AD_TREE_ID` | relationships → ADEMPIERE__AD_TREE."AD_TREE_ID" | foreign-key | foreign key ADTREE_CELEMENT | — |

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
