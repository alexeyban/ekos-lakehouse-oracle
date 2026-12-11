---
title: "ADEMPIERE__M_TRANSACTION"
order: 924
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.9eb248
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__M_TRANSACTION

|  |  |
|---|---|
| Source | [ADEMPIERE.M_TRANSACTION](../../../source/tables/adempiere.m_transaction.md) |
| Bronze | `bronze_idem_ADEMPIERE.M_TRANSACTION` |
| Relation | `silver_ADEMPIERE.M_TRANSACTION` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__M_TRANSACTION.sql` |
| Materialized | table |
| Key | M_TRANSACTION_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `M_TRANSACTION_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.M_TRANSACTION.M_TRANSACTION_ID](../../../source/tables/adempiere.m_transaction.md) | `latest."m_transaction_id"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.M_TRANSACTION.AD_CLIENT_ID](../../../source/tables/adempiere.m_transaction.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.M_TRANSACTION.AD_ORG_ID](../../../source/tables/adempiere.m_transaction.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.M_TRANSACTION.ISACTIVE](../../../source/tables/adempiere.m_transaction.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.M_TRANSACTION.CREATED](../../../source/tables/adempiere.m_transaction.md) | `latest."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.M_TRANSACTION.CREATEDBY](../../../source/tables/adempiere.m_transaction.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.M_TRANSACTION.UPDATED](../../../source/tables/adempiere.m_transaction.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.M_TRANSACTION.UPDATEDBY](../../../source/tables/adempiere.m_transaction.md) | `latest."updatedby"` |
| `MOVEMENTTYPE` | `varchar` | (C)ustomer (V)endor (I)nventory (M)ovement (P)roduction +/- | not_null, accepted_values ['C+', 'C-', 'I+', 'I-', 'M+', 'M-', 'P+', 'P-', 'V+', 'V-', 'W+', 'W-'] | [ADEMPIERE.M_TRANSACTION.MOVEMENTTYPE](../../../source/tables/adempiere.m_transaction.md) | `latest."movementtype"` |
| `M_LOCATOR_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__M_LOCATOR."M_LOCATOR_ID" | [ADEMPIERE.M_TRANSACTION.M_LOCATOR_ID](../../../source/tables/adempiere.m_transaction.md) | `latest."m_locator_id"` |
| `M_PRODUCT_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | [ADEMPIERE.M_TRANSACTION.M_PRODUCT_ID](../../../source/tables/adempiere.m_transaction.md) | `latest."m_product_id"` |
| `MOVEMENTDATE` | `timestamp(6)` |  | not_null | [ADEMPIERE.M_TRANSACTION.MOVEMENTDATE](../../../source/tables/adempiere.m_transaction.md) | `latest."movementdate"` |
| `MOVEMENTQTY` | `decimal(38,0)` | Updated, when processed from Entered Qty with correct sign - Movement data for M_Storage.QtyOnHand | not_null | [ADEMPIERE.M_TRANSACTION.MOVEMENTQTY](../../../source/tables/adempiere.m_transaction.md) | `latest."movementqty"` |
| `M_INVENTORYLINE_ID` | `bigint` |  | relationships → ADEMPIERE__M_INVENTORYLINE."M_INVENTORYLINE_ID" | [ADEMPIERE.M_TRANSACTION.M_INVENTORYLINE_ID](../../../source/tables/adempiere.m_transaction.md) | `latest."m_inventoryline_id"` |
| `M_MOVEMENTLINE_ID` | `bigint` |  | relationships → ADEMPIERE__M_MOVEMENTLINE."M_MOVEMENTLINE_ID" | [ADEMPIERE.M_TRANSACTION.M_MOVEMENTLINE_ID](../../../source/tables/adempiere.m_transaction.md) | `latest."m_movementline_id"` |
| `M_INOUTLINE_ID` | `bigint` |  | relationships → ADEMPIERE__M_INOUTLINE."M_INOUTLINE_ID" | [ADEMPIERE.M_TRANSACTION.M_INOUTLINE_ID](../../../source/tables/adempiere.m_transaction.md) | `latest."m_inoutline_id"` |
| `M_PRODUCTIONLINE_ID` | `bigint` |  | relationships → ADEMPIERE__M_PRODUCTIONLINE."M_PRODUCTIONLINE_ID" | [ADEMPIERE.M_TRANSACTION.M_PRODUCTIONLINE_ID](../../../source/tables/adempiere.m_transaction.md) | `latest."m_productionline_id"` |
| `C_PROJECTISSUE_ID` | `bigint` |  | relationships → ADEMPIERE__C_PROJECTISSUE."C_PROJECTISSUE_ID" | [ADEMPIERE.M_TRANSACTION.C_PROJECTISSUE_ID](../../../source/tables/adempiere.m_transaction.md) | `latest."c_projectissue_id"` |
| `M_ATTRIBUTESETINSTANCE_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID" | [ADEMPIERE.M_TRANSACTION.M_ATTRIBUTESETINSTANCE_ID](../../../source/tables/adempiere.m_transaction.md) | `latest."m_attributesetinstance_id"` |
| `PP_COST_COLLECTOR_ID` | `bigint` |  | relationships → ADEMPIERE__PP_COST_COLLECTOR."PP_COST_COLLECTOR_ID" | [ADEMPIERE.M_TRANSACTION.PP_COST_COLLECTOR_ID](../../../source/tables/adempiere.m_transaction.md) | `latest."pp_cost_collector_id"` |
| `M_TRANSACTION_UU` | `varchar` |  |  | [ADEMPIERE.M_TRANSACTION.M_TRANSACTION_UU](../../../source/tables/adempiere.m_transaction.md) | `latest."m_transaction_uu"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `M_TRANSACTION_ID` | unique | primary-key | the source's primary key | — |
| `M_TRANSACTION_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `MOVEMENTTYPE` | not_null | not-null | the source column is NOT NULL | — |
| `MOVEMENTTYPE` | accepted_values ['C+', 'C-', 'I+', 'I-', 'M+', 'M-', 'P+', 'P-', 'V+', 'V-', 'W+', 'W-'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `M_LOCATOR_ID` | not_null | not-null | the source column is NOT NULL | — |
| `M_LOCATOR_ID` | relationships → ADEMPIERE__M_LOCATOR."M_LOCATOR_ID" | foreign-key | foreign key MLOCATOR_MINVENTORYCOUNT | — |
| `M_PRODUCT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `M_PRODUCT_ID` | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | foreign-key | foreign key MPRODUCT_MINVENTORYCOUNT | — |
| `MOVEMENTDATE` | not_null | not-null | the source column is NOT NULL | — |
| `MOVEMENTQTY` | not_null | not-null | the source column is NOT NULL | — |
| `M_INVENTORYLINE_ID` | relationships → ADEMPIERE__M_INVENTORYLINE."M_INVENTORYLINE_ID" | foreign-key | foreign key MINVENTORYLINE_MTRANSACTION | — |
| `M_MOVEMENTLINE_ID` | relationships → ADEMPIERE__M_MOVEMENTLINE."M_MOVEMENTLINE_ID" | foreign-key | foreign key MMOVEMENTLINE_MTRANSACTION | — |
| `M_INOUTLINE_ID` | relationships → ADEMPIERE__M_INOUTLINE."M_INOUTLINE_ID" | foreign-key | foreign key MINOUTLINE_MTRANSACTION | — |
| `M_PRODUCTIONLINE_ID` | relationships → ADEMPIERE__M_PRODUCTIONLINE."M_PRODUCTIONLINE_ID" | foreign-key | foreign key MPRODUCTIONLINE_MTRANSACTION | — |
| `C_PROJECTISSUE_ID` | relationships → ADEMPIERE__C_PROJECTISSUE."C_PROJECTISSUE_ID" | foreign-key | foreign key CPROJECTISSUE_MTRANSACTION | — |
| `M_ATTRIBUTESETINSTANCE_ID` | not_null | not-null | the source column is NOT NULL | — |
| `M_ATTRIBUTESETINSTANCE_ID` | relationships → ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID" | foreign-key | foreign key MATTRSETINST_MTRANSACTION | — |
| `PP_COST_COLLECTOR_ID` | relationships → ADEMPIERE__PP_COST_COLLECTOR."PP_COST_COLLECTOR_ID" | foreign-key | foreign key PPCOSTCOLLECTOR_MTRANSACTION | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='M_TRANSACTION') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'M_TRANSACTION') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "M_TRANSACTION_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "M_TRANSACTION_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "MOVEMENTTYPE",
    "M_LOCATOR_ID",
    "M_PRODUCT_ID",
    "MOVEMENTDATE",
    "MOVEMENTQTY",
    "M_INVENTORYLINE_ID",
    "M_MOVEMENTLINE_ID",
    "M_INOUTLINE_ID",
    "M_PRODUCTIONLINE_ID",
    "C_PROJECTISSUE_ID",
    "M_ATTRIBUTESETINSTANCE_ID",
    "PP_COST_COLLECTOR_ID",
    "M_TRANSACTION_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
