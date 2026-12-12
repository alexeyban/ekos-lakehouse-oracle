---
title: "ADEMPIERE__AD_TREE"
order: 379
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.4f41ea
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__AD_TREE

The silver table `silver_ADEMPIERE.AD_TREE` holds the source table `ADEMPIERE.AD_TREE` cleaned and typed for use: 20 column(s) checked by 19 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.AD_TREE](../../../source/data-model/ad/ad_tree.md) |
| Bronze | `bronze_idem_ADEMPIERE.AD_TREE` |
| Relation | `silver_ADEMPIERE.AD_TREE` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__AD_TREE.sql` |
| Materialized | table |
| Key | AD_TREE_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `AD_TREE_ID` | `bigint` | unique, not_null | [ADEMPIERE.AD_TREE.AD_TREE_ID](../../../source/data-model/ad/ad_tree.md) | `latest."ad_tree_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.AD_TREE.AD_CLIENT_ID](../../../source/data-model/ad/ad_tree.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.AD_TREE.AD_ORG_ID](../../../source/data-model/ad/ad_tree.md) | `latest."ad_org_id"` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_TREE.CREATED](../../../source/data-model/ad/ad_tree.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.AD_TREE.CREATEDBY](../../../source/data-model/ad/ad_tree.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_TREE.UPDATED](../../../source/data-model/ad/ad_tree.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.AD_TREE.UPDATEDBY](../../../source/data-model/ad/ad_tree.md) | `latest."updatedby"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.AD_TREE.ISACTIVE](../../../source/data-model/ad/ad_tree.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `NAME` | `varchar` | not_null | [ADEMPIERE.AD_TREE.NAME](../../../source/data-model/ad/ad_tree.md) | `latest."name"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.AD_TREE.DESCRIPTION](../../../source/data-model/ad/ad_tree.md) | `latest."description"` |
| `TREETYPE` | `varchar` | not_null, accepted values `AY` Activity, `BB` BoM, `BP` BPartner, `CC` CM Container, `CM` CM Media, `CS` CM Container Stage, `CT` CM Template, `EV` Element Value, `MC` Campaign, `MM` Menu, `OO` Organization, `PC` Product Category, `PJ` Project, `PR` Product, `SR` Sales Region, `TL` Custom Table, `U1` User 1, `U2` User 2, `U3` User 3, `U4` User 4 | [ADEMPIERE.AD_TREE.TREETYPE](../../../source/data-model/ad/ad_tree.md) | `latest."treetype"` |
| `ISALLNODES` | `boolean` | not_null | [ADEMPIERE.AD_TREE.ISALLNODES](../../../source/data-model/ad/ad_tree.md) | `CASE latest."isallnodes" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `PROCESSING` | `boolean` |  | [ADEMPIERE.AD_TREE.PROCESSING](../../../source/data-model/ad/ad_tree.md) | `CASE latest."processing" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISDEFAULT` | `boolean` | not_null | [ADEMPIERE.AD_TREE.ISDEFAULT](../../../source/data-model/ad/ad_tree.md) | `CASE latest."isdefault" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `AD_TREE_UU` | `varchar` |  | [ADEMPIERE.AD_TREE.AD_TREE_UU](../../../source/data-model/ad/ad_tree.md) | `latest."ad_tree_uu"` |
| `ISTREEDRIVENBYVALUE` | `boolean` | not_null | [ADEMPIERE.AD_TREE.ISTREEDRIVENBYVALUE](../../../source/data-model/ad/ad_tree.md) | `CASE latest."istreedrivenbyvalue" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `AD_TABLE_ID` | `bigint` | relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID" | [ADEMPIERE.AD_TREE.AD_TABLE_ID](../../../source/data-model/ad/ad_tree.md) | `latest."ad_table_id"` |
| `ISLOADALLNODESIMMEDIATELY` | `boolean` | not_null | [ADEMPIERE.AD_TREE.ISLOADALLNODESIMMEDIATELY](../../../source/data-model/ad/ad_tree.md) | `CASE latest."isloadallnodesimmediately" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISVALUEDISPLAYED` | `boolean` | not_null | [ADEMPIERE.AD_TREE.ISVALUEDISPLAYED](../../../source/data-model/ad/ad_tree.md) | `CASE latest."isvaluedisplayed" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `PARENT_COLUMN_ID` | `bigint` | relationships → ADEMPIERE__AD_COLUMN."AD_COLUMN_ID" | [ADEMPIERE.AD_TREE.PARENT_COLUMN_ID](../../../source/data-model/ad/ad_tree.md) | `latest."parent_column_id"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `AD_TREE_ID` | unique | primary-key | the source's primary key |
| `AD_TREE_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `NAME` | not_null | not-null | the source column is NOT NULL |
| `TREETYPE` | not_null | not-null | the source column is NOT NULL |
| `TREETYPE` | accepted values `AY` Activity, `BB` BoM, `BP` BPartner, `CC` CM Container, `CM` CM Media, `CS` CM Container Stage, `CT` CM Template, `EV` Element Value, `MC` Campaign, `MM` Menu, `OO` Organization, `PC` Product Category, `PJ` Project, `PR` Product, `SR` Sales Region, `TL` Custom Table, `U1` User 1, `U2` User 2, `U3` User 3, `U4` User 4 | code-list | the application model's list (code-declared; the dictionary can add values) |
| `ISALLNODES` | not_null | not-null | the source column is NOT NULL |
| `ISDEFAULT` | not_null | not-null | the source column is NOT NULL |
| `ISTREEDRIVENBYVALUE` | not_null | not-null | the source column is NOT NULL |
| `AD_TABLE_ID` | relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID" | foreign-key | foreign key ADTABLE_ADTREE |
| `ISLOADALLNODESIMMEDIATELY` | not_null | not-null | the source column is NOT NULL |
| `ISVALUEDISPLAYED` | not_null | not-null | the source column is NOT NULL |
| `PARENT_COLUMN_ID` | relationships → ADEMPIERE__AD_COLUMN."AD_COLUMN_ID" | foreign-key | foreign key PARENTCOLUMN_ADTREE |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='AD_TREE') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'AD_TREE') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "AD_TREE_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "AD_TREE_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "NAME",
    "DESCRIPTION",
    "TREETYPE",
    case "ISALLNODES" when 'Y' then true when 'N' then false end as "ISALLNODES",
    case "PROCESSING" when 'Y' then true when 'N' then false end as "PROCESSING",
    case "ISDEFAULT" when 'Y' then true when 'N' then false end as "ISDEFAULT",
    "AD_TREE_UU",
    case "ISTREEDRIVENBYVALUE" when 'Y' then true when 'N' then false end as "ISTREEDRIVENBYVALUE",
    "AD_TABLE_ID",
    case "ISLOADALLNODESIMMEDIATELY" when 'Y' then true when 'N' then false end as "ISLOADALLNODESIMMEDIATELY",
    case "ISVALUEDISPLAYED" when 'Y' then true when 'N' then false end as "ISVALUEDISPLAYED",
    "PARENT_COLUMN_ID",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
