---
title: "ADEMPIERE__M_INOUTLINECONFIRM"
order: 846
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.f854db
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__M_INOUTLINECONFIRM

The silver table `silver_ADEMPIERE.M_INOUTLINECONFIRM` holds the source table `ADEMPIERE.M_INOUTLINECONFIRM` cleaned and typed for use: 20 column(s) checked by 18 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.M_INOUTLINECONFIRM](../../../source/data-model/m/m_inoutlineconfirm.md) |
| Bronze | `bronze_idem_ADEMPIERE.M_INOUTLINECONFIRM` |
| Relation | `silver_ADEMPIERE.M_INOUTLINECONFIRM` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__M_INOUTLINECONFIRM.sql` |
| Materialized | table |
| Key | M_INOUTLINECONFIRM_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `M_INOUTLINECONFIRM_ID` | `bigint` | unique, not_null | [ADEMPIERE.M_INOUTLINECONFIRM.M_INOUTLINECONFIRM_ID](../../../source/data-model/m/m_inoutlineconfirm.md) | `latest."m_inoutlineconfirm_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.M_INOUTLINECONFIRM.AD_CLIENT_ID](../../../source/data-model/m/m_inoutlineconfirm.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.M_INOUTLINECONFIRM.AD_ORG_ID](../../../source/data-model/m/m_inoutlineconfirm.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.M_INOUTLINECONFIRM.ISACTIVE](../../../source/data-model/m/m_inoutlineconfirm.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.M_INOUTLINECONFIRM.CREATED](../../../source/data-model/m/m_inoutlineconfirm.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.M_INOUTLINECONFIRM.CREATEDBY](../../../source/data-model/m/m_inoutlineconfirm.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.M_INOUTLINECONFIRM.UPDATED](../../../source/data-model/m/m_inoutlineconfirm.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.M_INOUTLINECONFIRM.UPDATEDBY](../../../source/data-model/m/m_inoutlineconfirm.md) | `latest."updatedby"` |
| `M_INOUTCONFIRM_ID` | `bigint` | not_null, relationships → ADEMPIERE__M_INOUTCONFIRM."M_INOUTCONFIRM_ID" | [ADEMPIERE.M_INOUTLINECONFIRM.M_INOUTCONFIRM_ID](../../../source/data-model/m/m_inoutlineconfirm.md) | `latest."m_inoutconfirm_id"` |
| `M_INOUTLINE_ID` | `bigint` | not_null, relationships → ADEMPIERE__M_INOUTLINE."M_INOUTLINE_ID" | [ADEMPIERE.M_INOUTLINECONFIRM.M_INOUTLINE_ID](../../../source/data-model/m/m_inoutlineconfirm.md) | `latest."m_inoutline_id"` |
| `TARGETQTY` | `decimal(38,0)` | not_null | [ADEMPIERE.M_INOUTLINECONFIRM.TARGETQTY](../../../source/data-model/m/m_inoutlineconfirm.md) | `latest."targetqty"` |
| `CONFIRMEDQTY` | `decimal(38,0)` | not_null | [ADEMPIERE.M_INOUTLINECONFIRM.CONFIRMEDQTY](../../../source/data-model/m/m_inoutlineconfirm.md) | `latest."confirmedqty"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.M_INOUTLINECONFIRM.DESCRIPTION](../../../source/data-model/m/m_inoutlineconfirm.md) | `latest."description"` |
| `PROCESSED` | `boolean` | not_null | [ADEMPIERE.M_INOUTLINECONFIRM.PROCESSED](../../../source/data-model/m/m_inoutlineconfirm.md) | `CASE latest."processed" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `DIFFERENCEQTY` | `decimal(38,0)` |  | [ADEMPIERE.M_INOUTLINECONFIRM.DIFFERENCEQTY](../../../source/data-model/m/m_inoutlineconfirm.md) | `latest."differenceqty"` |
| `SCRAPPEDQTY` | `decimal(38,0)` |  | [ADEMPIERE.M_INOUTLINECONFIRM.SCRAPPEDQTY](../../../source/data-model/m/m_inoutlineconfirm.md) | `latest."scrappedqty"` |
| `M_INVENTORYLINE_ID` | `bigint` | relationships → ADEMPIERE__M_INVENTORYLINE."M_INVENTORYLINE_ID" | [ADEMPIERE.M_INOUTLINECONFIRM.M_INVENTORYLINE_ID](../../../source/data-model/m/m_inoutlineconfirm.md) | `latest."m_inventoryline_id"` |
| `C_INVOICELINE_ID` | `bigint` | relationships → ADEMPIERE__C_INVOICELINE."C_INVOICELINE_ID" | [ADEMPIERE.M_INOUTLINECONFIRM.C_INVOICELINE_ID](../../../source/data-model/m/m_inoutlineconfirm.md) | `latest."c_invoiceline_id"` |
| `CONFIRMATIONNO` | `varchar` |  | [ADEMPIERE.M_INOUTLINECONFIRM.CONFIRMATIONNO](../../../source/data-model/m/m_inoutlineconfirm.md) | `latest."confirmationno"` |
| `M_INOUTLINECONFIRM_UU` | `varchar` |  | [ADEMPIERE.M_INOUTLINECONFIRM.M_INOUTLINECONFIRM_UU](../../../source/data-model/m/m_inoutlineconfirm.md) | `latest."m_inoutlineconfirm_uu"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `M_INOUTLINECONFIRM_ID` | unique | primary-key | the source's primary key |
| `M_INOUTLINECONFIRM_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `M_INOUTCONFIRM_ID` | not_null | not-null | the source column is NOT NULL |
| `M_INOUTCONFIRM_ID` | relationships → ADEMPIERE__M_INOUTCONFIRM."M_INOUTCONFIRM_ID" | foreign-key | foreign key MINOUTCONFIRM_MINOUTLINECONF |
| `M_INOUTLINE_ID` | not_null | not-null | the source column is NOT NULL |
| `M_INOUTLINE_ID` | relationships → ADEMPIERE__M_INOUTLINE."M_INOUTLINE_ID" | foreign-key | foreign key MINOUTLINE_MINOUTCONFIRM |
| `TARGETQTY` | not_null | not-null | the source column is NOT NULL |
| `CONFIRMEDQTY` | not_null | not-null | the source column is NOT NULL |
| `PROCESSED` | not_null | not-null | the source column is NOT NULL |
| `M_INVENTORYLINE_ID` | relationships → ADEMPIERE__M_INVENTORYLINE."M_INVENTORYLINE_ID" | foreign-key | foreign key MINVENTORYLINE_MINOUTLINECONFI |
| `C_INVOICELINE_ID` | relationships → ADEMPIERE__C_INVOICELINE."C_INVOICELINE_ID" | foreign-key | foreign key CINVOICELINE_MINOUTLINECONFIRM |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='M_INOUTLINECONFIRM') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'M_INOUTLINECONFIRM') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "M_INOUTLINECONFIRM_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "M_INOUTLINECONFIRM_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "M_INOUTCONFIRM_ID",
    "M_INOUTLINE_ID",
    "TARGETQTY",
    "CONFIRMEDQTY",
    "DESCRIPTION",
    case "PROCESSED" when 'Y' then true when 'N' then false end as "PROCESSED",
    "DIFFERENCEQTY",
    "SCRAPPEDQTY",
    "M_INVENTORYLINE_ID",
    "C_INVOICELINE_ID",
    "CONFIRMATIONNO",
    "M_INOUTLINECONFIRM_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
