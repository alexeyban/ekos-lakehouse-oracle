---
title: "ADEMPIERE__M_PACKAGELINE"
order: 865
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.fdb6ce
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__M_PACKAGELINE

The silver table `silver_ADEMPIERE.M_PACKAGELINE` holds the source table `ADEMPIERE.M_PACKAGELINE` cleaned and typed for use: 15 column(s) checked by 16 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.M_PACKAGELINE](../../../source/data-model/m/m_packageline.md) |
| Bronze | `bronze_idem_ADEMPIERE.M_PACKAGELINE` |
| Relation | `silver_ADEMPIERE.M_PACKAGELINE` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__M_PACKAGELINE.sql` |
| Materialized | table |
| Key | M_PACKAGELINE_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `M_PACKAGELINE_ID` | `bigint` | unique, not_null | [ADEMPIERE.M_PACKAGELINE.M_PACKAGELINE_ID](../../../source/data-model/m/m_packageline.md) | `latest."m_packageline_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.M_PACKAGELINE.AD_CLIENT_ID](../../../source/data-model/m/m_packageline.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.M_PACKAGELINE.AD_ORG_ID](../../../source/data-model/m/m_packageline.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.M_PACKAGELINE.ISACTIVE](../../../source/data-model/m/m_packageline.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.M_PACKAGELINE.CREATED](../../../source/data-model/m/m_packageline.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.M_PACKAGELINE.CREATEDBY](../../../source/data-model/m/m_packageline.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.M_PACKAGELINE.UPDATED](../../../source/data-model/m/m_packageline.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.M_PACKAGELINE.UPDATEDBY](../../../source/data-model/m/m_packageline.md) | `latest."updatedby"` |
| `M_PACKAGE_ID` | `bigint` | not_null, relationships → ADEMPIERE__M_PACKAGE."M_PACKAGE_ID" | [ADEMPIERE.M_PACKAGELINE.M_PACKAGE_ID](../../../source/data-model/m/m_packageline.md) | `latest."m_package_id"` |
| `M_INOUTLINE_ID` | `bigint` | not_null, relationships → ADEMPIERE__M_INOUTLINE."M_INOUTLINE_ID" | [ADEMPIERE.M_PACKAGELINE.M_INOUTLINE_ID](../../../source/data-model/m/m_packageline.md) | `latest."m_inoutline_id"` |
| `QTY` | `decimal(38,0)` | not_null | [ADEMPIERE.M_PACKAGELINE.QTY](../../../source/data-model/m/m_packageline.md) | `latest."qty"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.M_PACKAGELINE.DESCRIPTION](../../../source/data-model/m/m_packageline.md) | `latest."description"` |
| `M_PACKAGELINE_UU` | `varchar` |  | [ADEMPIERE.M_PACKAGELINE.M_PACKAGELINE_UU](../../../source/data-model/m/m_packageline.md) | `latest."m_packageline_uu"` |
| `M_PRODUCT_ID` | `bigint` | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | [ADEMPIERE.M_PACKAGELINE.M_PRODUCT_ID](../../../source/data-model/m/m_packageline.md) | `latest."m_product_id"` |
| `M_PACKAGEMPS_ID` | `bigint` | relationships → ADEMPIERE__M_PACKAGEMPS."M_PACKAGEMPS_ID" | [ADEMPIERE.M_PACKAGELINE.M_PACKAGEMPS_ID](../../../source/data-model/m/m_packageline.md) | `latest."m_packagemps_id"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `M_PACKAGELINE_ID` | unique | primary-key | the source's primary key |
| `M_PACKAGELINE_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `M_PACKAGE_ID` | not_null | not-null | the source column is NOT NULL |
| `M_PACKAGE_ID` | relationships → ADEMPIERE__M_PACKAGE."M_PACKAGE_ID" | foreign-key | foreign key MPACKAGE_MPACKAGELINE |
| `M_INOUTLINE_ID` | not_null | not-null | the source column is NOT NULL |
| `M_INOUTLINE_ID` | relationships → ADEMPIERE__M_INOUTLINE."M_INOUTLINE_ID" | foreign-key | foreign key MINOUTLINE_MPACKAGELINE |
| `QTY` | not_null | not-null | the source column is NOT NULL |
| `M_PRODUCT_ID` | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | foreign-key | foreign key MPRODUCT_MPACKAGELINE |
| `M_PACKAGEMPS_ID` | relationships → ADEMPIERE__M_PACKAGEMPS."M_PACKAGEMPS_ID" | foreign-key | foreign key MPACKAGEMPS_MPACKAGELINE |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='M_PACKAGELINE') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'M_PACKAGELINE') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "M_PACKAGELINE_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "M_PACKAGELINE_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "M_PACKAGE_ID",
    "M_INOUTLINE_ID",
    "QTY",
    "DESCRIPTION",
    "M_PACKAGELINE_UU",
    "M_PRODUCT_ID",
    "M_PACKAGEMPS_ID",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
