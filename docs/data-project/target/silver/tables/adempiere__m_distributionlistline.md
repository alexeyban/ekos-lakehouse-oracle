---
title: "ADEMPIERE__M_DISTRIBUTIONLISTLINE"
order: 834
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.cab029
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__M_DISTRIBUTIONLISTLINE

|  |  |
|---|---|
| Source | [ADEMPIERE.M_DISTRIBUTIONLISTLINE](../../../source/tables/adempiere.m_distributionlistline.md) |
| Bronze | `bronze_idem_ADEMPIERE.M_DISTRIBUTIONLISTLINE` |
| Relation | `silver_ADEMPIERE.M_DISTRIBUTIONLISTLINE` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__M_DISTRIBUTIONLISTLINE.sql` |
| Materialized | table |
| Key | M_DISTRIBUTIONLISTLINE_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `M_DISTRIBUTIONLISTLINE_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.M_DISTRIBUTIONLISTLINE.M_DISTRIBUTIONLISTLINE_ID](../../../source/tables/adempiere.m_distributionlistline.md) | `bronze."m_distributionlistline_id"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.M_DISTRIBUTIONLISTLINE.AD_CLIENT_ID](../../../source/tables/adempiere.m_distributionlistline.md) | `bronze."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.M_DISTRIBUTIONLISTLINE.AD_ORG_ID](../../../source/tables/adempiere.m_distributionlistline.md) | `bronze."ad_org_id"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.M_DISTRIBUTIONLISTLINE.ISACTIVE](../../../source/tables/adempiere.m_distributionlistline.md) | `CASE bronze."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.M_DISTRIBUTIONLISTLINE.CREATED](../../../source/tables/adempiere.m_distributionlistline.md) | `bronze."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.M_DISTRIBUTIONLISTLINE.CREATEDBY](../../../source/tables/adempiere.m_distributionlistline.md) | `bronze."createdby"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.M_DISTRIBUTIONLISTLINE.UPDATED](../../../source/tables/adempiere.m_distributionlistline.md) | `bronze."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.M_DISTRIBUTIONLISTLINE.UPDATEDBY](../../../source/tables/adempiere.m_distributionlistline.md) | `bronze."updatedby"` |
| `M_DISTRIBUTIONLIST_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__M_DISTRIBUTIONLIST."M_DISTRIBUTIONLIST_ID" | [ADEMPIERE.M_DISTRIBUTIONLISTLINE.M_DISTRIBUTIONLIST_ID](../../../source/tables/adempiere.m_distributionlistline.md) | `bronze."m_distributionlist_id"` |
| `C_BPARTNER_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | [ADEMPIERE.M_DISTRIBUTIONLISTLINE.C_BPARTNER_ID](../../../source/tables/adempiere.m_distributionlistline.md) | `bronze."c_bpartner_id"` |
| `C_BPARTNER_LOCATION_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID" | [ADEMPIERE.M_DISTRIBUTIONLISTLINE.C_BPARTNER_LOCATION_ID](../../../source/tables/adempiere.m_distributionlistline.md) | `bronze."c_bpartner_location_id"` |
| `MINQTY` | `decimal(38,0)` |  | not_null | [ADEMPIERE.M_DISTRIBUTIONLISTLINE.MINQTY](../../../source/tables/adempiere.m_distributionlistline.md) | `bronze."minqty"` |
| `RATIO` | `decimal(38,0)` |  |  | [ADEMPIERE.M_DISTRIBUTIONLISTLINE.RATIO](../../../source/tables/adempiere.m_distributionlistline.md) | `bronze."ratio"` |
| `DESCRIPTION` | `varchar` |  |  | [ADEMPIERE.M_DISTRIBUTIONLISTLINE.DESCRIPTION](../../../source/tables/adempiere.m_distributionlistline.md) | `bronze."description"` |
| `M_DISTRIBUTIONLISTLINE_UU` | `varchar` |  |  | [ADEMPIERE.M_DISTRIBUTIONLISTLINE.M_DISTRIBUTIONLISTLINE_UU](../../../source/tables/adempiere.m_distributionlistline.md) | `bronze."m_distributionlistline_uu"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `M_DISTRIBUTIONLISTLINE_ID` | unique | primary-key | the source's primary key | — |
| `M_DISTRIBUTIONLISTLINE_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `M_DISTRIBUTIONLIST_ID` | not_null | not-null | the source column is NOT NULL | — |
| `M_DISTRIBUTIONLIST_ID` | relationships → ADEMPIERE__M_DISTRIBUTIONLIST."M_DISTRIBUTIONLIST_ID" | foreign-key | foreign key MDISTRIBUTIONLIST_LINE | — |
| `C_BPARTNER_ID` | not_null | not-null | the source column is NOT NULL | — |
| `C_BPARTNER_ID` | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | foreign-key | foreign key CBPARTNER_MDISTLISTLINE | — |
| `C_BPARTNER_LOCATION_ID` | not_null | not-null | the source column is NOT NULL | — |
| `C_BPARTNER_LOCATION_ID` | relationships → ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID" | foreign-key | foreign key CBPARTNERLOC_MDISTLISTLINE | — |
| `MINQTY` | not_null | not-null | the source column is NOT NULL | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='M_DISTRIBUTIONLISTLINE') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'M_DISTRIBUTIONLISTLINE') }}
)

select
    "M_DISTRIBUTIONLISTLINE_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "M_DISTRIBUTIONLIST_ID",
    "C_BPARTNER_ID",
    "C_BPARTNER_LOCATION_ID",
    "MINQTY",
    "RATIO",
    "DESCRIPTION",
    "M_DISTRIBUTIONLISTLINE_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from bronze
```
