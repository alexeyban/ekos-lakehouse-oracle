---
title: "ADEMPIERE__M_TRANSACTION"
order: 924
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.7fbfa1
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__M_TRANSACTION

The silver table `silver_ADEMPIERE.M_TRANSACTION` holds the source table `ADEMPIERE.M_TRANSACTION` cleaned and typed for use: 21 column(s) checked by 25 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.M_TRANSACTION](../../../source/data-model/m/m_transaction.md) |
| Bronze | `bronze_idem_ADEMPIERE.M_TRANSACTION` |
| Relation | `silver_ADEMPIERE.M_TRANSACTION` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__M_TRANSACTION.sql` |
| Materialized | table |
| Key | M_TRANSACTION_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `M_TRANSACTION_ID` | `bigint` | unique, not_null | [ADEMPIERE.M_TRANSACTION.M_TRANSACTION_ID](../../../source/data-model/m/m_transaction.md) | `latest."m_transaction_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.M_TRANSACTION.AD_CLIENT_ID](../../../source/data-model/m/m_transaction.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.M_TRANSACTION.AD_ORG_ID](../../../source/data-model/m/m_transaction.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.M_TRANSACTION.ISACTIVE](../../../source/data-model/m/m_transaction.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.M_TRANSACTION.CREATED](../../../source/data-model/m/m_transaction.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.M_TRANSACTION.CREATEDBY](../../../source/data-model/m/m_transaction.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.M_TRANSACTION.UPDATED](../../../source/data-model/m/m_transaction.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.M_TRANSACTION.UPDATEDBY](../../../source/data-model/m/m_transaction.md) | `latest."updatedby"` |
| `MOVEMENTTYPE` | `varchar` | not_null, accepted values `C+` Customer Returns, `C-` Customer Shipment, `I+` Inventory In, `I-` Inventory Out, `M+` Movement To, `M-` Movement From, `P+` Production +, `P-` Production -, `V+` Vendor Receipts, `V-` Vendor Returns, `W+` Work Order +, `W-` Work Order - | [ADEMPIERE.M_TRANSACTION.MOVEMENTTYPE](../../../source/data-model/m/m_transaction.md) | `latest."movementtype"` |
| `M_LOCATOR_ID` | `bigint` | not_null, relationships → ADEMPIERE__M_LOCATOR."M_LOCATOR_ID" | [ADEMPIERE.M_TRANSACTION.M_LOCATOR_ID](../../../source/data-model/m/m_transaction.md) | `latest."m_locator_id"` |
| `M_PRODUCT_ID` | `bigint` | not_null, relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | [ADEMPIERE.M_TRANSACTION.M_PRODUCT_ID](../../../source/data-model/m/m_transaction.md) | `latest."m_product_id"` |
| `MOVEMENTDATE` | `timestamp(6)` | not_null | [ADEMPIERE.M_TRANSACTION.MOVEMENTDATE](../../../source/data-model/m/m_transaction.md) | `latest."movementdate"` |
| `MOVEMENTQTY` | `decimal(38,0)` | not_null | [ADEMPIERE.M_TRANSACTION.MOVEMENTQTY](../../../source/data-model/m/m_transaction.md) | `latest."movementqty"` |
| `M_INVENTORYLINE_ID` | `bigint` | relationships → ADEMPIERE__M_INVENTORYLINE."M_INVENTORYLINE_ID" | [ADEMPIERE.M_TRANSACTION.M_INVENTORYLINE_ID](../../../source/data-model/m/m_transaction.md) | `latest."m_inventoryline_id"` |
| `M_MOVEMENTLINE_ID` | `bigint` | relationships → ADEMPIERE__M_MOVEMENTLINE."M_MOVEMENTLINE_ID" | [ADEMPIERE.M_TRANSACTION.M_MOVEMENTLINE_ID](../../../source/data-model/m/m_transaction.md) | `latest."m_movementline_id"` |
| `M_INOUTLINE_ID` | `bigint` | relationships → ADEMPIERE__M_INOUTLINE."M_INOUTLINE_ID" | [ADEMPIERE.M_TRANSACTION.M_INOUTLINE_ID](../../../source/data-model/m/m_transaction.md) | `latest."m_inoutline_id"` |
| `M_PRODUCTIONLINE_ID` | `bigint` | relationships → ADEMPIERE__M_PRODUCTIONLINE."M_PRODUCTIONLINE_ID" | [ADEMPIERE.M_TRANSACTION.M_PRODUCTIONLINE_ID](../../../source/data-model/m/m_transaction.md) | `latest."m_productionline_id"` |
| `C_PROJECTISSUE_ID` | `bigint` | relationships → ADEMPIERE__C_PROJECTISSUE."C_PROJECTISSUE_ID" | [ADEMPIERE.M_TRANSACTION.C_PROJECTISSUE_ID](../../../source/data-model/m/m_transaction.md) | `latest."c_projectissue_id"` |
| `M_ATTRIBUTESETINSTANCE_ID` | `bigint` | not_null, relationships → ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID" | [ADEMPIERE.M_TRANSACTION.M_ATTRIBUTESETINSTANCE_ID](../../../source/data-model/m/m_transaction.md) | `latest."m_attributesetinstance_id"` |
| `PP_COST_COLLECTOR_ID` | `bigint` | relationships → ADEMPIERE__PP_COST_COLLECTOR."PP_COST_COLLECTOR_ID" | [ADEMPIERE.M_TRANSACTION.PP_COST_COLLECTOR_ID](../../../source/data-model/m/m_transaction.md) | `latest."pp_cost_collector_id"` |
| `M_TRANSACTION_UU` | `varchar` |  | [ADEMPIERE.M_TRANSACTION.M_TRANSACTION_UU](../../../source/data-model/m/m_transaction.md) | `latest."m_transaction_uu"` |

Description is given for 2 of 21 rows only: `MOVEMENTTYPE` ((C)ustomer (V)endor (I)nventory (M)ovement (P)roduction +/-); `MOVEMENTQTY` (Updated, when processed from Entered Qty with correct sign - Movement data for M_Storage.QtyOnHand).

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `M_TRANSACTION_ID` | unique | primary-key | the source's primary key |
| `M_TRANSACTION_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `MOVEMENTTYPE` | not_null | not-null | the source column is NOT NULL |
| `MOVEMENTTYPE` | accepted values `C+` Customer Returns, `C-` Customer Shipment, `I+` Inventory In, `I-` Inventory Out, `M+` Movement To, `M-` Movement From, `P+` Production +, `P-` Production -, `V+` Vendor Receipts, `V-` Vendor Returns, `W+` Work Order +, `W-` Work Order - | code-list | the application model's list (code-declared; the dictionary can add values) |
| `M_LOCATOR_ID` | not_null | not-null | the source column is NOT NULL |
| `M_LOCATOR_ID` | relationships → ADEMPIERE__M_LOCATOR."M_LOCATOR_ID" | foreign-key | foreign key MLOCATOR_MINVENTORYCOUNT |
| `M_PRODUCT_ID` | not_null | not-null | the source column is NOT NULL |
| `M_PRODUCT_ID` | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | foreign-key | foreign key MPRODUCT_MINVENTORYCOUNT |
| `MOVEMENTDATE` | not_null | not-null | the source column is NOT NULL |
| `MOVEMENTQTY` | not_null | not-null | the source column is NOT NULL |
| `M_INVENTORYLINE_ID` | relationships → ADEMPIERE__M_INVENTORYLINE."M_INVENTORYLINE_ID" | foreign-key | foreign key MINVENTORYLINE_MTRANSACTION |
| `M_MOVEMENTLINE_ID` | relationships → ADEMPIERE__M_MOVEMENTLINE."M_MOVEMENTLINE_ID" | foreign-key | foreign key MMOVEMENTLINE_MTRANSACTION |
| `M_INOUTLINE_ID` | relationships → ADEMPIERE__M_INOUTLINE."M_INOUTLINE_ID" | foreign-key | foreign key MINOUTLINE_MTRANSACTION |
| `M_PRODUCTIONLINE_ID` | relationships → ADEMPIERE__M_PRODUCTIONLINE."M_PRODUCTIONLINE_ID" | foreign-key | foreign key MPRODUCTIONLINE_MTRANSACTION |
| `C_PROJECTISSUE_ID` | relationships → ADEMPIERE__C_PROJECTISSUE."C_PROJECTISSUE_ID" | foreign-key | foreign key CPROJECTISSUE_MTRANSACTION |
| `M_ATTRIBUTESETINSTANCE_ID` | not_null | not-null | the source column is NOT NULL |
| `M_ATTRIBUTESETINSTANCE_ID` | relationships → ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID" | foreign-key | foreign key MATTRSETINST_MTRANSACTION |
| `PP_COST_COLLECTOR_ID` | relationships → ADEMPIERE__PP_COST_COLLECTOR."PP_COST_COLLECTOR_ID" | foreign-key | foreign key PPCOSTCOLLECTOR_MTRANSACTION |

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
