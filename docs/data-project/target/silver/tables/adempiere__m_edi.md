---
title: "ADEMPIERE__M_EDI"
order: 837
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.307b65
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__M_EDI

|  |  |
|---|---|
| Source | [ADEMPIERE.M_EDI](../../../source/tables/adempiere.m_edi.md) |
| Bronze | `bronze_idem_ADEMPIERE.M_EDI` |
| Relation | `silver_ADEMPIERE.M_EDI` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__M_EDI.sql` |
| Materialized | table |
| Key | M_EDI_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `M_EDI_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.M_EDI.M_EDI_ID](../../../source/tables/adempiere.m_edi.md) | `latest."m_edi_id"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.M_EDI.AD_CLIENT_ID](../../../source/tables/adempiere.m_edi.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.M_EDI.AD_ORG_ID](../../../source/tables/adempiere.m_edi.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.M_EDI.ISACTIVE](../../../source/tables/adempiere.m_edi.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.M_EDI.CREATED](../../../source/tables/adempiere.m_edi.md) | `latest."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.M_EDI.CREATEDBY](../../../source/tables/adempiere.m_edi.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.M_EDI.UPDATED](../../../source/tables/adempiere.m_edi.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.M_EDI.UPDATEDBY](../../../source/tables/adempiere.m_edi.md) | `latest."updatedby"` |
| `C_BP_EDI_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__C_BP_EDI."C_BP_EDI_ID" | [ADEMPIERE.M_EDI.C_BP_EDI_ID](../../../source/tables/adempiere.m_edi.md) | `latest."c_bp_edi_id"` |
| `DOCUMENTNO` | `varchar` |  | not_null | [ADEMPIERE.M_EDI.DOCUMENTNO](../../../source/tables/adempiere.m_edi.md) | `latest."documentno"` |
| `LINE` | `bigint` |  | not_null | [ADEMPIERE.M_EDI.LINE](../../../source/tables/adempiere.m_edi.md) | `latest."line"` |
| `TRXTYPE` | `varchar` |  | not_null | [ADEMPIERE.M_EDI.TRXTYPE](../../../source/tables/adempiere.m_edi.md) | `latest."trxtype"` |
| `EDISTATUS` | `varchar` |  | not_null | [ADEMPIERE.M_EDI.EDISTATUS](../../../source/tables/adempiere.m_edi.md) | `latest."edistatus"` |
| `M_WAREHOUSE_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID" | [ADEMPIERE.M_EDI.M_WAREHOUSE_ID](../../../source/tables/adempiere.m_edi.md) | `latest."m_warehouse_id"` |
| `M_PRODUCT_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | [ADEMPIERE.M_EDI.M_PRODUCT_ID](../../../source/tables/adempiere.m_edi.md) | `latest."m_product_id"` |
| `REQUEST_QTY` | `decimal(38,10)` |  | not_null | [ADEMPIERE.M_EDI.REQUEST_QTY](../../../source/tables/adempiere.m_edi.md) | `latest."request_qty"` |
| `REQUEST_SHIPDATE` | `timestamp(6)` |  | not_null | [ADEMPIERE.M_EDI.REQUEST_SHIPDATE](../../../source/tables/adempiere.m_edi.md) | `latest."request_shipdate"` |
| `REQUEST_PRICE` | `decimal(38,10)` |  |  | [ADEMPIERE.M_EDI.REQUEST_PRICE](../../../source/tables/adempiere.m_edi.md) | `latest."request_price"` |
| `TRXSENT` | `timestamp(6)` |  | not_null | [ADEMPIERE.M_EDI.TRXSENT](../../../source/tables/adempiere.m_edi.md) | `latest."trxsent"` |
| `TRXRECEIVED` | `timestamp(6)` |  |  | [ADEMPIERE.M_EDI.TRXRECEIVED](../../../source/tables/adempiere.m_edi.md) | `latest."trxreceived"` |
| `REPLY_RECEIVED` | `timestamp(6)` |  |  | [ADEMPIERE.M_EDI.REPLY_RECEIVED](../../../source/tables/adempiere.m_edi.md) | `latest."reply_received"` |
| `REPLY_QTYCONFIRMED` | `decimal(38,10)` |  |  | [ADEMPIERE.M_EDI.REPLY_QTYCONFIRMED](../../../source/tables/adempiere.m_edi.md) | `latest."reply_qtyconfirmed"` |
| `REPLY_QTYAVAILABLE` | `decimal(38,10)` |  |  | [ADEMPIERE.M_EDI.REPLY_QTYAVAILABLE](../../../source/tables/adempiere.m_edi.md) | `latest."reply_qtyavailable"` |
| `REPLY_SHIPDATE` | `timestamp(6)` |  |  | [ADEMPIERE.M_EDI.REPLY_SHIPDATE](../../../source/tables/adempiere.m_edi.md) | `latest."reply_shipdate"` |
| `REPLY_PRICE` | `decimal(38,10)` |  |  | [ADEMPIERE.M_EDI.REPLY_PRICE](../../../source/tables/adempiere.m_edi.md) | `latest."reply_price"` |
| `REPLY_REMARKS` | `varchar` |  |  | [ADEMPIERE.M_EDI.REPLY_REMARKS](../../../source/tables/adempiere.m_edi.md) | `latest."reply_remarks"` |
| `PROCESSED` | `boolean` |  | not_null | [ADEMPIERE.M_EDI.PROCESSED](../../../source/tables/adempiere.m_edi.md) | `CASE latest."processed" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `M_EDI_ID` | unique | primary-key | the source's primary key | — |
| `M_EDI_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `C_BP_EDI_ID` | not_null | not-null | the source column is NOT NULL | — |
| `C_BP_EDI_ID` | relationships → ADEMPIERE__C_BP_EDI."C_BP_EDI_ID" | foreign-key | foreign key CBPEDI_MEDI | — |
| `DOCUMENTNO` | not_null | not-null | the source column is NOT NULL | — |
| `LINE` | not_null | not-null | the source column is NOT NULL | — |
| `TRXTYPE` | not_null | not-null | the source column is NOT NULL | — |
| `EDISTATUS` | not_null | not-null | the source column is NOT NULL | — |
| `M_WAREHOUSE_ID` | not_null | not-null | the source column is NOT NULL | — |
| `M_WAREHOUSE_ID` | relationships → ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID" | foreign-key | foreign key MWAREHOUSE_MEDI | — |
| `M_PRODUCT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `M_PRODUCT_ID` | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | foreign-key | foreign key MPRODUCT_MEDI | — |
| `REQUEST_QTY` | not_null | not-null | the source column is NOT NULL | — |
| `REQUEST_SHIPDATE` | not_null | not-null | the source column is NOT NULL | — |
| `TRXSENT` | not_null | not-null | the source column is NOT NULL | — |
| `PROCESSED` | not_null | not-null | the source column is NOT NULL | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='M_EDI') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'M_EDI') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "M_EDI_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "M_EDI_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "C_BP_EDI_ID",
    "DOCUMENTNO",
    "LINE",
    "TRXTYPE",
    "EDISTATUS",
    "M_WAREHOUSE_ID",
    "M_PRODUCT_ID",
    "REQUEST_QTY",
    "REQUEST_SHIPDATE",
    "REQUEST_PRICE",
    "TRXSENT",
    "TRXRECEIVED",
    "REPLY_RECEIVED",
    "REPLY_QTYCONFIRMED",
    "REPLY_QTYAVAILABLE",
    "REPLY_SHIPDATE",
    "REPLY_PRICE",
    "REPLY_REMARKS",
    case "PROCESSED" when 'Y' then true when 'N' then false end as "PROCESSED",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
