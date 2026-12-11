---
title: "ADEMPIERE__M_MATCHPO"
order: 857
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.5d5326
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__M_MATCHPO

|  |  |
|---|---|
| Source | [ADEMPIERE.M_MATCHPO](../../../source/tables/adempiere.m_matchpo.md) |
| Bronze | `bronze_idem_ADEMPIERE.M_MATCHPO` |
| Relation | `silver_ADEMPIERE.M_MATCHPO` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__M_MATCHPO.sql` |
| Materialized | table |
| Key | M_MATCHPO_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `M_MATCHPO_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.M_MATCHPO.M_MATCHPO_ID](../../../source/tables/adempiere.m_matchpo.md) | `latest."m_matchpo_id"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.M_MATCHPO.AD_CLIENT_ID](../../../source/tables/adempiere.m_matchpo.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.M_MATCHPO.AD_ORG_ID](../../../source/tables/adempiere.m_matchpo.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.M_MATCHPO.ISACTIVE](../../../source/tables/adempiere.m_matchpo.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.M_MATCHPO.CREATED](../../../source/tables/adempiere.m_matchpo.md) | `latest."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.M_MATCHPO.CREATEDBY](../../../source/tables/adempiere.m_matchpo.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.M_MATCHPO.UPDATED](../../../source/tables/adempiere.m_matchpo.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.M_MATCHPO.UPDATEDBY](../../../source/tables/adempiere.m_matchpo.md) | `latest."updatedby"` |
| `C_ORDERLINE_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__C_ORDERLINE."C_ORDERLINE_ID" | [ADEMPIERE.M_MATCHPO.C_ORDERLINE_ID](../../../source/tables/adempiere.m_matchpo.md) | `latest."c_orderline_id"` |
| `M_PRODUCT_ID` | `bigint` |  | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | [ADEMPIERE.M_MATCHPO.M_PRODUCT_ID](../../../source/tables/adempiere.m_matchpo.md) | `latest."m_product_id"` |
| `M_INOUTLINE_ID` | `bigint` |  | relationships → ADEMPIERE__M_INOUTLINE."M_INOUTLINE_ID" | [ADEMPIERE.M_MATCHPO.M_INOUTLINE_ID](../../../source/tables/adempiere.m_matchpo.md) | `latest."m_inoutline_id"` |
| `C_INVOICELINE_ID` | `bigint` |  | relationships → ADEMPIERE__C_INVOICELINE."C_INVOICELINE_ID" | [ADEMPIERE.M_MATCHPO.C_INVOICELINE_ID](../../../source/tables/adempiere.m_matchpo.md) | `latest."c_invoiceline_id"` |
| `DATETRX` | `timestamp(6)` |  | not_null | [ADEMPIERE.M_MATCHPO.DATETRX](../../../source/tables/adempiere.m_matchpo.md) | `latest."datetrx"` |
| `QTY` | `decimal(38,0)` |  | not_null | [ADEMPIERE.M_MATCHPO.QTY](../../../source/tables/adempiere.m_matchpo.md) | `latest."qty"` |
| `PROCESSING` | `boolean` |  | not_null | [ADEMPIERE.M_MATCHPO.PROCESSING](../../../source/tables/adempiere.m_matchpo.md) | `CASE latest."processing" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `PROCESSED` | `boolean` |  | not_null | [ADEMPIERE.M_MATCHPO.PROCESSED](../../../source/tables/adempiere.m_matchpo.md) | `CASE latest."processed" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `POSTED` | `boolean` |  | not_null | [ADEMPIERE.M_MATCHPO.POSTED](../../../source/tables/adempiere.m_matchpo.md) | `CASE latest."posted" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `DOCUMENTNO` | `varchar` |  |  | [ADEMPIERE.M_MATCHPO.DOCUMENTNO](../../../source/tables/adempiere.m_matchpo.md) | `latest."documentno"` |
| `DATEACCT` | `timestamp(6)` |  |  | [ADEMPIERE.M_MATCHPO.DATEACCT](../../../source/tables/adempiere.m_matchpo.md) | `latest."dateacct"` |
| `M_ATTRIBUTESETINSTANCE_ID` | `bigint` |  | relationships → ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID" | [ADEMPIERE.M_MATCHPO.M_ATTRIBUTESETINSTANCE_ID](../../../source/tables/adempiere.m_matchpo.md) | `latest."m_attributesetinstance_id"` |
| `PRICEMATCHDIFFERENCE` | `decimal(38,0)` |  |  | [ADEMPIERE.M_MATCHPO.PRICEMATCHDIFFERENCE](../../../source/tables/adempiere.m_matchpo.md) | `latest."pricematchdifference"` |
| `ISAPPROVED` | `boolean` |  |  | [ADEMPIERE.M_MATCHPO.ISAPPROVED](../../../source/tables/adempiere.m_matchpo.md) | `CASE latest."isapproved" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `DESCRIPTION` | `varchar` |  |  | [ADEMPIERE.M_MATCHPO.DESCRIPTION](../../../source/tables/adempiere.m_matchpo.md) | `latest."description"` |
| `PROCESSEDON` | `decimal(38,0)` |  |  | [ADEMPIERE.M_MATCHPO.PROCESSEDON](../../../source/tables/adempiere.m_matchpo.md) | `latest."processedon"` |
| `M_MATCHPO_UU` | `varchar` |  |  | [ADEMPIERE.M_MATCHPO.M_MATCHPO_UU](../../../source/tables/adempiere.m_matchpo.md) | `latest."m_matchpo_uu"` |
| `REVERSAL_ID` | `bigint` |  | relationships → ADEMPIERE__M_MATCHPO."M_MATCHPO_ID" | [ADEMPIERE.M_MATCHPO.REVERSAL_ID](../../../source/tables/adempiere.m_matchpo.md) | `latest."reversal_id"` |
| `REF_MATCHPO_ID` | `bigint` |  | relationships → ADEMPIERE__M_MATCHPO."M_MATCHPO_ID" | [ADEMPIERE.M_MATCHPO.REF_MATCHPO_ID](../../../source/tables/adempiere.m_matchpo.md) | `latest."ref_matchpo_id"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `M_MATCHPO_ID` | unique | primary-key | the source's primary key | — |
| `M_MATCHPO_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `C_ORDERLINE_ID` | not_null | not-null | the source column is NOT NULL | — |
| `C_ORDERLINE_ID` | relationships → ADEMPIERE__C_ORDERLINE."C_ORDERLINE_ID" | foreign-key | foreign key CORDERLINE_MMATCHPO | — |
| `M_PRODUCT_ID` | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | foreign-key | foreign key MPRODUCT_MMATCHPO | — |
| `M_INOUTLINE_ID` | relationships → ADEMPIERE__M_INOUTLINE."M_INOUTLINE_ID" | foreign-key | foreign key MINOUTLINE_MMATCHPO | — |
| `C_INVOICELINE_ID` | relationships → ADEMPIERE__C_INVOICELINE."C_INVOICELINE_ID" | foreign-key | foreign key CINVOICELINE_MMATCHPO | — |
| `DATETRX` | not_null | not-null | the source column is NOT NULL | — |
| `QTY` | not_null | not-null | the source column is NOT NULL | — |
| `PROCESSING` | not_null | not-null | the source column is NOT NULL | — |
| `PROCESSED` | not_null | not-null | the source column is NOT NULL | — |
| `POSTED` | not_null | not-null | the source column is NOT NULL | — |
| `M_ATTRIBUTESETINSTANCE_ID` | relationships → ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID" | foreign-key | foreign key MATTRIBUTESETINSTANCE_MMATCHPO | — |
| `REVERSAL_ID` | relationships → ADEMPIERE__M_MATCHPO."M_MATCHPO_ID" | foreign-key | foreign key REVERSAL_MMATCHPO | — |
| `REF_MATCHPO_ID` | relationships → ADEMPIERE__M_MATCHPO."M_MATCHPO_ID" | foreign-key | foreign key REFMATCHPO_MMATCHPO | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='M_MATCHPO') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'M_MATCHPO') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "M_MATCHPO_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "M_MATCHPO_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "C_ORDERLINE_ID",
    "M_PRODUCT_ID",
    "M_INOUTLINE_ID",
    "C_INVOICELINE_ID",
    "DATETRX",
    "QTY",
    case "PROCESSING" when 'Y' then true when 'N' then false end as "PROCESSING",
    case "PROCESSED" when 'Y' then true when 'N' then false end as "PROCESSED",
    case "POSTED" when 'Y' then true when 'N' then false end as "POSTED",
    "DOCUMENTNO",
    "DATEACCT",
    "M_ATTRIBUTESETINSTANCE_ID",
    "PRICEMATCHDIFFERENCE",
    case "ISAPPROVED" when 'Y' then true when 'N' then false end as "ISAPPROVED",
    "DESCRIPTION",
    "PROCESSEDON",
    "M_MATCHPO_UU",
    "REVERSAL_ID",
    "REF_MATCHPO_ID",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
