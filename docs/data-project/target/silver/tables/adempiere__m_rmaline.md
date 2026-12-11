---
title: "ADEMPIERE__M_RMALINE"
order: 904
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.ca933d
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__M_RMALINE

|  |  |
|---|---|
| Source | [ADEMPIERE.M_RMALINE](../../../source/tables/adempiere.m_rmaline.md) |
| Bronze | `bronze_idem_ADEMPIERE.M_RMALINE` |
| Relation | `silver_ADEMPIERE.M_RMALINE` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__M_RMALINE.sql` |
| Materialized | table |
| Key | M_RMALINE_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `M_RMALINE_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.M_RMALINE.M_RMALINE_ID](../../../source/tables/adempiere.m_rmaline.md) | `bronze."m_rmaline_id"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.M_RMALINE.AD_CLIENT_ID](../../../source/tables/adempiere.m_rmaline.md) | `bronze."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.M_RMALINE.AD_ORG_ID](../../../source/tables/adempiere.m_rmaline.md) | `bronze."ad_org_id"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.M_RMALINE.ISACTIVE](../../../source/tables/adempiere.m_rmaline.md) | `CASE bronze."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.M_RMALINE.CREATED](../../../source/tables/adempiere.m_rmaline.md) | `bronze."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.M_RMALINE.CREATEDBY](../../../source/tables/adempiere.m_rmaline.md) | `bronze."createdby"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.M_RMALINE.UPDATED](../../../source/tables/adempiere.m_rmaline.md) | `bronze."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.M_RMALINE.UPDATEDBY](../../../source/tables/adempiere.m_rmaline.md) | `bronze."updatedby"` |
| `M_RMA_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__M_RMA."M_RMA_ID" | [ADEMPIERE.M_RMALINE.M_RMA_ID](../../../source/tables/adempiere.m_rmaline.md) | `bronze."m_rma_id"` |
| `M_INOUTLINE_ID` | `bigint` |  | relationships → ADEMPIERE__M_INOUTLINE."M_INOUTLINE_ID" | [ADEMPIERE.M_RMALINE.M_INOUTLINE_ID](../../../source/tables/adempiere.m_rmaline.md) | `bronze."m_inoutline_id"` |
| `QTY` | `decimal(38,0)` |  | not_null | [ADEMPIERE.M_RMALINE.QTY](../../../source/tables/adempiere.m_rmaline.md) | `bronze."qty"` |
| `DESCRIPTION` | `varchar` |  |  | [ADEMPIERE.M_RMALINE.DESCRIPTION](../../../source/tables/adempiere.m_rmaline.md) | `bronze."description"` |
| `PROCESSED` | `boolean` |  | not_null | [ADEMPIERE.M_RMALINE.PROCESSED](../../../source/tables/adempiere.m_rmaline.md) | `CASE bronze."processed" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `AMT` | `decimal(22,2)` |  |  | [ADEMPIERE.M_RMALINE.AMT](../../../source/tables/adempiere.m_rmaline.md) | `bronze."amt"` |
| `C_CHARGE_ID` | `bigint` |  | relationships → ADEMPIERE__C_CHARGE."C_CHARGE_ID" | [ADEMPIERE.M_RMALINE.C_CHARGE_ID](../../../source/tables/adempiere.m_rmaline.md) | `bronze."c_charge_id"` |
| `LINE` | `bigint` |  | not_null | [ADEMPIERE.M_RMALINE.LINE](../../../source/tables/adempiere.m_rmaline.md) | `bronze."line"` |
| `LINENETAMT` | `decimal(22,2)` |  |  | [ADEMPIERE.M_RMALINE.LINENETAMT](../../../source/tables/adempiere.m_rmaline.md) | `bronze."linenetamt"` |
| `QTYDELIVERED` | `decimal(22,2)` |  |  | [ADEMPIERE.M_RMALINE.QTYDELIVERED](../../../source/tables/adempiere.m_rmaline.md) | `bronze."qtydelivered"` |
| `QTYINVOICED` | `decimal(38,10)` |  |  | [ADEMPIERE.M_RMALINE.QTYINVOICED](../../../source/tables/adempiere.m_rmaline.md) | `bronze."qtyinvoiced"` |
| `REF_RMALINE_ID` | `bigint` |  | relationships → ADEMPIERE__M_RMALINE."M_RMALINE_ID" | [ADEMPIERE.M_RMALINE.REF_RMALINE_ID](../../../source/tables/adempiere.m_rmaline.md) | `bronze."ref_rmaline_id"` |
| `M_RMALINE_UU` | `varchar` |  |  | [ADEMPIERE.M_RMALINE.M_RMALINE_UU](../../../source/tables/adempiere.m_rmaline.md) | `bronze."m_rmaline_uu"` |
| `C_TAX_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__C_TAX."C_TAX_ID" | [ADEMPIERE.M_RMALINE.C_TAX_ID](../../../source/tables/adempiere.m_rmaline.md) | `bronze."c_tax_id"` |
| `M_PRODUCT_ID` | `bigint` |  | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | [ADEMPIERE.M_RMALINE.M_PRODUCT_ID](../../../source/tables/adempiere.m_rmaline.md) | `bronze."m_product_id"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `M_RMALINE_ID` | unique | primary-key | the source's primary key | — |
| `M_RMALINE_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `M_RMA_ID` | not_null | not-null | the source column is NOT NULL | — |
| `M_RMA_ID` | relationships → ADEMPIERE__M_RMA."M_RMA_ID" | foreign-key | foreign key MRMA_MRMALINE | — |
| `M_INOUTLINE_ID` | relationships → ADEMPIERE__M_INOUTLINE."M_INOUTLINE_ID" | foreign-key | foreign key MINOUTLINE_MRMALINE | — |
| `QTY` | not_null | not-null | the source column is NOT NULL | — |
| `PROCESSED` | not_null | not-null | the source column is NOT NULL | — |
| `C_CHARGE_ID` | relationships → ADEMPIERE__C_CHARGE."C_CHARGE_ID" | foreign-key | foreign key CCHARGE_MRMALINE | — |
| `LINE` | not_null | not-null | the source column is NOT NULL | — |
| `REF_RMALINE_ID` | relationships → ADEMPIERE__M_RMALINE."M_RMALINE_ID" | foreign-key | foreign key REFRMALINE_MRMALINE | — |
| `C_TAX_ID` | not_null | not-null | the source column is NOT NULL | — |
| `C_TAX_ID` | relationships → ADEMPIERE__C_TAX."C_TAX_ID" | foreign-key | foreign key CTAX_MRMALINE | — |
| `M_PRODUCT_ID` | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | foreign-key | foreign key MPRODUCT_MRMALINE | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='M_RMALINE') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'M_RMALINE') }}
)

select
    "M_RMALINE_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "M_RMA_ID",
    "M_INOUTLINE_ID",
    "QTY",
    "DESCRIPTION",
    case "PROCESSED" when 'Y' then true when 'N' then false end as "PROCESSED",
    "AMT",
    "C_CHARGE_ID",
    "LINE",
    "LINENETAMT",
    "QTYDELIVERED",
    "QTYINVOICED",
    "REF_RMALINE_ID",
    "M_RMALINE_UU",
    "C_TAX_ID",
    "M_PRODUCT_ID",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from bronze
```
