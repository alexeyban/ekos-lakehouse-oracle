---
title: "ADEMPIERE__M_TRANSACTIONALLOCATION"
order: 925
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.234220
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__M_TRANSACTIONALLOCATION

The silver table `silver_ADEMPIERE.M_TRANSACTIONALLOCATION` holds the source table `ADEMPIERE.M_TRANSACTIONALLOCATION` cleaned and typed for use: 22 column(s) checked by 26 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.M_TRANSACTIONALLOCATION](../../../source/data-model/m/m_transactionallocation.md) |
| Bronze | `bronze_idem_ADEMPIERE.M_TRANSACTIONALLOCATION` |
| Relation | `silver_ADEMPIERE.M_TRANSACTIONALLOCATION` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__M_TRANSACTIONALLOCATION.sql` |
| Materialized | table |
| Key | M_TRANSACTION_ID, ALLOCATIONSTRATEGYTYPE |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `M_TRANSACTION_ID` | `bigint` | not_null, relationships → ADEMPIERE__M_TRANSACTION."M_TRANSACTION_ID" | [ADEMPIERE.M_TRANSACTIONALLOCATION.M_TRANSACTION_ID](../../../source/data-model/m/m_transactionallocation.md) | `latest."m_transaction_id"` |
| `ALLOCATIONSTRATEGYTYPE` | `varchar` | not_null, accepted values `F` FiFo, `L` LiFo | [ADEMPIERE.M_TRANSACTIONALLOCATION.ALLOCATIONSTRATEGYTYPE](../../../source/data-model/m/m_transactionallocation.md) | `latest."allocationstrategytype"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.M_TRANSACTIONALLOCATION.AD_CLIENT_ID](../../../source/data-model/m/m_transactionallocation.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.M_TRANSACTIONALLOCATION.AD_ORG_ID](../../../source/data-model/m/m_transactionallocation.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.M_TRANSACTIONALLOCATION.ISACTIVE](../../../source/data-model/m/m_transactionallocation.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.M_TRANSACTIONALLOCATION.CREATED](../../../source/data-model/m/m_transactionallocation.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.M_TRANSACTIONALLOCATION.CREATEDBY](../../../source/data-model/m/m_transactionallocation.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.M_TRANSACTIONALLOCATION.UPDATED](../../../source/data-model/m/m_transactionallocation.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.M_TRANSACTIONALLOCATION.UPDATEDBY](../../../source/data-model/m/m_transactionallocation.md) | `latest."updatedby"` |
| `M_PRODUCT_ID` | `bigint` | not_null, relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | [ADEMPIERE.M_TRANSACTIONALLOCATION.M_PRODUCT_ID](../../../source/data-model/m/m_transactionallocation.md) | `latest."m_product_id"` |
| `M_ATTRIBUTESETINSTANCE_ID` | `bigint` | not_null, relationships → ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID" | [ADEMPIERE.M_TRANSACTIONALLOCATION.M_ATTRIBUTESETINSTANCE_ID](../../../source/data-model/m/m_transactionallocation.md) | `latest."m_attributesetinstance_id"` |
| `ISALLOCATED` | `boolean` | not_null | [ADEMPIERE.M_TRANSACTIONALLOCATION.ISALLOCATED](../../../source/data-model/m/m_transactionallocation.md) | `CASE latest."isallocated" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `QTY` | `decimal(38,10)` | not_null | [ADEMPIERE.M_TRANSACTIONALLOCATION.QTY](../../../source/data-model/m/m_transactionallocation.md) | `latest."qty"` |
| `ISMANUAL` | `boolean` | not_null | [ADEMPIERE.M_TRANSACTIONALLOCATION.ISMANUAL](../../../source/data-model/m/m_transactionallocation.md) | `CASE latest."ismanual" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `M_INOUTLINE_ID` | `bigint` | relationships → ADEMPIERE__M_INOUTLINE."M_INOUTLINE_ID" | [ADEMPIERE.M_TRANSACTIONALLOCATION.M_INOUTLINE_ID](../../../source/data-model/m/m_transactionallocation.md) | `latest."m_inoutline_id"` |
| `M_PRODUCTIONLINE_ID` | `bigint` | relationships → ADEMPIERE__M_PRODUCTIONLINE."M_PRODUCTIONLINE_ID" | [ADEMPIERE.M_TRANSACTIONALLOCATION.M_PRODUCTIONLINE_ID](../../../source/data-model/m/m_transactionallocation.md) | `latest."m_productionline_id"` |
| `M_INVENTORYLINE_ID` | `bigint` | relationships → ADEMPIERE__M_INVENTORYLINE."M_INVENTORYLINE_ID" | [ADEMPIERE.M_TRANSACTIONALLOCATION.M_INVENTORYLINE_ID](../../../source/data-model/m/m_transactionallocation.md) | `latest."m_inventoryline_id"` |
| `OUT_M_TRANSACTION_ID` | `bigint` | relationships → ADEMPIERE__M_TRANSACTION."M_TRANSACTION_ID" | [ADEMPIERE.M_TRANSACTIONALLOCATION.OUT_M_TRANSACTION_ID](../../../source/data-model/m/m_transactionallocation.md) | `latest."out_m_transaction_id"` |
| `OUT_M_INOUTLINE_ID` | `bigint` | relationships → ADEMPIERE__M_INOUTLINE."M_INOUTLINE_ID" | [ADEMPIERE.M_TRANSACTIONALLOCATION.OUT_M_INOUTLINE_ID](../../../source/data-model/m/m_transactionallocation.md) | `latest."out_m_inoutline_id"` |
| `OUT_M_PRODUCTIONLINE_ID` | `bigint` | relationships → ADEMPIERE__M_PRODUCTIONLINE."M_PRODUCTIONLINE_ID" | [ADEMPIERE.M_TRANSACTIONALLOCATION.OUT_M_PRODUCTIONLINE_ID](../../../source/data-model/m/m_transactionallocation.md) | `latest."out_m_productionline_id"` |
| `OUT_M_INVENTORYLINE_ID` | `bigint` | relationships → ADEMPIERE__M_INVENTORYLINE."M_INVENTORYLINE_ID" | [ADEMPIERE.M_TRANSACTIONALLOCATION.OUT_M_INVENTORYLINE_ID](../../../source/data-model/m/m_transactionallocation.md) | `latest."out_m_inventoryline_id"` |
| `M_TRANSACTIONALLOCATION_UU` | `varchar` |  | [ADEMPIERE.M_TRANSACTIONALLOCATION.M_TRANSACTIONALLOCATION_UU](../../../source/data-model/m/m_transactionallocation.md) | `latest."m_transactionallocation_uu"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| _model_ | unique combination (M_TRANSACTION_ID, ALLOCATIONSTRATEGYTYPE) | primary-key | the source's primary key |
| `M_TRANSACTION_ID` | not_null | not-null | the source column is NOT NULL |
| `M_TRANSACTION_ID` | relationships → ADEMPIERE__M_TRANSACTION."M_TRANSACTION_ID" | foreign-key | foreign key MTTRANSACTION_MTRXALLOC |
| `ALLOCATIONSTRATEGYTYPE` | not_null | not-null | the source column is NOT NULL |
| `ALLOCATIONSTRATEGYTYPE` | accepted values `F` FiFo, `L` LiFo | code-list | the application model's list (code-declared; the dictionary can add values) |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `M_PRODUCT_ID` | not_null | not-null | the source column is NOT NULL |
| `M_PRODUCT_ID` | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | foreign-key | foreign key MPRODUCT_MTRXALLOC |
| `M_ATTRIBUTESETINSTANCE_ID` | not_null | not-null | the source column is NOT NULL |
| `M_ATTRIBUTESETINSTANCE_ID` | relationships → ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID" | foreign-key | foreign key MATTRIBUTESETINST_MTRXALLOC |
| `ISALLOCATED` | not_null | not-null | the source column is NOT NULL |
| `QTY` | not_null | not-null | the source column is NOT NULL |
| `ISMANUAL` | not_null | not-null | the source column is NOT NULL |
| `M_INOUTLINE_ID` | relationships → ADEMPIERE__M_INOUTLINE."M_INOUTLINE_ID" | foreign-key | foreign key MINOUTLINE_MTRXALLOC |
| `M_PRODUCTIONLINE_ID` | relationships → ADEMPIERE__M_PRODUCTIONLINE."M_PRODUCTIONLINE_ID" | foreign-key | foreign key MPRODUCTIONLINE_MTRXALLOC |
| `M_INVENTORYLINE_ID` | relationships → ADEMPIERE__M_INVENTORYLINE."M_INVENTORYLINE_ID" | foreign-key | foreign key MINVENTORYLINE_MTRXALLOC |
| `OUT_M_TRANSACTION_ID` | relationships → ADEMPIERE__M_TRANSACTION."M_TRANSACTION_ID" | foreign-key | foreign key MTRANSACTIONOUT_MTRXALLOC |
| `OUT_M_INOUTLINE_ID` | relationships → ADEMPIERE__M_INOUTLINE."M_INOUTLINE_ID" | foreign-key | foreign key MINOUTLINEOUT_MTRXALLOC |
| `OUT_M_PRODUCTIONLINE_ID` | relationships → ADEMPIERE__M_PRODUCTIONLINE."M_PRODUCTIONLINE_ID" | foreign-key | foreign key MPRODUCTIONLINEOUT_MTRXALLOC |
| `OUT_M_INVENTORYLINE_ID` | relationships → ADEMPIERE__M_INVENTORYLINE."M_INVENTORYLINE_ID" | foreign-key | foreign key MINVENTORYLINEOUT_MTRXALLOC |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='M_TRANSACTIONALLOCATION') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'M_TRANSACTIONALLOCATION') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "M_TRANSACTION_ID", "ALLOCATIONSTRATEGYTYPE"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "M_TRANSACTION_ID",
    "ALLOCATIONSTRATEGYTYPE",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "M_PRODUCT_ID",
    "M_ATTRIBUTESETINSTANCE_ID",
    case "ISALLOCATED" when 'Y' then true when 'N' then false end as "ISALLOCATED",
    "QTY",
    case "ISMANUAL" when 'Y' then true when 'N' then false end as "ISMANUAL",
    "M_INOUTLINE_ID",
    "M_PRODUCTIONLINE_ID",
    "M_INVENTORYLINE_ID",
    "OUT_M_TRANSACTION_ID",
    "OUT_M_INOUTLINE_ID",
    "OUT_M_PRODUCTIONLINE_ID",
    "OUT_M_INVENTORYLINE_ID",
    "M_TRANSACTIONALLOCATION_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
