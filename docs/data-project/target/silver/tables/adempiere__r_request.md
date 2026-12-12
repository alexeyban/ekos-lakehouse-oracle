---
title: "ADEMPIERE__R_REQUEST"
order: 998
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.5f5c45
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__R_REQUEST

The silver table `silver_ADEMPIERE.R_REQUEST` holds the source table `ADEMPIERE.R_REQUEST` cleaned and typed for use: 66 column(s) checked by 56 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.R_REQUEST](../../../source/data-model/r/r_request.md) |
| Bronze | `bronze_idem_ADEMPIERE.R_REQUEST` |
| Relation | `silver_ADEMPIERE.R_REQUEST` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__R_REQUEST.sql` |
| Materialized | table |
| Key | R_REQUEST_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `R_REQUEST_ID` | `bigint` | unique, not_null | [ADEMPIERE.R_REQUEST.R_REQUEST_ID](../../../source/data-model/r/r_request.md) | `latest."r_request_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.R_REQUEST.AD_CLIENT_ID](../../../source/data-model/r/r_request.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.R_REQUEST.AD_ORG_ID](../../../source/data-model/r/r_request.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.R_REQUEST.ISACTIVE](../../../source/data-model/r/r_request.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.R_REQUEST.CREATED](../../../source/data-model/r/r_request.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.R_REQUEST.CREATEDBY](../../../source/data-model/r/r_request.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.R_REQUEST.UPDATED](../../../source/data-model/r/r_request.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.R_REQUEST.UPDATEDBY](../../../source/data-model/r/r_request.md) | `latest."updatedby"` |
| `DOCUMENTNO` | `varchar` | not_null | [ADEMPIERE.R_REQUEST.DOCUMENTNO](../../../source/data-model/r/r_request.md) | `latest."documentno"` |
| `R_REQUESTTYPE_ID` | `bigint` | not_null, relationships → ADEMPIERE__R_REQUESTTYPE."R_REQUESTTYPE_ID" | [ADEMPIERE.R_REQUEST.R_REQUESTTYPE_ID](../../../source/data-model/r/r_request.md) | `latest."r_requesttype_id"` |
| `R_GROUP_ID` | `bigint` | relationships → ADEMPIERE__R_GROUP."R_GROUP_ID" | [ADEMPIERE.R_REQUEST.R_GROUP_ID](../../../source/data-model/r/r_request.md) | `latest."r_group_id"` |
| `R_CATEGORY_ID` | `bigint` | relationships → ADEMPIERE__R_CATEGORY."R_CATEGORY_ID" | [ADEMPIERE.R_REQUEST.R_CATEGORY_ID](../../../source/data-model/r/r_request.md) | `latest."r_category_id"` |
| `R_STATUS_ID` | `bigint` | relationships → ADEMPIERE__R_STATUS."R_STATUS_ID" | [ADEMPIERE.R_REQUEST.R_STATUS_ID](../../../source/data-model/r/r_request.md) | `latest."r_status_id"` |
| `R_RESOLUTION_ID` | `bigint` | relationships → ADEMPIERE__R_RESOLUTION."R_RESOLUTION_ID" | [ADEMPIERE.R_REQUEST.R_RESOLUTION_ID](../../../source/data-model/r/r_request.md) | `latest."r_resolution_id"` |
| `R_REQUESTRELATED_ID` | `bigint` | relationships → ADEMPIERE__R_REQUEST."R_REQUEST_ID" | [ADEMPIERE.R_REQUEST.R_REQUESTRELATED_ID](../../../source/data-model/r/r_request.md) | `latest."r_requestrelated_id"` |
| `PRIORITY` | `varchar` | not_null, accepted values `1` Urgent, `3` High, `5` Medium, `7` Low, `9` Minor | [ADEMPIERE.R_REQUEST.PRIORITY](../../../source/data-model/r/r_request.md) | `latest."priority"` |
| `PRIORITYUSER` | `varchar` | accepted values `1` Urgent, `3` High, `5` Medium, `7` Low, `9` Minor | [ADEMPIERE.R_REQUEST.PRIORITYUSER](../../../source/data-model/r/r_request.md) | `latest."priorityuser"` |
| `DUETYPE` | `varchar` | not_null, accepted values `3` Overdue, `5` Due, `7` Scheduled | [ADEMPIERE.R_REQUEST.DUETYPE](../../../source/data-model/r/r_request.md) | `latest."duetype"` |
| `SUMMARY` | `varchar` | not_null | [ADEMPIERE.R_REQUEST.SUMMARY](../../../source/data-model/r/r_request.md) | `latest."summary"` |
| `CONFIDENTIALTYPE` | `varchar` | not_null, accepted values `A` Public Information, `C` Partner Confidential, `I` Internal, `P` Private Information | [ADEMPIERE.R_REQUEST.CONFIDENTIALTYPE](../../../source/data-model/r/r_request.md) | `latest."confidentialtype"` |
| `ISESCALATED` | `boolean` | not_null | [ADEMPIERE.R_REQUEST.ISESCALATED](../../../source/data-model/r/r_request.md) | `CASE latest."isescalated" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISSELFSERVICE` | `boolean` | not_null | [ADEMPIERE.R_REQUEST.ISSELFSERVICE](../../../source/data-model/r/r_request.md) | `CASE latest."isselfservice" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `SALESREP_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_USER."AD_USER_ID" | [ADEMPIERE.R_REQUEST.SALESREP_ID](../../../source/data-model/r/r_request.md) | `latest."salesrep_id"` |
| `AD_ROLE_ID` | `bigint` | relationships → ADEMPIERE__AD_ROLE."AD_ROLE_ID" | [ADEMPIERE.R_REQUEST.AD_ROLE_ID](../../../source/data-model/r/r_request.md) | `latest."ad_role_id"` |
| `DATELASTACTION` | `timestamp(6)` |  | [ADEMPIERE.R_REQUEST.DATELASTACTION](../../../source/data-model/r/r_request.md) | `latest."datelastaction"` |
| `DATELASTALERT` | `timestamp(6)` |  | [ADEMPIERE.R_REQUEST.DATELASTALERT](../../../source/data-model/r/r_request.md) | `latest."datelastalert"` |
| `LASTRESULT` | `varchar` |  | [ADEMPIERE.R_REQUEST.LASTRESULT](../../../source/data-model/r/r_request.md) | `latest."lastresult"` |
| `PROCESSED` | `boolean` | not_null | [ADEMPIERE.R_REQUEST.PROCESSED](../../../source/data-model/r/r_request.md) | `CASE latest."processed" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISINVOICED` | `boolean` | not_null | [ADEMPIERE.R_REQUEST.ISINVOICED](../../../source/data-model/r/r_request.md) | `CASE latest."isinvoiced" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `C_BPARTNER_ID` | `bigint` | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | [ADEMPIERE.R_REQUEST.C_BPARTNER_ID](../../../source/data-model/r/r_request.md) | `latest."c_bpartner_id"` |
| `AD_USER_ID` | `bigint` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | [ADEMPIERE.R_REQUEST.AD_USER_ID](../../../source/data-model/r/r_request.md) | `latest."ad_user_id"` |
| `C_CAMPAIGN_ID` | `bigint` | relationships → ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID" | [ADEMPIERE.R_REQUEST.C_CAMPAIGN_ID](../../../source/data-model/r/r_request.md) | `latest."c_campaign_id"` |
| `C_ORDER_ID` | `bigint` | relationships → ADEMPIERE__C_ORDER."C_ORDER_ID" | [ADEMPIERE.R_REQUEST.C_ORDER_ID](../../../source/data-model/r/r_request.md) | `latest."c_order_id"` |
| `C_INVOICE_ID` | `bigint` | relationships → ADEMPIERE__C_INVOICE."C_INVOICE_ID" | [ADEMPIERE.R_REQUEST.C_INVOICE_ID](../../../source/data-model/r/r_request.md) | `latest."c_invoice_id"` |
| `C_PAYMENT_ID` | `bigint` | relationships → ADEMPIERE__C_PAYMENT."C_PAYMENT_ID" | [ADEMPIERE.R_REQUEST.C_PAYMENT_ID](../../../source/data-model/r/r_request.md) | `latest."c_payment_id"` |
| `M_PRODUCT_ID` | `bigint` | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | [ADEMPIERE.R_REQUEST.M_PRODUCT_ID](../../../source/data-model/r/r_request.md) | `latest."m_product_id"` |
| `C_PROJECT_ID` | `bigint` | relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID" | [ADEMPIERE.R_REQUEST.C_PROJECT_ID](../../../source/data-model/r/r_request.md) | `latest."c_project_id"` |
| `A_ASSET_ID` | `bigint` | relationships → ADEMPIERE__A_ASSET."A_ASSET_ID" | [ADEMPIERE.R_REQUEST.A_ASSET_ID](../../../source/data-model/r/r_request.md) | `latest."a_asset_id"` |
| `M_INOUT_ID` | `bigint` | relationships → ADEMPIERE__M_INOUT."M_INOUT_ID" | [ADEMPIERE.R_REQUEST.M_INOUT_ID](../../../source/data-model/r/r_request.md) | `latest."m_inout_id"` |
| `M_RMA_ID` | `bigint` | relationships → ADEMPIERE__M_RMA."M_RMA_ID" | [ADEMPIERE.R_REQUEST.M_RMA_ID](../../../source/data-model/r/r_request.md) | `latest."m_rma_id"` |
| `AD_TABLE_ID` | `bigint` | relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID" | [ADEMPIERE.R_REQUEST.AD_TABLE_ID](../../../source/data-model/r/r_request.md) | `latest."ad_table_id"` |
| `RECORD_ID` | `bigint` |  | [ADEMPIERE.R_REQUEST.RECORD_ID](../../../source/data-model/r/r_request.md) | `latest."record_id"` |
| `REQUESTAMT` | `decimal(38,0)` | not_null | [ADEMPIERE.R_REQUEST.REQUESTAMT](../../../source/data-model/r/r_request.md) | `latest."requestamt"` |
| `R_MAILTEXT_ID` | `bigint` | relationships → ADEMPIERE__R_MAILTEXT."R_MAILTEXT_ID" | [ADEMPIERE.R_REQUEST.R_MAILTEXT_ID](../../../source/data-model/r/r_request.md) | `latest."r_mailtext_id"` |
| `RESULT` | `varchar` |  | [ADEMPIERE.R_REQUEST.RESULT](../../../source/data-model/r/r_request.md) | `latest."result"` |
| `CONFIDENTIALTYPEENTRY` | `varchar` | not_null, accepted values `A` Public Information, `C` Partner Confidential, `I` Internal, `P` Private Information | [ADEMPIERE.R_REQUEST.CONFIDENTIALTYPEENTRY](../../../source/data-model/r/r_request.md) | `latest."confidentialtypeentry"` |
| `R_STANDARDRESPONSE_ID` | `bigint` | relationships → ADEMPIERE__R_STANDARDRESPONSE."R_STANDARDRESPONSE_ID" | [ADEMPIERE.R_REQUEST.R_STANDARDRESPONSE_ID](../../../source/data-model/r/r_request.md) | `latest."r_standardresponse_id"` |
| `NEXTACTION` | `varchar` | accepted values `F` Follow up, `N` None | [ADEMPIERE.R_REQUEST.NEXTACTION](../../../source/data-model/r/r_request.md) | `latest."nextaction"` |
| `DATENEXTACTION` | `timestamp(6)` |  | [ADEMPIERE.R_REQUEST.DATENEXTACTION](../../../source/data-model/r/r_request.md) | `latest."datenextaction"` |
| `STARTTIME` | `timestamp(6)` |  | [ADEMPIERE.R_REQUEST.STARTTIME](../../../source/data-model/r/r_request.md) | `latest."starttime"` |
| `ENDTIME` | `timestamp(6)` |  | [ADEMPIERE.R_REQUEST.ENDTIME](../../../source/data-model/r/r_request.md) | `latest."endtime"` |
| `QTYSPENT` | `decimal(38,0)` |  | [ADEMPIERE.R_REQUEST.QTYSPENT](../../../source/data-model/r/r_request.md) | `latest."qtyspent"` |
| `QTYINVOICED` | `decimal(38,0)` |  | [ADEMPIERE.R_REQUEST.QTYINVOICED](../../../source/data-model/r/r_request.md) | `latest."qtyinvoiced"` |
| `M_PRODUCTSPENT_ID` | `bigint` | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | [ADEMPIERE.R_REQUEST.M_PRODUCTSPENT_ID](../../../source/data-model/r/r_request.md) | `latest."m_productspent_id"` |
| `C_ACTIVITY_ID` | `bigint` | relationships → ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID" | [ADEMPIERE.R_REQUEST.C_ACTIVITY_ID](../../../source/data-model/r/r_request.md) | `latest."c_activity_id"` |
| `STARTDATE` | `timestamp(6)` |  | [ADEMPIERE.R_REQUEST.STARTDATE](../../../source/data-model/r/r_request.md) | `latest."startdate"` |
| `CLOSEDATE` | `timestamp(6)` |  | [ADEMPIERE.R_REQUEST.CLOSEDATE](../../../source/data-model/r/r_request.md) | `latest."closedate"` |
| `C_INVOICEREQUEST_ID` | `bigint` | relationships → ADEMPIERE__C_INVOICE."C_INVOICE_ID" | [ADEMPIERE.R_REQUEST.C_INVOICEREQUEST_ID](../../../source/data-model/r/r_request.md) | `latest."c_invoicerequest_id"` |
| `M_CHANGEREQUEST_ID` | `bigint` | relationships → ADEMPIERE__M_CHANGEREQUEST."M_CHANGEREQUEST_ID" | [ADEMPIERE.R_REQUEST.M_CHANGEREQUEST_ID](../../../source/data-model/r/r_request.md) | `latest."m_changerequest_id"` |
| `TASKSTATUS` | `varchar` | accepted values `0` 0% Not Started, `2` 20% Started, `4` 40% Busy, `6` 60% Good Progress, `8` 80% Nearly Done, `9` 90% Finishing, `A` 95% Almost Done, `C` 99% Cleaning up, `D` 100% Complete | [ADEMPIERE.R_REQUEST.TASKSTATUS](../../../source/data-model/r/r_request.md) | `latest."taskstatus"` |
| `QTYPLAN` | `decimal(38,10)` |  | [ADEMPIERE.R_REQUEST.QTYPLAN](../../../source/data-model/r/r_request.md) | `latest."qtyplan"` |
| `DATECOMPLETEPLAN` | `timestamp(6)` |  | [ADEMPIERE.R_REQUEST.DATECOMPLETEPLAN](../../../source/data-model/r/r_request.md) | `latest."datecompleteplan"` |
| `DATESTARTPLAN` | `timestamp(6)` |  | [ADEMPIERE.R_REQUEST.DATESTARTPLAN](../../../source/data-model/r/r_request.md) | `latest."datestartplan"` |
| `M_FIXCHANGENOTICE_ID` | `bigint` | relationships → ADEMPIERE__M_CHANGENOTICE."M_CHANGENOTICE_ID" | [ADEMPIERE.R_REQUEST.M_FIXCHANGENOTICE_ID](../../../source/data-model/r/r_request.md) | `latest."m_fixchangenotice_id"` |
| `R_REQUEST_UU` | `varchar` |  | [ADEMPIERE.R_REQUEST.R_REQUEST_UU](../../../source/data-model/r/r_request.md) | `latest."r_request_uu"` |
| `RECORD_UU` | `varchar` |  | [ADEMPIERE.R_REQUEST.RECORD_UU](../../../source/data-model/r/r_request.md) | `latest."record_uu"` |

Description is given for 1 of 66 rows only: `ISSELFSERVICE` (Was entered and/or can be edited by user via Self Service).

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `R_REQUEST_ID` | unique | primary-key | the source's primary key |
| `R_REQUEST_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `DOCUMENTNO` | not_null | not-null | the source column is NOT NULL |
| `R_REQUESTTYPE_ID` | not_null | not-null | the source column is NOT NULL |
| `R_REQUESTTYPE_ID` | relationships → ADEMPIERE__R_REQUESTTYPE."R_REQUESTTYPE_ID" | foreign-key | foreign key RREQUESTTYPE_RREQUEST |
| `R_GROUP_ID` | relationships → ADEMPIERE__R_GROUP."R_GROUP_ID" | foreign-key | foreign key RGROUP_RREQUEST |
| `R_CATEGORY_ID` | relationships → ADEMPIERE__R_CATEGORY."R_CATEGORY_ID" | foreign-key | foreign key RCATEGORY_RREQUEST |
| `R_STATUS_ID` | relationships → ADEMPIERE__R_STATUS."R_STATUS_ID" | foreign-key | foreign key RSTATUS_RREQUEST |
| `R_RESOLUTION_ID` | relationships → ADEMPIERE__R_RESOLUTION."R_RESOLUTION_ID" | foreign-key | foreign key RRESOLUTION_RREQUEST |
| `R_REQUESTRELATED_ID` | relationships → ADEMPIERE__R_REQUEST."R_REQUEST_ID" | foreign-key | foreign key RREQUEST_RELATED |
| `PRIORITY` | not_null | not-null | the source column is NOT NULL |
| `PRIORITY` | accepted values `1` Urgent, `3` High, `5` Medium, `7` Low, `9` Minor | code-list | the application model's list (code-declared; the dictionary can add values) |
| `PRIORITYUSER` | accepted values `1` Urgent, `3` High, `5` Medium, `7` Low, `9` Minor | code-list | the application model's list (code-declared; the dictionary can add values) |
| `DUETYPE` | not_null | not-null | the source column is NOT NULL |
| `DUETYPE` | accepted values `3` Overdue, `5` Due, `7` Scheduled | code-list | the application model's list (code-declared; the dictionary can add values) |
| `SUMMARY` | not_null | not-null | the source column is NOT NULL |
| `CONFIDENTIALTYPE` | not_null | not-null | the source column is NOT NULL |
| `CONFIDENTIALTYPE` | accepted values `A` Public Information, `C` Partner Confidential, `I` Internal, `P` Private Information | code-list | the application model's list (code-declared; the dictionary can add values) |
| `ISESCALATED` | not_null | not-null | the source column is NOT NULL |
| `ISSELFSERVICE` | not_null | not-null | the source column is NOT NULL |
| `SALESREP_ID` | not_null | not-null | the source column is NOT NULL |
| `SALESREP_ID` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | foreign-key | foreign key ADUSERSR_RREQUEST |
| `AD_ROLE_ID` | relationships → ADEMPIERE__AD_ROLE."AD_ROLE_ID" | foreign-key | foreign key ADROLE_RREQUEST |
| `PROCESSED` | not_null | not-null | the source column is NOT NULL |
| `ISINVOICED` | not_null | not-null | the source column is NOT NULL |
| `C_BPARTNER_ID` | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | foreign-key | foreign key C_BPARTNER_RREQUEST |
| `AD_USER_ID` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | foreign-key | foreign key ADUSER_RREQUEST |
| `C_CAMPAIGN_ID` | relationships → ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID" | foreign-key | foreign key CCAMPAIGN_RREQUEST |
| `C_ORDER_ID` | relationships → ADEMPIERE__C_ORDER."C_ORDER_ID" | foreign-key | foreign key CORDER_RREQUEST |
| `C_INVOICE_ID` | relationships → ADEMPIERE__C_INVOICE."C_INVOICE_ID" | foreign-key | foreign key RINVOICE_RREQUEST |
| `C_PAYMENT_ID` | relationships → ADEMPIERE__C_PAYMENT."C_PAYMENT_ID" | foreign-key | foreign key CPAYMENT_RREQUEST |
| `M_PRODUCT_ID` | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | foreign-key | foreign key MPRODUCT_RREQUEST |
| `C_PROJECT_ID` | relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID" | foreign-key | foreign key CPROJECT_RREQUEST |
| `A_ASSET_ID` | relationships → ADEMPIERE__A_ASSET."A_ASSET_ID" | foreign-key | foreign key AASSET_RREQUEST |
| `M_INOUT_ID` | relationships → ADEMPIERE__M_INOUT."M_INOUT_ID" | foreign-key | foreign key MINOUT_RREQUEST |
| `M_RMA_ID` | relationships → ADEMPIERE__M_RMA."M_RMA_ID" | foreign-key | foreign key MRMA_RREQUEST |
| `AD_TABLE_ID` | relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID" | foreign-key | foreign key ADTABLE_RREQUEST |
| `REQUESTAMT` | not_null | not-null | the source column is NOT NULL |
| `R_MAILTEXT_ID` | relationships → ADEMPIERE__R_MAILTEXT."R_MAILTEXT_ID" | foreign-key | foreign key RMAILTEXT_RREQUEST |
| `CONFIDENTIALTYPEENTRY` | not_null | not-null | the source column is NOT NULL |
| `CONFIDENTIALTYPEENTRY` | accepted values `A` Public Information, `C` Partner Confidential, `I` Internal, `P` Private Information | code-list | the application model's list (code-declared; the dictionary can add values) |
| `R_STANDARDRESPONSE_ID` | relationships → ADEMPIERE__R_STANDARDRESPONSE."R_STANDARDRESPONSE_ID" | foreign-key | foreign key RSTANDARDRESPONSE_RREQUEST |
| `NEXTACTION` | accepted values `F` Follow up, `N` None | code-list | the application model's list (code-declared; the dictionary can add values) |
| `M_PRODUCTSPENT_ID` | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | foreign-key | foreign key MPRODUCTSPENT_RREQUEST |
| `C_ACTIVITY_ID` | relationships → ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID" | foreign-key | foreign key CACTIVITY_RREQUEST |
| `C_INVOICEREQUEST_ID` | relationships → ADEMPIERE__C_INVOICE."C_INVOICE_ID" | foreign-key | foreign key CINVOICEREQUEST_RREQUEST |
| `M_CHANGEREQUEST_ID` | relationships → ADEMPIERE__M_CHANGEREQUEST."M_CHANGEREQUEST_ID" | foreign-key | foreign key MCHANGEREQUEST_RREQUEST |
| `TASKSTATUS` | accepted values `0` 0% Not Started, `2` 20% Started, `4` 40% Busy, `6` 60% Good Progress, `8` 80% Nearly Done, `9` 90% Finishing, `A` 95% Almost Done, `C` 99% Cleaning up, `D` 100% Complete | code-list | the application model's list (code-declared; the dictionary can add values) |
| `M_FIXCHANGENOTICE_ID` | relationships → ADEMPIERE__M_CHANGENOTICE."M_CHANGENOTICE_ID" | foreign-key | foreign key MFIXCHANGENOTICE_RREQUEST |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='R_REQUEST') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'R_REQUEST') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "R_REQUEST_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "R_REQUEST_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "DOCUMENTNO",
    "R_REQUESTTYPE_ID",
    "R_GROUP_ID",
    "R_CATEGORY_ID",
    "R_STATUS_ID",
    "R_RESOLUTION_ID",
    "R_REQUESTRELATED_ID",
    "PRIORITY",
    "PRIORITYUSER",
    "DUETYPE",
    "SUMMARY",
    "CONFIDENTIALTYPE",
    case "ISESCALATED" when 'Y' then true when 'N' then false end as "ISESCALATED",
    case "ISSELFSERVICE" when 'Y' then true when 'N' then false end as "ISSELFSERVICE",
    "SALESREP_ID",
    "AD_ROLE_ID",
    "DATELASTACTION",
    "DATELASTALERT",
    "LASTRESULT",
    case "PROCESSED" when 'Y' then true when 'N' then false end as "PROCESSED",
    case "ISINVOICED" when 'Y' then true when 'N' then false end as "ISINVOICED",
    "C_BPARTNER_ID",
    "AD_USER_ID",
    "C_CAMPAIGN_ID",
    "C_ORDER_ID",
    "C_INVOICE_ID",
    "C_PAYMENT_ID",
    "M_PRODUCT_ID",
    "C_PROJECT_ID",
    "A_ASSET_ID",
    "M_INOUT_ID",
    "M_RMA_ID",
    "AD_TABLE_ID",
    "RECORD_ID",
    "REQUESTAMT",
    "R_MAILTEXT_ID",
    "RESULT",
    "CONFIDENTIALTYPEENTRY",
    "R_STANDARDRESPONSE_ID",
    "NEXTACTION",
    "DATENEXTACTION",
    "STARTTIME",
    "ENDTIME",
    "QTYSPENT",
    "QTYINVOICED",
    "M_PRODUCTSPENT_ID",
    "C_ACTIVITY_ID",
    "STARTDATE",
    "CLOSEDATE",
    "C_INVOICEREQUEST_ID",
    "M_CHANGEREQUEST_ID",
    "TASKSTATUS",
    "QTYPLAN",
    "DATECOMPLETEPLAN",
    "DATESTARTPLAN",
    "M_FIXCHANGENOTICE_ID",
    "R_REQUEST_UU",
    "RECORD_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
