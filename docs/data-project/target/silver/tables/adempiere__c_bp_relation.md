---
title: "ADEMPIERE__C_BP_RELATION"
order: 578
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.65b03d
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__C_BP_RELATION

|  |  |
|---|---|
| Source | [ADEMPIERE.C_BP_RELATION](../../../source/tables/adempiere.c_bp_relation.md) |
| Bronze | `bronze_idem_ADEMPIERE.C_BP_RELATION` |
| Relation | `silver_ADEMPIERE.C_BP_RELATION` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__C_BP_RELATION.sql` |
| Materialized | table |
| Key | C_BP_RELATION_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `C_BP_RELATION_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.C_BP_RELATION.C_BP_RELATION_ID](../../../source/tables/adempiere.c_bp_relation.md) | `latest."c_bp_relation_id"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.C_BP_RELATION.AD_CLIENT_ID](../../../source/tables/adempiere.c_bp_relation.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.C_BP_RELATION.AD_ORG_ID](../../../source/tables/adempiere.c_bp_relation.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.C_BP_RELATION.ISACTIVE](../../../source/tables/adempiere.c_bp_relation.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.C_BP_RELATION.CREATED](../../../source/tables/adempiere.c_bp_relation.md) | `latest."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.C_BP_RELATION.CREATEDBY](../../../source/tables/adempiere.c_bp_relation.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.C_BP_RELATION.UPDATED](../../../source/tables/adempiere.c_bp_relation.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.C_BP_RELATION.UPDATEDBY](../../../source/tables/adempiere.c_bp_relation.md) | `latest."updatedby"` |
| `NAME` | `varchar` |  | not_null | [ADEMPIERE.C_BP_RELATION.NAME](../../../source/tables/adempiere.c_bp_relation.md) | `latest."name"` |
| `DESCRIPTION` | `varchar` |  |  | [ADEMPIERE.C_BP_RELATION.DESCRIPTION](../../../source/tables/adempiere.c_bp_relation.md) | `latest."description"` |
| `C_BPARTNER_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | [ADEMPIERE.C_BP_RELATION.C_BPARTNER_ID](../../../source/tables/adempiere.c_bp_relation.md) | `latest."c_bpartner_id"` |
| `C_BPARTNER_LOCATION_ID` | `bigint` |  | relationships → ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID" | [ADEMPIERE.C_BP_RELATION.C_BPARTNER_LOCATION_ID](../../../source/tables/adempiere.c_bp_relation.md) | `latest."c_bpartner_location_id"` |
| `ISSHIPTO` | `boolean` |  | not_null | [ADEMPIERE.C_BP_RELATION.ISSHIPTO](../../../source/tables/adempiere.c_bp_relation.md) | `CASE latest."isshipto" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISBILLTO` | `boolean` |  | not_null | [ADEMPIERE.C_BP_RELATION.ISBILLTO](../../../source/tables/adempiere.c_bp_relation.md) | `CASE latest."isbillto" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISPAYFROM` | `boolean` |  | not_null | [ADEMPIERE.C_BP_RELATION.ISPAYFROM](../../../source/tables/adempiere.c_bp_relation.md) | `CASE latest."ispayfrom" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISREMITTO` | `boolean` |  | not_null | [ADEMPIERE.C_BP_RELATION.ISREMITTO](../../../source/tables/adempiere.c_bp_relation.md) | `CASE latest."isremitto" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `C_BPARTNERRELATION_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | [ADEMPIERE.C_BP_RELATION.C_BPARTNERRELATION_ID](../../../source/tables/adempiere.c_bp_relation.md) | `latest."c_bpartnerrelation_id"` |
| `C_BPARTNERRELATION_LOCATION_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID" | [ADEMPIERE.C_BP_RELATION.C_BPARTNERRELATION_LOCATION_ID](../../../source/tables/adempiere.c_bp_relation.md) | `latest."c_bpartnerrelation_location_id"` |
| `C_BP_RELATION_UU` | `varchar` |  |  | [ADEMPIERE.C_BP_RELATION.C_BP_RELATION_UU](../../../source/tables/adempiere.c_bp_relation.md) | `latest."c_bp_relation_uu"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `C_BP_RELATION_ID` | unique | primary-key | the source's primary key | — |
| `C_BP_RELATION_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `NAME` | not_null | not-null | the source column is NOT NULL | — |
| `C_BPARTNER_ID` | not_null | not-null | the source column is NOT NULL | — |
| `C_BPARTNER_ID` | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | foreign-key | foreign key CBPARTNER_CBPRELATION | — |
| `C_BPARTNER_LOCATION_ID` | relationships → ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID" | foreign-key | foreign key CBPLOCATION_CBPRELATION | — |
| `ISSHIPTO` | not_null | not-null | the source column is NOT NULL | — |
| `ISBILLTO` | not_null | not-null | the source column is NOT NULL | — |
| `ISPAYFROM` | not_null | not-null | the source column is NOT NULL | — |
| `ISREMITTO` | not_null | not-null | the source column is NOT NULL | — |
| `C_BPARTNERRELATION_ID` | not_null | not-null | the source column is NOT NULL | — |
| `C_BPARTNERRELATION_ID` | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | foreign-key | foreign key CBPARTNER_CBPRELATIONBP | — |
| `C_BPARTNERRELATION_LOCATION_ID` | not_null | not-null | the source column is NOT NULL | — |
| `C_BPARTNERRELATION_LOCATION_ID` | relationships → ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID" | foreign-key | foreign key CBPLOCATION_CBPRELATIONBP | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='C_BP_RELATION') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'C_BP_RELATION') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "C_BP_RELATION_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "C_BP_RELATION_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "NAME",
    "DESCRIPTION",
    "C_BPARTNER_ID",
    "C_BPARTNER_LOCATION_ID",
    case "ISSHIPTO" when 'Y' then true when 'N' then false end as "ISSHIPTO",
    case "ISBILLTO" when 'Y' then true when 'N' then false end as "ISBILLTO",
    case "ISPAYFROM" when 'Y' then true when 'N' then false end as "ISPAYFROM",
    case "ISREMITTO" when 'Y' then true when 'N' then false end as "ISREMITTO",
    "C_BPARTNERRELATION_ID",
    "C_BPARTNERRELATION_LOCATION_ID",
    "C_BP_RELATION_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
