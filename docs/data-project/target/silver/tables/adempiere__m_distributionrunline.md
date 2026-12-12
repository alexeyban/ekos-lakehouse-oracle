---
title: "ADEMPIERE__M_DISTRIBUTIONRUNLINE"
order: 836
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.bb75f9
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__M_DISTRIBUTIONRUNLINE

The silver table `silver_ADEMPIERE.M_DISTRIBUTIONRUNLINE` holds the source table `ADEMPIERE.M_DISTRIBUTIONRUNLINE` cleaned and typed for use: 16 column(s) checked by 18 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.M_DISTRIBUTIONRUNLINE](../../../source/data-model/m/m_distributionrunline.md) |
| Bronze | `bronze_idem_ADEMPIERE.M_DISTRIBUTIONRUNLINE` |
| Relation | `silver_ADEMPIERE.M_DISTRIBUTIONRUNLINE` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__M_DISTRIBUTIONRUNLINE.sql` |
| Materialized | table |
| Key | M_DISTRIBUTIONRUNLINE_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `M_DISTRIBUTIONRUNLINE_ID` | `bigint` | unique, not_null | [ADEMPIERE.M_DISTRIBUTIONRUNLINE.M_DISTRIBUTIONRUNLINE_ID](../../../source/data-model/m/m_distributionrunline.md) | `bronze."m_distributionrunline_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.M_DISTRIBUTIONRUNLINE.AD_CLIENT_ID](../../../source/data-model/m/m_distributionrunline.md) | `bronze."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.M_DISTRIBUTIONRUNLINE.AD_ORG_ID](../../../source/data-model/m/m_distributionrunline.md) | `bronze."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.M_DISTRIBUTIONRUNLINE.ISACTIVE](../../../source/data-model/m/m_distributionrunline.md) | `CASE bronze."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.M_DISTRIBUTIONRUNLINE.CREATED](../../../source/data-model/m/m_distributionrunline.md) | `bronze."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.M_DISTRIBUTIONRUNLINE.CREATEDBY](../../../source/data-model/m/m_distributionrunline.md) | `bronze."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.M_DISTRIBUTIONRUNLINE.UPDATED](../../../source/data-model/m/m_distributionrunline.md) | `bronze."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.M_DISTRIBUTIONRUNLINE.UPDATEDBY](../../../source/data-model/m/m_distributionrunline.md) | `bronze."updatedby"` |
| `M_DISTRIBUTIONRUN_ID` | `bigint` | not_null, relationships → ADEMPIERE__M_DISTRIBUTIONRUN."M_DISTRIBUTIONRUN_ID" | [ADEMPIERE.M_DISTRIBUTIONRUNLINE.M_DISTRIBUTIONRUN_ID](../../../source/data-model/m/m_distributionrunline.md) | `bronze."m_distributionrun_id"` |
| `LINE` | `bigint` | not_null | [ADEMPIERE.M_DISTRIBUTIONRUNLINE.LINE](../../../source/data-model/m/m_distributionrunline.md) | `bronze."line"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.M_DISTRIBUTIONRUNLINE.DESCRIPTION](../../../source/data-model/m/m_distributionrunline.md) | `bronze."description"` |
| `M_DISTRIBUTIONLIST_ID` | `bigint` | not_null, relationships → ADEMPIERE__M_DISTRIBUTIONLIST."M_DISTRIBUTIONLIST_ID" | [ADEMPIERE.M_DISTRIBUTIONRUNLINE.M_DISTRIBUTIONLIST_ID](../../../source/data-model/m/m_distributionrunline.md) | `bronze."m_distributionlist_id"` |
| `M_PRODUCT_ID` | `bigint` | not_null, relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | [ADEMPIERE.M_DISTRIBUTIONRUNLINE.M_PRODUCT_ID](../../../source/data-model/m/m_distributionrunline.md) | `bronze."m_product_id"` |
| `TOTALQTY` | `decimal(38,0)` | not_null | [ADEMPIERE.M_DISTRIBUTIONRUNLINE.TOTALQTY](../../../source/data-model/m/m_distributionrunline.md) | `bronze."totalqty"` |
| `MINQTY` | `decimal(38,0)` | not_null | [ADEMPIERE.M_DISTRIBUTIONRUNLINE.MINQTY](../../../source/data-model/m/m_distributionrunline.md) | `bronze."minqty"` |
| `M_DISTRIBUTIONRUNLINE_UU` | `varchar` |  | [ADEMPIERE.M_DISTRIBUTIONRUNLINE.M_DISTRIBUTIONRUNLINE_UU](../../../source/data-model/m/m_distributionrunline.md) | `bronze."m_distributionrunline_uu"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `M_DISTRIBUTIONRUNLINE_ID` | unique | primary-key | the source's primary key |
| `M_DISTRIBUTIONRUNLINE_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `M_DISTRIBUTIONRUN_ID` | not_null | not-null | the source column is NOT NULL |
| `M_DISTRIBUTIONRUN_ID` | relationships → ADEMPIERE__M_DISTRIBUTIONRUN."M_DISTRIBUTIONRUN_ID" | foreign-key | foreign key MDISTRIBUTIONRUN_LINE |
| `LINE` | not_null | not-null | the source column is NOT NULL |
| `M_DISTRIBUTIONLIST_ID` | not_null | not-null | the source column is NOT NULL |
| `M_DISTRIBUTIONLIST_ID` | relationships → ADEMPIERE__M_DISTRIBUTIONLIST."M_DISTRIBUTIONLIST_ID" | foreign-key | foreign key MDISTRIBUTIONLIST_RUNLINE |
| `M_PRODUCT_ID` | not_null | not-null | the source column is NOT NULL |
| `M_PRODUCT_ID` | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | foreign-key | foreign key MPRODUCT_MDISTRIBUTIONRUN |
| `TOTALQTY` | not_null | not-null | the source column is NOT NULL |
| `MINQTY` | not_null | not-null | the source column is NOT NULL |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='M_DISTRIBUTIONRUNLINE') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'M_DISTRIBUTIONRUNLINE') }}
)

select
    "M_DISTRIBUTIONRUNLINE_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "M_DISTRIBUTIONRUN_ID",
    "LINE",
    "DESCRIPTION",
    "M_DISTRIBUTIONLIST_ID",
    "M_PRODUCT_ID",
    "TOTALQTY",
    "MINQTY",
    "M_DISTRIBUTIONRUNLINE_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from bronze
```
