---
title: "ADEMPIERE__AD_TABLE"
order: 364
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.ac513d
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__AD_TABLE

The silver table `silver_ADEMPIERE.AD_TABLE` holds the source table `ADEMPIERE.AD_TABLE` cleaned and typed for use: 35 column(s) checked by 28 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

AD_Table definition

|  |  |
|---|---|
| Source | [ADEMPIERE.AD_TABLE](../../../source/data-model/ad/ad_table.md) |
| Bronze | `bronze_idem_ADEMPIERE.AD_TABLE` |
| Relation | `silver_ADEMPIERE.AD_TABLE` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__AD_TABLE.sql` |
| Materialized | table |
| Key | AD_TABLE_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `AD_TABLE_ID` | `bigint` | unique, not_null | [ADEMPIERE.AD_TABLE.AD_TABLE_ID](../../../source/data-model/ad/ad_table.md) | `bronze."ad_table_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" | [ADEMPIERE.AD_TABLE.AD_CLIENT_ID](../../../source/data-model/ad/ad_table.md) | `bronze."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | [ADEMPIERE.AD_TABLE.AD_ORG_ID](../../../source/data-model/ad/ad_table.md) | `bronze."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.AD_TABLE.ISACTIVE](../../../source/data-model/ad/ad_table.md) | `CASE bronze."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_TABLE.CREATED](../../../source/data-model/ad/ad_table.md) | `bronze."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.AD_TABLE.CREATEDBY](../../../source/data-model/ad/ad_table.md) | `bronze."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_TABLE.UPDATED](../../../source/data-model/ad/ad_table.md) | `bronze."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.AD_TABLE.UPDATEDBY](../../../source/data-model/ad/ad_table.md) | `bronze."updatedby"` |
| `NAME` | `varchar` | not_null | [ADEMPIERE.AD_TABLE.NAME](../../../source/data-model/ad/ad_table.md) | `bronze."name"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.AD_TABLE.DESCRIPTION](../../../source/data-model/ad/ad_table.md) | `bronze."description"` |
| `HELP` | `varchar` |  | [ADEMPIERE.AD_TABLE.HELP](../../../source/data-model/ad/ad_table.md) | `bronze."help"` |
| `TABLENAME` | `varchar` | not_null | [ADEMPIERE.AD_TABLE.TABLENAME](../../../source/data-model/ad/ad_table.md) | `bronze."tablename"` |
| `ISVIEW` | `boolean` | not_null | [ADEMPIERE.AD_TABLE.ISVIEW](../../../source/data-model/ad/ad_table.md) | `CASE bronze."isview" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ACCESSLEVEL` | `varchar` | not_null, accepted values `1` Organization, `2` Client only, `3` Client+Organization, `4` System only, `6` System+Client, `7` All | [ADEMPIERE.AD_TABLE.ACCESSLEVEL](../../../source/data-model/ad/ad_table.md) | `bronze."accesslevel"` |
| `ENTITYTYPE` | `varchar` | not_null, relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE" | [ADEMPIERE.AD_TABLE.ENTITYTYPE](../../../source/data-model/ad/ad_table.md) | `bronze."entitytype"` |
| `AD_WINDOW_ID` | `bigint` | relationships → ADEMPIERE__AD_WINDOW."AD_WINDOW_ID" | [ADEMPIERE.AD_TABLE.AD_WINDOW_ID](../../../source/data-model/ad/ad_table.md) | `bronze."ad_window_id"` |
| `AD_VAL_RULE_ID` | `bigint` | relationships → ADEMPIERE__AD_VAL_RULE."AD_VAL_RULE_ID" | [ADEMPIERE.AD_TABLE.AD_VAL_RULE_ID](../../../source/data-model/ad/ad_table.md) | `bronze."ad_val_rule_id"` |
| `LOADSEQ` | `bigint` |  | [ADEMPIERE.AD_TABLE.LOADSEQ](../../../source/data-model/ad/ad_table.md) | `bronze."loadseq"` |
| `ISSECURITYENABLED` | `boolean` | not_null | [ADEMPIERE.AD_TABLE.ISSECURITYENABLED](../../../source/data-model/ad/ad_table.md) | `CASE bronze."issecurityenabled" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISDELETEABLE` | `boolean` | not_null | [ADEMPIERE.AD_TABLE.ISDELETEABLE](../../../source/data-model/ad/ad_table.md) | `CASE bronze."isdeleteable" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISHIGHVOLUME` | `boolean` | not_null | [ADEMPIERE.AD_TABLE.ISHIGHVOLUME](../../../source/data-model/ad/ad_table.md) | `CASE bronze."ishighvolume" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `IMPORTTABLE` | `varchar` |  | [ADEMPIERE.AD_TABLE.IMPORTTABLE](../../../source/data-model/ad/ad_table.md) | `bronze."importtable"` |
| `ISCHANGELOG` | `boolean` | not_null | [ADEMPIERE.AD_TABLE.ISCHANGELOG](../../../source/data-model/ad/ad_table.md) | `CASE bronze."ischangelog" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `REPLICATIONTYPE` | `varchar` | not_null, accepted values `B` Broadcast, `L` Local, `M` Merge, `R` Reference | [ADEMPIERE.AD_TABLE.REPLICATIONTYPE](../../../source/data-model/ad/ad_table.md) | `bronze."replicationtype"` |
| `PO_WINDOW_ID` | `bigint` | relationships → ADEMPIERE__AD_WINDOW."AD_WINDOW_ID" | [ADEMPIERE.AD_TABLE.PO_WINDOW_ID](../../../source/data-model/ad/ad_table.md) | `bronze."po_window_id"` |
| `COPYCOLUMNSFROMTABLE` | `varchar` |  | [ADEMPIERE.AD_TABLE.COPYCOLUMNSFROMTABLE](../../../source/data-model/ad/ad_table.md) | `bronze."copycolumnsfromtable"` |
| `ISCENTRALLYMAINTAINED` | `boolean` |  | [ADEMPIERE.AD_TABLE.ISCENTRALLYMAINTAINED](../../../source/data-model/ad/ad_table.md) | `CASE bronze."iscentrallymaintained" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `AD_TABLE_UU` | `varchar` |  | [ADEMPIERE.AD_TABLE.AD_TABLE_UU](../../../source/data-model/ad/ad_table.md) | `bronze."ad_table_uu"` |
| `PROCESSING` | `boolean` |  | [ADEMPIERE.AD_TABLE.PROCESSING](../../../source/data-model/ad/ad_table.md) | `CASE bronze."processing" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `DATABASEVIEWDROP` | `varchar` |  | [ADEMPIERE.AD_TABLE.DATABASEVIEWDROP](../../../source/data-model/ad/ad_table.md) | `bronze."databaseviewdrop"` |
| `COPYCOMPONENTSFROMVIEW` | `varchar` |  | [ADEMPIERE.AD_TABLE.COPYCOMPONENTSFROMVIEW](../../../source/data-model/ad/ad_table.md) | `bronze."copycomponentsfromview"` |
| `CREATEWINDOWFROMTABLE` | `varchar` |  | [ADEMPIERE.AD_TABLE.CREATEWINDOWFROMTABLE](../../../source/data-model/ad/ad_table.md) | `bronze."createwindowfromtable"` |
| `ISSHOWINDRILLOPTIONS` | `boolean` |  | [ADEMPIERE.AD_TABLE.ISSHOWINDRILLOPTIONS](../../../source/data-model/ad/ad_table.md) | `CASE bronze."isshowindrilloptions" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISPARTITION` | `boolean` | not_null | [ADEMPIERE.AD_TABLE.ISPARTITION](../../../source/data-model/ad/ad_table.md) | `CASE bronze."ispartition" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATEPARTITION` | `varchar` |  | [ADEMPIERE.AD_TABLE.CREATEPARTITION](../../../source/data-model/ad/ad_table.md) | `bronze."createpartition"` |

Description is given for 1 of 35 rows only: `AD_TABLE_ID` (AD_Table_ID Definition).

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `AD_TABLE_ID` | unique | primary-key | the source's primary key |
| `AD_TABLE_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" | foreign-key | foreign key TABLECLIENT |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | foreign-key | foreign key TABLEORG |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `NAME` | not_null | not-null | the source column is NOT NULL |
| `TABLENAME` | not_null | not-null | the source column is NOT NULL |
| `ISVIEW` | not_null | not-null | the source column is NOT NULL |
| `ACCESSLEVEL` | not_null | not-null | the source column is NOT NULL |
| `ACCESSLEVEL` | accepted values `1` Organization, `2` Client only, `3` Client+Organization, `4` System only, `6` System+Client, `7` All | code-list | the application model's list (code-declared; the dictionary can add values) |
| `ENTITYTYPE` | not_null | not-null | the source column is NOT NULL |
| `ENTITYTYPE` | relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE" | foreign-key | foreign key ENTITYT_ADTABLE |
| `AD_WINDOW_ID` | relationships → ADEMPIERE__AD_WINDOW."AD_WINDOW_ID" | foreign-key | foreign key AD_WINDOW_TABLE |
| `AD_VAL_RULE_ID` | relationships → ADEMPIERE__AD_VAL_RULE."AD_VAL_RULE_ID" | foreign-key | foreign key AD_VALRULE_TABLE |
| `ISSECURITYENABLED` | not_null | not-null | the source column is NOT NULL |
| `ISDELETEABLE` | not_null | not-null | the source column is NOT NULL |
| `ISHIGHVOLUME` | not_null | not-null | the source column is NOT NULL |
| `ISCHANGELOG` | not_null | not-null | the source column is NOT NULL |
| `REPLICATIONTYPE` | not_null | not-null | the source column is NOT NULL |
| `REPLICATIONTYPE` | accepted values `B` Broadcast, `L` Local, `M` Merge, `R` Reference | code-list | the application model's list (code-declared; the dictionary can add values) |
| `PO_WINDOW_ID` | relationships → ADEMPIERE__AD_WINDOW."AD_WINDOW_ID" | foreign-key | foreign key ADWINDOWPO_ADTABLE |
| `ISPARTITION` | not_null | not-null | the source column is NOT NULL |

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
