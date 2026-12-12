---
title: "ADEMPIERE__M_STORAGERESERVATION"
order: 922
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.e507ba
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__M_STORAGERESERVATION

The silver table `silver_ADEMPIERE.M_STORAGERESERVATION` holds the source table `ADEMPIERE.M_STORAGERESERVATION` cleaned and typed for use: 14 column(s) checked by 16 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.M_STORAGERESERVATION](../../../source/data-model/m/m_storagereservation.md) |
| Bronze | `bronze_idem_ADEMPIERE.M_STORAGERESERVATION` |
| Relation | `silver_ADEMPIERE.M_STORAGERESERVATION` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__M_STORAGERESERVATION.sql` |
| Materialized | table |
| Key | M_PRODUCT_ID, M_WAREHOUSE_ID, ISSOTRX, M_ATTRIBUTESETINSTANCE_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.M_STORAGERESERVATION.AD_CLIENT_ID](../../../source/data-model/m/m_storagereservation.md) | `bronze."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.M_STORAGERESERVATION.AD_ORG_ID](../../../source/data-model/m/m_storagereservation.md) | `bronze."ad_org_id"` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.M_STORAGERESERVATION.CREATED](../../../source/data-model/m/m_storagereservation.md) | `bronze."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.M_STORAGERESERVATION.CREATEDBY](../../../source/data-model/m/m_storagereservation.md) | `bronze."createdby"` |
| `DATELASTINVENTORY` | `timestamp(6)` |  | [ADEMPIERE.M_STORAGERESERVATION.DATELASTINVENTORY](../../../source/data-model/m/m_storagereservation.md) | `bronze."datelastinventory"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.M_STORAGERESERVATION.ISACTIVE](../../../source/data-model/m/m_storagereservation.md) | `CASE bronze."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISSOTRX` | `boolean` | not_null | [ADEMPIERE.M_STORAGERESERVATION.ISSOTRX](../../../source/data-model/m/m_storagereservation.md) | `CASE bronze."issotrx" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `M_ATTRIBUTESETINSTANCE_ID` | `bigint` | not_null, relationships → ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID" | [ADEMPIERE.M_STORAGERESERVATION.M_ATTRIBUTESETINSTANCE_ID](../../../source/data-model/m/m_storagereservation.md) | `bronze."m_attributesetinstance_id"` |
| `M_PRODUCT_ID` | `bigint` | not_null, relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | [ADEMPIERE.M_STORAGERESERVATION.M_PRODUCT_ID](../../../source/data-model/m/m_storagereservation.md) | `bronze."m_product_id"` |
| `M_WAREHOUSE_ID` | `bigint` | not_null, relationships → ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID" | [ADEMPIERE.M_STORAGERESERVATION.M_WAREHOUSE_ID](../../../source/data-model/m/m_storagereservation.md) | `bronze."m_warehouse_id"` |
| `QTY` | `decimal(38,0)` | not_null | [ADEMPIERE.M_STORAGERESERVATION.QTY](../../../source/data-model/m/m_storagereservation.md) | `bronze."qty"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.M_STORAGERESERVATION.UPDATED](../../../source/data-model/m/m_storagereservation.md) | `bronze."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.M_STORAGERESERVATION.UPDATEDBY](../../../source/data-model/m/m_storagereservation.md) | `bronze."updatedby"` |
| `M_STORAGERESERVATION_UU` | `varchar` |  | [ADEMPIERE.M_STORAGERESERVATION.M_STORAGERESERVATION_UU](../../../source/data-model/m/m_storagereservation.md) | `bronze."m_storagereservation_uu"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| _model_ | unique combination (M_PRODUCT_ID, M_WAREHOUSE_ID, ISSOTRX, M_ATTRIBUTESETINSTANCE_ID) | primary-key | the source's primary key |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `ISSOTRX` | not_null | not-null | the source column is NOT NULL |
| `M_ATTRIBUTESETINSTANCE_ID` | not_null | not-null | the source column is NOT NULL |
| `M_ATTRIBUTESETINSTANCE_ID` | relationships → ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID" | foreign-key | foreign key MATTRIBUTESETINSTANCE_MSTORARE |
| `M_PRODUCT_ID` | not_null | not-null | the source column is NOT NULL |
| `M_PRODUCT_ID` | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | foreign-key | foreign key MPRODUCT_MSTORAGERESERVATION |
| `M_WAREHOUSE_ID` | not_null | not-null | the source column is NOT NULL |
| `M_WAREHOUSE_ID` | relationships → ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID" | foreign-key | foreign key MWAREHOUSE_MSTORAGERESERVATION |
| `QTY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='M_STORAGERESERVATION') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'M_STORAGERESERVATION') }}
)

select
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    "CREATED",
    "CREATEDBY",
    "DATELASTINVENTORY",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    case "ISSOTRX" when 'Y' then true when 'N' then false end as "ISSOTRX",
    "M_ATTRIBUTESETINSTANCE_ID",
    "M_PRODUCT_ID",
    "M_WAREHOUSE_ID",
    "QTY",
    "UPDATED",
    "UPDATEDBY",
    "M_STORAGERESERVATION_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from bronze
```
