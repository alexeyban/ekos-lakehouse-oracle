---
title: "ADEMPIERE__PP_ORDER"
order: 961
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.09a078
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__PP_ORDER

The silver table `silver_ADEMPIERE.PP_ORDER` holds the source table `ADEMPIERE.PP_ORDER` cleaned and typed for use: 66 column(s) checked by 54 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.PP_ORDER](../../../source/data-model/pp/pp_order.md) |
| Bronze | `bronze_idem_ADEMPIERE.PP_ORDER` |
| Relation | `silver_ADEMPIERE.PP_ORDER` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__PP_ORDER.sql` |
| Materialized | table |
| Key | PP_ORDER_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `DOCUMENTNO` | `varchar` | not_null | [ADEMPIERE.PP_ORDER.DOCUMENTNO](../../../source/data-model/pp/pp_order.md) | `latest."documentno"` |
| `S_RESOURCE_ID` | `bigint` | not_null, relationships → ADEMPIERE__S_RESOURCE."S_RESOURCE_ID" | [ADEMPIERE.PP_ORDER.S_RESOURCE_ID](../../../source/data-model/pp/pp_order.md) | `latest."s_resource_id"` |
| `M_PRODUCT_ID` | `bigint` | not_null, relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | [ADEMPIERE.PP_ORDER.M_PRODUCT_ID](../../../source/data-model/pp/pp_order.md) | `latest."m_product_id"` |
| `M_WAREHOUSE_ID` | `bigint` | not_null, relationships → ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID" | [ADEMPIERE.PP_ORDER.M_WAREHOUSE_ID](../../../source/data-model/pp/pp_order.md) | `latest."m_warehouse_id"` |
| `ASSAY` | `decimal(38,0)` |  | [ADEMPIERE.PP_ORDER.ASSAY](../../../source/data-model/pp/pp_order.md) | `latest."assay"` |
| `C_ACTIVITY_ID` | `bigint` | relationships → ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID" | [ADEMPIERE.PP_ORDER.C_ACTIVITY_ID](../../../source/data-model/pp/pp_order.md) | `latest."c_activity_id"` |
| `C_CAMPAIGN_ID` | `bigint` | relationships → ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID" | [ADEMPIERE.PP_ORDER.C_CAMPAIGN_ID](../../../source/data-model/pp/pp_order.md) | `latest."c_campaign_id"` |
| `C_DOCTYPETARGET_ID` | `bigint` | not_null, relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID" | [ADEMPIERE.PP_ORDER.C_DOCTYPETARGET_ID](../../../source/data-model/pp/pp_order.md) | `latest."c_doctypetarget_id"` |
| `C_DOCTYPE_ID` | `bigint` | relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID" | [ADEMPIERE.PP_ORDER.C_DOCTYPE_ID](../../../source/data-model/pp/pp_order.md) | `latest."c_doctype_id"` |
| `C_ORDERLINE_ID` | `bigint` | relationships → ADEMPIERE__C_ORDERLINE."C_ORDERLINE_ID" | [ADEMPIERE.PP_ORDER.C_ORDERLINE_ID](../../../source/data-model/pp/pp_order.md) | `latest."c_orderline_id"` |
| `C_PROJECT_ID` | `bigint` | relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID" | [ADEMPIERE.PP_ORDER.C_PROJECT_ID](../../../source/data-model/pp/pp_order.md) | `latest."c_project_id"` |
| `C_UOM_ID` | `bigint` | not_null, relationships → ADEMPIERE__C_UOM."C_UOM_ID" | [ADEMPIERE.PP_ORDER.C_UOM_ID](../../../source/data-model/pp/pp_order.md) | `latest."c_uom_id"` |
| `COPYFROM` | `varchar` |  | [ADEMPIERE.PP_ORDER.COPYFROM](../../../source/data-model/pp/pp_order.md) | `latest."copyfrom"` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.PP_ORDER.CREATED](../../../source/data-model/pp/pp_order.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.PP_ORDER.CREATEDBY](../../../source/data-model/pp/pp_order.md) | `latest."createdby"` |
| `DATECONFIRM` | `timestamp(6)` |  | [ADEMPIERE.PP_ORDER.DATECONFIRM](../../../source/data-model/pp/pp_order.md) | `latest."dateconfirm"` |
| `DATEDELIVERED` | `timestamp(6)` |  | [ADEMPIERE.PP_ORDER.DATEDELIVERED](../../../source/data-model/pp/pp_order.md) | `latest."datedelivered"` |
| `DATEFINISH` | `timestamp(6)` |  | [ADEMPIERE.PP_ORDER.DATEFINISH](../../../source/data-model/pp/pp_order.md) | `latest."datefinish"` |
| `DATEFINISHSCHEDULE` | `timestamp(6)` |  | [ADEMPIERE.PP_ORDER.DATEFINISHSCHEDULE](../../../source/data-model/pp/pp_order.md) | `latest."datefinishschedule"` |
| `DATEORDERED` | `timestamp(6)` | not_null | [ADEMPIERE.PP_ORDER.DATEORDERED](../../../source/data-model/pp/pp_order.md) | `latest."dateordered"` |
| `DATEPROMISED` | `timestamp(6)` | not_null | [ADEMPIERE.PP_ORDER.DATEPROMISED](../../../source/data-model/pp/pp_order.md) | `latest."datepromised"` |
| `DATESTART` | `timestamp(6)` |  | [ADEMPIERE.PP_ORDER.DATESTART](../../../source/data-model/pp/pp_order.md) | `latest."datestart"` |
| `DATESTARTSCHEDULE` | `timestamp(6)` | not_null | [ADEMPIERE.PP_ORDER.DATESTARTSCHEDULE](../../../source/data-model/pp/pp_order.md) | `latest."datestartschedule"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.PP_ORDER.DESCRIPTION](../../../source/data-model/pp/pp_order.md) | `latest."description"` |
| `DOCACTION` | `varchar` | not_null, accepted values `--` &lt;None&gt;, `AP` Approve, `CL` Close, `CO` Complete, `IN` Invalidate, `PO` Post, `PR` Prepare, `RA` Reverse - Accrual, `RC` Reverse - Correct, `RE` Re-activate, `RJ` Reject, `VO` Void, `WC` Wait Complete, `XL` Unlock | [ADEMPIERE.PP_ORDER.DOCACTION](../../../source/data-model/pp/pp_order.md) | `latest."docaction"` |
| `DOCSTATUS` | `varchar` | not_null, accepted values `??` Unknown, `AP` Approved, `CL` Closed, `CO` Completed, `DR` Drafted, `IN` Invalid, `IP` In Progress, `NA` Not Approved, `RE` Reversed, `VO` Voided, `WC` Waiting Confirmation, `WP` Waiting Payment | [ADEMPIERE.PP_ORDER.DOCSTATUS](../../../source/data-model/pp/pp_order.md) | `latest."docstatus"` |
| `FLOATAFTER` | `decimal(38,10)` |  | [ADEMPIERE.PP_ORDER.FLOATAFTER](../../../source/data-model/pp/pp_order.md) | `latest."floatafter"` |
| `FLOATBEFORED` | `decimal(38,10)` |  | [ADEMPIERE.PP_ORDER.FLOATBEFORED](../../../source/data-model/pp/pp_order.md) | `latest."floatbefored"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.PP_ORDER.ISACTIVE](../../../source/data-model/pp/pp_order.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISAPPROVED` | `boolean` | not_null | [ADEMPIERE.PP_ORDER.ISAPPROVED](../../../source/data-model/pp/pp_order.md) | `CASE latest."isapproved" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISPRINTED` | `boolean` | not_null | [ADEMPIERE.PP_ORDER.ISPRINTED](../../../source/data-model/pp/pp_order.md) | `CASE latest."isprinted" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISQTYPERCENTAGE` | `boolean` |  | [ADEMPIERE.PP_ORDER.ISQTYPERCENTAGE](../../../source/data-model/pp/pp_order.md) | `CASE latest."isqtypercentage" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISSOTRX` | `boolean` | not_null | [ADEMPIERE.PP_ORDER.ISSOTRX](../../../source/data-model/pp/pp_order.md) | `CASE latest."issotrx" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISSELECTED` | `boolean` | not_null | [ADEMPIERE.PP_ORDER.ISSELECTED](../../../source/data-model/pp/pp_order.md) | `CASE latest."isselected" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `LINE` | `bigint` | not_null | [ADEMPIERE.PP_ORDER.LINE](../../../source/data-model/pp/pp_order.md) | `latest."line"` |
| `LOT` | `varchar` |  | [ADEMPIERE.PP_ORDER.LOT](../../../source/data-model/pp/pp_order.md) | `latest."lot"` |
| `M_ATTRIBUTESETINSTANCE_ID` | `bigint` | relationships → ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID" | [ADEMPIERE.PP_ORDER.M_ATTRIBUTESETINSTANCE_ID](../../../source/data-model/pp/pp_order.md) | `latest."m_attributesetinstance_id"` |
| `ORDERTYPE` | `varchar` |  | [ADEMPIERE.PP_ORDER.ORDERTYPE](../../../source/data-model/pp/pp_order.md) | `latest."ordertype"` |
| `PP_ORDER_ID` | `bigint` | unique, not_null | [ADEMPIERE.PP_ORDER.PP_ORDER_ID](../../../source/data-model/pp/pp_order.md) | `latest."pp_order_id"` |
| `PP_PRODUCT_BOM_ID` | `bigint` | not_null, relationships → ADEMPIERE__PP_PRODUCT_BOM."PP_PRODUCT_BOM_ID" | [ADEMPIERE.PP_ORDER.PP_PRODUCT_BOM_ID](../../../source/data-model/pp/pp_order.md) | `latest."pp_product_bom_id"` |
| `PLANNER_ID` | `bigint` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | [ADEMPIERE.PP_ORDER.PLANNER_ID](../../../source/data-model/pp/pp_order.md) | `latest."planner_id"` |
| `POSTED` | `boolean` |  | [ADEMPIERE.PP_ORDER.POSTED](../../../source/data-model/pp/pp_order.md) | `CASE latest."posted" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `PRIORITYRULE` | `varchar` | not_null, accepted values `1` Urgent, `3` High, `5` Medium, `7` Low, `9` Minor | [ADEMPIERE.PP_ORDER.PRIORITYRULE](../../../source/data-model/pp/pp_order.md) | `latest."priorityrule"` |
| `PROCESSED` | `boolean` | not_null | [ADEMPIERE.PP_ORDER.PROCESSED](../../../source/data-model/pp/pp_order.md) | `CASE latest."processed" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `PROCESSING` | `boolean` |  | [ADEMPIERE.PP_ORDER.PROCESSING](../../../source/data-model/pp/pp_order.md) | `CASE latest."processing" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `QTYBATCHSIZE` | `decimal(38,0)` |  | [ADEMPIERE.PP_ORDER.QTYBATCHSIZE](../../../source/data-model/pp/pp_order.md) | `latest."qtybatchsize"` |
| `QTYBATCHS` | `decimal(38,0)` |  | [ADEMPIERE.PP_ORDER.QTYBATCHS](../../../source/data-model/pp/pp_order.md) | `latest."qtybatchs"` |
| `QTYDELIVERED` | `decimal(38,0)` | not_null | [ADEMPIERE.PP_ORDER.QTYDELIVERED](../../../source/data-model/pp/pp_order.md) | `latest."qtydelivered"` |
| `QTYENTERED` | `decimal(38,0)` |  | [ADEMPIERE.PP_ORDER.QTYENTERED](../../../source/data-model/pp/pp_order.md) | `latest."qtyentered"` |
| `QTYORDERED` | `decimal(38,0)` | not_null | [ADEMPIERE.PP_ORDER.QTYORDERED](../../../source/data-model/pp/pp_order.md) | `latest."qtyordered"` |
| `QTYREJECT` | `decimal(38,0)` | not_null | [ADEMPIERE.PP_ORDER.QTYREJECT](../../../source/data-model/pp/pp_order.md) | `latest."qtyreject"` |
| `QTYRESERVED` | `decimal(38,10)` |  | [ADEMPIERE.PP_ORDER.QTYRESERVED](../../../source/data-model/pp/pp_order.md) | `latest."qtyreserved"` |
| `QTYSCRAP` | `decimal(38,0)` | not_null | [ADEMPIERE.PP_ORDER.QTYSCRAP](../../../source/data-model/pp/pp_order.md) | `latest."qtyscrap"` |
| `SCHEDULETYPE` | `varchar` |  | [ADEMPIERE.PP_ORDER.SCHEDULETYPE](../../../source/data-model/pp/pp_order.md) | `latest."scheduletype"` |
| `SERNO` | `varchar` |  | [ADEMPIERE.PP_ORDER.SERNO](../../../source/data-model/pp/pp_order.md) | `latest."serno"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.PP_ORDER.UPDATED](../../../source/data-model/pp/pp_order.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.PP_ORDER.UPDATEDBY](../../../source/data-model/pp/pp_order.md) | `latest."updatedby"` |
| `USER1_ID` | `bigint` | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID" | [ADEMPIERE.PP_ORDER.USER1_ID](../../../source/data-model/pp/pp_order.md) | `latest."user1_id"` |
| `USER2_ID` | `bigint` | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID" | [ADEMPIERE.PP_ORDER.USER2_ID](../../../source/data-model/pp/pp_order.md) | `latest."user2_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.PP_ORDER.AD_CLIENT_ID](../../../source/data-model/pp/pp_order.md) | `latest."ad_client_id"` |
| `YIELD` | `decimal(38,0)` | not_null | [ADEMPIERE.PP_ORDER.YIELD](../../../source/data-model/pp/pp_order.md) | `latest."yield"` |
| `AD_ORGTRX_ID` | `bigint` | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | [ADEMPIERE.PP_ORDER.AD_ORGTRX_ID](../../../source/data-model/pp/pp_order.md) | `latest."ad_orgtrx_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.PP_ORDER.AD_ORG_ID](../../../source/data-model/pp/pp_order.md) | `latest."ad_org_id"` |
| `AD_WORKFLOW_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_WORKFLOW."AD_WORKFLOW_ID" | [ADEMPIERE.PP_ORDER.AD_WORKFLOW_ID](../../../source/data-model/pp/pp_order.md) | `latest."ad_workflow_id"` |
| `PROCESSEDON` | `decimal(38,10)` |  | [ADEMPIERE.PP_ORDER.PROCESSEDON](../../../source/data-model/pp/pp_order.md) | `latest."processedon"` |
| `PP_ORDER_UU` | `varchar` |  | [ADEMPIERE.PP_ORDER.PP_ORDER_UU](../../../source/data-model/pp/pp_order.md) | `latest."pp_order_uu"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `DOCUMENTNO` | not_null | not-null | the source column is NOT NULL |
| `S_RESOURCE_ID` | not_null | not-null | the source column is NOT NULL |
| `S_RESOURCE_ID` | relationships → ADEMPIERE__S_RESOURCE."S_RESOURCE_ID" | foreign-key | foreign key SRESOURCE_PPORDER |
| `M_PRODUCT_ID` | not_null | not-null | the source column is NOT NULL |
| `M_PRODUCT_ID` | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | foreign-key | foreign key MPRODUCT_PPORDER |
| `M_WAREHOUSE_ID` | not_null | not-null | the source column is NOT NULL |
| `M_WAREHOUSE_ID` | relationships → ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID" | foreign-key | foreign key MWAREHOUSE_PPORDER |
| `C_ACTIVITY_ID` | relationships → ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID" | foreign-key | foreign key CACTIVITY_PPORDER |
| `C_CAMPAIGN_ID` | relationships → ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID" | foreign-key | foreign key CCAMPAIGN_PPORDER |
| `C_DOCTYPETARGET_ID` | not_null | not-null | the source column is NOT NULL |
| `C_DOCTYPETARGET_ID` | relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID" | foreign-key | foreign key CDOCTYPETARGET_PPORDER |
| `C_DOCTYPE_ID` | relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID" | foreign-key | foreign key CDOCTYPE_PPORDER |
| `C_ORDERLINE_ID` | relationships → ADEMPIERE__C_ORDERLINE."C_ORDERLINE_ID" | foreign-key | foreign key CORDERLINE_PPORDER |
| `C_PROJECT_ID` | relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID" | foreign-key | foreign key CPROJECT_PPORDER |
| `C_UOM_ID` | not_null | not-null | the source column is NOT NULL |
| `C_UOM_ID` | relationships → ADEMPIERE__C_UOM."C_UOM_ID" | foreign-key | foreign key CUOM_PPORDER |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `DATEORDERED` | not_null | not-null | the source column is NOT NULL |
| `DATEPROMISED` | not_null | not-null | the source column is NOT NULL |
| `DATESTARTSCHEDULE` | not_null | not-null | the source column is NOT NULL |
| `DOCACTION` | not_null | not-null | the source column is NOT NULL |
| `DOCACTION` | accepted values `--` &lt;None&gt;, `AP` Approve, `CL` Close, `CO` Complete, `IN` Invalidate, `PO` Post, `PR` Prepare, `RA` Reverse - Accrual, `RC` Reverse - Correct, `RE` Re-activate, `RJ` Reject, `VO` Void, `WC` Wait Complete, `XL` Unlock | code-list | the application model's list (code-declared; the dictionary can add values) |
| `DOCSTATUS` | not_null | not-null | the source column is NOT NULL |
| `DOCSTATUS` | accepted values `??` Unknown, `AP` Approved, `CL` Closed, `CO` Completed, `DR` Drafted, `IN` Invalid, `IP` In Progress, `NA` Not Approved, `RE` Reversed, `VO` Voided, `WC` Waiting Confirmation, `WP` Waiting Payment | code-list | the application model's list (code-declared; the dictionary can add values) |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `ISAPPROVED` | not_null | not-null | the source column is NOT NULL |
| `ISPRINTED` | not_null | not-null | the source column is NOT NULL |
| `ISSOTRX` | not_null | not-null | the source column is NOT NULL |
| `ISSELECTED` | not_null | not-null | the source column is NOT NULL |
| `LINE` | not_null | not-null | the source column is NOT NULL |
| `M_ATTRIBUTESETINSTANCE_ID` | relationships → ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID" | foreign-key | foreign key MATTRIBUTESETINSTANCE_PPORDER |
| `PP_ORDER_ID` | unique | primary-key | the source's primary key |
| `PP_ORDER_ID` | not_null | not-null | the source column is NOT NULL |
| `PP_PRODUCT_BOM_ID` | not_null | not-null | the source column is NOT NULL |
| `PP_PRODUCT_BOM_ID` | relationships → ADEMPIERE__PP_PRODUCT_BOM."PP_PRODUCT_BOM_ID" | foreign-key | foreign key PPPRODUCTBOM_PPORDER |
| `PLANNER_ID` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | foreign-key | foreign key PLANNER_PPORDER |
| `PRIORITYRULE` | not_null | not-null | the source column is NOT NULL |
| `PRIORITYRULE` | accepted values `1` Urgent, `3` High, `5` Medium, `7` Low, `9` Minor | code-list | the application model's list (code-declared; the dictionary can add values) |
| `PROCESSED` | not_null | not-null | the source column is NOT NULL |
| `QTYDELIVERED` | not_null | not-null | the source column is NOT NULL |
| `QTYORDERED` | not_null | not-null | the source column is NOT NULL |
| `QTYREJECT` | not_null | not-null | the source column is NOT NULL |
| `QTYSCRAP` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `USER1_ID` | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID" | foreign-key | foreign key USER1_PPORDER |
| `USER2_ID` | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID" | foreign-key | foreign key USER2_PPORDER |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `YIELD` | not_null | not-null | the source column is NOT NULL |
| `AD_ORGTRX_ID` | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | foreign-key | foreign key ADORGTRX_PPORDER |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_WORKFLOW_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_WORKFLOW_ID` | relationships → ADEMPIERE__AD_WORKFLOW."AD_WORKFLOW_ID" | foreign-key | foreign key ADWORKFLOW_PPORDER |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='PP_ORDER') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'PP_ORDER') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "PP_ORDER_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "DOCUMENTNO",
    "S_RESOURCE_ID",
    "M_PRODUCT_ID",
    "M_WAREHOUSE_ID",
    "ASSAY",
    "C_ACTIVITY_ID",
    "C_CAMPAIGN_ID",
    "C_DOCTYPETARGET_ID",
    "C_DOCTYPE_ID",
    "C_ORDERLINE_ID",
    "C_PROJECT_ID",
    "C_UOM_ID",
    "COPYFROM",
    "CREATED",
    "CREATEDBY",
    "DATECONFIRM",
    "DATEDELIVERED",
    "DATEFINISH",
    "DATEFINISHSCHEDULE",
    "DATEORDERED",
    "DATEPROMISED",
    "DATESTART",
    "DATESTARTSCHEDULE",
    "DESCRIPTION",
    "DOCACTION",
    "DOCSTATUS",
    "FLOATAFTER",
    "FLOATBEFORED",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    case "ISAPPROVED" when 'Y' then true when 'N' then false end as "ISAPPROVED",
    case "ISPRINTED" when 'Y' then true when 'N' then false end as "ISPRINTED",
    case "ISQTYPERCENTAGE" when 'Y' then true when 'N' then false end as "ISQTYPERCENTAGE",
    case "ISSOTRX" when 'Y' then true when 'N' then false end as "ISSOTRX",
    case "ISSELECTED" when 'Y' then true when 'N' then false end as "ISSELECTED",
    "LINE",
    "LOT",
    "M_ATTRIBUTESETINSTANCE_ID",
    "ORDERTYPE",
    "PP_ORDER_ID",
    "PP_PRODUCT_BOM_ID",
    "PLANNER_ID",
    case "POSTED" when 'Y' then true when 'N' then false end as "POSTED",
    "PRIORITYRULE",
    case "PROCESSED" when 'Y' then true when 'N' then false end as "PROCESSED",
    case "PROCESSING" when 'Y' then true when 'N' then false end as "PROCESSING",
    "QTYBATCHSIZE",
    "QTYBATCHS",
    "QTYDELIVERED",
    "QTYENTERED",
    "QTYORDERED",
    "QTYREJECT",
    "QTYRESERVED",
    "QTYSCRAP",
    "SCHEDULETYPE",
    "SERNO",
    "UPDATED",
    "UPDATEDBY",
    "USER1_ID",
    "USER2_ID",
    "AD_CLIENT_ID",
    "YIELD",
    "AD_ORGTRX_ID",
    "AD_ORG_ID",
    "AD_WORKFLOW_ID",
    "PROCESSEDON",
    "PP_ORDER_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
