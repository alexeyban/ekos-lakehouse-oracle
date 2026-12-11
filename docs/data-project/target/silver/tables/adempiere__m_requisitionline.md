---
title: "ADEMPIERE__M_REQUISITIONLINE"
order: 902
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.81eb88
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__M_REQUISITIONLINE

|  |  |
|---|---|
| Source | [ADEMPIERE.M_REQUISITIONLINE](../../../source/tables/adempiere.m_requisitionline.md) |
| Bronze | `bronze_idem_ADEMPIERE.M_REQUISITIONLINE` |
| Relation | `silver_ADEMPIERE.M_REQUISITIONLINE` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__M_REQUISITIONLINE.sql` |
| Materialized | table |
| Key | M_REQUISITIONLINE_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `M_REQUISITIONLINE_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.M_REQUISITIONLINE.M_REQUISITIONLINE_ID](../../../source/tables/adempiere.m_requisitionline.md) | `latest."m_requisitionline_id"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.M_REQUISITIONLINE.AD_CLIENT_ID](../../../source/tables/adempiere.m_requisitionline.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.M_REQUISITIONLINE.AD_ORG_ID](../../../source/tables/adempiere.m_requisitionline.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.M_REQUISITIONLINE.ISACTIVE](../../../source/tables/adempiere.m_requisitionline.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.M_REQUISITIONLINE.CREATED](../../../source/tables/adempiere.m_requisitionline.md) | `latest."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.M_REQUISITIONLINE.CREATEDBY](../../../source/tables/adempiere.m_requisitionline.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.M_REQUISITIONLINE.UPDATED](../../../source/tables/adempiere.m_requisitionline.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.M_REQUISITIONLINE.UPDATEDBY](../../../source/tables/adempiere.m_requisitionline.md) | `latest."updatedby"` |
| `LINE` | `bigint` |  | not_null | [ADEMPIERE.M_REQUISITIONLINE.LINE](../../../source/tables/adempiere.m_requisitionline.md) | `latest."line"` |
| `M_REQUISITION_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__M_REQUISITION."M_REQUISITION_ID" | [ADEMPIERE.M_REQUISITIONLINE.M_REQUISITION_ID](../../../source/tables/adempiere.m_requisitionline.md) | `latest."m_requisition_id"` |
| `QTY` | `decimal(38,0)` |  | not_null | [ADEMPIERE.M_REQUISITIONLINE.QTY](../../../source/tables/adempiere.m_requisitionline.md) | `latest."qty"` |
| `M_PRODUCT_ID` | `bigint` |  | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | [ADEMPIERE.M_REQUISITIONLINE.M_PRODUCT_ID](../../../source/tables/adempiere.m_requisitionline.md) | `latest."m_product_id"` |
| `DESCRIPTION` | `varchar` |  |  | [ADEMPIERE.M_REQUISITIONLINE.DESCRIPTION](../../../source/tables/adempiere.m_requisitionline.md) | `latest."description"` |
| `PRICEACTUAL` | `decimal(38,2)` |  | not_null | [ADEMPIERE.M_REQUISITIONLINE.PRICEACTUAL](../../../source/tables/adempiere.m_requisitionline.md) | `latest."priceactual"` |
| `LINENETAMT` | `decimal(38,2)` |  | not_null | [ADEMPIERE.M_REQUISITIONLINE.LINENETAMT](../../../source/tables/adempiere.m_requisitionline.md) | `latest."linenetamt"` |
| `C_ORDERLINE_ID` | `bigint` |  | relationships → ADEMPIERE__C_ORDERLINE."C_ORDERLINE_ID" | [ADEMPIERE.M_REQUISITIONLINE.C_ORDERLINE_ID](../../../source/tables/adempiere.m_requisitionline.md) | `latest."c_orderline_id"` |
| `M_ATTRIBUTESETINSTANCE_ID` | `decimal(38,10)` |  | relationships → ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID" | [ADEMPIERE.M_REQUISITIONLINE.M_ATTRIBUTESETINSTANCE_ID](../../../source/tables/adempiere.m_requisitionline.md) | `latest."m_attributesetinstance_id"` |
| `C_CHARGE_ID` | `bigint` |  | relationships → ADEMPIERE__C_CHARGE."C_CHARGE_ID" | [ADEMPIERE.M_REQUISITIONLINE.C_CHARGE_ID](../../../source/tables/adempiere.m_requisitionline.md) | `latest."c_charge_id"` |
| `C_BPARTNER_ID` | `bigint` |  | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | [ADEMPIERE.M_REQUISITIONLINE.C_BPARTNER_ID](../../../source/tables/adempiere.m_requisitionline.md) | `latest."c_bpartner_id"` |
| `C_UOM_ID` | `bigint` |  | relationships → ADEMPIERE__C_UOM."C_UOM_ID" | [ADEMPIERE.M_REQUISITIONLINE.C_UOM_ID](../../../source/tables/adempiere.m_requisitionline.md) | `latest."c_uom_id"` |
| `M_REQUISITIONLINE_UU` | `varchar` |  |  | [ADEMPIERE.M_REQUISITIONLINE.M_REQUISITIONLINE_UU](../../../source/tables/adempiere.m_requisitionline.md) | `latest."m_requisitionline_uu"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `M_REQUISITIONLINE_ID` | unique | primary-key | the source's primary key | — |
| `M_REQUISITIONLINE_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `LINE` | not_null | not-null | the source column is NOT NULL | — |
| `M_REQUISITION_ID` | not_null | not-null | the source column is NOT NULL | — |
| `M_REQUISITION_ID` | relationships → ADEMPIERE__M_REQUISITION."M_REQUISITION_ID" | foreign-key | foreign key MREQUISITION_MREQUISITIONLINE | — |
| `QTY` | not_null | not-null | the source column is NOT NULL | — |
| `M_PRODUCT_ID` | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | foreign-key | foreign key MPRODUCT_MREQUISITIONLINE | — |
| `PRICEACTUAL` | not_null | not-null | the source column is NOT NULL | — |
| `LINENETAMT` | not_null | not-null | the source column is NOT NULL | — |
| `C_ORDERLINE_ID` | relationships → ADEMPIERE__C_ORDERLINE."C_ORDERLINE_ID" | foreign-key | foreign key CORDERLINE_MREQUISITIONLINE | — |
| `M_ATTRIBUTESETINSTANCE_ID` | relationships → ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID" | foreign-key | foreign key MATTRIBUTESETINSTANCE_MREQUISI | — |
| `C_CHARGE_ID` | relationships → ADEMPIERE__C_CHARGE."C_CHARGE_ID" | foreign-key | foreign key CCHARGE_MREQUISITIONLINE | — |
| `C_BPARTNER_ID` | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | foreign-key | foreign key CBPARTNER_MREQUISITIONLINE | — |
| `C_UOM_ID` | relationships → ADEMPIERE__C_UOM."C_UOM_ID" | foreign-key | foreign key CUOM_MREQUISITIONLINE | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='M_REQUISITIONLINE') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'M_REQUISITIONLINE') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "M_REQUISITIONLINE_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "M_REQUISITIONLINE_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "LINE",
    "M_REQUISITION_ID",
    "QTY",
    "M_PRODUCT_ID",
    "DESCRIPTION",
    "PRICEACTUAL",
    "LINENETAMT",
    "C_ORDERLINE_ID",
    "M_ATTRIBUTESETINSTANCE_ID",
    "C_CHARGE_ID",
    "C_BPARTNER_ID",
    "C_UOM_ID",
    "M_REQUISITIONLINE_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
