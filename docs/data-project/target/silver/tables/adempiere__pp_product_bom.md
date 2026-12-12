---
title: "ADEMPIERE__PP_PRODUCT_BOM"
order: 974
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.4cb622
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__PP_PRODUCT_BOM

The silver table `silver_ADEMPIERE.PP_PRODUCT_BOM` holds the source table `ADEMPIERE.PP_PRODUCT_BOM` cleaned and typed for use: 25 column(s) checked by 18 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.PP_PRODUCT_BOM](../../../source/data-model/pp/pp_product_bom.md) |
| Bronze | `bronze_idem_ADEMPIERE.PP_PRODUCT_BOM` |
| Relation | `silver_ADEMPIERE.PP_PRODUCT_BOM` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__PP_PRODUCT_BOM.sql` |
| Materialized | table |
| Key | PP_PRODUCT_BOM_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `VALUE` | `varchar` | not_null | [ADEMPIERE.PP_PRODUCT_BOM.VALUE](../../../source/data-model/pp/pp_product_bom.md) | `latest."value"` |
| `NAME` | `varchar` | not_null | [ADEMPIERE.PP_PRODUCT_BOM.NAME](../../../source/data-model/pp/pp_product_bom.md) | `latest."name"` |
| `DOCUMENTNO` | `varchar` |  | [ADEMPIERE.PP_PRODUCT_BOM.DOCUMENTNO](../../../source/data-model/pp/pp_product_bom.md) | `latest."documentno"` |
| `REVISION` | `varchar` |  | [ADEMPIERE.PP_PRODUCT_BOM.REVISION](../../../source/data-model/pp/pp_product_bom.md) | `latest."revision"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.PP_PRODUCT_BOM.DESCRIPTION](../../../source/data-model/pp/pp_product_bom.md) | `latest."description"` |
| `COPYFROM` | `varchar` |  | [ADEMPIERE.PP_PRODUCT_BOM.COPYFROM](../../../source/data-model/pp/pp_product_bom.md) | `latest."copyfrom"` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.PP_PRODUCT_BOM.CREATED](../../../source/data-model/pp/pp_product_bom.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.PP_PRODUCT_BOM.CREATEDBY](../../../source/data-model/pp/pp_product_bom.md) | `latest."createdby"` |
| `HELP` | `varchar` |  | [ADEMPIERE.PP_PRODUCT_BOM.HELP](../../../source/data-model/pp/pp_product_bom.md) | `latest."help"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.PP_PRODUCT_BOM.ISACTIVE](../../../source/data-model/pp/pp_product_bom.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.PP_PRODUCT_BOM.AD_CLIENT_ID](../../../source/data-model/pp/pp_product_bom.md) | `latest."ad_client_id"` |
| `M_CHANGENOTICE_ID` | `bigint` | relationships → ADEMPIERE__M_CHANGENOTICE."M_CHANGENOTICE_ID" | [ADEMPIERE.PP_PRODUCT_BOM.M_CHANGENOTICE_ID](../../../source/data-model/pp/pp_product_bom.md) | `latest."m_changenotice_id"` |
| `M_PRODUCT_ID` | `bigint` | not_null, relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | [ADEMPIERE.PP_PRODUCT_BOM.M_PRODUCT_ID](../../../source/data-model/pp/pp_product_bom.md) | `latest."m_product_id"` |
| `PP_PRODUCT_BOM_ID` | `bigint` | unique, not_null | [ADEMPIERE.PP_PRODUCT_BOM.PP_PRODUCT_BOM_ID](../../../source/data-model/pp/pp_product_bom.md) | `latest."pp_product_bom_id"` |
| `PROCESSING` | `boolean` |  | [ADEMPIERE.PP_PRODUCT_BOM.PROCESSING](../../../source/data-model/pp/pp_product_bom.md) | `CASE latest."processing" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.PP_PRODUCT_BOM.UPDATED](../../../source/data-model/pp/pp_product_bom.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.PP_PRODUCT_BOM.UPDATEDBY](../../../source/data-model/pp/pp_product_bom.md) | `latest."updatedby"` |
| `VALIDFROM` | `timestamp(6)` |  | [ADEMPIERE.PP_PRODUCT_BOM.VALIDFROM](../../../source/data-model/pp/pp_product_bom.md) | `latest."validfrom"` |
| `VALIDTO` | `timestamp(6)` |  | [ADEMPIERE.PP_PRODUCT_BOM.VALIDTO](../../../source/data-model/pp/pp_product_bom.md) | `latest."validto"` |
| `M_ATTRIBUTESETINSTANCE_ID` | `bigint` | relationships → ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID" | [ADEMPIERE.PP_PRODUCT_BOM.M_ATTRIBUTESETINSTANCE_ID](../../../source/data-model/pp/pp_product_bom.md) | `latest."m_attributesetinstance_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.PP_PRODUCT_BOM.AD_ORG_ID](../../../source/data-model/pp/pp_product_bom.md) | `latest."ad_org_id"` |
| `BOMTYPE` | `varchar` | accepted values `A` Current Active, `C` Product Configure, `F` Future, `K` Make-To-Kit, `M` Maintenance, `O` Make-To-Order, `P` Previous, `R` Repair, `S` Previous, Spare | [ADEMPIERE.PP_PRODUCT_BOM.BOMTYPE](../../../source/data-model/pp/pp_product_bom.md) | `latest."bomtype"` |
| `BOMUSE` | `varchar` | accepted values `A` Master, `E` Engineering, `M` Manufacturing, `P` Planning, `Q` Quality | [ADEMPIERE.PP_PRODUCT_BOM.BOMUSE](../../../source/data-model/pp/pp_product_bom.md) | `latest."bomuse"` |
| `C_UOM_ID` | `bigint` | relationships → ADEMPIERE__C_UOM."C_UOM_ID" | [ADEMPIERE.PP_PRODUCT_BOM.C_UOM_ID](../../../source/data-model/pp/pp_product_bom.md) | `latest."c_uom_id"` |
| `PP_PRODUCT_BOM_UU` | `varchar` |  | [ADEMPIERE.PP_PRODUCT_BOM.PP_PRODUCT_BOM_UU](../../../source/data-model/pp/pp_product_bom.md) | `latest."pp_product_bom_uu"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `VALUE` | not_null | not-null | the source column is NOT NULL |
| `NAME` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `M_CHANGENOTICE_ID` | relationships → ADEMPIERE__M_CHANGENOTICE."M_CHANGENOTICE_ID" | foreign-key | foreign key MCHANGENOTICE_PPPRODUCTBOM |
| `M_PRODUCT_ID` | not_null | not-null | the source column is NOT NULL |
| `M_PRODUCT_ID` | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | foreign-key | foreign key MPRODUCT_PPPRODUCTBOM |
| `PP_PRODUCT_BOM_ID` | unique | primary-key | the source's primary key |
| `PP_PRODUCT_BOM_ID` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `M_ATTRIBUTESETINSTANCE_ID` | relationships → ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID" | foreign-key | foreign key MATTRIBUTESETINSTANCE_PPPRODUC |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `BOMTYPE` | accepted values `A` Current Active, `C` Product Configure, `F` Future, `K` Make-To-Kit, `M` Maintenance, `O` Make-To-Order, `P` Previous, `R` Repair, `S` Previous, Spare | code-list | the application model's list (code-declared; the dictionary can add values) |
| `BOMUSE` | accepted values `A` Master, `E` Engineering, `M` Manufacturing, `P` Planning, `Q` Quality | code-list | the application model's list (code-declared; the dictionary can add values) |
| `C_UOM_ID` | relationships → ADEMPIERE__C_UOM."C_UOM_ID" | foreign-key | foreign key CUOM_PPPRODUCTBOM |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='PP_PRODUCT_BOM') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'PP_PRODUCT_BOM') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "PP_PRODUCT_BOM_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "VALUE",
    "NAME",
    "DOCUMENTNO",
    "REVISION",
    "DESCRIPTION",
    "COPYFROM",
    "CREATED",
    "CREATEDBY",
    "HELP",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "AD_CLIENT_ID",
    "M_CHANGENOTICE_ID",
    "M_PRODUCT_ID",
    "PP_PRODUCT_BOM_ID",
    case "PROCESSING" when 'Y' then true when 'N' then false end as "PROCESSING",
    "UPDATED",
    "UPDATEDBY",
    "VALIDFROM",
    "VALIDTO",
    "M_ATTRIBUTESETINSTANCE_ID",
    "AD_ORG_ID",
    "BOMTYPE",
    "BOMUSE",
    "C_UOM_ID",
    "PP_PRODUCT_BOM_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
