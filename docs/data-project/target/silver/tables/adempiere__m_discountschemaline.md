---
title: "ADEMPIERE__M_DISCOUNTSCHEMALINE"
order: 832
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.6d1cd8
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__M_DISCOUNTSCHEMALINE

The silver table `silver_ADEMPIERE.M_DISCOUNTSCHEMALINE` holds the source table `ADEMPIERE.M_DISCOUNTSCHEMALINE` cleaned and typed for use: 43 column(s) checked by 43 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.M_DISCOUNTSCHEMALINE](../../../source/data-model/m/m_discountschemaline.md) |
| Bronze | `bronze_idem_ADEMPIERE.M_DISCOUNTSCHEMALINE` |
| Relation | `silver_ADEMPIERE.M_DISCOUNTSCHEMALINE` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__M_DISCOUNTSCHEMALINE.sql` |
| Materialized | table |
| Key | M_DISCOUNTSCHEMALINE_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `M_DISCOUNTSCHEMALINE_ID` | `bigint` | unique, not_null | [ADEMPIERE.M_DISCOUNTSCHEMALINE.M_DISCOUNTSCHEMALINE_ID](../../../source/data-model/m/m_discountschemaline.md) | `latest."m_discountschemaline_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.M_DISCOUNTSCHEMALINE.AD_CLIENT_ID](../../../source/data-model/m/m_discountschemaline.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.M_DISCOUNTSCHEMALINE.AD_ORG_ID](../../../source/data-model/m/m_discountschemaline.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.M_DISCOUNTSCHEMALINE.ISACTIVE](../../../source/data-model/m/m_discountschemaline.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.M_DISCOUNTSCHEMALINE.CREATED](../../../source/data-model/m/m_discountschemaline.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.M_DISCOUNTSCHEMALINE.CREATEDBY](../../../source/data-model/m/m_discountschemaline.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.M_DISCOUNTSCHEMALINE.UPDATED](../../../source/data-model/m/m_discountschemaline.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.M_DISCOUNTSCHEMALINE.UPDATEDBY](../../../source/data-model/m/m_discountschemaline.md) | `latest."updatedby"` |
| `M_DISCOUNTSCHEMA_ID` | `bigint` | not_null, relationships → ADEMPIERE__M_DISCOUNTSCHEMA."M_DISCOUNTSCHEMA_ID" | [ADEMPIERE.M_DISCOUNTSCHEMALINE.M_DISCOUNTSCHEMA_ID](../../../source/data-model/m/m_discountschemaline.md) | `latest."m_discountschema_id"` |
| `SEQNO` | `bigint` | not_null | [ADEMPIERE.M_DISCOUNTSCHEMALINE.SEQNO](../../../source/data-model/m/m_discountschemaline.md) | `latest."seqno"` |
| `M_PRODUCT_CATEGORY_ID` | `bigint` | relationships → ADEMPIERE__M_PRODUCT_CATEGORY."M_PRODUCT_CATEGORY_ID" | [ADEMPIERE.M_DISCOUNTSCHEMALINE.M_PRODUCT_CATEGORY_ID](../../../source/data-model/m/m_discountschemaline.md) | `latest."m_product_category_id"` |
| `C_BPARTNER_ID` | `bigint` | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | [ADEMPIERE.M_DISCOUNTSCHEMALINE.C_BPARTNER_ID](../../../source/data-model/m/m_discountschemaline.md) | `latest."c_bpartner_id"` |
| `M_PRODUCT_ID` | `bigint` | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | [ADEMPIERE.M_DISCOUNTSCHEMALINE.M_PRODUCT_ID](../../../source/data-model/m/m_discountschemaline.md) | `latest."m_product_id"` |
| `CONVERSIONDATE` | `timestamp(6)` | not_null | [ADEMPIERE.M_DISCOUNTSCHEMALINE.CONVERSIONDATE](../../../source/data-model/m/m_discountschemaline.md) | `latest."conversiondate"` |
| `LIST_BASE` | `varchar` | not_null, accepted values `F` Fixed Price, `L` List Price, `P` Product Cost, `S` Standard Price, `X` Limit (PO) Price | [ADEMPIERE.M_DISCOUNTSCHEMALINE.LIST_BASE](../../../source/data-model/m/m_discountschemaline.md) | `latest."list_base"` |
| `LIST_ADDAMT` | `decimal(38,0)` | not_null | [ADEMPIERE.M_DISCOUNTSCHEMALINE.LIST_ADDAMT](../../../source/data-model/m/m_discountschemaline.md) | `latest."list_addamt"` |
| `LIST_DISCOUNT` | `decimal(38,0)` | not_null | [ADEMPIERE.M_DISCOUNTSCHEMALINE.LIST_DISCOUNT](../../../source/data-model/m/m_discountschemaline.md) | `latest."list_discount"` |
| `LIST_ROUNDING` | `varchar` | not_null, accepted values `0` Whole Number .00, `5` Nickel .05, .10, .15, ..., `9` Ending in 9/5, `C` Currency Precision, `D` Dime .10, .20, .30, ..., `N` No Rounding, `Q` Quarter .25 .50 .75, `T` Ten 10.00, 20.00, .., `h` Hundred, `t` Thousand | [ADEMPIERE.M_DISCOUNTSCHEMALINE.LIST_ROUNDING](../../../source/data-model/m/m_discountschemaline.md) | `latest."list_rounding"` |
| `LIST_MINAMT` | `decimal(38,0)` | not_null | [ADEMPIERE.M_DISCOUNTSCHEMALINE.LIST_MINAMT](../../../source/data-model/m/m_discountschemaline.md) | `latest."list_minamt"` |
| `LIST_MAXAMT` | `decimal(38,0)` | not_null | [ADEMPIERE.M_DISCOUNTSCHEMALINE.LIST_MAXAMT](../../../source/data-model/m/m_discountschemaline.md) | `latest."list_maxamt"` |
| `LIST_FIXED` | `decimal(38,0)` |  | [ADEMPIERE.M_DISCOUNTSCHEMALINE.LIST_FIXED](../../../source/data-model/m/m_discountschemaline.md) | `latest."list_fixed"` |
| `STD_BASE` | `varchar` | not_null, accepted values `F` Fixed Price, `L` List Price, `P` Product Cost, `S` Standard Price, `X` Limit (PO) Price | [ADEMPIERE.M_DISCOUNTSCHEMALINE.STD_BASE](../../../source/data-model/m/m_discountschemaline.md) | `latest."std_base"` |
| `STD_ADDAMT` | `decimal(38,0)` | not_null | [ADEMPIERE.M_DISCOUNTSCHEMALINE.STD_ADDAMT](../../../source/data-model/m/m_discountschemaline.md) | `latest."std_addamt"` |
| `STD_DISCOUNT` | `decimal(38,0)` | not_null | [ADEMPIERE.M_DISCOUNTSCHEMALINE.STD_DISCOUNT](../../../source/data-model/m/m_discountschemaline.md) | `latest."std_discount"` |
| `STD_ROUNDING` | `varchar` | not_null, accepted values `0` Whole Number .00, `5` Nickel .05, .10, .15, ..., `9` Ending in 9/5, `C` Currency Precision, `D` Dime .10, .20, .30, ..., `N` No Rounding, `Q` Quarter .25 .50 .75, `T` Ten 10.00, 20.00, .., `h` Hundred, `t` Thousand | [ADEMPIERE.M_DISCOUNTSCHEMALINE.STD_ROUNDING](../../../source/data-model/m/m_discountschemaline.md) | `latest."std_rounding"` |
| `STD_MINAMT` | `decimal(38,0)` | not_null | [ADEMPIERE.M_DISCOUNTSCHEMALINE.STD_MINAMT](../../../source/data-model/m/m_discountschemaline.md) | `latest."std_minamt"` |
| `STD_MAXAMT` | `decimal(38,0)` | not_null | [ADEMPIERE.M_DISCOUNTSCHEMALINE.STD_MAXAMT](../../../source/data-model/m/m_discountschemaline.md) | `latest."std_maxamt"` |
| `STD_FIXED` | `decimal(38,0)` |  | [ADEMPIERE.M_DISCOUNTSCHEMALINE.STD_FIXED](../../../source/data-model/m/m_discountschemaline.md) | `latest."std_fixed"` |
| `LIMIT_BASE` | `varchar` | not_null, accepted values `F` Fixed Price, `L` List Price, `P` Product Cost, `S` Standard Price, `X` Limit (PO) Price | [ADEMPIERE.M_DISCOUNTSCHEMALINE.LIMIT_BASE](../../../source/data-model/m/m_discountschemaline.md) | `latest."limit_base"` |
| `LIMIT_ADDAMT` | `decimal(38,0)` | not_null | [ADEMPIERE.M_DISCOUNTSCHEMALINE.LIMIT_ADDAMT](../../../source/data-model/m/m_discountschemaline.md) | `latest."limit_addamt"` |
| `LIMIT_DISCOUNT` | `decimal(38,0)` | not_null | [ADEMPIERE.M_DISCOUNTSCHEMALINE.LIMIT_DISCOUNT](../../../source/data-model/m/m_discountschemaline.md) | `latest."limit_discount"` |
| `LIMIT_ROUNDING` | `varchar` | not_null, accepted values `0` Whole Number .00, `5` Nickel .05, .10, .15, ..., `9` Ending in 9/5, `C` Currency Precision, `D` Dime .10, .20, .30, ..., `N` No Rounding, `Q` Quarter .25 .50 .75, `T` Ten 10.00, 20.00, .., `h` Hundred, `t` Thousand | [ADEMPIERE.M_DISCOUNTSCHEMALINE.LIMIT_ROUNDING](../../../source/data-model/m/m_discountschemaline.md) | `latest."limit_rounding"` |
| `LIMIT_MINAMT` | `decimal(38,0)` | not_null | [ADEMPIERE.M_DISCOUNTSCHEMALINE.LIMIT_MINAMT](../../../source/data-model/m/m_discountschemaline.md) | `latest."limit_minamt"` |
| `LIMIT_MAXAMT` | `decimal(38,0)` | not_null | [ADEMPIERE.M_DISCOUNTSCHEMALINE.LIMIT_MAXAMT](../../../source/data-model/m/m_discountschemaline.md) | `latest."limit_maxamt"` |
| `LIMIT_FIXED` | `decimal(38,0)` |  | [ADEMPIERE.M_DISCOUNTSCHEMALINE.LIMIT_FIXED](../../../source/data-model/m/m_discountschemaline.md) | `latest."limit_fixed"` |
| `C_CONVERSIONTYPE_ID` | `bigint` | not_null, relationships → ADEMPIERE__C_CONVERSIONTYPE."C_CONVERSIONTYPE_ID" | [ADEMPIERE.M_DISCOUNTSCHEMALINE.C_CONVERSIONTYPE_ID](../../../source/data-model/m/m_discountschemaline.md) | `latest."c_conversiontype_id"` |
| `CLASSIFICATION` | `varchar` |  | [ADEMPIERE.M_DISCOUNTSCHEMALINE.CLASSIFICATION](../../../source/data-model/m/m_discountschemaline.md) | `latest."classification"` |
| `GROUP2` | `varchar` |  | [ADEMPIERE.M_DISCOUNTSCHEMALINE.GROUP2](../../../source/data-model/m/m_discountschemaline.md) | `latest."group2"` |
| `GROUP1` | `varchar` |  | [ADEMPIERE.M_DISCOUNTSCHEMALINE.GROUP1](../../../source/data-model/m/m_discountschemaline.md) | `latest."group1"` |
| `M_DISCOUNTSCHEMALINE_UU` | `varchar` |  | [ADEMPIERE.M_DISCOUNTSCHEMALINE.M_DISCOUNTSCHEMALINE_UU](../../../source/data-model/m/m_discountschemaline.md) | `latest."m_discountschemaline_uu"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.M_DISCOUNTSCHEMALINE.DESCRIPTION](../../../source/data-model/m/m_discountschemaline.md) | `latest."description"` |
| `ISIGNOREISCURRENTVENDOR` | `boolean` | not_null | [ADEMPIERE.M_DISCOUNTSCHEMALINE.ISIGNOREISCURRENTVENDOR](../../../source/data-model/m/m_discountschemaline.md) | `CASE latest."isignoreiscurrentvendor" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `VENDORCATEGORY` | `varchar` |  | [ADEMPIERE.M_DISCOUNTSCHEMALINE.VENDORCATEGORY](../../../source/data-model/m/m_discountschemaline.md) | `latest."vendorcategory"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `M_DISCOUNTSCHEMALINE_ID` | unique | primary-key | the source's primary key |
| `M_DISCOUNTSCHEMALINE_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `M_DISCOUNTSCHEMA_ID` | not_null | not-null | the source column is NOT NULL |
| `M_DISCOUNTSCHEMA_ID` | relationships → ADEMPIERE__M_DISCOUNTSCHEMA."M_DISCOUNTSCHEMA_ID" | foreign-key | foreign key MDISCOUNTSCHEMA_MDSLINE |
| `SEQNO` | not_null | not-null | the source column is NOT NULL |
| `M_PRODUCT_CATEGORY_ID` | relationships → ADEMPIERE__M_PRODUCT_CATEGORY."M_PRODUCT_CATEGORY_ID" | foreign-key | foreign key MPRODCATEGORY_MDISCOUNTSLINE |
| `C_BPARTNER_ID` | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | foreign-key | foreign key CBPARTNER_MDISCOUNTSLINE |
| `M_PRODUCT_ID` | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | foreign-key | foreign key MPRODUCT_MDISCOUNTSLINE |
| `CONVERSIONDATE` | not_null | not-null | the source column is NOT NULL |
| `LIST_BASE` | not_null | not-null | the source column is NOT NULL |
| `LIST_BASE` | accepted values `F` Fixed Price, `L` List Price, `P` Product Cost, `S` Standard Price, `X` Limit (PO) Price | code-list | the application model's list (code-declared; the dictionary can add values) |
| `LIST_ADDAMT` | not_null | not-null | the source column is NOT NULL |
| `LIST_DISCOUNT` | not_null | not-null | the source column is NOT NULL |
| `LIST_ROUNDING` | not_null | not-null | the source column is NOT NULL |
| `LIST_ROUNDING` | accepted values `0` Whole Number .00, `5` Nickel .05, .10, .15, ..., `9` Ending in 9/5, `C` Currency Precision, `D` Dime .10, .20, .30, ..., `N` No Rounding, `Q` Quarter .25 .50 .75, `T` Ten 10.00, 20.00, .., `h` Hundred, `t` Thousand | code-list | the application model's list (code-declared; the dictionary can add values) |
| `LIST_MINAMT` | not_null | not-null | the source column is NOT NULL |
| `LIST_MAXAMT` | not_null | not-null | the source column is NOT NULL |
| `STD_BASE` | not_null | not-null | the source column is NOT NULL |
| `STD_BASE` | accepted values `F` Fixed Price, `L` List Price, `P` Product Cost, `S` Standard Price, `X` Limit (PO) Price | code-list | the application model's list (code-declared; the dictionary can add values) |
| `STD_ADDAMT` | not_null | not-null | the source column is NOT NULL |
| `STD_DISCOUNT` | not_null | not-null | the source column is NOT NULL |
| `STD_ROUNDING` | not_null | not-null | the source column is NOT NULL |
| `STD_ROUNDING` | accepted values `0` Whole Number .00, `5` Nickel .05, .10, .15, ..., `9` Ending in 9/5, `C` Currency Precision, `D` Dime .10, .20, .30, ..., `N` No Rounding, `Q` Quarter .25 .50 .75, `T` Ten 10.00, 20.00, .., `h` Hundred, `t` Thousand | code-list | the application model's list (code-declared; the dictionary can add values) |
| `STD_MINAMT` | not_null | not-null | the source column is NOT NULL |
| `STD_MAXAMT` | not_null | not-null | the source column is NOT NULL |
| `LIMIT_BASE` | not_null | not-null | the source column is NOT NULL |
| `LIMIT_BASE` | accepted values `F` Fixed Price, `L` List Price, `P` Product Cost, `S` Standard Price, `X` Limit (PO) Price | code-list | the application model's list (code-declared; the dictionary can add values) |
| `LIMIT_ADDAMT` | not_null | not-null | the source column is NOT NULL |
| `LIMIT_DISCOUNT` | not_null | not-null | the source column is NOT NULL |
| `LIMIT_ROUNDING` | not_null | not-null | the source column is NOT NULL |
| `LIMIT_ROUNDING` | accepted values `0` Whole Number .00, `5` Nickel .05, .10, .15, ..., `9` Ending in 9/5, `C` Currency Precision, `D` Dime .10, .20, .30, ..., `N` No Rounding, `Q` Quarter .25 .50 .75, `T` Ten 10.00, 20.00, .., `h` Hundred, `t` Thousand | code-list | the application model's list (code-declared; the dictionary can add values) |
| `LIMIT_MINAMT` | not_null | not-null | the source column is NOT NULL |
| `LIMIT_MAXAMT` | not_null | not-null | the source column is NOT NULL |
| `C_CONVERSIONTYPE_ID` | not_null | not-null | the source column is NOT NULL |
| `C_CONVERSIONTYPE_ID` | relationships → ADEMPIERE__C_CONVERSIONTYPE."C_CONVERSIONTYPE_ID" | foreign-key | foreign key CCONVERSIONTYPE_MDISCSCHLINE |
| `ISIGNOREISCURRENTVENDOR` | not_null | not-null | the source column is NOT NULL |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='M_DISCOUNTSCHEMALINE') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'M_DISCOUNTSCHEMALINE') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "M_DISCOUNTSCHEMALINE_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "M_DISCOUNTSCHEMALINE_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "M_DISCOUNTSCHEMA_ID",
    "SEQNO",
    "M_PRODUCT_CATEGORY_ID",
    "C_BPARTNER_ID",
    "M_PRODUCT_ID",
    "CONVERSIONDATE",
    "LIST_BASE",
    "LIST_ADDAMT",
    "LIST_DISCOUNT",
    "LIST_ROUNDING",
    "LIST_MINAMT",
    "LIST_MAXAMT",
    "LIST_FIXED",
    "STD_BASE",
    "STD_ADDAMT",
    "STD_DISCOUNT",
    "STD_ROUNDING",
    "STD_MINAMT",
    "STD_MAXAMT",
    "STD_FIXED",
    "LIMIT_BASE",
    "LIMIT_ADDAMT",
    "LIMIT_DISCOUNT",
    "LIMIT_ROUNDING",
    "LIMIT_MINAMT",
    "LIMIT_MAXAMT",
    "LIMIT_FIXED",
    "C_CONVERSIONTYPE_ID",
    "CLASSIFICATION",
    "GROUP2",
    "GROUP1",
    "M_DISCOUNTSCHEMALINE_UU",
    "DESCRIPTION",
    case "ISIGNOREISCURRENTVENDOR" when 'Y' then true when 'N' then false end as "ISIGNOREISCURRENTVENDOR",
    "VENDORCATEGORY",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
