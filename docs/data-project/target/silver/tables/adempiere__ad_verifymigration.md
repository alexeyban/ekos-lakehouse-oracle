---
title: "ADEMPIERE__AD_VERIFYMIGRATION"
order: 414
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.dc1aa4
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__AD_VERIFYMIGRATION

The silver table `silver_ADEMPIERE.AD_VERIFYMIGRATION` holds the source table `ADEMPIERE.AD_VERIFYMIGRATION` cleaned and typed for use: 21 column(s) checked by 20 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.AD_VERIFYMIGRATION](../../../source/data-model/ad/ad_verifymigration.md) |
| Bronze | `bronze_idem_ADEMPIERE.AD_VERIFYMIGRATION` |
| Relation | `silver_ADEMPIERE.AD_VERIFYMIGRATION` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__AD_VERIFYMIGRATION.sql` |
| Materialized | table |
| Key | AD_VERIFYMIGRATION_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `AD_VERIFYMIGRATION_ID` | `bigint` | unique, not_null | [ADEMPIERE.AD_VERIFYMIGRATION.AD_VERIFYMIGRATION_ID](../../../source/data-model/ad/ad_verifymigration.md) | `latest."ad_verifymigration_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" | [ADEMPIERE.AD_VERIFYMIGRATION.AD_CLIENT_ID](../../../source/data-model/ad/ad_verifymigration.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | [ADEMPIERE.AD_VERIFYMIGRATION.AD_ORG_ID](../../../source/data-model/ad/ad_verifymigration.md) | `latest."ad_org_id"` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_VERIFYMIGRATION.CREATED](../../../source/data-model/ad/ad_verifymigration.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null, relationships → ADEMPIERE__AD_USER."AD_USER_ID" | [ADEMPIERE.AD_VERIFYMIGRATION.CREATEDBY](../../../source/data-model/ad/ad_verifymigration.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_VERIFYMIGRATION.UPDATED](../../../source/data-model/ad/ad_verifymigration.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null, relationships → ADEMPIERE__AD_USER."AD_USER_ID" | [ADEMPIERE.AD_VERIFYMIGRATION.UPDATEDBY](../../../source/data-model/ad/ad_verifymigration.md) | `latest."updatedby"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.AD_VERIFYMIGRATION.ISACTIVE](../../../source/data-model/ad/ad_verifymigration.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `AD_VERIFYMIGRATION_UU` | `varchar` |  | [ADEMPIERE.AD_VERIFYMIGRATION.AD_VERIFYMIGRATION_UU](../../../source/data-model/ad/ad_verifymigration.md) | `latest."ad_verifymigration_uu"` |
| `HELP` | `varchar` |  | [ADEMPIERE.AD_VERIFYMIGRATION.HELP](../../../source/data-model/ad/ad_verifymigration.md) | `latest."help"` |
| `AD_PINSTANCE_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_PINSTANCE."AD_PINSTANCE_ID" | [ADEMPIERE.AD_VERIFYMIGRATION.AD_PINSTANCE_ID](../../../source/data-model/ad/ad_verifymigration.md) | `latest."ad_pinstance_id"` |
| `AD_TABLE_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID" | [ADEMPIERE.AD_VERIFYMIGRATION.AD_TABLE_ID](../../../source/data-model/ad/ad_verifymigration.md) | `latest."ad_table_id"` |
| `RECORD_ID` | `bigint` |  | [ADEMPIERE.AD_VERIFYMIGRATION.RECORD_ID](../../../source/data-model/ad/ad_verifymigration.md) | `latest."record_id"` |
| `SEQNO` | `bigint` |  | [ADEMPIERE.AD_VERIFYMIGRATION.SEQNO](../../../source/data-model/ad/ad_verifymigration.md) | `latest."seqno"` |
| `MANUALNOTE` | `varchar` |  | [ADEMPIERE.AD_VERIFYMIGRATION.MANUALNOTE](../../../source/data-model/ad/ad_verifymigration.md) | `latest."manualnote"` |
| `EXPECTEDVALUE` | `varchar` |  | [ADEMPIERE.AD_VERIFYMIGRATION.EXPECTEDVALUE](../../../source/data-model/ad/ad_verifymigration.md) | `latest."expectedvalue"` |
| `CURRENTVALUE` | `varchar` |  | [ADEMPIERE.AD_VERIFYMIGRATION.CURRENTVALUE](../../../source/data-model/ad/ad_verifymigration.md) | `latest."currentvalue"` |
| `PRIORITYRULE` | `varchar` | accepted values `1` Urgent, `3` High, `5` Medium, `7` Low, `9` Minor | [ADEMPIERE.AD_VERIFYMIGRATION.PRIORITYRULE](../../../source/data-model/ad/ad_verifymigration.md) | `latest."priorityrule"` |
| `ISIGNORE` | `boolean` | not_null | [ADEMPIERE.AD_VERIFYMIGRATION.ISIGNORE](../../../source/data-model/ad/ad_verifymigration.md) | `CASE latest."isignore" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `AD_COLUMN_ID` | `bigint` | relationships → ADEMPIERE__AD_COLUMN."AD_COLUMN_ID" | [ADEMPIERE.AD_VERIFYMIGRATION.AD_COLUMN_ID](../../../source/data-model/ad/ad_verifymigration.md) | `latest."ad_column_id"` |
| `AD_CHANGELOG_ID` | `bigint` |  | [ADEMPIERE.AD_VERIFYMIGRATION.AD_CHANGELOG_ID](../../../source/data-model/ad/ad_verifymigration.md) | `latest."ad_changelog_id"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `AD_VERIFYMIGRATION_ID` | unique | primary-key | the source's primary key |
| `AD_VERIFYMIGRATION_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" | foreign-key | foreign key ADCLIENT_ADVERIFYMIGRATION |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | foreign-key | foreign key ADORG_ADVERIFYMIGRATION |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | foreign-key | foreign key CREATEDBY_ADVERIFYMIGRATION |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | foreign-key | foreign key UPDATEDBY_ADVERIFYMIGRATION |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `AD_PINSTANCE_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_PINSTANCE_ID` | relationships → ADEMPIERE__AD_PINSTANCE."AD_PINSTANCE_ID" | foreign-key | foreign key ADPINSTANCE_ADVERIFYMIGRATION |
| `AD_TABLE_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_TABLE_ID` | relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID" | foreign-key | foreign key ADTABLE_ADVERIFYMIGRATION |
| `PRIORITYRULE` | accepted values `1` Urgent, `3` High, `5` Medium, `7` Low, `9` Minor | code-list | the application model's list (code-declared; the dictionary can add values) |
| `ISIGNORE` | not_null | not-null | the source column is NOT NULL |
| `AD_COLUMN_ID` | relationships → ADEMPIERE__AD_COLUMN."AD_COLUMN_ID" | foreign-key | foreign key ADCOLUMN_ADVERIFYMIGRATION |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='AD_VERIFYMIGRATION') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'AD_VERIFYMIGRATION') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "AD_VERIFYMIGRATION_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "AD_VERIFYMIGRATION_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "AD_VERIFYMIGRATION_UU",
    "HELP",
    "AD_PINSTANCE_ID",
    "AD_TABLE_ID",
    "RECORD_ID",
    "SEQNO",
    "MANUALNOTE",
    "EXPECTEDVALUE",
    "CURRENTVALUE",
    "PRIORITYRULE",
    case "ISIGNORE" when 'Y' then true when 'N' then false end as "ISIGNORE",
    "AD_COLUMN_ID",
    "AD_CHANGELOG_ID",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
