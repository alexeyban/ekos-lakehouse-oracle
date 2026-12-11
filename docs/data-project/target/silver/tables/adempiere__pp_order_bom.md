---
title: "ADEMPIERE__PP_ORDER_BOM"
order: 962
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.a950ac
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__PP_ORDER_BOM

|  |  |
|---|---|
| Source | [ADEMPIERE.PP_ORDER_BOM](../../../source/tables/adempiere.pp_order_bom.md) |
| Bronze | `bronze_idem_ADEMPIERE.PP_ORDER_BOM` |
| Relation | `silver_ADEMPIERE.PP_ORDER_BOM` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__PP_ORDER_BOM.sql` |
| Materialized | table |
| Key | PP_ORDER_BOM_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `NAME` | `varchar` |  | not_null | [ADEMPIERE.PP_ORDER_BOM.NAME](../../../source/tables/adempiere.pp_order_bom.md) | `latest."name"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.PP_ORDER_BOM.AD_ORG_ID](../../../source/tables/adempiere.pp_order_bom.md) | `latest."ad_org_id"` |
| `BOMTYPE` | `varchar` |  | accepted_values ['A', 'C', 'F', 'K', 'M', 'O', 'P', 'R', 'S'] | [ADEMPIERE.PP_ORDER_BOM.BOMTYPE](../../../source/tables/adempiere.pp_order_bom.md) | `latest."bomtype"` |
| `BOMUSE` | `varchar` |  | accepted_values ['A', 'E', 'M', 'P', 'Q'] | [ADEMPIERE.PP_ORDER_BOM.BOMUSE](../../../source/tables/adempiere.pp_order_bom.md) | `latest."bomuse"` |
| `C_UOM_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__C_UOM."C_UOM_ID" | [ADEMPIERE.PP_ORDER_BOM.C_UOM_ID](../../../source/tables/adempiere.pp_order_bom.md) | `latest."c_uom_id"` |
| `COPYFROM` | `varchar` |  |  | [ADEMPIERE.PP_ORDER_BOM.COPYFROM](../../../source/tables/adempiere.pp_order_bom.md) | `latest."copyfrom"` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.PP_ORDER_BOM.CREATED](../../../source/tables/adempiere.pp_order_bom.md) | `latest."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.PP_ORDER_BOM.CREATEDBY](../../../source/tables/adempiere.pp_order_bom.md) | `latest."createdby"` |
| `DESCRIPTION` | `varchar` |  |  | [ADEMPIERE.PP_ORDER_BOM.DESCRIPTION](../../../source/tables/adempiere.pp_order_bom.md) | `latest."description"` |
| `DOCUMENTNO` | `varchar` |  |  | [ADEMPIERE.PP_ORDER_BOM.DOCUMENTNO](../../../source/tables/adempiere.pp_order_bom.md) | `latest."documentno"` |
| `HELP` | `varchar` |  |  | [ADEMPIERE.PP_ORDER_BOM.HELP](../../../source/tables/adempiere.pp_order_bom.md) | `latest."help"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.PP_ORDER_BOM.ISACTIVE](../../../source/tables/adempiere.pp_order_bom.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `M_ATTRIBUTESETINSTANCE_ID` | `bigint` |  | relationships → ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID" | [ADEMPIERE.PP_ORDER_BOM.M_ATTRIBUTESETINSTANCE_ID](../../../source/tables/adempiere.pp_order_bom.md) | `latest."m_attributesetinstance_id"` |
| `M_CHANGENOTICE_ID` | `bigint` |  | relationships → ADEMPIERE__M_CHANGENOTICE."M_CHANGENOTICE_ID" | [ADEMPIERE.PP_ORDER_BOM.M_CHANGENOTICE_ID](../../../source/tables/adempiere.pp_order_bom.md) | `latest."m_changenotice_id"` |
| `M_PRODUCT_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | [ADEMPIERE.PP_ORDER_BOM.M_PRODUCT_ID](../../../source/tables/adempiere.pp_order_bom.md) | `latest."m_product_id"` |
| `PP_ORDER_BOM_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.PP_ORDER_BOM.PP_ORDER_BOM_ID](../../../source/tables/adempiere.pp_order_bom.md) | `latest."pp_order_bom_id"` |
| `PP_ORDER_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__PP_ORDER."PP_ORDER_ID" | [ADEMPIERE.PP_ORDER_BOM.PP_ORDER_ID](../../../source/tables/adempiere.pp_order_bom.md) | `latest."pp_order_id"` |
| `PROCESSING` | `boolean` |  |  | [ADEMPIERE.PP_ORDER_BOM.PROCESSING](../../../source/tables/adempiere.pp_order_bom.md) | `CASE latest."processing" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `REVISION` | `varchar` |  |  | [ADEMPIERE.PP_ORDER_BOM.REVISION](../../../source/tables/adempiere.pp_order_bom.md) | `latest."revision"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.PP_ORDER_BOM.UPDATED](../../../source/tables/adempiere.pp_order_bom.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.PP_ORDER_BOM.UPDATEDBY](../../../source/tables/adempiere.pp_order_bom.md) | `latest."updatedby"` |
| `VALIDFROM` | `timestamp(6)` |  | not_null | [ADEMPIERE.PP_ORDER_BOM.VALIDFROM](../../../source/tables/adempiere.pp_order_bom.md) | `latest."validfrom"` |
| `VALIDTO` | `timestamp(6)` |  |  | [ADEMPIERE.PP_ORDER_BOM.VALIDTO](../../../source/tables/adempiere.pp_order_bom.md) | `latest."validto"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.PP_ORDER_BOM.AD_CLIENT_ID](../../../source/tables/adempiere.pp_order_bom.md) | `latest."ad_client_id"` |
| `VALUE` | `varchar` |  | not_null | [ADEMPIERE.PP_ORDER_BOM.VALUE](../../../source/tables/adempiere.pp_order_bom.md) | `latest."value"` |
| `PP_ORDER_BOM_UU` | `varchar` |  |  | [ADEMPIERE.PP_ORDER_BOM.PP_ORDER_BOM_UU](../../../source/tables/adempiere.pp_order_bom.md) | `latest."pp_order_bom_uu"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `NAME` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `BOMTYPE` | accepted_values ['A', 'C', 'F', 'K', 'M', 'O', 'P', 'R', 'S'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `BOMUSE` | accepted_values ['A', 'E', 'M', 'P', 'Q'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `C_UOM_ID` | not_null | not-null | the source column is NOT NULL | — |
| `C_UOM_ID` | relationships → ADEMPIERE__C_UOM."C_UOM_ID" | foreign-key | foreign key CUOM_PPORDERBOM | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `M_ATTRIBUTESETINSTANCE_ID` | relationships → ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID" | foreign-key | foreign key MATTRIBUTESETINSTANCE_PPORDERB | — |
| `M_CHANGENOTICE_ID` | relationships → ADEMPIERE__M_CHANGENOTICE."M_CHANGENOTICE_ID" | foreign-key | foreign key MCHANGENOTICE_PPORDERBOM | — |
| `M_PRODUCT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `M_PRODUCT_ID` | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | foreign-key | foreign key MPRODUCT_PPORDERBOM | — |
| `PP_ORDER_BOM_ID` | unique | primary-key | the source's primary key | — |
| `PP_ORDER_BOM_ID` | not_null | not-null | the source column is NOT NULL | — |
| `PP_ORDER_ID` | not_null | not-null | the source column is NOT NULL | — |
| `PP_ORDER_ID` | relationships → ADEMPIERE__PP_ORDER."PP_ORDER_ID" | foreign-key | foreign key PPORDER_PPORDERBOM | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `VALIDFROM` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `VALUE` | not_null | not-null | the source column is NOT NULL | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='PP_ORDER_BOM') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'PP_ORDER_BOM') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "PP_ORDER_BOM_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "NAME",
    "AD_ORG_ID",
    "BOMTYPE",
    "BOMUSE",
    "C_UOM_ID",
    "COPYFROM",
    "CREATED",
    "CREATEDBY",
    "DESCRIPTION",
    "DOCUMENTNO",
    "HELP",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "M_ATTRIBUTESETINSTANCE_ID",
    "M_CHANGENOTICE_ID",
    "M_PRODUCT_ID",
    "PP_ORDER_BOM_ID",
    "PP_ORDER_ID",
    case "PROCESSING" when 'Y' then true when 'N' then false end as "PROCESSING",
    "REVISION",
    "UPDATED",
    "UPDATEDBY",
    "VALIDFROM",
    "VALIDTO",
    "AD_CLIENT_ID",
    "VALUE",
    "PP_ORDER_BOM_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
