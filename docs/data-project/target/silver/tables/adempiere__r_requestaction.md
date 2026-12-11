---
title: "ADEMPIERE__R_REQUESTACTION"
order: 999
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.5fa75c
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__R_REQUESTACTION

|  |  |
|---|---|
| Source | [ADEMPIERE.R_REQUESTACTION](../../../source/tables/adempiere.r_requestaction.md) |
| Bronze | `bronze_idem_ADEMPIERE.R_REQUESTACTION` |
| Relation | `silver_ADEMPIERE.R_REQUESTACTION` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__R_REQUESTACTION.sql` |
| Materialized | table |
| Key | R_REQUESTACTION_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `R_REQUESTACTION_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.R_REQUESTACTION.R_REQUESTACTION_ID](../../../source/tables/adempiere.r_requestaction.md) | `latest."r_requestaction_id"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.R_REQUESTACTION.AD_CLIENT_ID](../../../source/tables/adempiere.r_requestaction.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.R_REQUESTACTION.AD_ORG_ID](../../../source/tables/adempiere.r_requestaction.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.R_REQUESTACTION.ISACTIVE](../../../source/tables/adempiere.r_requestaction.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.R_REQUESTACTION.CREATED](../../../source/tables/adempiere.r_requestaction.md) | `latest."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.R_REQUESTACTION.CREATEDBY](../../../source/tables/adempiere.r_requestaction.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.R_REQUESTACTION.UPDATED](../../../source/tables/adempiere.r_requestaction.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.R_REQUESTACTION.UPDATEDBY](../../../source/tables/adempiere.r_requestaction.md) | `latest."updatedby"` |
| `R_REQUEST_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__R_REQUEST."R_REQUEST_ID" | [ADEMPIERE.R_REQUESTACTION.R_REQUEST_ID](../../../source/tables/adempiere.r_requestaction.md) | `latest."r_request_id"` |
| `R_GROUP_ID` | `bigint` |  | relationships → ADEMPIERE__R_GROUP."R_GROUP_ID" | [ADEMPIERE.R_REQUESTACTION.R_GROUP_ID](../../../source/tables/adempiere.r_requestaction.md) | `latest."r_group_id"` |
| `R_CATEGORY_ID` | `bigint` |  | relationships → ADEMPIERE__R_CATEGORY."R_CATEGORY_ID" | [ADEMPIERE.R_REQUESTACTION.R_CATEGORY_ID](../../../source/tables/adempiere.r_requestaction.md) | `latest."r_category_id"` |
| `R_STATUS_ID` | `bigint` |  | relationships → ADEMPIERE__R_STATUS."R_STATUS_ID" | [ADEMPIERE.R_REQUESTACTION.R_STATUS_ID](../../../source/tables/adempiere.r_requestaction.md) | `latest."r_status_id"` |
| `R_RESOLUTION_ID` | `bigint` |  | relationships → ADEMPIERE__R_RESOLUTION."R_RESOLUTION_ID" | [ADEMPIERE.R_REQUESTACTION.R_RESOLUTION_ID](../../../source/tables/adempiere.r_requestaction.md) | `latest."r_resolution_id"` |
| `SALESREP_ID` | `bigint` |  | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | [ADEMPIERE.R_REQUESTACTION.SALESREP_ID](../../../source/tables/adempiere.r_requestaction.md) | `latest."salesrep_id"` |
| `AD_ROLE_ID` | `bigint` |  | relationships → ADEMPIERE__AD_ROLE."AD_ROLE_ID" | [ADEMPIERE.R_REQUESTACTION.AD_ROLE_ID](../../../source/tables/adempiere.r_requestaction.md) | `latest."ad_role_id"` |
| `ISESCALATED` | `varchar` |  | accepted_values ['N', 'Y'] | [ADEMPIERE.R_REQUESTACTION.ISESCALATED](../../../source/tables/adempiere.r_requestaction.md) | `latest."isescalated"` |
| `ISINVOICED` | `boolean` |  |  | [ADEMPIERE.R_REQUESTACTION.ISINVOICED](../../../source/tables/adempiere.r_requestaction.md) | `CASE latest."isinvoiced" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CONFIDENTIALTYPE` | `varchar` |  | accepted_values ['A', 'C', 'I', 'P'] | [ADEMPIERE.R_REQUESTACTION.CONFIDENTIALTYPE](../../../source/tables/adempiere.r_requestaction.md) | `latest."confidentialtype"` |
| `ISSELFSERVICE` | `varchar` |  | accepted_values ['N', 'Y'] | [ADEMPIERE.R_REQUESTACTION.ISSELFSERVICE](../../../source/tables/adempiere.r_requestaction.md) | `latest."isselfservice"` |
| `PRIORITY` | `varchar` |  | accepted_values ['1', '3', '5', '7', '9'] | [ADEMPIERE.R_REQUESTACTION.PRIORITY](../../../source/tables/adempiere.r_requestaction.md) | `latest."priority"` |
| `PRIORITYUSER` | `varchar` |  | accepted_values ['1', '3', '5', '7', '9'] | [ADEMPIERE.R_REQUESTACTION.PRIORITYUSER](../../../source/tables/adempiere.r_requestaction.md) | `latest."priorityuser"` |
| `C_BPARTNER_ID` | `bigint` |  | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | [ADEMPIERE.R_REQUESTACTION.C_BPARTNER_ID](../../../source/tables/adempiere.r_requestaction.md) | `latest."c_bpartner_id"` |
| `AD_USER_ID` | `bigint` |  | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | [ADEMPIERE.R_REQUESTACTION.AD_USER_ID](../../../source/tables/adempiere.r_requestaction.md) | `latest."ad_user_id"` |
| `C_ORDER_ID` | `bigint` |  | relationships → ADEMPIERE__C_ORDER."C_ORDER_ID" | [ADEMPIERE.R_REQUESTACTION.C_ORDER_ID](../../../source/tables/adempiere.r_requestaction.md) | `latest."c_order_id"` |
| `C_INVOICE_ID` | `bigint` |  | relationships → ADEMPIERE__C_INVOICE."C_INVOICE_ID" | [ADEMPIERE.R_REQUESTACTION.C_INVOICE_ID](../../../source/tables/adempiere.r_requestaction.md) | `latest."c_invoice_id"` |
| `C_PAYMENT_ID` | `bigint` |  | relationships → ADEMPIERE__C_PAYMENT."C_PAYMENT_ID" | [ADEMPIERE.R_REQUESTACTION.C_PAYMENT_ID](../../../source/tables/adempiere.r_requestaction.md) | `latest."c_payment_id"` |
| `M_PRODUCT_ID` | `bigint` |  | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | [ADEMPIERE.R_REQUESTACTION.M_PRODUCT_ID](../../../source/tables/adempiere.r_requestaction.md) | `latest."m_product_id"` |
| `C_PROJECT_ID` | `bigint` |  | relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID" | [ADEMPIERE.R_REQUESTACTION.C_PROJECT_ID](../../../source/tables/adempiere.r_requestaction.md) | `latest."c_project_id"` |
| `SUMMARY` | `varchar` |  |  | [ADEMPIERE.R_REQUESTACTION.SUMMARY](../../../source/tables/adempiere.r_requestaction.md) | `latest."summary"` |
| `DATENEXTACTION` | `timestamp(6)` |  |  | [ADEMPIERE.R_REQUESTACTION.DATENEXTACTION](../../../source/tables/adempiere.r_requestaction.md) | `latest."datenextaction"` |
| `C_ACTIVITY_ID` | `bigint` |  | relationships → ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID" | [ADEMPIERE.R_REQUESTACTION.C_ACTIVITY_ID](../../../source/tables/adempiere.r_requestaction.md) | `latest."c_activity_id"` |
| `R_REQUESTTYPE_ID` | `bigint` |  | relationships → ADEMPIERE__R_REQUESTTYPE."R_REQUESTTYPE_ID" | [ADEMPIERE.R_REQUESTACTION.R_REQUESTTYPE_ID](../../../source/tables/adempiere.r_requestaction.md) | `latest."r_requesttype_id"` |
| `A_ASSET_ID` | `bigint` |  | relationships → ADEMPIERE__A_ASSET."A_ASSET_ID" | [ADEMPIERE.R_REQUESTACTION.A_ASSET_ID](../../../source/tables/adempiere.r_requestaction.md) | `latest."a_asset_id"` |
| `M_INOUT_ID` | `bigint` |  | relationships → ADEMPIERE__M_INOUT."M_INOUT_ID" | [ADEMPIERE.R_REQUESTACTION.M_INOUT_ID](../../../source/tables/adempiere.r_requestaction.md) | `latest."m_inout_id"` |
| `M_RMA_ID` | `bigint` |  | relationships → ADEMPIERE__M_RMA."M_RMA_ID" | [ADEMPIERE.R_REQUESTACTION.M_RMA_ID](../../../source/tables/adempiere.r_requestaction.md) | `latest."m_rma_id"` |
| `NULLCOLUMNS` | `varchar` |  |  | [ADEMPIERE.R_REQUESTACTION.NULLCOLUMNS](../../../source/tables/adempiere.r_requestaction.md) | `latest."nullcolumns"` |
| `TASKSTATUS` | `varchar` |  | accepted_values ['0', '2', '4', '6', '8', '9', 'A', 'C', 'D'] | [ADEMPIERE.R_REQUESTACTION.TASKSTATUS](../../../source/tables/adempiere.r_requestaction.md) | `latest."taskstatus"` |
| `DATECOMPLETEPLAN` | `timestamp(6)` |  |  | [ADEMPIERE.R_REQUESTACTION.DATECOMPLETEPLAN](../../../source/tables/adempiere.r_requestaction.md) | `latest."datecompleteplan"` |
| `QTYPLAN` | `decimal(38,10)` |  |  | [ADEMPIERE.R_REQUESTACTION.QTYPLAN](../../../source/tables/adempiere.r_requestaction.md) | `latest."qtyplan"` |
| `QTYSPENT` | `decimal(38,10)` |  |  | [ADEMPIERE.R_REQUESTACTION.QTYSPENT](../../../source/tables/adempiere.r_requestaction.md) | `latest."qtyspent"` |
| `STARTDATE` | `timestamp(6)` |  |  | [ADEMPIERE.R_REQUESTACTION.STARTDATE](../../../source/tables/adempiere.r_requestaction.md) | `latest."startdate"` |
| `ENDDATE` | `timestamp(6)` |  |  | [ADEMPIERE.R_REQUESTACTION.ENDDATE](../../../source/tables/adempiere.r_requestaction.md) | `latest."enddate"` |
| `DATESTARTPLAN` | `timestamp(6)` |  |  | [ADEMPIERE.R_REQUESTACTION.DATESTARTPLAN](../../../source/tables/adempiere.r_requestaction.md) | `latest."datestartplan"` |
| `QTYINVOICED` | `decimal(38,10)` |  |  | [ADEMPIERE.R_REQUESTACTION.QTYINVOICED](../../../source/tables/adempiere.r_requestaction.md) | `latest."qtyinvoiced"` |
| `M_PRODUCTSPENT_ID` | `bigint` |  | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | [ADEMPIERE.R_REQUESTACTION.M_PRODUCTSPENT_ID](../../../source/tables/adempiere.r_requestaction.md) | `latest."m_productspent_id"` |
| `R_REQUESTACTION_UU` | `varchar` |  |  | [ADEMPIERE.R_REQUESTACTION.R_REQUESTACTION_UU](../../../source/tables/adempiere.r_requestaction.md) | `latest."r_requestaction_uu"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `R_REQUESTACTION_ID` | unique | primary-key | the source's primary key | — |
| `R_REQUESTACTION_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `R_REQUEST_ID` | not_null | not-null | the source column is NOT NULL | — |
| `R_REQUEST_ID` | relationships → ADEMPIERE__R_REQUEST."R_REQUEST_ID" | foreign-key | foreign key RREQUEST_RREQUESTACTION | — |
| `R_GROUP_ID` | relationships → ADEMPIERE__R_GROUP."R_GROUP_ID" | foreign-key | foreign key RGROUP_RREQUESTACTION | — |
| `R_CATEGORY_ID` | relationships → ADEMPIERE__R_CATEGORY."R_CATEGORY_ID" | foreign-key | foreign key RCATEGORY_RREQUESTACTION | — |
| `R_STATUS_ID` | relationships → ADEMPIERE__R_STATUS."R_STATUS_ID" | foreign-key | foreign key RSTATUS_RREQUESTACTION | — |
| `R_RESOLUTION_ID` | relationships → ADEMPIERE__R_RESOLUTION."R_RESOLUTION_ID" | foreign-key | foreign key RRESOLUTION_RREQUESTACTION | — |
| `SALESREP_ID` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | foreign-key | foreign key ADUSERSR_RREQUESTACTION | — |
| `AD_ROLE_ID` | relationships → ADEMPIERE__AD_ROLE."AD_ROLE_ID" | foreign-key | foreign key ADROLE_RREQUESTACTION | — |
| `ISESCALATED` | accepted_values ['N', 'Y'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `CONFIDENTIALTYPE` | accepted_values ['A', 'C', 'I', 'P'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `ISSELFSERVICE` | accepted_values ['N', 'Y'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `PRIORITY` | accepted_values ['1', '3', '5', '7', '9'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `PRIORITYUSER` | accepted_values ['1', '3', '5', '7', '9'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `C_BPARTNER_ID` | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | foreign-key | foreign key CBPARTNER_RREQUESTACTION | — |
| `AD_USER_ID` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | foreign-key | foreign key ADUSER_RREQUESTACTION | — |
| `C_ORDER_ID` | relationships → ADEMPIERE__C_ORDER."C_ORDER_ID" | foreign-key | foreign key CORDER_RREQUESTACTION | — |
| `C_INVOICE_ID` | relationships → ADEMPIERE__C_INVOICE."C_INVOICE_ID" | foreign-key | foreign key CINVOICE_RREQUESTACTION | — |
| `C_PAYMENT_ID` | relationships → ADEMPIERE__C_PAYMENT."C_PAYMENT_ID" | foreign-key | foreign key CPAYMENT_RREQUESTACTION | — |
| `M_PRODUCT_ID` | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | foreign-key | foreign key MPRODUCT_RREQUESTACTION | — |
| `C_PROJECT_ID` | relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID" | foreign-key | foreign key CPROJECT_RREQUESTACTION | — |
| `C_ACTIVITY_ID` | relationships → ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID" | foreign-key | foreign key CACTIVITY_RREQUESTACTION | — |
| `R_REQUESTTYPE_ID` | relationships → ADEMPIERE__R_REQUESTTYPE."R_REQUESTTYPE_ID" | foreign-key | foreign key RREQUESTTYPE_RREQUESTACTION | — |
| `A_ASSET_ID` | relationships → ADEMPIERE__A_ASSET."A_ASSET_ID" | foreign-key | foreign key AASSET_RREQUESTACTION | — |
| `M_INOUT_ID` | relationships → ADEMPIERE__M_INOUT."M_INOUT_ID" | foreign-key | foreign key MINOUT_MREQUESTACTION | — |
| `M_RMA_ID` | relationships → ADEMPIERE__M_RMA."M_RMA_ID" | foreign-key | foreign key MRMA_RREQUESTACTION | — |
| `TASKSTATUS` | accepted_values ['0', '2', '4', '6', '8', '9', 'A', 'C', 'D'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `M_PRODUCTSPENT_ID` | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | foreign-key | foreign key MPRODUCTSPENT_RREQUESTACTION | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='R_REQUESTACTION') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'R_REQUESTACTION') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "R_REQUESTACTION_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "R_REQUESTACTION_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "R_REQUEST_ID",
    "R_GROUP_ID",
    "R_CATEGORY_ID",
    "R_STATUS_ID",
    "R_RESOLUTION_ID",
    "SALESREP_ID",
    "AD_ROLE_ID",
    "ISESCALATED",
    case "ISINVOICED" when 'Y' then true when 'N' then false end as "ISINVOICED",
    "CONFIDENTIALTYPE",
    "ISSELFSERVICE",
    "PRIORITY",
    "PRIORITYUSER",
    "C_BPARTNER_ID",
    "AD_USER_ID",
    "C_ORDER_ID",
    "C_INVOICE_ID",
    "C_PAYMENT_ID",
    "M_PRODUCT_ID",
    "C_PROJECT_ID",
    "SUMMARY",
    "DATENEXTACTION",
    "C_ACTIVITY_ID",
    "R_REQUESTTYPE_ID",
    "A_ASSET_ID",
    "M_INOUT_ID",
    "M_RMA_ID",
    "NULLCOLUMNS",
    "TASKSTATUS",
    "DATECOMPLETEPLAN",
    "QTYPLAN",
    "QTYSPENT",
    "STARTDATE",
    "ENDDATE",
    "DATESTARTPLAN",
    "QTYINVOICED",
    "M_PRODUCTSPENT_ID",
    "R_REQUESTACTION_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
