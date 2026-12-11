---
title: "ADEMPIERE__M_MATCHINV"
order: 856
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.8e4e84
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__M_MATCHINV

|  |  |
|---|---|
| Source | [ADEMPIERE.M_MATCHINV](../../../source/tables/adempiere.m_matchinv.md) |
| Bronze | `bronze_idem_ADEMPIERE.M_MATCHINV` |
| Relation | `silver_ADEMPIERE.M_MATCHINV` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__M_MATCHINV.sql` |
| Materialized | table |
| Key | M_MATCHINV_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `M_MATCHINV_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.M_MATCHINV.M_MATCHINV_ID](../../../source/tables/adempiere.m_matchinv.md) | `latest."m_matchinv_id"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.M_MATCHINV.AD_CLIENT_ID](../../../source/tables/adempiere.m_matchinv.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.M_MATCHINV.AD_ORG_ID](../../../source/tables/adempiere.m_matchinv.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.M_MATCHINV.ISACTIVE](../../../source/tables/adempiere.m_matchinv.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.M_MATCHINV.CREATED](../../../source/tables/adempiere.m_matchinv.md) | `latest."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.M_MATCHINV.CREATEDBY](../../../source/tables/adempiere.m_matchinv.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.M_MATCHINV.UPDATED](../../../source/tables/adempiere.m_matchinv.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.M_MATCHINV.UPDATEDBY](../../../source/tables/adempiere.m_matchinv.md) | `latest."updatedby"` |
| `M_INOUTLINE_ID` | `bigint` |  | relationships → ADEMPIERE__M_INOUTLINE."M_INOUTLINE_ID" | [ADEMPIERE.M_MATCHINV.M_INOUTLINE_ID](../../../source/tables/adempiere.m_matchinv.md) | `latest."m_inoutline_id"` |
| `C_INVOICELINE_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__C_INVOICELINE."C_INVOICELINE_ID" | [ADEMPIERE.M_MATCHINV.C_INVOICELINE_ID](../../../source/tables/adempiere.m_matchinv.md) | `latest."c_invoiceline_id"` |
| `M_PRODUCT_ID` | `bigint` |  | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | [ADEMPIERE.M_MATCHINV.M_PRODUCT_ID](../../../source/tables/adempiere.m_matchinv.md) | `latest."m_product_id"` |
| `DATETRX` | `timestamp(6)` |  | not_null | [ADEMPIERE.M_MATCHINV.DATETRX](../../../source/tables/adempiere.m_matchinv.md) | `latest."datetrx"` |
| `QTY` | `decimal(38,0)` |  | not_null | [ADEMPIERE.M_MATCHINV.QTY](../../../source/tables/adempiere.m_matchinv.md) | `latest."qty"` |
| `PROCESSING` | `boolean` |  | not_null | [ADEMPIERE.M_MATCHINV.PROCESSING](../../../source/tables/adempiere.m_matchinv.md) | `CASE latest."processing" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `PROCESSED` | `boolean` |  | not_null | [ADEMPIERE.M_MATCHINV.PROCESSED](../../../source/tables/adempiere.m_matchinv.md) | `CASE latest."processed" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `POSTED` | `boolean` |  | not_null | [ADEMPIERE.M_MATCHINV.POSTED](../../../source/tables/adempiere.m_matchinv.md) | `CASE latest."posted" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `DOCUMENTNO` | `varchar` |  |  | [ADEMPIERE.M_MATCHINV.DOCUMENTNO](../../../source/tables/adempiere.m_matchinv.md) | `latest."documentno"` |
| `DATEACCT` | `timestamp(6)` |  |  | [ADEMPIERE.M_MATCHINV.DATEACCT](../../../source/tables/adempiere.m_matchinv.md) | `latest."dateacct"` |
| `M_ATTRIBUTESETINSTANCE_ID` | `bigint` |  | relationships → ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID" | [ADEMPIERE.M_MATCHINV.M_ATTRIBUTESETINSTANCE_ID](../../../source/tables/adempiere.m_matchinv.md) | `latest."m_attributesetinstance_id"` |
| `DESCRIPTION` | `varchar` |  |  | [ADEMPIERE.M_MATCHINV.DESCRIPTION](../../../source/tables/adempiere.m_matchinv.md) | `latest."description"` |
| `PROCESSEDON` | `decimal(38,0)` |  |  | [ADEMPIERE.M_MATCHINV.PROCESSEDON](../../../source/tables/adempiere.m_matchinv.md) | `latest."processedon"` |
| `M_MATCHINV_UU` | `varchar` |  |  | [ADEMPIERE.M_MATCHINV.M_MATCHINV_UU](../../../source/tables/adempiere.m_matchinv.md) | `latest."m_matchinv_uu"` |
| `REVERSAL_ID` | `bigint` |  | relationships → ADEMPIERE__M_MATCHINV."M_MATCHINV_ID" | [ADEMPIERE.M_MATCHINV.REVERSAL_ID](../../../source/tables/adempiere.m_matchinv.md) | `latest."reversal_id"` |
| `REF_MATCHINV_ID` | `bigint` |  | relationships → ADEMPIERE__M_MATCHINV."M_MATCHINV_ID" | [ADEMPIERE.M_MATCHINV.REF_MATCHINV_ID](../../../source/tables/adempiere.m_matchinv.md) | `latest."ref_matchinv_id"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `M_MATCHINV_ID` | unique | primary-key | the source's primary key | — |
| `M_MATCHINV_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `M_INOUTLINE_ID` | relationships → ADEMPIERE__M_INOUTLINE."M_INOUTLINE_ID" | foreign-key | foreign key MINOUTLINE_MMATCHINV | — |
| `C_INVOICELINE_ID` | not_null | not-null | the source column is NOT NULL | — |
| `C_INVOICELINE_ID` | relationships → ADEMPIERE__C_INVOICELINE."C_INVOICELINE_ID" | foreign-key | foreign key CONVOICELINE_MMATCHINV | — |
| `M_PRODUCT_ID` | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | foreign-key | foreign key MPRODUCT_MMATCHINV | — |
| `DATETRX` | not_null | not-null | the source column is NOT NULL | — |
| `QTY` | not_null | not-null | the source column is NOT NULL | — |
| `PROCESSING` | not_null | not-null | the source column is NOT NULL | — |
| `PROCESSED` | not_null | not-null | the source column is NOT NULL | — |
| `POSTED` | not_null | not-null | the source column is NOT NULL | — |
| `M_ATTRIBUTESETINSTANCE_ID` | relationships → ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID" | foreign-key | foreign key MATTRIBUTESETINSTANCE_MMATCHIN | — |
| `REVERSAL_ID` | relationships → ADEMPIERE__M_MATCHINV."M_MATCHINV_ID" | foreign-key | foreign key REVERSAL_MMATCHINV | — |
| `REF_MATCHINV_ID` | relationships → ADEMPIERE__M_MATCHINV."M_MATCHINV_ID" | foreign-key | foreign key REFMATCHINV_MMATCHINV | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='M_MATCHINV') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'M_MATCHINV') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "M_MATCHINV_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "M_MATCHINV_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "M_INOUTLINE_ID",
    "C_INVOICELINE_ID",
    "M_PRODUCT_ID",
    "DATETRX",
    "QTY",
    case "PROCESSING" when 'Y' then true when 'N' then false end as "PROCESSING",
    case "PROCESSED" when 'Y' then true when 'N' then false end as "PROCESSED",
    case "POSTED" when 'Y' then true when 'N' then false end as "POSTED",
    "DOCUMENTNO",
    "DATEACCT",
    "M_ATTRIBUTESETINSTANCE_ID",
    "DESCRIPTION",
    "PROCESSEDON",
    "M_MATCHINV_UU",
    "REVERSAL_ID",
    "REF_MATCHINV_ID",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
