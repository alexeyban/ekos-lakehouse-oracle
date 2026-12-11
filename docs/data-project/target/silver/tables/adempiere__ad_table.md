---
title: "ADEMPIERE__AD_TABLE"
order: 364
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.1a3dc2
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__AD_TABLE

AD_Table definition

|  |  |
|---|---|
| Source | [ADEMPIERE.AD_TABLE](../../../source/tables/adempiere.ad_table.md) |
| Bronze | `bronze_idem_ADEMPIERE.AD_TABLE` |
| Relation | `silver_ADEMPIERE.AD_TABLE` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__AD_TABLE.sql` |
| Materialized | table |
| Key | AD_TABLE_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `AD_TABLE_ID` | `bigint` | AD_Table_ID Definition | unique, not_null | [ADEMPIERE.AD_TABLE.AD_TABLE_ID](../../../source/tables/adempiere.ad_table.md) | `bronze."ad_table_id"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" | [ADEMPIERE.AD_TABLE.AD_CLIENT_ID](../../../source/tables/adempiere.ad_table.md) | `bronze."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | [ADEMPIERE.AD_TABLE.AD_ORG_ID](../../../source/tables/adempiere.ad_table.md) | `bronze."ad_org_id"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.AD_TABLE.ISACTIVE](../../../source/tables/adempiere.ad_table.md) | `CASE bronze."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.AD_TABLE.CREATED](../../../source/tables/adempiere.ad_table.md) | `bronze."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.AD_TABLE.CREATEDBY](../../../source/tables/adempiere.ad_table.md) | `bronze."createdby"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.AD_TABLE.UPDATED](../../../source/tables/adempiere.ad_table.md) | `bronze."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.AD_TABLE.UPDATEDBY](../../../source/tables/adempiere.ad_table.md) | `bronze."updatedby"` |
| `NAME` | `varchar` |  | not_null | [ADEMPIERE.AD_TABLE.NAME](../../../source/tables/adempiere.ad_table.md) | `bronze."name"` |
| `DESCRIPTION` | `varchar` |  |  | [ADEMPIERE.AD_TABLE.DESCRIPTION](../../../source/tables/adempiere.ad_table.md) | `bronze."description"` |
| `HELP` | `varchar` |  |  | [ADEMPIERE.AD_TABLE.HELP](../../../source/tables/adempiere.ad_table.md) | `bronze."help"` |
| `TABLENAME` | `varchar` |  | not_null | [ADEMPIERE.AD_TABLE.TABLENAME](../../../source/tables/adempiere.ad_table.md) | `bronze."tablename"` |
| `ISVIEW` | `boolean` |  | not_null | [ADEMPIERE.AD_TABLE.ISVIEW](../../../source/tables/adempiere.ad_table.md) | `CASE bronze."isview" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ACCESSLEVEL` | `varchar` |  | not_null, accepted_values ['1', '2', '3', '4', '6', '7'] | [ADEMPIERE.AD_TABLE.ACCESSLEVEL](../../../source/tables/adempiere.ad_table.md) | `bronze."accesslevel"` |
| `ENTITYTYPE` | `varchar` |  | not_null, relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE" | [ADEMPIERE.AD_TABLE.ENTITYTYPE](../../../source/tables/adempiere.ad_table.md) | `bronze."entitytype"` |
| `AD_WINDOW_ID` | `bigint` |  | relationships → ADEMPIERE__AD_WINDOW."AD_WINDOW_ID" | [ADEMPIERE.AD_TABLE.AD_WINDOW_ID](../../../source/tables/adempiere.ad_table.md) | `bronze."ad_window_id"` |
| `AD_VAL_RULE_ID` | `bigint` |  | relationships → ADEMPIERE__AD_VAL_RULE."AD_VAL_RULE_ID" | [ADEMPIERE.AD_TABLE.AD_VAL_RULE_ID](../../../source/tables/adempiere.ad_table.md) | `bronze."ad_val_rule_id"` |
| `LOADSEQ` | `bigint` |  |  | [ADEMPIERE.AD_TABLE.LOADSEQ](../../../source/tables/adempiere.ad_table.md) | `bronze."loadseq"` |
| `ISSECURITYENABLED` | `boolean` |  | not_null | [ADEMPIERE.AD_TABLE.ISSECURITYENABLED](../../../source/tables/adempiere.ad_table.md) | `CASE bronze."issecurityenabled" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISDELETEABLE` | `boolean` |  | not_null | [ADEMPIERE.AD_TABLE.ISDELETEABLE](../../../source/tables/adempiere.ad_table.md) | `CASE bronze."isdeleteable" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISHIGHVOLUME` | `boolean` |  | not_null | [ADEMPIERE.AD_TABLE.ISHIGHVOLUME](../../../source/tables/adempiere.ad_table.md) | `CASE bronze."ishighvolume" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `IMPORTTABLE` | `varchar` |  |  | [ADEMPIERE.AD_TABLE.IMPORTTABLE](../../../source/tables/adempiere.ad_table.md) | `bronze."importtable"` |
| `ISCHANGELOG` | `boolean` |  | not_null | [ADEMPIERE.AD_TABLE.ISCHANGELOG](../../../source/tables/adempiere.ad_table.md) | `CASE bronze."ischangelog" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `REPLICATIONTYPE` | `varchar` |  | not_null, accepted_values ['B', 'L', 'M', 'R'] | [ADEMPIERE.AD_TABLE.REPLICATIONTYPE](../../../source/tables/adempiere.ad_table.md) | `bronze."replicationtype"` |
| `PO_WINDOW_ID` | `bigint` |  | relationships → ADEMPIERE__AD_WINDOW."AD_WINDOW_ID" | [ADEMPIERE.AD_TABLE.PO_WINDOW_ID](../../../source/tables/adempiere.ad_table.md) | `bronze."po_window_id"` |
| `COPYCOLUMNSFROMTABLE` | `varchar` |  |  | [ADEMPIERE.AD_TABLE.COPYCOLUMNSFROMTABLE](../../../source/tables/adempiere.ad_table.md) | `bronze."copycolumnsfromtable"` |
| `ISCENTRALLYMAINTAINED` | `boolean` |  |  | [ADEMPIERE.AD_TABLE.ISCENTRALLYMAINTAINED](../../../source/tables/adempiere.ad_table.md) | `CASE bronze."iscentrallymaintained" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `AD_TABLE_UU` | `varchar` |  |  | [ADEMPIERE.AD_TABLE.AD_TABLE_UU](../../../source/tables/adempiere.ad_table.md) | `bronze."ad_table_uu"` |
| `PROCESSING` | `boolean` |  |  | [ADEMPIERE.AD_TABLE.PROCESSING](../../../source/tables/adempiere.ad_table.md) | `CASE bronze."processing" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `DATABASEVIEWDROP` | `varchar` |  |  | [ADEMPIERE.AD_TABLE.DATABASEVIEWDROP](../../../source/tables/adempiere.ad_table.md) | `bronze."databaseviewdrop"` |
| `COPYCOMPONENTSFROMVIEW` | `varchar` |  |  | [ADEMPIERE.AD_TABLE.COPYCOMPONENTSFROMVIEW](../../../source/tables/adempiere.ad_table.md) | `bronze."copycomponentsfromview"` |
| `CREATEWINDOWFROMTABLE` | `varchar` |  |  | [ADEMPIERE.AD_TABLE.CREATEWINDOWFROMTABLE](../../../source/tables/adempiere.ad_table.md) | `bronze."createwindowfromtable"` |
| `ISSHOWINDRILLOPTIONS` | `boolean` |  |  | [ADEMPIERE.AD_TABLE.ISSHOWINDRILLOPTIONS](../../../source/tables/adempiere.ad_table.md) | `CASE bronze."isshowindrilloptions" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISPARTITION` | `boolean` |  | not_null | [ADEMPIERE.AD_TABLE.ISPARTITION](../../../source/tables/adempiere.ad_table.md) | `CASE bronze."ispartition" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATEPARTITION` | `varchar` |  |  | [ADEMPIERE.AD_TABLE.CREATEPARTITION](../../../source/tables/adempiere.ad_table.md) | `bronze."createpartition"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `AD_TABLE_ID` | unique | primary-key | the source's primary key | — |
| `AD_TABLE_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" | foreign-key | foreign key TABLECLIENT | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | foreign-key | foreign key TABLEORG | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `NAME` | not_null | not-null | the source column is NOT NULL | — |
| `TABLENAME` | not_null | not-null | the source column is NOT NULL | — |
| `ISVIEW` | not_null | not-null | the source column is NOT NULL | — |
| `ACCESSLEVEL` | not_null | not-null | the source column is NOT NULL | — |
| `ACCESSLEVEL` | accepted_values ['1', '2', '3', '4', '6', '7'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `ENTITYTYPE` | not_null | not-null | the source column is NOT NULL | — |
| `ENTITYTYPE` | relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE" | foreign-key | foreign key ENTITYT_ADTABLE | — |
| `AD_WINDOW_ID` | relationships → ADEMPIERE__AD_WINDOW."AD_WINDOW_ID" | foreign-key | foreign key AD_WINDOW_TABLE | — |
| `AD_VAL_RULE_ID` | relationships → ADEMPIERE__AD_VAL_RULE."AD_VAL_RULE_ID" | foreign-key | foreign key AD_VALRULE_TABLE | — |
| `ISSECURITYENABLED` | not_null | not-null | the source column is NOT NULL | — |
| `ISDELETEABLE` | not_null | not-null | the source column is NOT NULL | — |
| `ISHIGHVOLUME` | not_null | not-null | the source column is NOT NULL | — |
| `ISCHANGELOG` | not_null | not-null | the source column is NOT NULL | — |
| `REPLICATIONTYPE` | not_null | not-null | the source column is NOT NULL | — |
| `REPLICATIONTYPE` | accepted_values ['B', 'L', 'M', 'R'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `PO_WINDOW_ID` | relationships → ADEMPIERE__AD_WINDOW."AD_WINDOW_ID" | foreign-key | foreign key ADWINDOWPO_ADTABLE | — |
| `ISPARTITION` | not_null | not-null | the source column is NOT NULL | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='AD_TABLE') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'AD_TABLE') }}
)

select
    "AD_TABLE_ID",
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
    "TABLENAME",
    case "ISVIEW" when 'Y' then true when 'N' then false end as "ISVIEW",
    "ACCESSLEVEL",
    "ENTITYTYPE",
    "AD_WINDOW_ID",
    "AD_VAL_RULE_ID",
    "LOADSEQ",
    case "ISSECURITYENABLED" when 'Y' then true when 'N' then false end as "ISSECURITYENABLED",
    case "ISDELETEABLE" when 'Y' then true when 'N' then false end as "ISDELETEABLE",
    case "ISHIGHVOLUME" when 'Y' then true when 'N' then false end as "ISHIGHVOLUME",
    "IMPORTTABLE",
    case "ISCHANGELOG" when 'Y' then true when 'N' then false end as "ISCHANGELOG",
    "REPLICATIONTYPE",
    "PO_WINDOW_ID",
    "COPYCOLUMNSFROMTABLE",
    case "ISCENTRALLYMAINTAINED" when 'Y' then true when 'N' then false end as "ISCENTRALLYMAINTAINED",
    "AD_TABLE_UU",
    case "PROCESSING" when 'Y' then true when 'N' then false end as "PROCESSING",
    "DATABASEVIEWDROP",
    "COPYCOMPONENTSFROMVIEW",
    "CREATEWINDOWFROMTABLE",
    case "ISSHOWINDRILLOPTIONS" when 'Y' then true when 'N' then false end as "ISSHOWINDRILLOPTIONS",
    case "ISPARTITION" when 'Y' then true when 'N' then false end as "ISPARTITION",
    "CREATEPARTITION",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from bronze
```
