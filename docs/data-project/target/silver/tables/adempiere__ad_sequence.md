---
title: "ADEMPIERE__AD_SEQUENCE"
order: 351
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.321046
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__AD_SEQUENCE

The silver table `silver_ADEMPIERE.AD_SEQUENCE` holds the source table `ADEMPIERE.AD_SEQUENCE` cleaned and typed for use: 27 column(s) checked by 18 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.AD_SEQUENCE](../../../source/data-model/ad/ad_sequence.md) |
| Bronze | `bronze_idem_ADEMPIERE.AD_SEQUENCE` |
| Relation | `silver_ADEMPIERE.AD_SEQUENCE` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__AD_SEQUENCE.sql` |
| Materialized | table |
| Key | AD_SEQUENCE_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `AD_SEQUENCE_ID` | `bigint` | unique, not_null | [ADEMPIERE.AD_SEQUENCE.AD_SEQUENCE_ID](../../../source/data-model/ad/ad_sequence.md) | `bronze."ad_sequence_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" | [ADEMPIERE.AD_SEQUENCE.AD_CLIENT_ID](../../../source/data-model/ad/ad_sequence.md) | `bronze."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | [ADEMPIERE.AD_SEQUENCE.AD_ORG_ID](../../../source/data-model/ad/ad_sequence.md) | `bronze."ad_org_id"` |
| `ISACTIVE` | `boolean` |  | [ADEMPIERE.AD_SEQUENCE.ISACTIVE](../../../source/data-model/ad/ad_sequence.md) | `CASE bronze."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_SEQUENCE.CREATED](../../../source/data-model/ad/ad_sequence.md) | `bronze."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.AD_SEQUENCE.CREATEDBY](../../../source/data-model/ad/ad_sequence.md) | `bronze."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_SEQUENCE.UPDATED](../../../source/data-model/ad/ad_sequence.md) | `bronze."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.AD_SEQUENCE.UPDATEDBY](../../../source/data-model/ad/ad_sequence.md) | `bronze."updatedby"` |
| `NAME` | `varchar` | not_null | [ADEMPIERE.AD_SEQUENCE.NAME](../../../source/data-model/ad/ad_sequence.md) | `bronze."name"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.AD_SEQUENCE.DESCRIPTION](../../../source/data-model/ad/ad_sequence.md) | `bronze."description"` |
| `VFORMAT` | `varchar` |  | [ADEMPIERE.AD_SEQUENCE.VFORMAT](../../../source/data-model/ad/ad_sequence.md) | `bronze."vformat"` |
| `ISAUTOSEQUENCE` | `boolean` | not_null | [ADEMPIERE.AD_SEQUENCE.ISAUTOSEQUENCE](../../../source/data-model/ad/ad_sequence.md) | `CASE bronze."isautosequence" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `INCREMENTNO` | `bigint` | not_null | [ADEMPIERE.AD_SEQUENCE.INCREMENTNO](../../../source/data-model/ad/ad_sequence.md) | `bronze."incrementno"` |
| `STARTNO` | `bigint` | not_null | [ADEMPIERE.AD_SEQUENCE.STARTNO](../../../source/data-model/ad/ad_sequence.md) | `bronze."startno"` |
| `CURRENTNEXT` | `bigint` | not_null | [ADEMPIERE.AD_SEQUENCE.CURRENTNEXT](../../../source/data-model/ad/ad_sequence.md) | `bronze."currentnext"` |
| `CURRENTNEXTSYS` | `bigint` | not_null | [ADEMPIERE.AD_SEQUENCE.CURRENTNEXTSYS](../../../source/data-model/ad/ad_sequence.md) | `bronze."currentnextsys"` |
| `ISAUDITED` | `boolean` |  | [ADEMPIERE.AD_SEQUENCE.ISAUDITED](../../../source/data-model/ad/ad_sequence.md) | `CASE bronze."isaudited" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISTABLEID` | `boolean` |  | [ADEMPIERE.AD_SEQUENCE.ISTABLEID](../../../source/data-model/ad/ad_sequence.md) | `CASE bronze."istableid" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `PREFIX` | `varchar` |  | [ADEMPIERE.AD_SEQUENCE.PREFIX](../../../source/data-model/ad/ad_sequence.md) | `bronze."prefix"` |
| `SUFFIX` | `varchar` |  | [ADEMPIERE.AD_SEQUENCE.SUFFIX](../../../source/data-model/ad/ad_sequence.md) | `bronze."suffix"` |
| `STARTNEWYEAR` | `boolean` |  | [ADEMPIERE.AD_SEQUENCE.STARTNEWYEAR](../../../source/data-model/ad/ad_sequence.md) | `CASE bronze."startnewyear" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `DATECOLUMN` | `varchar` |  | [ADEMPIERE.AD_SEQUENCE.DATECOLUMN](../../../source/data-model/ad/ad_sequence.md) | `bronze."datecolumn"` |
| `DECIMALPATTERN` | `varchar` |  | [ADEMPIERE.AD_SEQUENCE.DECIMALPATTERN](../../../source/data-model/ad/ad_sequence.md) | `bronze."decimalpattern"` |
| `AD_SEQUENCE_UU` | `varchar` |  | [ADEMPIERE.AD_SEQUENCE.AD_SEQUENCE_UU](../../../source/data-model/ad/ad_sequence.md) | `bronze."ad_sequence_uu"` |
| `STARTNEWMONTH` | `boolean` | not_null | [ADEMPIERE.AD_SEQUENCE.STARTNEWMONTH](../../../source/data-model/ad/ad_sequence.md) | `CASE bronze."startnewmonth" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISORGLEVELSEQUENCE` | `boolean` | not_null | [ADEMPIERE.AD_SEQUENCE.ISORGLEVELSEQUENCE](../../../source/data-model/ad/ad_sequence.md) | `CASE bronze."isorglevelsequence" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ORGCOLUMN` | `varchar` |  | [ADEMPIERE.AD_SEQUENCE.ORGCOLUMN](../../../source/data-model/ad/ad_sequence.md) | `bronze."orgcolumn"` |

Description is given for 2 of 27 rows only: `CURRENTNEXT` (Only used, if StartNewYear = N); `STARTNEWYEAR` (Start new for each year with Start).

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `AD_SEQUENCE_ID` | unique | primary-key | the source's primary key |
| `AD_SEQUENCE_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" | foreign-key | foreign key SEQUENCECLIENT |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | foreign-key | foreign key SEQUENCEORG |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `NAME` | not_null | not-null | the source column is NOT NULL |
| `ISAUTOSEQUENCE` | not_null | not-null | the source column is NOT NULL |
| `INCREMENTNO` | not_null | not-null | the source column is NOT NULL |
| `STARTNO` | not_null | not-null | the source column is NOT NULL |
| `CURRENTNEXT` | not_null | not-null | the source column is NOT NULL |
| `CURRENTNEXTSYS` | not_null | not-null | the source column is NOT NULL |
| `STARTNEWMONTH` | not_null | not-null | the source column is NOT NULL |
| `ISORGLEVELSEQUENCE` | not_null | not-null | the source column is NOT NULL |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='AD_SEQUENCE') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'AD_SEQUENCE') }}
)

select
    "AD_SEQUENCE_ID",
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
    case "ISAUTOSEQUENCE" when 'Y' then true when 'N' then false end as "ISAUTOSEQUENCE",
    "INCREMENTNO",
    "STARTNO",
    "CURRENTNEXT",
    "CURRENTNEXTSYS",
    case "ISAUDITED" when 'Y' then true when 'N' then false end as "ISAUDITED",
    case "ISTABLEID" when 'Y' then true when 'N' then false end as "ISTABLEID",
    "PREFIX",
    "SUFFIX",
    case "STARTNEWYEAR" when 'Y' then true when 'N' then false end as "STARTNEWYEAR",
    "DATECOLUMN",
    "DECIMALPATTERN",
    "AD_SEQUENCE_UU",
    case "STARTNEWMONTH" when 'Y' then true when 'N' then false end as "STARTNEWMONTH",
    case "ISORGLEVELSEQUENCE" when 'Y' then true when 'N' then false end as "ISORGLEVELSEQUENCE",
    "ORGCOLUMN",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from bronze
```
