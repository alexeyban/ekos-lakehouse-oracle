---
title: "ADEMPIERE__M_MOVEMENTLINE"
order: 860
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.801ba7
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__M_MOVEMENTLINE

|  |  |
|---|---|
| Source | [ADEMPIERE.M_MOVEMENTLINE](../../../source/tables/adempiere.m_movementline.md) |
| Bronze | `bronze_idem_ADEMPIERE.M_MOVEMENTLINE` |
| Relation | `silver_ADEMPIERE.M_MOVEMENTLINE` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__M_MOVEMENTLINE.sql` |
| Materialized | table |
| Key | M_MOVEMENTLINE_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `M_MOVEMENTLINE_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.M_MOVEMENTLINE.M_MOVEMENTLINE_ID](../../../source/tables/adempiere.m_movementline.md) | `bronze."m_movementline_id"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.M_MOVEMENTLINE.AD_CLIENT_ID](../../../source/tables/adempiere.m_movementline.md) | `bronze."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.M_MOVEMENTLINE.AD_ORG_ID](../../../source/tables/adempiere.m_movementline.md) | `bronze."ad_org_id"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.M_MOVEMENTLINE.ISACTIVE](../../../source/tables/adempiere.m_movementline.md) | `CASE bronze."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.M_MOVEMENTLINE.CREATED](../../../source/tables/adempiere.m_movementline.md) | `bronze."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.M_MOVEMENTLINE.CREATEDBY](../../../source/tables/adempiere.m_movementline.md) | `bronze."createdby"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.M_MOVEMENTLINE.UPDATED](../../../source/tables/adempiere.m_movementline.md) | `bronze."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.M_MOVEMENTLINE.UPDATEDBY](../../../source/tables/adempiere.m_movementline.md) | `bronze."updatedby"` |
| `M_MOVEMENT_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__M_MOVEMENT."M_MOVEMENT_ID" | [ADEMPIERE.M_MOVEMENTLINE.M_MOVEMENT_ID](../../../source/tables/adempiere.m_movementline.md) | `bronze."m_movement_id"` |
| `M_LOCATOR_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__M_LOCATOR."M_LOCATOR_ID" | [ADEMPIERE.M_MOVEMENTLINE.M_LOCATOR_ID](../../../source/tables/adempiere.m_movementline.md) | `bronze."m_locator_id"` |
| `M_LOCATORTO_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__M_LOCATOR."M_LOCATOR_ID" | [ADEMPIERE.M_MOVEMENTLINE.M_LOCATORTO_ID](../../../source/tables/adempiere.m_movementline.md) | `bronze."m_locatorto_id"` |
| `M_PRODUCT_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | [ADEMPIERE.M_MOVEMENTLINE.M_PRODUCT_ID](../../../source/tables/adempiere.m_movementline.md) | `bronze."m_product_id"` |
| `LINE` | `bigint` |  |  | [ADEMPIERE.M_MOVEMENTLINE.LINE](../../../source/tables/adempiere.m_movementline.md) | `bronze."line"` |
| `MOVEMENTQTY` | `decimal(38,0)` |  | not_null | [ADEMPIERE.M_MOVEMENTLINE.MOVEMENTQTY](../../../source/tables/adempiere.m_movementline.md) | `bronze."movementqty"` |
| `DESCRIPTION` | `varchar` |  |  | [ADEMPIERE.M_MOVEMENTLINE.DESCRIPTION](../../../source/tables/adempiere.m_movementline.md) | `bronze."description"` |
| `M_ATTRIBUTESETINSTANCE_ID` | `bigint` |  | relationships → ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID" | [ADEMPIERE.M_MOVEMENTLINE.M_ATTRIBUTESETINSTANCE_ID](../../../source/tables/adempiere.m_movementline.md) | `bronze."m_attributesetinstance_id"` |
| `CONFIRMEDQTY` | `decimal(38,0)` |  |  | [ADEMPIERE.M_MOVEMENTLINE.CONFIRMEDQTY](../../../source/tables/adempiere.m_movementline.md) | `bronze."confirmedqty"` |
| `SCRAPPEDQTY` | `decimal(38,0)` |  |  | [ADEMPIERE.M_MOVEMENTLINE.SCRAPPEDQTY](../../../source/tables/adempiere.m_movementline.md) | `bronze."scrappedqty"` |
| `TARGETQTY` | `decimal(38,0)` |  |  | [ADEMPIERE.M_MOVEMENTLINE.TARGETQTY](../../../source/tables/adempiere.m_movementline.md) | `bronze."targetqty"` |
| `PROCESSED` | `boolean` |  | not_null | [ADEMPIERE.M_MOVEMENTLINE.PROCESSED](../../../source/tables/adempiere.m_movementline.md) | `CASE bronze."processed" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `M_ATTRIBUTESETINSTANCETO_ID` | `bigint` |  | relationships → ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID" | [ADEMPIERE.M_MOVEMENTLINE.M_ATTRIBUTESETINSTANCETO_ID](../../../source/tables/adempiere.m_movementline.md) | `bronze."m_attributesetinstanceto_id"` |
| `DD_ORDERLINE_ID` | `bigint` |  | relationships → ADEMPIERE__DD_ORDERLINE."DD_ORDERLINE_ID" | [ADEMPIERE.M_MOVEMENTLINE.DD_ORDERLINE_ID](../../../source/tables/adempiere.m_movementline.md) | `bronze."dd_orderline_id"` |
| `REVERSALLINE_ID` | `bigint` |  | relationships → ADEMPIERE__M_MOVEMENTLINE."M_MOVEMENTLINE_ID" | [ADEMPIERE.M_MOVEMENTLINE.REVERSALLINE_ID](../../../source/tables/adempiere.m_movementline.md) | `bronze."reversalline_id"` |
| `M_MOVEMENTLINE_UU` | `varchar` |  |  | [ADEMPIERE.M_MOVEMENTLINE.M_MOVEMENTLINE_UU](../../../source/tables/adempiere.m_movementline.md) | `bronze."m_movementline_uu"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `M_MOVEMENTLINE_ID` | unique | primary-key | the source's primary key | — |
| `M_MOVEMENTLINE_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `M_MOVEMENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `M_MOVEMENT_ID` | relationships → ADEMPIERE__M_MOVEMENT."M_MOVEMENT_ID" | foreign-key | foreign key MMOVEMENT_MMOVEMENTLINE | — |
| `M_LOCATOR_ID` | not_null | not-null | the source column is NOT NULL | — |
| `M_LOCATOR_ID` | relationships → ADEMPIERE__M_LOCATOR."M_LOCATOR_ID" | foreign-key | foreign key MLOCATORTO_MMOVEMENTLINE | — |
| `M_LOCATORTO_ID` | not_null | not-null | the source column is NOT NULL | — |
| `M_LOCATORTO_ID` | relationships → ADEMPIERE__M_LOCATOR."M_LOCATOR_ID" | foreign-key | foreign key MLOCATOR_MOVEMENTLINE | — |
| `M_PRODUCT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `M_PRODUCT_ID` | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | foreign-key | foreign key MPRODUCT_MMOVEMENTLINE | — |
| `MOVEMENTQTY` | not_null | not-null | the source column is NOT NULL | — |
| `M_ATTRIBUTESETINSTANCE_ID` | relationships → ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID" | foreign-key | foreign key MATTRSETINST_MMOVEMENTLINE | — |
| `PROCESSED` | not_null | not-null | the source column is NOT NULL | — |
| `M_ATTRIBUTESETINSTANCETO_ID` | relationships → ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID" | foreign-key | foreign key MATTRIBUTESETINSTANCETO_MMOVEM | — |
| `DD_ORDERLINE_ID` | relationships → ADEMPIERE__DD_ORDERLINE."DD_ORDERLINE_ID" | foreign-key | foreign key DDORDERLINE_MMOVEMENTLINE | — |
| `REVERSALLINE_ID` | relationships → ADEMPIERE__M_MOVEMENTLINE."M_MOVEMENTLINE_ID" | foreign-key | foreign key REVERSALLINE_MMOVEMENTLINE | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='M_MOVEMENTLINE') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'M_MOVEMENTLINE') }}
)

select
    "M_MOVEMENTLINE_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "M_MOVEMENT_ID",
    "M_LOCATOR_ID",
    "M_LOCATORTO_ID",
    "M_PRODUCT_ID",
    "LINE",
    "MOVEMENTQTY",
    "DESCRIPTION",
    "M_ATTRIBUTESETINSTANCE_ID",
    "CONFIRMEDQTY",
    "SCRAPPEDQTY",
    "TARGETQTY",
    case "PROCESSED" when 'Y' then true when 'N' then false end as "PROCESSED",
    "M_ATTRIBUTESETINSTANCETO_ID",
    "DD_ORDERLINE_ID",
    "REVERSALLINE_ID",
    "M_MOVEMENTLINE_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from bronze
```
