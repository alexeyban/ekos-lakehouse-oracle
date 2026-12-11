---
title: "ADEMPIERE__PP_COST_COLLECTOR"
order: 958
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.2fa31f
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__PP_COST_COLLECTOR

|  |  |
|---|---|
| Source | [ADEMPIERE.PP_COST_COLLECTOR](../../../source/tables/adempiere.pp_cost_collector.md) |
| Bronze | `bronze_idem_ADEMPIERE.PP_COST_COLLECTOR` |
| Relation | `silver_ADEMPIERE.PP_COST_COLLECTOR` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__PP_COST_COLLECTOR.sql` |
| Materialized | table |
| Key | PP_COST_COLLECTOR_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `M_PRODUCT_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | [ADEMPIERE.PP_COST_COLLECTOR.M_PRODUCT_ID](../../../source/tables/adempiere.pp_cost_collector.md) | `latest."m_product_id"` |
| `AD_ORGTRX_ID` | `bigint` |  | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | [ADEMPIERE.PP_COST_COLLECTOR.AD_ORGTRX_ID](../../../source/tables/adempiere.pp_cost_collector.md) | `latest."ad_orgtrx_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.PP_COST_COLLECTOR.AD_ORG_ID](../../../source/tables/adempiere.pp_cost_collector.md) | `latest."ad_org_id"` |
| `AD_USER_ID` | `bigint` |  | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | [ADEMPIERE.PP_COST_COLLECTOR.AD_USER_ID](../../../source/tables/adempiere.pp_cost_collector.md) | `latest."ad_user_id"` |
| `C_ACTIVITY_ID` | `bigint` |  | relationships → ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID" | [ADEMPIERE.PP_COST_COLLECTOR.C_ACTIVITY_ID](../../../source/tables/adempiere.pp_cost_collector.md) | `latest."c_activity_id"` |
| `C_CAMPAIGN_ID` | `bigint` |  | relationships → ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID" | [ADEMPIERE.PP_COST_COLLECTOR.C_CAMPAIGN_ID](../../../source/tables/adempiere.pp_cost_collector.md) | `latest."c_campaign_id"` |
| `C_DOCTYPETARGET_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID" | [ADEMPIERE.PP_COST_COLLECTOR.C_DOCTYPETARGET_ID](../../../source/tables/adempiere.pp_cost_collector.md) | `latest."c_doctypetarget_id"` |
| `C_DOCTYPE_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID" | [ADEMPIERE.PP_COST_COLLECTOR.C_DOCTYPE_ID](../../../source/tables/adempiere.pp_cost_collector.md) | `latest."c_doctype_id"` |
| `C_PROJECT_ID` | `bigint` |  | relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID" | [ADEMPIERE.PP_COST_COLLECTOR.C_PROJECT_ID](../../../source/tables/adempiere.pp_cost_collector.md) | `latest."c_project_id"` |
| `C_UOM_ID` | `bigint` |  | relationships → ADEMPIERE__C_UOM."C_UOM_ID" | [ADEMPIERE.PP_COST_COLLECTOR.C_UOM_ID](../../../source/tables/adempiere.pp_cost_collector.md) | `latest."c_uom_id"` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.PP_COST_COLLECTOR.CREATED](../../../source/tables/adempiere.pp_cost_collector.md) | `latest."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.PP_COST_COLLECTOR.CREATEDBY](../../../source/tables/adempiere.pp_cost_collector.md) | `latest."createdby"` |
| `DATEACCT` | `timestamp(6)` |  | not_null | [ADEMPIERE.PP_COST_COLLECTOR.DATEACCT](../../../source/tables/adempiere.pp_cost_collector.md) | `latest."dateacct"` |
| `DESCRIPTION` | `varchar` |  |  | [ADEMPIERE.PP_COST_COLLECTOR.DESCRIPTION](../../../source/tables/adempiere.pp_cost_collector.md) | `latest."description"` |
| `DOCACTION` | `varchar` |  | accepted_values ['--', 'AP', 'CL', 'CO', 'IN', 'PO', 'PR', 'RA', 'RC', 'RE', 'RJ', 'VO', 'WC', 'XL'] | [ADEMPIERE.PP_COST_COLLECTOR.DOCACTION](../../../source/tables/adempiere.pp_cost_collector.md) | `latest."docaction"` |
| `DOCSTATUS` | `varchar` |  | accepted_values ['??', 'AP', 'CL', 'CO', 'DR', 'IN', 'IP', 'NA', 'RE', 'VO', 'WC', 'WP'] | [ADEMPIERE.PP_COST_COLLECTOR.DOCSTATUS](../../../source/tables/adempiere.pp_cost_collector.md) | `latest."docstatus"` |
| `DURATIONREAL` | `decimal(38,10)` |  |  | [ADEMPIERE.PP_COST_COLLECTOR.DURATIONREAL](../../../source/tables/adempiere.pp_cost_collector.md) | `latest."durationreal"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.PP_COST_COLLECTOR.ISACTIVE](../../../source/tables/adempiere.pp_cost_collector.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISBATCHTIME` | `boolean` |  |  | [ADEMPIERE.PP_COST_COLLECTOR.ISBATCHTIME](../../../source/tables/adempiere.pp_cost_collector.md) | `CASE latest."isbatchtime" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `M_ATTRIBUTESETINSTANCE_ID` | `bigint` |  | relationships → ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID" | [ADEMPIERE.PP_COST_COLLECTOR.M_ATTRIBUTESETINSTANCE_ID](../../../source/tables/adempiere.pp_cost_collector.md) | `latest."m_attributesetinstance_id"` |
| `M_LOCATOR_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__M_LOCATOR."M_LOCATOR_ID" | [ADEMPIERE.PP_COST_COLLECTOR.M_LOCATOR_ID](../../../source/tables/adempiere.pp_cost_collector.md) | `latest."m_locator_id"` |
| `M_WAREHOUSE_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID" | [ADEMPIERE.PP_COST_COLLECTOR.M_WAREHOUSE_ID](../../../source/tables/adempiere.pp_cost_collector.md) | `latest."m_warehouse_id"` |
| `MOVEMENTDATE` | `timestamp(6)` |  | not_null | [ADEMPIERE.PP_COST_COLLECTOR.MOVEMENTDATE](../../../source/tables/adempiere.pp_cost_collector.md) | `latest."movementdate"` |
| `MOVEMENTQTY` | `decimal(38,10)` |  | not_null | [ADEMPIERE.PP_COST_COLLECTOR.MOVEMENTQTY](../../../source/tables/adempiere.pp_cost_collector.md) | `latest."movementqty"` |
| `PP_COST_COLLECTOR_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.PP_COST_COLLECTOR.PP_COST_COLLECTOR_ID](../../../source/tables/adempiere.pp_cost_collector.md) | `latest."pp_cost_collector_id"` |
| `PP_ORDER_BOMLINE_ID` | `bigint` |  | relationships → ADEMPIERE__PP_ORDER_BOMLINE."PP_ORDER_BOMLINE_ID" | [ADEMPIERE.PP_COST_COLLECTOR.PP_ORDER_BOMLINE_ID](../../../source/tables/adempiere.pp_cost_collector.md) | `latest."pp_order_bomline_id"` |
| `PP_ORDER_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__PP_ORDER."PP_ORDER_ID" | [ADEMPIERE.PP_COST_COLLECTOR.PP_ORDER_ID](../../../source/tables/adempiere.pp_cost_collector.md) | `latest."pp_order_id"` |
| `PP_ORDER_NODE_ID` | `bigint` |  | relationships → ADEMPIERE__PP_ORDER_NODE."PP_ORDER_NODE_ID" | [ADEMPIERE.PP_COST_COLLECTOR.PP_ORDER_NODE_ID](../../../source/tables/adempiere.pp_cost_collector.md) | `latest."pp_order_node_id"` |
| `PP_ORDER_WORKFLOW_ID` | `bigint` |  | relationships → ADEMPIERE__PP_ORDER_WORKFLOW."PP_ORDER_WORKFLOW_ID" | [ADEMPIERE.PP_COST_COLLECTOR.PP_ORDER_WORKFLOW_ID](../../../source/tables/adempiere.pp_cost_collector.md) | `latest."pp_order_workflow_id"` |
| `POSTED` | `boolean` |  | not_null | [ADEMPIERE.PP_COST_COLLECTOR.POSTED](../../../source/tables/adempiere.pp_cost_collector.md) | `CASE latest."posted" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `PROCESSED` | `boolean` |  | not_null | [ADEMPIERE.PP_COST_COLLECTOR.PROCESSED](../../../source/tables/adempiere.pp_cost_collector.md) | `CASE latest."processed" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `PROCESSING` | `boolean` |  |  | [ADEMPIERE.PP_COST_COLLECTOR.PROCESSING](../../../source/tables/adempiere.pp_cost_collector.md) | `CASE latest."processing" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `QTYREJECT` | `decimal(38,10)` |  |  | [ADEMPIERE.PP_COST_COLLECTOR.QTYREJECT](../../../source/tables/adempiere.pp_cost_collector.md) | `latest."qtyreject"` |
| `S_RESOURCE_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__S_RESOURCE."S_RESOURCE_ID" | [ADEMPIERE.PP_COST_COLLECTOR.S_RESOURCE_ID](../../../source/tables/adempiere.pp_cost_collector.md) | `latest."s_resource_id"` |
| `SCRAPPEDQTY` | `decimal(38,10)` |  |  | [ADEMPIERE.PP_COST_COLLECTOR.SCRAPPEDQTY](../../../source/tables/adempiere.pp_cost_collector.md) | `latest."scrappedqty"` |
| `SETUPTIMEREAL` | `decimal(38,10)` |  |  | [ADEMPIERE.PP_COST_COLLECTOR.SETUPTIMEREAL](../../../source/tables/adempiere.pp_cost_collector.md) | `latest."setuptimereal"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.PP_COST_COLLECTOR.UPDATED](../../../source/tables/adempiere.pp_cost_collector.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.PP_COST_COLLECTOR.UPDATEDBY](../../../source/tables/adempiere.pp_cost_collector.md) | `latest."updatedby"` |
| `USER1_ID` | `bigint` |  | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | [ADEMPIERE.PP_COST_COLLECTOR.USER1_ID](../../../source/tables/adempiere.pp_cost_collector.md) | `latest."user1_id"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.PP_COST_COLLECTOR.AD_CLIENT_ID](../../../source/tables/adempiere.pp_cost_collector.md) | `latest."ad_client_id"` |
| `USER2_ID` | `bigint` |  | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | [ADEMPIERE.PP_COST_COLLECTOR.USER2_ID](../../../source/tables/adempiere.pp_cost_collector.md) | `latest."user2_id"` |
| `REVERSAL_ID` | `bigint` |  | relationships → ADEMPIERE__PP_COST_COLLECTOR."PP_COST_COLLECTOR_ID" | [ADEMPIERE.PP_COST_COLLECTOR.REVERSAL_ID](../../../source/tables/adempiere.pp_cost_collector.md) | `latest."reversal_id"` |
| `COSTCOLLECTORTYPE` | `varchar` |  | not_null, accepted_values ['100', '110', '120', '130', '140', '150', '160'] | [ADEMPIERE.PP_COST_COLLECTOR.COSTCOLLECTORTYPE](../../../source/tables/adempiere.pp_cost_collector.md) | `latest."costcollectortype"` |
| `ISSUBCONTRACTING` | `boolean` |  |  | [ADEMPIERE.PP_COST_COLLECTOR.ISSUBCONTRACTING](../../../source/tables/adempiere.pp_cost_collector.md) | `CASE latest."issubcontracting" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `DOCUMENTNO` | `varchar` |  | not_null | [ADEMPIERE.PP_COST_COLLECTOR.DOCUMENTNO](../../../source/tables/adempiere.pp_cost_collector.md) | `latest."documentno"` |
| `PROCESSEDON` | `decimal(38,10)` |  |  | [ADEMPIERE.PP_COST_COLLECTOR.PROCESSEDON](../../../source/tables/adempiere.pp_cost_collector.md) | `latest."processedon"` |
| `PP_COST_COLLECTOR_UU` | `varchar` |  |  | [ADEMPIERE.PP_COST_COLLECTOR.PP_COST_COLLECTOR_UU](../../../source/tables/adempiere.pp_cost_collector.md) | `latest."pp_cost_collector_uu"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `M_PRODUCT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `M_PRODUCT_ID` | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | foreign-key | foreign key MPRODUCT_PPCOSTCOLLECTOR | — |
| `AD_ORGTRX_ID` | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | foreign-key | foreign key ADORGTRX_PPCOSTCOLLECTOR | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_USER_ID` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | foreign-key | foreign key ADUSER_PPCOSTCOLLECTOR | — |
| `C_ACTIVITY_ID` | relationships → ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID" | foreign-key | foreign key CACTIVITY_PPCOSTCOLLECTOR | — |
| `C_CAMPAIGN_ID` | relationships → ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID" | foreign-key | foreign key CCAMPAIGN_PPCOSTCOLLECTOR | — |
| `C_DOCTYPETARGET_ID` | not_null | not-null | the source column is NOT NULL | — |
| `C_DOCTYPETARGET_ID` | relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID" | foreign-key | foreign key CDOCTYPETARGET_PPCOSTCOLLECTOR | — |
| `C_DOCTYPE_ID` | not_null | not-null | the source column is NOT NULL | — |
| `C_DOCTYPE_ID` | relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID" | foreign-key | foreign key CDOCTYPE_PPCOSTCOLLECTOR | — |
| `C_PROJECT_ID` | relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID" | foreign-key | foreign key CPROJECT_PPCOSTCOLLECTOR | — |
| `C_UOM_ID` | relationships → ADEMPIERE__C_UOM."C_UOM_ID" | foreign-key | foreign key CUOM_PPCOSTCOLLECTOR | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `DATEACCT` | not_null | not-null | the source column is NOT NULL | — |
| `DOCACTION` | accepted_values ['--', 'AP', 'CL', 'CO', 'IN', 'PO', 'PR', 'RA', 'RC', 'RE', 'RJ', 'VO', 'WC', 'XL'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `DOCSTATUS` | accepted_values ['??', 'AP', 'CL', 'CO', 'DR', 'IN', 'IP', 'NA', 'RE', 'VO', 'WC', 'WP'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `M_ATTRIBUTESETINSTANCE_ID` | relationships → ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID" | foreign-key | foreign key MATTRIBUTESETINSTANCE_PPCOSTCO | — |
| `M_LOCATOR_ID` | not_null | not-null | the source column is NOT NULL | — |
| `M_LOCATOR_ID` | relationships → ADEMPIERE__M_LOCATOR."M_LOCATOR_ID" | foreign-key | foreign key MLOCATOR_PPCOSTCOLLECTOR | — |
| `M_WAREHOUSE_ID` | not_null | not-null | the source column is NOT NULL | — |
| `M_WAREHOUSE_ID` | relationships → ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID" | foreign-key | foreign key MWAREHOUSE_PPCOSTCOLLECTOR | — |
| `MOVEMENTDATE` | not_null | not-null | the source column is NOT NULL | — |
| `MOVEMENTQTY` | not_null | not-null | the source column is NOT NULL | — |
| `PP_COST_COLLECTOR_ID` | unique | primary-key | the source's primary key | — |
| `PP_COST_COLLECTOR_ID` | not_null | not-null | the source column is NOT NULL | — |
| `PP_ORDER_BOMLINE_ID` | relationships → ADEMPIERE__PP_ORDER_BOMLINE."PP_ORDER_BOMLINE_ID" | foreign-key | foreign key PPORDERBOMLINE_PPCOSTCOLLECTOR | — |
| `PP_ORDER_ID` | not_null | not-null | the source column is NOT NULL | — |
| `PP_ORDER_ID` | relationships → ADEMPIERE__PP_ORDER."PP_ORDER_ID" | foreign-key | foreign key PPORDER_PPCOSTCOLLECTOR | — |
| `PP_ORDER_NODE_ID` | relationships → ADEMPIERE__PP_ORDER_NODE."PP_ORDER_NODE_ID" | foreign-key | foreign key PPORDERNODE_PPCOSTCOLLECTOR | — |
| `PP_ORDER_WORKFLOW_ID` | relationships → ADEMPIERE__PP_ORDER_WORKFLOW."PP_ORDER_WORKFLOW_ID" | foreign-key | foreign key PPORDERWORKFLOW_PPCOSTCOLLECTO | — |
| `POSTED` | not_null | not-null | the source column is NOT NULL | — |
| `PROCESSED` | not_null | not-null | the source column is NOT NULL | — |
| `S_RESOURCE_ID` | not_null | not-null | the source column is NOT NULL | — |
| `S_RESOURCE_ID` | relationships → ADEMPIERE__S_RESOURCE."S_RESOURCE_ID" | foreign-key | foreign key SRESOURCE_PPCOSTCOLLECTOR | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `USER1_ID` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | foreign-key | foreign key USER1_PPCOSTCOLLECTOR | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `USER2_ID` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | foreign-key | foreign key USER2_PPCOSTCOLLECTOR | — |
| `REVERSAL_ID` | relationships → ADEMPIERE__PP_COST_COLLECTOR."PP_COST_COLLECTOR_ID" | foreign-key | foreign key REVERSAL_PPCOSTCOLLECTOR | — |
| `COSTCOLLECTORTYPE` | not_null | not-null | the source column is NOT NULL | — |
| `COSTCOLLECTORTYPE` | accepted_values ['100', '110', '120', '130', '140', '150', '160'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `DOCUMENTNO` | not_null | not-null | the source column is NOT NULL | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='PP_COST_COLLECTOR') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'PP_COST_COLLECTOR') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "PP_COST_COLLECTOR_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "M_PRODUCT_ID",
    "AD_ORGTRX_ID",
    "AD_ORG_ID",
    "AD_USER_ID",
    "C_ACTIVITY_ID",
    "C_CAMPAIGN_ID",
    "C_DOCTYPETARGET_ID",
    "C_DOCTYPE_ID",
    "C_PROJECT_ID",
    "C_UOM_ID",
    "CREATED",
    "CREATEDBY",
    "DATEACCT",
    "DESCRIPTION",
    "DOCACTION",
    "DOCSTATUS",
    "DURATIONREAL",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    case "ISBATCHTIME" when 'Y' then true when 'N' then false end as "ISBATCHTIME",
    "M_ATTRIBUTESETINSTANCE_ID",
    "M_LOCATOR_ID",
    "M_WAREHOUSE_ID",
    "MOVEMENTDATE",
    "MOVEMENTQTY",
    "PP_COST_COLLECTOR_ID",
    "PP_ORDER_BOMLINE_ID",
    "PP_ORDER_ID",
    "PP_ORDER_NODE_ID",
    "PP_ORDER_WORKFLOW_ID",
    case "POSTED" when 'Y' then true when 'N' then false end as "POSTED",
    case "PROCESSED" when 'Y' then true when 'N' then false end as "PROCESSED",
    case "PROCESSING" when 'Y' then true when 'N' then false end as "PROCESSING",
    "QTYREJECT",
    "S_RESOURCE_ID",
    "SCRAPPEDQTY",
    "SETUPTIMEREAL",
    "UPDATED",
    "UPDATEDBY",
    "USER1_ID",
    "AD_CLIENT_ID",
    "USER2_ID",
    "REVERSAL_ID",
    "COSTCOLLECTORTYPE",
    case "ISSUBCONTRACTING" when 'Y' then true when 'N' then false end as "ISSUBCONTRACTING",
    "DOCUMENTNO",
    "PROCESSEDON",
    "PP_COST_COLLECTOR_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
