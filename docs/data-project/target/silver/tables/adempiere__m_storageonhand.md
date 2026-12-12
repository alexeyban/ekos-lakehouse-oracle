---
title: "ADEMPIERE__M_STORAGEONHAND"
order: 921
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.440125
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__M_STORAGEONHAND

The silver table `silver_ADEMPIERE.M_STORAGEONHAND` holds the source table `ADEMPIERE.M_STORAGEONHAND` cleaned and typed for use: 14 column(s) checked by 16 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.M_STORAGEONHAND](../../../source/data-model/m/m_storageonhand.md) |
| Bronze | `bronze_idem_ADEMPIERE.M_STORAGEONHAND` |
| Relation | `silver_ADEMPIERE.M_STORAGEONHAND` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__M_STORAGEONHAND.sql` |
| Materialized | table |
| Key | M_PRODUCT_ID, M_LOCATOR_ID, M_ATTRIBUTESETINSTANCE_ID, DATEMATERIALPOLICY |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.M_STORAGEONHAND.AD_CLIENT_ID](../../../source/data-model/m/m_storageonhand.md) | `bronze."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.M_STORAGEONHAND.AD_ORG_ID](../../../source/data-model/m/m_storageonhand.md) | `bronze."ad_org_id"` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.M_STORAGEONHAND.CREATED](../../../source/data-model/m/m_storageonhand.md) | `bronze."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.M_STORAGEONHAND.CREATEDBY](../../../source/data-model/m/m_storageonhand.md) | `bronze."createdby"` |
| `DATELASTINVENTORY` | `timestamp(6)` |  | [ADEMPIERE.M_STORAGEONHAND.DATELASTINVENTORY](../../../source/data-model/m/m_storageonhand.md) | `bronze."datelastinventory"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.M_STORAGEONHAND.ISACTIVE](../../../source/data-model/m/m_storageonhand.md) | `CASE bronze."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `M_ATTRIBUTESETINSTANCE_ID` | `bigint` | not_null, relationships → ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID" | [ADEMPIERE.M_STORAGEONHAND.M_ATTRIBUTESETINSTANCE_ID](../../../source/data-model/m/m_storageonhand.md) | `bronze."m_attributesetinstance_id"` |
| `M_LOCATOR_ID` | `bigint` | not_null, relationships → ADEMPIERE__M_LOCATOR."M_LOCATOR_ID" | [ADEMPIERE.M_STORAGEONHAND.M_LOCATOR_ID](../../../source/data-model/m/m_storageonhand.md) | `bronze."m_locator_id"` |
| `M_PRODUCT_ID` | `bigint` | not_null, relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | [ADEMPIERE.M_STORAGEONHAND.M_PRODUCT_ID](../../../source/data-model/m/m_storageonhand.md) | `bronze."m_product_id"` |
| `QTYONHAND` | `decimal(38,0)` | not_null | [ADEMPIERE.M_STORAGEONHAND.QTYONHAND](../../../source/data-model/m/m_storageonhand.md) | `bronze."qtyonhand"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.M_STORAGEONHAND.UPDATED](../../../source/data-model/m/m_storageonhand.md) | `bronze."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.M_STORAGEONHAND.UPDATEDBY](../../../source/data-model/m/m_storageonhand.md) | `bronze."updatedby"` |
| `M_STORAGEONHAND_UU` | `varchar` |  | [ADEMPIERE.M_STORAGEONHAND.M_STORAGEONHAND_UU](../../../source/data-model/m/m_storageonhand.md) | `bronze."m_storageonhand_uu"` |
| `DATEMATERIALPOLICY` | `timestamp(6)` | not_null | [ADEMPIERE.M_STORAGEONHAND.DATEMATERIALPOLICY](../../../source/data-model/m/m_storageonhand.md) | `bronze."datematerialpolicy"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| _model_ | unique combination (M_PRODUCT_ID, M_LOCATOR_ID, M_ATTRIBUTESETINSTANCE_ID, DATEMATERIALPOLICY) | primary-key | the source's primary key |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `M_ATTRIBUTESETINSTANCE_ID` | not_null | not-null | the source column is NOT NULL |
| `M_ATTRIBUTESETINSTANCE_ID` | relationships → ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID" | foreign-key | foreign key MATTRIBUTESETINSTANCE_MSTORAOH |
| `M_LOCATOR_ID` | not_null | not-null | the source column is NOT NULL |
| `M_LOCATOR_ID` | relationships → ADEMPIERE__M_LOCATOR."M_LOCATOR_ID" | foreign-key | foreign key MLOCATOR_MSTORAGEONHAND |
| `M_PRODUCT_ID` | not_null | not-null | the source column is NOT NULL |
| `M_PRODUCT_ID` | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | foreign-key | foreign key MPRODUCT_MSTORAGEONHAND |
| `QTYONHAND` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `DATEMATERIALPOLICY` | not_null | not-null | the source column is NOT NULL |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='M_STORAGEONHAND') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'M_STORAGEONHAND') }}
)

select
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    "CREATED",
    "CREATEDBY",
    "DATELASTINVENTORY",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "M_ATTRIBUTESETINSTANCE_ID",
    "M_LOCATOR_ID",
    "M_PRODUCT_ID",
    "QTYONHAND",
    "UPDATED",
    "UPDATEDBY",
    "M_STORAGEONHAND_UU",
    "DATEMATERIALPOLICY",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from bronze
```
