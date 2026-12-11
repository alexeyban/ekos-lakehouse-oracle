---
title: "ADEMPIERE__GL_JOURNALGENERATORLINE"
order: 764
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.1b6a84
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__GL_JOURNALGENERATORLINE

|  |  |
|---|---|
| Source | [ADEMPIERE.GL_JOURNALGENERATORLINE](../../../source/tables/adempiere.gl_journalgeneratorline.md) |
| Bronze | `bronze_idem_ADEMPIERE.GL_JOURNALGENERATORLINE` |
| Relation | `silver_ADEMPIERE.GL_JOURNALGENERATORLINE` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__GL_JOURNALGENERATORLINE.sql` |
| Materialized | table |
| Key | GL_JOURNALGENERATORLINE_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `GL_JOURNALGENERATORLINE_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.GL_JOURNALGENERATORLINE.GL_JOURNALGENERATORLINE_ID](../../../source/tables/adempiere.gl_journalgeneratorline.md) | `latest."gl_journalgeneratorline_id"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.GL_JOURNALGENERATORLINE.AD_CLIENT_ID](../../../source/tables/adempiere.gl_journalgeneratorline.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.GL_JOURNALGENERATORLINE.AD_ORG_ID](../../../source/tables/adempiere.gl_journalgeneratorline.md) | `latest."ad_org_id"` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.GL_JOURNALGENERATORLINE.CREATED](../../../source/tables/adempiere.gl_journalgeneratorline.md) | `latest."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.GL_JOURNALGENERATORLINE.CREATEDBY](../../../source/tables/adempiere.gl_journalgeneratorline.md) | `latest."createdby"` |
| `DESCRIPTION` | `varchar` |  |  | [ADEMPIERE.GL_JOURNALGENERATORLINE.DESCRIPTION](../../../source/tables/adempiere.gl_journalgeneratorline.md) | `latest."description"` |
| `HELP` | `varchar` |  |  | [ADEMPIERE.GL_JOURNALGENERATORLINE.HELP](../../../source/tables/adempiere.gl_journalgeneratorline.md) | `latest."help"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.GL_JOURNALGENERATORLINE.ISACTIVE](../../../source/tables/adempiere.gl_journalgeneratorline.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `GL_JOURNALGENERATOR_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__GL_JOURNALGENERATOR."GL_JOURNALGENERATOR_ID" | [ADEMPIERE.GL_JOURNALGENERATORLINE.GL_JOURNALGENERATOR_ID](../../../source/tables/adempiere.gl_journalgeneratorline.md) | `latest."gl_journalgenerator_id"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.GL_JOURNALGENERATORLINE.UPDATED](../../../source/tables/adempiere.gl_journalgeneratorline.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.GL_JOURNALGENERATORLINE.UPDATEDBY](../../../source/tables/adempiere.gl_journalgeneratorline.md) | `latest."updatedby"` |
| `SEQNO` | `bigint` |  | not_null | [ADEMPIERE.GL_JOURNALGENERATORLINE.SEQNO](../../../source/tables/adempiere.gl_journalgeneratorline.md) | `latest."seqno"` |
| `C_ELEMENTVALUEDR_ID` | `bigint` |  | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID" | [ADEMPIERE.GL_JOURNALGENERATORLINE.C_ELEMENTVALUEDR_ID](../../../source/tables/adempiere.gl_journalgeneratorline.md) | `latest."c_elementvaluedr_id"` |
| `C_ELEMENTVALUECR_ID` | `bigint` |  | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID" | [ADEMPIERE.GL_JOURNALGENERATORLINE.C_ELEMENTVALUECR_ID](../../../source/tables/adempiere.gl_journalgeneratorline.md) | `latest."c_elementvaluecr_id"` |
| `BPDIMENSIONTYPE` | `varchar` |  | accepted_values ['C', 'F', 'S'] | [ADEMPIERE.GL_JOURNALGENERATORLINE.BPDIMENSIONTYPE](../../../source/tables/adempiere.gl_journalgeneratorline.md) | `latest."bpdimensiontype"` |
| `C_BPARTNER_ID` | `bigint` |  | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | [ADEMPIERE.GL_JOURNALGENERATORLINE.C_BPARTNER_ID](../../../source/tables/adempiere.gl_journalgeneratorline.md) | `latest."c_bpartner_id"` |
| `BPCOLUMN` | `varchar` |  |  | [ADEMPIERE.GL_JOURNALGENERATORLINE.BPCOLUMN](../../../source/tables/adempiere.gl_journalgeneratorline.md) | `latest."bpcolumn"` |
| `ISCOPYALLDIMENSIONS` | `boolean` |  | not_null | [ADEMPIERE.GL_JOURNALGENERATORLINE.ISCOPYALLDIMENSIONS](../../../source/tables/adempiere.gl_journalgeneratorline.md) | `CASE latest."iscopyalldimensions" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISSAMEPRODUCT` | `boolean` |  | not_null | [ADEMPIERE.GL_JOURNALGENERATORLINE.ISSAMEPRODUCT](../../../source/tables/adempiere.gl_journalgeneratorline.md) | `CASE latest."issameproduct" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `AMTMULTIPLIER` | `decimal(38,0)` |  |  | [ADEMPIERE.GL_JOURNALGENERATORLINE.AMTMULTIPLIER](../../../source/tables/adempiere.gl_journalgeneratorline.md) | `latest."amtmultiplier"` |
| `ROUNDFACTOR` | `bigint` |  |  | [ADEMPIERE.GL_JOURNALGENERATORLINE.ROUNDFACTOR](../../../source/tables/adempiere.gl_journalgeneratorline.md) | `latest."roundfactor"` |
| `GL_JOURNALGENERATORLINE_UU` | `varchar` |  |  | [ADEMPIERE.GL_JOURNALGENERATORLINE.GL_JOURNALGENERATORLINE_UU](../../../source/tables/adempiere.gl_journalgeneratorline.md) | `latest."gl_journalgeneratorline_uu"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `GL_JOURNALGENERATORLINE_ID` | unique | primary-key | the source's primary key | — |
| `GL_JOURNALGENERATORLINE_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `GL_JOURNALGENERATOR_ID` | not_null | not-null | the source column is NOT NULL | — |
| `GL_JOURNALGENERATOR_ID` | relationships → ADEMPIERE__GL_JOURNALGENERATOR."GL_JOURNALGENERATOR_ID" | foreign-key | foreign key QSSJOURNALGENERATOR_QSSJOURNAL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `SEQNO` | not_null | not-null | the source column is NOT NULL | — |
| `C_ELEMENTVALUEDR_ID` | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID" | foreign-key | foreign key CELEMENTVALUEDR_QSSJOURNALGENE | — |
| `C_ELEMENTVALUECR_ID` | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID" | foreign-key | foreign key CELEMENTVALUECR_QSSJOURNALGENE | — |
| `BPDIMENSIONTYPE` | accepted_values ['C', 'F', 'S'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `C_BPARTNER_ID` | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | foreign-key | foreign key CBPARTNER_QSSJOURNALGENERATORL | — |
| `ISCOPYALLDIMENSIONS` | not_null | not-null | the source column is NOT NULL | — |
| `ISSAMEPRODUCT` | not_null | not-null | the source column is NOT NULL | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='GL_JOURNALGENERATORLINE') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'GL_JOURNALGENERATORLINE') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "GL_JOURNALGENERATORLINE_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "GL_JOURNALGENERATORLINE_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    "CREATED",
    "CREATEDBY",
    "DESCRIPTION",
    "HELP",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "GL_JOURNALGENERATOR_ID",
    "UPDATED",
    "UPDATEDBY",
    "SEQNO",
    "C_ELEMENTVALUEDR_ID",
    "C_ELEMENTVALUECR_ID",
    "BPDIMENSIONTYPE",
    "C_BPARTNER_ID",
    "BPCOLUMN",
    case "ISCOPYALLDIMENSIONS" when 'Y' then true when 'N' then false end as "ISCOPYALLDIMENSIONS",
    case "ISSAMEPRODUCT" when 'Y' then true when 'N' then false end as "ISSAMEPRODUCT",
    "AMTMULTIPLIER",
    "ROUNDFACTOR",
    "GL_JOURNALGENERATORLINE_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
