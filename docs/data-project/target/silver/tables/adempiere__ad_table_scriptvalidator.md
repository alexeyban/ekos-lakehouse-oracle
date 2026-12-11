---
title: "ADEMPIERE__AD_TABLE_SCRIPTVALIDATOR"
order: 369
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.f6d378
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__AD_TABLE_SCRIPTVALIDATOR

|  |  |
|---|---|
| Source | [ADEMPIERE.AD_TABLE_SCRIPTVALIDATOR](../../../source/tables/adempiere.ad_table_scriptvalidator.md) |
| Bronze | `bronze_idem_ADEMPIERE.AD_TABLE_SCRIPTVALIDATOR` |
| Relation | `silver_ADEMPIERE.AD_TABLE_SCRIPTVALIDATOR` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__AD_TABLE_SCRIPTVALIDATOR.sql` |
| Materialized | table |
| Key | AD_TABLE_SCRIPTVALIDATOR_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.AD_TABLE_SCRIPTVALIDATOR.AD_CLIENT_ID](../../../source/tables/adempiere.ad_table_scriptvalidator.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.AD_TABLE_SCRIPTVALIDATOR.AD_ORG_ID](../../../source/tables/adempiere.ad_table_scriptvalidator.md) | `latest."ad_org_id"` |
| `AD_RULE_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__AD_RULE."AD_RULE_ID" | [ADEMPIERE.AD_TABLE_SCRIPTVALIDATOR.AD_RULE_ID](../../../source/tables/adempiere.ad_table_scriptvalidator.md) | `latest."ad_rule_id"` |
| `AD_TABLE_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID" | [ADEMPIERE.AD_TABLE_SCRIPTVALIDATOR.AD_TABLE_ID](../../../source/tables/adempiere.ad_table_scriptvalidator.md) | `latest."ad_table_id"` |
| `AD_TABLE_SCRIPTVALIDATOR_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.AD_TABLE_SCRIPTVALIDATOR.AD_TABLE_SCRIPTVALIDATOR_ID](../../../source/tables/adempiere.ad_table_scriptvalidator.md) | `latest."ad_table_scriptvalidator_id"` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.AD_TABLE_SCRIPTVALIDATOR.CREATED](../../../source/tables/adempiere.ad_table_scriptvalidator.md) | `latest."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.AD_TABLE_SCRIPTVALIDATOR.CREATEDBY](../../../source/tables/adempiere.ad_table_scriptvalidator.md) | `latest."createdby"` |
| `EVENTMODELVALIDATOR` | `varchar` |  | not_null, accepted_values ['DAAC', 'DACL', 'DACO', 'DAPO', 'DAPR', 'DARA', 'DARC', 'DAVO', 'DBAC', 'DBCL', 'DBCO', 'DBPO', 'DBPR', 'DBRA', 'DBRC', 'DBVO', 'TAC', 'TACR', 'TAD', 'TAN', 'TANR', 'TBC', 'TBD', 'TBDR', 'TBN'] | [ADEMPIERE.AD_TABLE_SCRIPTVALIDATOR.EVENTMODELVALIDATOR](../../../source/tables/adempiere.ad_table_scriptvalidator.md) | `latest."eventmodelvalidator"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.AD_TABLE_SCRIPTVALIDATOR.ISACTIVE](../../../source/tables/adempiere.ad_table_scriptvalidator.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `SEQNO` | `bigint` |  | not_null | [ADEMPIERE.AD_TABLE_SCRIPTVALIDATOR.SEQNO](../../../source/tables/adempiere.ad_table_scriptvalidator.md) | `latest."seqno"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.AD_TABLE_SCRIPTVALIDATOR.UPDATED](../../../source/tables/adempiere.ad_table_scriptvalidator.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.AD_TABLE_SCRIPTVALIDATOR.UPDATEDBY](../../../source/tables/adempiere.ad_table_scriptvalidator.md) | `latest."updatedby"` |
| `AD_TABLE_SCRIPTVALIDATOR_UU` | `varchar` |  |  | [ADEMPIERE.AD_TABLE_SCRIPTVALIDATOR.AD_TABLE_SCRIPTVALIDATOR_UU](../../../source/tables/adempiere.ad_table_scriptvalidator.md) | `latest."ad_table_scriptvalidator_uu"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_RULE_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_RULE_ID` | relationships → ADEMPIERE__AD_RULE."AD_RULE_ID" | foreign-key | foreign key ADRULE_ADTABLESCRIPTVALIDATOR | — |
| `AD_TABLE_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_TABLE_ID` | relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID" | foreign-key | foreign key ADTABLE_ADTABLESCRIPTVALIDATOR | — |
| `AD_TABLE_SCRIPTVALIDATOR_ID` | unique | primary-key | the source's primary key | — |
| `AD_TABLE_SCRIPTVALIDATOR_ID` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `EVENTMODELVALIDATOR` | not_null | not-null | the source column is NOT NULL | — |
| `EVENTMODELVALIDATOR` | accepted_values ['DAAC', 'DACL', 'DACO', 'DAPO', 'DAPR', 'DARA', 'DARC', 'DAVO', 'DBAC', 'DBCL', 'DBCO', 'DBPO', 'DBPR', 'DBRA', 'DBRC', 'DBVO', 'TAC', 'TACR', 'TAD', 'TAN', 'TANR', 'TBC', 'TBD', 'TBDR', 'TBN'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `SEQNO` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='AD_TABLE_SCRIPTVALIDATOR') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'AD_TABLE_SCRIPTVALIDATOR') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "AD_TABLE_SCRIPTVALIDATOR_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    "AD_RULE_ID",
    "AD_TABLE_ID",
    "AD_TABLE_SCRIPTVALIDATOR_ID",
    "CREATED",
    "CREATEDBY",
    "EVENTMODELVALIDATOR",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "SEQNO",
    "UPDATED",
    "UPDATEDBY",
    "AD_TABLE_SCRIPTVALIDATOR_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
