---
title: "ADEMPIERE__C_COMMISSIONLINE"
order: 601
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.46668b
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__C_COMMISSIONLINE

The silver table `silver_ADEMPIERE.C_COMMISSIONLINE` holds the source table `ADEMPIERE.C_COMMISSIONLINE` cleaned and typed for use: 25 column(s) checked by 25 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.C_COMMISSIONLINE](../../../source/data-model/c/c_commissionline.md) |
| Bronze | `bronze_idem_ADEMPIERE.C_COMMISSIONLINE` |
| Relation | `silver_ADEMPIERE.C_COMMISSIONLINE` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__C_COMMISSIONLINE.sql` |
| Materialized | table |
| Key | C_COMMISSIONLINE_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `C_COMMISSIONLINE_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.C_COMMISSIONLINE.C_COMMISSIONLINE_ID](../../../source/data-model/c/c_commissionline.md) | `latest."c_commissionline_id"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.C_COMMISSIONLINE.AD_CLIENT_ID](../../../source/data-model/c/c_commissionline.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.C_COMMISSIONLINE.AD_ORG_ID](../../../source/data-model/c/c_commissionline.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.C_COMMISSIONLINE.ISACTIVE](../../../source/data-model/c/c_commissionline.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.C_COMMISSIONLINE.CREATED](../../../source/data-model/c/c_commissionline.md) | `latest."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.C_COMMISSIONLINE.CREATEDBY](../../../source/data-model/c/c_commissionline.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.C_COMMISSIONLINE.UPDATED](../../../source/data-model/c/c_commissionline.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.C_COMMISSIONLINE.UPDATEDBY](../../../source/data-model/c/c_commissionline.md) | `latest."updatedby"` |
| `C_COMMISSION_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__C_COMMISSION."C_COMMISSION_ID" | [ADEMPIERE.C_COMMISSIONLINE.C_COMMISSION_ID](../../../source/data-model/c/c_commissionline.md) | `latest."c_commission_id"` |
| `LINE` | `bigint` |  | not_null | [ADEMPIERE.C_COMMISSIONLINE.LINE](../../../source/data-model/c/c_commissionline.md) | `latest."line"` |
| `DESCRIPTION` | `varchar` |  |  | [ADEMPIERE.C_COMMISSIONLINE.DESCRIPTION](../../../source/data-model/c/c_commissionline.md) | `latest."description"` |
| `AMTSUBTRACT` | `decimal(38,0)` |  | not_null | [ADEMPIERE.C_COMMISSIONLINE.AMTSUBTRACT](../../../source/data-model/c/c_commissionline.md) | `latest."amtsubtract"` |
| `AMTMULTIPLIER` | `decimal(38,0)` |  | not_null | [ADEMPIERE.C_COMMISSIONLINE.AMTMULTIPLIER](../../../source/data-model/c/c_commissionline.md) | `latest."amtmultiplier"` |
| `QTYSUBTRACT` | `decimal(38,0)` |  | not_null | [ADEMPIERE.C_COMMISSIONLINE.QTYSUBTRACT](../../../source/data-model/c/c_commissionline.md) | `latest."qtysubtract"` |
| `QTYMULTIPLIER` | `decimal(38,2)` |  | not_null | [ADEMPIERE.C_COMMISSIONLINE.QTYMULTIPLIER](../../../source/data-model/c/c_commissionline.md) | `latest."qtymultiplier"` |
| `ISPOSITIVEONLY` | `boolean` | Only positive amounts are considered | not_null | [ADEMPIERE.C_COMMISSIONLINE.ISPOSITIVEONLY](../../../source/data-model/c/c_commissionline.md) | `CASE latest."ispositiveonly" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `COMMISSIONORDERS` | `boolean` | Commission orders only | not_null | [ADEMPIERE.C_COMMISSIONLINE.COMMISSIONORDERS](../../../source/data-model/c/c_commissionline.md) | `CASE latest."commissionorders" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ORG_ID` | `bigint` |  | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | [ADEMPIERE.C_COMMISSIONLINE.ORG_ID](../../../source/data-model/c/c_commissionline.md) | `latest."org_id"` |
| `M_PRODUCT_CATEGORY_ID` | `bigint` |  | relationships → ADEMPIERE__M_PRODUCT_CATEGORY."M_PRODUCT_CATEGORY_ID" | [ADEMPIERE.C_COMMISSIONLINE.M_PRODUCT_CATEGORY_ID](../../../source/data-model/c/c_commissionline.md) | `latest."m_product_category_id"` |
| `M_PRODUCT_ID` | `bigint` |  | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | [ADEMPIERE.C_COMMISSIONLINE.M_PRODUCT_ID](../../../source/data-model/c/c_commissionline.md) | `latest."m_product_id"` |
| `C_BP_GROUP_ID` | `bigint` |  | relationships → ADEMPIERE__C_BP_GROUP."C_BP_GROUP_ID" | [ADEMPIERE.C_COMMISSIONLINE.C_BP_GROUP_ID](../../../source/data-model/c/c_commissionline.md) | `latest."c_bp_group_id"` |
| `C_BPARTNER_ID` | `bigint` | Customer | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | [ADEMPIERE.C_COMMISSIONLINE.C_BPARTNER_ID](../../../source/data-model/c/c_commissionline.md) | `latest."c_bpartner_id"` |
| `C_SALESREGION_ID` | `bigint` |  | relationships → ADEMPIERE__C_SALESREGION."C_SALESREGION_ID" | [ADEMPIERE.C_COMMISSIONLINE.C_SALESREGION_ID](../../../source/data-model/c/c_commissionline.md) | `latest."c_salesregion_id"` |
| `PAYMENTRULE` | `varchar` |  | accepted values `B` Cash, `D` Direct Debit, `K` Credit Card, `M` Mixed POS Payment, `P` On Credit, `S` Check, `T` Direct Deposit | [ADEMPIERE.C_COMMISSIONLINE.PAYMENTRULE](../../../source/data-model/c/c_commissionline.md) | `latest."paymentrule"` |
| `C_COMMISSIONLINE_UU` | `varchar` |  |  | [ADEMPIERE.C_COMMISSIONLINE.C_COMMISSIONLINE_UU](../../../source/data-model/c/c_commissionline.md) | `latest."c_commissionline_uu"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `C_COMMISSIONLINE_ID` | unique | primary-key | the source's primary key |
| `C_COMMISSIONLINE_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `C_COMMISSION_ID` | not_null | not-null | the source column is NOT NULL |
| `C_COMMISSION_ID` | relationships → ADEMPIERE__C_COMMISSION."C_COMMISSION_ID" | foreign-key | foreign key CCOMMISSION_CCOMMISSIONLINE |
| `LINE` | not_null | not-null | the source column is NOT NULL |
| `AMTSUBTRACT` | not_null | not-null | the source column is NOT NULL |
| `AMTMULTIPLIER` | not_null | not-null | the source column is NOT NULL |
| `QTYSUBTRACT` | not_null | not-null | the source column is NOT NULL |
| `QTYMULTIPLIER` | not_null | not-null | the source column is NOT NULL |
| `ISPOSITIVEONLY` | not_null | not-null | the source column is NOT NULL |
| `COMMISSIONORDERS` | not_null | not-null | the source column is NOT NULL |
| `ORG_ID` | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | foreign-key | foreign key ADORGTRX_CCOMMISSIONLINE |
| `M_PRODUCT_CATEGORY_ID` | relationships → ADEMPIERE__M_PRODUCT_CATEGORY."M_PRODUCT_CATEGORY_ID" | foreign-key | foreign key MPRODUCTCAT_CCOMMISSIONLINE |
| `M_PRODUCT_ID` | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | foreign-key | foreign key MPRODUCT_CCOMMISSIONLINE |
| `C_BP_GROUP_ID` | relationships → ADEMPIERE__C_BP_GROUP."C_BP_GROUP_ID" | foreign-key | foreign key CBPGROUP_COMMISSIONLINE |
| `C_BPARTNER_ID` | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | foreign-key | foreign key CBPARTNER_CCOMMISSIONLINE |
| `C_SALESREGION_ID` | relationships → ADEMPIERE__C_SALESREGION."C_SALESREGION_ID" | foreign-key | foreign key CSALESREGION_CCOMMISSIONLINE |
| `PAYMENTRULE` | accepted values `B` Cash, `D` Direct Debit, `K` Credit Card, `M` Mixed POS Payment, `P` On Credit, `S` Check, `T` Direct Deposit | code-list | the application model's list (code-declared; the dictionary can add values) |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='C_COMMISSIONLINE') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'C_COMMISSIONLINE') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "C_COMMISSIONLINE_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "C_COMMISSIONLINE_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "C_COMMISSION_ID",
    "LINE",
    "DESCRIPTION",
    "AMTSUBTRACT",
    "AMTMULTIPLIER",
    "QTYSUBTRACT",
    "QTYMULTIPLIER",
    case "ISPOSITIVEONLY" when 'Y' then true when 'N' then false end as "ISPOSITIVEONLY",
    case "COMMISSIONORDERS" when 'Y' then true when 'N' then false end as "COMMISSIONORDERS",
    "ORG_ID",
    "M_PRODUCT_CATEGORY_ID",
    "M_PRODUCT_ID",
    "C_BP_GROUP_ID",
    "C_BPARTNER_ID",
    "C_SALESREGION_ID",
    "PAYMENTRULE",
    "C_COMMISSIONLINE_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
