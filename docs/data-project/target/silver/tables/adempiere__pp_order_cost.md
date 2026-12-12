---
title: "ADEMPIERE__PP_ORDER_COST"
order: 966
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.7e0e8b
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__PP_ORDER_COST

The silver table `silver_ADEMPIERE.PP_ORDER_COST` holds the source table `ADEMPIERE.PP_ORDER_COST` cleaned and typed for use: 24 column(s) checked by 21 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.PP_ORDER_COST](../../../source/data-model/pp/pp_order_cost.md) |
| Bronze | `bronze_idem_ADEMPIERE.PP_ORDER_COST` |
| Relation | `silver_ADEMPIERE.PP_ORDER_COST` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__PP_ORDER_COST.sql` |
| Materialized | table |
| Key | PP_ORDER_COST_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.PP_ORDER_COST.AD_CLIENT_ID](../../../source/data-model/pp/pp_order_cost.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.PP_ORDER_COST.AD_ORG_ID](../../../source/data-model/pp/pp_order_cost.md) | `latest."ad_org_id"` |
| `AD_WORKFLOW_ID` | `bigint` | relationships → ADEMPIERE__AD_WORKFLOW."AD_WORKFLOW_ID" | [ADEMPIERE.PP_ORDER_COST.AD_WORKFLOW_ID](../../../source/data-model/pp/pp_order_cost.md) | `latest."ad_workflow_id"` |
| `C_ACCTSCHEMA_ID` | `bigint` | not_null, relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID" | [ADEMPIERE.PP_ORDER_COST.C_ACCTSCHEMA_ID](../../../source/data-model/pp/pp_order_cost.md) | `latest."c_acctschema_id"` |
| `COSTINGMETHOD` | `varchar` | accepted values `A` Average PO, `F` Fifo, `I` Average Invoice, `L` Lifo, `S` Standard Costing, `U` User Defined, `i` Last Invoice, `p` Last PO Price, `x` _ | [ADEMPIERE.PP_ORDER_COST.COSTINGMETHOD](../../../source/data-model/pp/pp_order_cost.md) | `latest."costingmethod"` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.PP_ORDER_COST.CREATED](../../../source/data-model/pp/pp_order_cost.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.PP_ORDER_COST.CREATEDBY](../../../source/data-model/pp/pp_order_cost.md) | `latest."createdby"` |
| `CUMULATEDAMT` | `decimal(38,10)` |  | [ADEMPIERE.PP_ORDER_COST.CUMULATEDAMT](../../../source/data-model/pp/pp_order_cost.md) | `latest."cumulatedamt"` |
| `CUMULATEDAMTPOST` | `decimal(38,10)` |  | [ADEMPIERE.PP_ORDER_COST.CUMULATEDAMTPOST](../../../source/data-model/pp/pp_order_cost.md) | `latest."cumulatedamtpost"` |
| `CUMULATEDQTY` | `decimal(38,10)` |  | [ADEMPIERE.PP_ORDER_COST.CUMULATEDQTY](../../../source/data-model/pp/pp_order_cost.md) | `latest."cumulatedqty"` |
| `CUMULATEDQTYPOST` | `decimal(38,10)` |  | [ADEMPIERE.PP_ORDER_COST.CUMULATEDQTYPOST](../../../source/data-model/pp/pp_order_cost.md) | `latest."cumulatedqtypost"` |
| `CURRENTCOSTPRICE` | `decimal(38,10)` |  | [ADEMPIERE.PP_ORDER_COST.CURRENTCOSTPRICE](../../../source/data-model/pp/pp_order_cost.md) | `latest."currentcostprice"` |
| `CURRENTCOSTPRICELL` | `decimal(38,10)` |  | [ADEMPIERE.PP_ORDER_COST.CURRENTCOSTPRICELL](../../../source/data-model/pp/pp_order_cost.md) | `latest."currentcostpricell"` |
| `CURRENTQTY` | `decimal(38,10)` |  | [ADEMPIERE.PP_ORDER_COST.CURRENTQTY](../../../source/data-model/pp/pp_order_cost.md) | `latest."currentqty"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.PP_ORDER_COST.ISACTIVE](../../../source/data-model/pp/pp_order_cost.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `M_ATTRIBUTESETINSTANCE_ID` | `bigint` | relationships → ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID" | [ADEMPIERE.PP_ORDER_COST.M_ATTRIBUTESETINSTANCE_ID](../../../source/data-model/pp/pp_order_cost.md) | `latest."m_attributesetinstance_id"` |
| `M_COSTELEMENT_ID` | `bigint` | relationships → ADEMPIERE__M_COSTELEMENT."M_COSTELEMENT_ID" | [ADEMPIERE.PP_ORDER_COST.M_COSTELEMENT_ID](../../../source/data-model/pp/pp_order_cost.md) | `latest."m_costelement_id"` |
| `M_COSTTYPE_ID` | `bigint` | not_null, relationships → ADEMPIERE__M_COSTTYPE."M_COSTTYPE_ID" | [ADEMPIERE.PP_ORDER_COST.M_COSTTYPE_ID](../../../source/data-model/pp/pp_order_cost.md) | `latest."m_costtype_id"` |
| `M_PRODUCT_ID` | `bigint` | not_null, relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | [ADEMPIERE.PP_ORDER_COST.M_PRODUCT_ID](../../../source/data-model/pp/pp_order_cost.md) | `latest."m_product_id"` |
| `PP_ORDER_COST_ID` | `bigint` | unique, not_null | [ADEMPIERE.PP_ORDER_COST.PP_ORDER_COST_ID](../../../source/data-model/pp/pp_order_cost.md) | `latest."pp_order_cost_id"` |
| `PP_ORDER_ID` | `bigint` | not_null, relationships → ADEMPIERE__PP_ORDER."PP_ORDER_ID" | [ADEMPIERE.PP_ORDER_COST.PP_ORDER_ID](../../../source/data-model/pp/pp_order_cost.md) | `latest."pp_order_id"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.PP_ORDER_COST.UPDATED](../../../source/data-model/pp/pp_order_cost.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.PP_ORDER_COST.UPDATEDBY](../../../source/data-model/pp/pp_order_cost.md) | `latest."updatedby"` |
| `PP_ORDER_COST_UU` | `varchar` |  | [ADEMPIERE.PP_ORDER_COST.PP_ORDER_COST_UU](../../../source/data-model/pp/pp_order_cost.md) | `latest."pp_order_cost_uu"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_WORKFLOW_ID` | relationships → ADEMPIERE__AD_WORKFLOW."AD_WORKFLOW_ID" | foreign-key | foreign key ADWORKFLOW_PPORDERCOST |
| `C_ACCTSCHEMA_ID` | not_null | not-null | the source column is NOT NULL |
| `C_ACCTSCHEMA_ID` | relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID" | foreign-key | foreign key CACCTSCHEMA_PPORDERCOST |
| `COSTINGMETHOD` | accepted values `A` Average PO, `F` Fifo, `I` Average Invoice, `L` Lifo, `S` Standard Costing, `U` User Defined, `i` Last Invoice, `p` Last PO Price, `x` _ | code-list | the application model's list (code-declared; the dictionary can add values) |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `M_ATTRIBUTESETINSTANCE_ID` | relationships → ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID" | foreign-key | foreign key MATTRIBUTESETINSTANCE_PPORDERC |
| `M_COSTELEMENT_ID` | relationships → ADEMPIERE__M_COSTELEMENT."M_COSTELEMENT_ID" | foreign-key | foreign key MCOSTELEMENT_PPORDERCOST |
| `M_COSTTYPE_ID` | not_null | not-null | the source column is NOT NULL |
| `M_COSTTYPE_ID` | relationships → ADEMPIERE__M_COSTTYPE."M_COSTTYPE_ID" | foreign-key | foreign key MCOSTTYPE_PPORDERCOST |
| `M_PRODUCT_ID` | not_null | not-null | the source column is NOT NULL |
| `M_PRODUCT_ID` | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | foreign-key | foreign key MPRODUCT_PPORDERCOST |
| `PP_ORDER_COST_ID` | unique | primary-key | the source's primary key |
| `PP_ORDER_COST_ID` | not_null | not-null | the source column is NOT NULL |
| `PP_ORDER_ID` | not_null | not-null | the source column is NOT NULL |
| `PP_ORDER_ID` | relationships → ADEMPIERE__PP_ORDER."PP_ORDER_ID" | foreign-key | foreign key PPORDER_PPORDERCOST |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='PP_ORDER_COST') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'PP_ORDER_COST') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "PP_ORDER_COST_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    "AD_WORKFLOW_ID",
    "C_ACCTSCHEMA_ID",
    "COSTINGMETHOD",
    "CREATED",
    "CREATEDBY",
    "CUMULATEDAMT",
    "CUMULATEDAMTPOST",
    "CUMULATEDQTY",
    "CUMULATEDQTYPOST",
    "CURRENTCOSTPRICE",
    "CURRENTCOSTPRICELL",
    "CURRENTQTY",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "M_ATTRIBUTESETINSTANCE_ID",
    "M_COSTELEMENT_ID",
    "M_COSTTYPE_ID",
    "M_PRODUCT_ID",
    "PP_ORDER_COST_ID",
    "PP_ORDER_ID",
    "UPDATED",
    "UPDATEDBY",
    "PP_ORDER_COST_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
