---
title: "ADEMPIERE__PP_ORDER_BOM"
order: 962
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.1e81cb
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__PP_ORDER_BOM

The silver table `silver_ADEMPIERE.PP_ORDER_BOM` holds the source table `ADEMPIERE.PP_ORDER_BOM` cleaned and typed for use: 26 column(s) checked by 22 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.PP_ORDER_BOM](../../../source/data-model/pp/pp_order_bom.md) |
| Bronze | `bronze_idem_ADEMPIERE.PP_ORDER_BOM` |
| Relation | `silver_ADEMPIERE.PP_ORDER_BOM` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__PP_ORDER_BOM.sql` |
| Materialized | table |
| Key | PP_ORDER_BOM_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `NAME` | `varchar` | not_null | [ADEMPIERE.PP_ORDER_BOM.NAME](../../../source/data-model/pp/pp_order_bom.md) | `latest."name"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.PP_ORDER_BOM.AD_ORG_ID](../../../source/data-model/pp/pp_order_bom.md) | `latest."ad_org_id"` |
| `BOMTYPE` | `varchar` | accepted values `A` Current Active, `C` Product Configure, `F` Future, `K` Make-To-Kit, `M` Maintenance, `O` Make-To-Order, `P` Previous, `R` Repair, `S` Previous, Spare | [ADEMPIERE.PP_ORDER_BOM.BOMTYPE](../../../source/data-model/pp/pp_order_bom.md) | `latest."bomtype"` |
| `BOMUSE` | `varchar` | accepted values `A` Master, `E` Engineering, `M` Manufacturing, `P` Planning, `Q` Quality | [ADEMPIERE.PP_ORDER_BOM.BOMUSE](../../../source/data-model/pp/pp_order_bom.md) | `latest."bomuse"` |
| `C_UOM_ID` | `bigint` | not_null, relationships → ADEMPIERE__C_UOM."C_UOM_ID" | [ADEMPIERE.PP_ORDER_BOM.C_UOM_ID](../../../source/data-model/pp/pp_order_bom.md) | `latest."c_uom_id"` |
| `COPYFROM` | `varchar` |  | [ADEMPIERE.PP_ORDER_BOM.COPYFROM](../../../source/data-model/pp/pp_order_bom.md) | `latest."copyfrom"` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.PP_ORDER_BOM.CREATED](../../../source/data-model/pp/pp_order_bom.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.PP_ORDER_BOM.CREATEDBY](../../../source/data-model/pp/pp_order_bom.md) | `latest."createdby"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.PP_ORDER_BOM.DESCRIPTION](../../../source/data-model/pp/pp_order_bom.md) | `latest."description"` |
| `DOCUMENTNO` | `varchar` |  | [ADEMPIERE.PP_ORDER_BOM.DOCUMENTNO](../../../source/data-model/pp/pp_order_bom.md) | `latest."documentno"` |
| `HELP` | `varchar` |  | [ADEMPIERE.PP_ORDER_BOM.HELP](../../../source/data-model/pp/pp_order_bom.md) | `latest."help"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.PP_ORDER_BOM.ISACTIVE](../../../source/data-model/pp/pp_order_bom.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `M_ATTRIBUTESETINSTANCE_ID` | `bigint` | relationships → ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID" | [ADEMPIERE.PP_ORDER_BOM.M_ATTRIBUTESETINSTANCE_ID](../../../source/data-model/pp/pp_order_bom.md) | `latest."m_attributesetinstance_id"` |
| `M_CHANGENOTICE_ID` | `bigint` | relationships → ADEMPIERE__M_CHANGENOTICE."M_CHANGENOTICE_ID" | [ADEMPIERE.PP_ORDER_BOM.M_CHANGENOTICE_ID](../../../source/data-model/pp/pp_order_bom.md) | `latest."m_changenotice_id"` |
| `M_PRODUCT_ID` | `bigint` | not_null, relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | [ADEMPIERE.PP_ORDER_BOM.M_PRODUCT_ID](../../../source/data-model/pp/pp_order_bom.md) | `latest."m_product_id"` |
| `PP_ORDER_BOM_ID` | `bigint` | unique, not_null | [ADEMPIERE.PP_ORDER_BOM.PP_ORDER_BOM_ID](../../../source/data-model/pp/pp_order_bom.md) | `latest."pp_order_bom_id"` |
| `PP_ORDER_ID` | `bigint` | not_null, relationships → ADEMPIERE__PP_ORDER."PP_ORDER_ID" | [ADEMPIERE.PP_ORDER_BOM.PP_ORDER_ID](../../../source/data-model/pp/pp_order_bom.md) | `latest."pp_order_id"` |
| `PROCESSING` | `boolean` |  | [ADEMPIERE.PP_ORDER_BOM.PROCESSING](../../../source/data-model/pp/pp_order_bom.md) | `CASE latest."processing" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `REVISION` | `varchar` |  | [ADEMPIERE.PP_ORDER_BOM.REVISION](../../../source/data-model/pp/pp_order_bom.md) | `latest."revision"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.PP_ORDER_BOM.UPDATED](../../../source/data-model/pp/pp_order_bom.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.PP_ORDER_BOM.UPDATEDBY](../../../source/data-model/pp/pp_order_bom.md) | `latest."updatedby"` |
| `VALIDFROM` | `timestamp(6)` | not_null | [ADEMPIERE.PP_ORDER_BOM.VALIDFROM](../../../source/data-model/pp/pp_order_bom.md) | `latest."validfrom"` |
| `VALIDTO` | `timestamp(6)` |  | [ADEMPIERE.PP_ORDER_BOM.VALIDTO](../../../source/data-model/pp/pp_order_bom.md) | `latest."validto"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.PP_ORDER_BOM.AD_CLIENT_ID](../../../source/data-model/pp/pp_order_bom.md) | `latest."ad_client_id"` |
| `VALUE` | `varchar` | not_null | [ADEMPIERE.PP_ORDER_BOM.VALUE](../../../source/data-model/pp/pp_order_bom.md) | `latest."value"` |
| `PP_ORDER_BOM_UU` | `varchar` |  | [ADEMPIERE.PP_ORDER_BOM.PP_ORDER_BOM_UU](../../../source/data-model/pp/pp_order_bom.md) | `latest."pp_order_bom_uu"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `NAME` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `BOMTYPE` | accepted values `A` Current Active, `C` Product Configure, `F` Future, `K` Make-To-Kit, `M` Maintenance, `O` Make-To-Order, `P` Previous, `R` Repair, `S` Previous, Spare | code-list | the application model's list (code-declared; the dictionary can add values) |
| `BOMUSE` | accepted values `A` Master, `E` Engineering, `M` Manufacturing, `P` Planning, `Q` Quality | code-list | the application model's list (code-declared; the dictionary can add values) |
| `C_UOM_ID` | not_null | not-null | the source column is NOT NULL |
| `C_UOM_ID` | relationships → ADEMPIERE__C_UOM."C_UOM_ID" | foreign-key | foreign key CUOM_PPORDERBOM |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `M_ATTRIBUTESETINSTANCE_ID` | relationships → ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID" | foreign-key | foreign key MATTRIBUTESETINSTANCE_PPORDERB |
| `M_CHANGENOTICE_ID` | relationships → ADEMPIERE__M_CHANGENOTICE."M_CHANGENOTICE_ID" | foreign-key | foreign key MCHANGENOTICE_PPORDERBOM |
| `M_PRODUCT_ID` | not_null | not-null | the source column is NOT NULL |
| `M_PRODUCT_ID` | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | foreign-key | foreign key MPRODUCT_PPORDERBOM |
| `PP_ORDER_BOM_ID` | unique | primary-key | the source's primary key |
| `PP_ORDER_BOM_ID` | not_null | not-null | the source column is NOT NULL |
| `PP_ORDER_ID` | not_null | not-null | the source column is NOT NULL |
| `PP_ORDER_ID` | relationships → ADEMPIERE__PP_ORDER."PP_ORDER_ID" | foreign-key | foreign key PPORDER_PPORDERBOM |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `VALIDFROM` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `VALUE` | not_null | not-null | the source column is NOT NULL |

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
