---
title: "ADEMPIERE__M_LOCATOR"
order: 851
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.44e39a
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__M_LOCATOR

|  |  |
|---|---|
| Source | [ADEMPIERE.M_LOCATOR](../../../source/tables/adempiere.m_locator.md) |
| Bronze | `bronze_idem_ADEMPIERE.M_LOCATOR` |
| Relation | `silver_ADEMPIERE.M_LOCATOR` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__M_LOCATOR.sql` |
| Materialized | table |
| Key | M_LOCATOR_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `M_LOCATOR_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.M_LOCATOR.M_LOCATOR_ID](../../../source/tables/adempiere.m_locator.md) | `bronze."m_locator_id"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" | [ADEMPIERE.M_LOCATOR.AD_CLIENT_ID](../../../source/tables/adempiere.m_locator.md) | `bronze."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | [ADEMPIERE.M_LOCATOR.AD_ORG_ID](../../../source/tables/adempiere.m_locator.md) | `bronze."ad_org_id"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.M_LOCATOR.ISACTIVE](../../../source/tables/adempiere.m_locator.md) | `CASE bronze."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.M_LOCATOR.CREATED](../../../source/tables/adempiere.m_locator.md) | `bronze."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.M_LOCATOR.CREATEDBY](../../../source/tables/adempiere.m_locator.md) | `bronze."createdby"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.M_LOCATOR.UPDATED](../../../source/tables/adempiere.m_locator.md) | `bronze."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.M_LOCATOR.UPDATEDBY](../../../source/tables/adempiere.m_locator.md) | `bronze."updatedby"` |
| `VALUE` | `varchar` |  | not_null | [ADEMPIERE.M_LOCATOR.VALUE](../../../source/tables/adempiere.m_locator.md) | `bronze."value"` |
| `M_WAREHOUSE_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID" | [ADEMPIERE.M_LOCATOR.M_WAREHOUSE_ID](../../../source/tables/adempiere.m_locator.md) | `bronze."m_warehouse_id"` |
| `PRIORITYNO` | `bigint` | Relative Priority | not_null | [ADEMPIERE.M_LOCATOR.PRIORITYNO](../../../source/tables/adempiere.m_locator.md) | `bronze."priorityno"` |
| `ISDEFAULT` | `boolean` |  | not_null | [ADEMPIERE.M_LOCATOR.ISDEFAULT](../../../source/tables/adempiere.m_locator.md) | `CASE bronze."isdefault" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `X` | `varchar` |  |  | [ADEMPIERE.M_LOCATOR.X](../../../source/tables/adempiere.m_locator.md) | `bronze."x"` |
| `Y` | `varchar` |  |  | [ADEMPIERE.M_LOCATOR.Y](../../../source/tables/adempiere.m_locator.md) | `bronze."y"` |
| `Z` | `varchar` |  |  | [ADEMPIERE.M_LOCATOR.Z](../../../source/tables/adempiere.m_locator.md) | `bronze."z"` |
| `M_LOCATOR_UU` | `varchar` |  |  | [ADEMPIERE.M_LOCATOR.M_LOCATOR_UU](../../../source/tables/adempiere.m_locator.md) | `bronze."m_locator_uu"` |
| `M_LOCATORTYPE_ID` | `bigint` |  | relationships → ADEMPIERE__M_LOCATORTYPE."M_LOCATORTYPE_ID" | [ADEMPIERE.M_LOCATOR.M_LOCATORTYPE_ID](../../../source/tables/adempiere.m_locator.md) | `bronze."m_locatortype_id"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `M_LOCATOR_ID` | unique | primary-key | the source's primary key | — |
| `M_LOCATOR_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" | foreign-key | foreign key M_WH_LOCATOR_CLIENT | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | foreign-key | foreign key M_WH_LOCATOR_ORG | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `VALUE` | not_null | not-null | the source column is NOT NULL | — |
| `M_WAREHOUSE_ID` | not_null | not-null | the source column is NOT NULL | — |
| `M_WAREHOUSE_ID` | relationships → ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID" | foreign-key | foreign key M_WAREHOUSE_LOCATOR | — |
| `PRIORITYNO` | not_null | not-null | the source column is NOT NULL | — |
| `ISDEFAULT` | not_null | not-null | the source column is NOT NULL | — |
| `M_LOCATORTYPE_ID` | relationships → ADEMPIERE__M_LOCATORTYPE."M_LOCATORTYPE_ID" | foreign-key | foreign key MLOCATORTYPE_MLOCATOR | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='M_LOCATOR') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'M_LOCATOR') }}
)

select
    "M_LOCATOR_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "VALUE",
    "M_WAREHOUSE_ID",
    "PRIORITYNO",
    case "ISDEFAULT" when 'Y' then true when 'N' then false end as "ISDEFAULT",
    "X",
    "Y",
    "Z",
    "M_LOCATOR_UU",
    "M_LOCATORTYPE_ID",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from bronze
```
