---
title: "ADEMPIERE__AD_RULE"
order: 345
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.2ad76e
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__AD_RULE

|  |  |
|---|---|
| Source | [ADEMPIERE.AD_RULE](../../../source/tables/adempiere.ad_rule.md) |
| Bronze | `bronze_idem_ADEMPIERE.AD_RULE` |
| Relation | `silver_ADEMPIERE.AD_RULE` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__AD_RULE.sql` |
| Materialized | table |
| Key | AD_RULE_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.AD_RULE.AD_CLIENT_ID](../../../source/tables/adempiere.ad_rule.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.AD_RULE.AD_ORG_ID](../../../source/tables/adempiere.ad_rule.md) | `latest."ad_org_id"` |
| `AD_RULE_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.AD_RULE.AD_RULE_ID](../../../source/tables/adempiere.ad_rule.md) | `latest."ad_rule_id"` |
| `ACCESSLEVEL` | `varchar` |  | accepted_values ['1', '2', '3', '4', '6', '7'] | [ADEMPIERE.AD_RULE.ACCESSLEVEL](../../../source/tables/adempiere.ad_rule.md) | `latest."accesslevel"` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.AD_RULE.CREATED](../../../source/tables/adempiere.ad_rule.md) | `latest."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.AD_RULE.CREATEDBY](../../../source/tables/adempiere.ad_rule.md) | `latest."createdby"` |
| `DESCRIPTION` | `varchar` |  |  | [ADEMPIERE.AD_RULE.DESCRIPTION](../../../source/tables/adempiere.ad_rule.md) | `latest."description"` |
| `ENTITYTYPE` | `varchar` |  | relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE" | [ADEMPIERE.AD_RULE.ENTITYTYPE](../../../source/tables/adempiere.ad_rule.md) | `latest."entitytype"` |
| `EVENTTYPE` | `varchar` |  | accepted_values ['C', 'D', 'H', 'L', 'M', 'P', 'R', 'T'] | [ADEMPIERE.AD_RULE.EVENTTYPE](../../../source/tables/adempiere.ad_rule.md) | `latest."eventtype"` |
| `HELP` | `varchar` |  |  | [ADEMPIERE.AD_RULE.HELP](../../../source/tables/adempiere.ad_rule.md) | `latest."help"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.AD_RULE.ISACTIVE](../../../source/tables/adempiere.ad_rule.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `NAME` | `varchar` |  | not_null | [ADEMPIERE.AD_RULE.NAME](../../../source/tables/adempiere.ad_rule.md) | `latest."name"` |
| `RULETYPE` | `varchar` |  | accepted_values ['A', 'Q', 'R', 'S'] | [ADEMPIERE.AD_RULE.RULETYPE](../../../source/tables/adempiere.ad_rule.md) | `latest."ruletype"` |
| `SCRIPT` | `varchar` |  |  | [ADEMPIERE.AD_RULE.SCRIPT](../../../source/tables/adempiere.ad_rule.md) | `latest."script"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.AD_RULE.UPDATED](../../../source/tables/adempiere.ad_rule.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.AD_RULE.UPDATEDBY](../../../source/tables/adempiere.ad_rule.md) | `latest."updatedby"` |
| `VALUE` | `varchar` |  | not_null | [ADEMPIERE.AD_RULE.VALUE](../../../source/tables/adempiere.ad_rule.md) | `latest."value"` |
| `AD_RULE_UU` | `varchar` |  |  | [ADEMPIERE.AD_RULE.AD_RULE_UU](../../../source/tables/adempiere.ad_rule.md) | `latest."ad_rule_uu"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_RULE_ID` | unique | primary-key | the source's primary key | — |
| `AD_RULE_ID` | not_null | not-null | the source column is NOT NULL | — |
| `ACCESSLEVEL` | accepted_values ['1', '2', '3', '4', '6', '7'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `ENTITYTYPE` | relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE" | foreign-key | foreign key ENTITYT_ADRULE | — |
| `EVENTTYPE` | accepted_values ['C', 'D', 'H', 'L', 'M', 'P', 'R', 'T'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `NAME` | not_null | not-null | the source column is NOT NULL | — |
| `RULETYPE` | accepted_values ['A', 'Q', 'R', 'S'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `VALUE` | not_null | not-null | the source column is NOT NULL | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='AD_RULE') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'AD_RULE') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "AD_RULE_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    "AD_RULE_ID",
    "ACCESSLEVEL",
    "CREATED",
    "CREATEDBY",
    "DESCRIPTION",
    "ENTITYTYPE",
    "EVENTTYPE",
    "HELP",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "NAME",
    "RULETYPE",
    "SCRIPT",
    "UPDATED",
    "UPDATEDBY",
    "VALUE",
    "AD_RULE_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
