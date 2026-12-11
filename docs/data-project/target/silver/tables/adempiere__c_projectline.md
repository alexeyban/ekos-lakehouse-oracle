---
title: "ADEMPIERE__C_PROJECTLINE"
order: 682
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.77ce54
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__C_PROJECTLINE

|  |  |
|---|---|
| Source | [ADEMPIERE.C_PROJECTLINE](../../../source/tables/adempiere.c_projectline.md) |
| Bronze | `bronze_idem_ADEMPIERE.C_PROJECTLINE` |
| Relation | `silver_ADEMPIERE.C_PROJECTLINE` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__C_PROJECTLINE.sql` |
| Materialized | table |
| Key | C_PROJECTLINE_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `C_PROJECTLINE_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.C_PROJECTLINE.C_PROJECTLINE_ID](../../../source/tables/adempiere.c_projectline.md) | `latest."c_projectline_id"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.C_PROJECTLINE.AD_CLIENT_ID](../../../source/tables/adempiere.c_projectline.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.C_PROJECTLINE.AD_ORG_ID](../../../source/tables/adempiere.c_projectline.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.C_PROJECTLINE.ISACTIVE](../../../source/tables/adempiere.c_projectline.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.C_PROJECTLINE.CREATED](../../../source/tables/adempiere.c_projectline.md) | `latest."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.C_PROJECTLINE.CREATEDBY](../../../source/tables/adempiere.c_projectline.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.C_PROJECTLINE.UPDATED](../../../source/tables/adempiere.c_projectline.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.C_PROJECTLINE.UPDATEDBY](../../../source/tables/adempiere.c_projectline.md) | `latest."updatedby"` |
| `C_PROJECT_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID" | [ADEMPIERE.C_PROJECTLINE.C_PROJECT_ID](../../../source/tables/adempiere.c_projectline.md) | `latest."c_project_id"` |
| `LINE` | `bigint` |  | not_null | [ADEMPIERE.C_PROJECTLINE.LINE](../../../source/tables/adempiere.c_projectline.md) | `latest."line"` |
| `DESCRIPTION` | `varchar` |  |  | [ADEMPIERE.C_PROJECTLINE.DESCRIPTION](../../../source/tables/adempiere.c_projectline.md) | `latest."description"` |
| `PLANNEDQTY` | `decimal(38,0)` |  | not_null | [ADEMPIERE.C_PROJECTLINE.PLANNEDQTY](../../../source/tables/adempiere.c_projectline.md) | `latest."plannedqty"` |
| `PLANNEDPRICE` | `decimal(38,0)` |  | not_null | [ADEMPIERE.C_PROJECTLINE.PLANNEDPRICE](../../../source/tables/adempiere.c_projectline.md) | `latest."plannedprice"` |
| `PLANNEDAMT` | `decimal(38,0)` |  | not_null | [ADEMPIERE.C_PROJECTLINE.PLANNEDAMT](../../../source/tables/adempiere.c_projectline.md) | `latest."plannedamt"` |
| `PLANNEDMARGINAMT` | `decimal(38,0)` |  | not_null | [ADEMPIERE.C_PROJECTLINE.PLANNEDMARGINAMT](../../../source/tables/adempiere.c_projectline.md) | `latest."plannedmarginamt"` |
| `COMMITTEDAMT` | `decimal(38,0)` |  |  | [ADEMPIERE.C_PROJECTLINE.COMMITTEDAMT](../../../source/tables/adempiere.c_projectline.md) | `latest."committedamt"` |
| `M_PRODUCT_ID` | `bigint` |  | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | [ADEMPIERE.C_PROJECTLINE.M_PRODUCT_ID](../../../source/tables/adempiere.c_projectline.md) | `latest."m_product_id"` |
| `M_PRODUCT_CATEGORY_ID` | `bigint` |  | relationships → ADEMPIERE__M_PRODUCT_CATEGORY."M_PRODUCT_CATEGORY_ID" | [ADEMPIERE.C_PROJECTLINE.M_PRODUCT_CATEGORY_ID](../../../source/tables/adempiere.c_projectline.md) | `latest."m_product_category_id"` |
| `INVOICEDAMT` | `decimal(38,0)` |  | not_null | [ADEMPIERE.C_PROJECTLINE.INVOICEDAMT](../../../source/tables/adempiere.c_projectline.md) | `latest."invoicedamt"` |
| `INVOICEDQTY` | `decimal(38,0)` |  | not_null | [ADEMPIERE.C_PROJECTLINE.INVOICEDQTY](../../../source/tables/adempiere.c_projectline.md) | `latest."invoicedqty"` |
| `COMMITTEDQTY` | `decimal(38,0)` |  |  | [ADEMPIERE.C_PROJECTLINE.COMMITTEDQTY](../../../source/tables/adempiere.c_projectline.md) | `latest."committedqty"` |
| `C_PROJECTISSUE_ID` | `bigint` |  | relationships → ADEMPIERE__C_PROJECTISSUE."C_PROJECTISSUE_ID" | [ADEMPIERE.C_PROJECTLINE.C_PROJECTISSUE_ID](../../../source/tables/adempiere.c_projectline.md) | `latest."c_projectissue_id"` |
| `C_ORDER_ID` | `bigint` |  | relationships → ADEMPIERE__C_ORDER."C_ORDER_ID" | [ADEMPIERE.C_PROJECTLINE.C_ORDER_ID](../../../source/tables/adempiere.c_projectline.md) | `latest."c_order_id"` |
| `C_ORDERPO_ID` | `bigint` |  | relationships → ADEMPIERE__C_ORDER."C_ORDER_ID" | [ADEMPIERE.C_PROJECTLINE.C_ORDERPO_ID](../../../source/tables/adempiere.c_projectline.md) | `latest."c_orderpo_id"` |
| `ISPRINTED` | `boolean` |  | not_null | [ADEMPIERE.C_PROJECTLINE.ISPRINTED](../../../source/tables/adempiere.c_projectline.md) | `CASE latest."isprinted" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `PROCESSED` | `boolean` |  | not_null | [ADEMPIERE.C_PROJECTLINE.PROCESSED](../../../source/tables/adempiere.c_projectline.md) | `CASE latest."processed" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `DOPRICING` | `varchar` |  |  | [ADEMPIERE.C_PROJECTLINE.DOPRICING](../../../source/tables/adempiere.c_projectline.md) | `latest."dopricing"` |
| `C_PROJECTPHASE_ID` | `bigint` |  | relationships → ADEMPIERE__C_PROJECTPHASE."C_PROJECTPHASE_ID" | [ADEMPIERE.C_PROJECTLINE.C_PROJECTPHASE_ID](../../../source/tables/adempiere.c_projectline.md) | `latest."c_projectphase_id"` |
| `C_PROJECTTASK_ID` | `bigint` |  | relationships → ADEMPIERE__C_PROJECTTASK."C_PROJECTTASK_ID" | [ADEMPIERE.C_PROJECTLINE.C_PROJECTTASK_ID](../../../source/tables/adempiere.c_projectline.md) | `latest."c_projecttask_id"` |
| `C_PROJECTLINE_UU` | `varchar` |  |  | [ADEMPIERE.C_PROJECTLINE.C_PROJECTLINE_UU](../../../source/tables/adempiere.c_projectline.md) | `latest."c_projectline_uu"` |
| `M_PRODUCTION_ID` | `bigint` |  | relationships → ADEMPIERE__M_PRODUCTION."M_PRODUCTION_ID" | [ADEMPIERE.C_PROJECTLINE.M_PRODUCTION_ID](../../../source/tables/adempiere.c_projectline.md) | `latest."m_production_id"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `C_PROJECTLINE_ID` | unique | primary-key | the source's primary key | — |
| `C_PROJECTLINE_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `C_PROJECT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `C_PROJECT_ID` | relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID" | foreign-key | foreign key CPROJECT_CPROJECTLINE | — |
| `LINE` | not_null | not-null | the source column is NOT NULL | — |
| `PLANNEDQTY` | not_null | not-null | the source column is NOT NULL | — |
| `PLANNEDPRICE` | not_null | not-null | the source column is NOT NULL | — |
| `PLANNEDAMT` | not_null | not-null | the source column is NOT NULL | — |
| `PLANNEDMARGINAMT` | not_null | not-null | the source column is NOT NULL | — |
| `M_PRODUCT_ID` | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | foreign-key | foreign key MPRODUCT_CPROJECTLINE | — |
| `M_PRODUCT_CATEGORY_ID` | relationships → ADEMPIERE__M_PRODUCT_CATEGORY."M_PRODUCT_CATEGORY_ID" | foreign-key | foreign key MPRODUCTCAT_CPROJECTLINE | — |
| `INVOICEDAMT` | not_null | not-null | the source column is NOT NULL | — |
| `INVOICEDQTY` | not_null | not-null | the source column is NOT NULL | — |
| `C_PROJECTISSUE_ID` | relationships → ADEMPIERE__C_PROJECTISSUE."C_PROJECTISSUE_ID" | foreign-key | foreign key CPROJECTISSUE_CPROJECTLINE | — |
| `C_ORDER_ID` | relationships → ADEMPIERE__C_ORDER."C_ORDER_ID" | foreign-key | foreign key CORDER_CPROJECTLINE | — |
| `C_ORDERPO_ID` | relationships → ADEMPIERE__C_ORDER."C_ORDER_ID" | foreign-key | foreign key CORDERPO_CPROJECTLINE | — |
| `ISPRINTED` | not_null | not-null | the source column is NOT NULL | — |
| `PROCESSED` | not_null | not-null | the source column is NOT NULL | — |
| `C_PROJECTPHASE_ID` | relationships → ADEMPIERE__C_PROJECTPHASE."C_PROJECTPHASE_ID" | foreign-key | foreign key CPROJECTPHASE_CPROJECTLINE | — |
| `C_PROJECTTASK_ID` | relationships → ADEMPIERE__C_PROJECTTASK."C_PROJECTTASK_ID" | foreign-key | foreign key CPROJECTTASK_CPROJECTLINE | — |
| `M_PRODUCTION_ID` | relationships → ADEMPIERE__M_PRODUCTION."M_PRODUCTION_ID" | foreign-key | foreign key MPRODUCTION_CPROJECTLINE | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='C_PROJECTLINE') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'C_PROJECTLINE') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "C_PROJECTLINE_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "C_PROJECTLINE_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "C_PROJECT_ID",
    "LINE",
    "DESCRIPTION",
    "PLANNEDQTY",
    "PLANNEDPRICE",
    "PLANNEDAMT",
    "PLANNEDMARGINAMT",
    "COMMITTEDAMT",
    "M_PRODUCT_ID",
    "M_PRODUCT_CATEGORY_ID",
    "INVOICEDAMT",
    "INVOICEDQTY",
    "COMMITTEDQTY",
    "C_PROJECTISSUE_ID",
    "C_ORDER_ID",
    "C_ORDERPO_ID",
    case "ISPRINTED" when 'Y' then true when 'N' then false end as "ISPRINTED",
    case "PROCESSED" when 'Y' then true when 'N' then false end as "PROCESSED",
    "DOPRICING",
    "C_PROJECTPHASE_ID",
    "C_PROJECTTASK_ID",
    "C_PROJECTLINE_UU",
    "M_PRODUCTION_ID",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
