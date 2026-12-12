---
title: "ADEMPIERE__M_PRODUCTION"
order: 875
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.ddad44
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__M_PRODUCTION

The silver table `silver_ADEMPIERE.M_PRODUCTION` holds the source table `ADEMPIERE.M_PRODUCTION` cleaned and typed for use: 41 column(s) checked by 40 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

Receipts & Vendor Returns

|  |  |
|---|---|
| Source | [ADEMPIERE.M_PRODUCTION](../../../source/data-model/m/m_production.md) |
| Bronze | `bronze_idem_ADEMPIERE.M_PRODUCTION` |
| Relation | `silver_ADEMPIERE.M_PRODUCTION` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__M_PRODUCTION.sql` |
| Materialized | table |
| Key | M_PRODUCTION_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `M_PRODUCTION_ID` | `bigint` | unique, not_null | [ADEMPIERE.M_PRODUCTION.M_PRODUCTION_ID](../../../source/data-model/m/m_production.md) | `latest."m_production_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.M_PRODUCTION.AD_CLIENT_ID](../../../source/data-model/m/m_production.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | [ADEMPIERE.M_PRODUCTION.AD_ORG_ID](../../../source/data-model/m/m_production.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.M_PRODUCTION.ISACTIVE](../../../source/data-model/m/m_production.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.M_PRODUCTION.CREATED](../../../source/data-model/m/m_production.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.M_PRODUCTION.CREATEDBY](../../../source/data-model/m/m_production.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.M_PRODUCTION.UPDATED](../../../source/data-model/m/m_production.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.M_PRODUCTION.UPDATEDBY](../../../source/data-model/m/m_production.md) | `latest."updatedby"` |
| `NAME` | `varchar` |  | [ADEMPIERE.M_PRODUCTION.NAME](../../../source/data-model/m/m_production.md) | `latest."name"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.M_PRODUCTION.DESCRIPTION](../../../source/data-model/m/m_production.md) | `latest."description"` |
| `MOVEMENTDATE` | `timestamp(6)` | not_null | [ADEMPIERE.M_PRODUCTION.MOVEMENTDATE](../../../source/data-model/m/m_production.md) | `latest."movementdate"` |
| `ISCREATED` | `boolean` | not_null | [ADEMPIERE.M_PRODUCTION.ISCREATED](../../../source/data-model/m/m_production.md) | `CASE latest."iscreated" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `POSTED` | `boolean` | not_null | [ADEMPIERE.M_PRODUCTION.POSTED](../../../source/data-model/m/m_production.md) | `CASE latest."posted" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `PROCESSED` | `boolean` | not_null | [ADEMPIERE.M_PRODUCTION.PROCESSED](../../../source/data-model/m/m_production.md) | `CASE latest."processed" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `PROCESSING` | `boolean` |  | [ADEMPIERE.M_PRODUCTION.PROCESSING](../../../source/data-model/m/m_production.md) | `CASE latest."processing" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `AD_ORGTRX_ID` | `bigint` | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | [ADEMPIERE.M_PRODUCTION.AD_ORGTRX_ID](../../../source/data-model/m/m_production.md) | `latest."ad_orgtrx_id"` |
| `C_PROJECT_ID` | `bigint` | relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID" | [ADEMPIERE.M_PRODUCTION.C_PROJECT_ID](../../../source/data-model/m/m_production.md) | `latest."c_project_id"` |
| `C_CAMPAIGN_ID` | `bigint` | relationships → ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID" | [ADEMPIERE.M_PRODUCTION.C_CAMPAIGN_ID](../../../source/data-model/m/m_production.md) | `latest."c_campaign_id"` |
| `C_ACTIVITY_ID` | `bigint` | relationships → ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID" | [ADEMPIERE.M_PRODUCTION.C_ACTIVITY_ID](../../../source/data-model/m/m_production.md) | `latest."c_activity_id"` |
| `USER1_ID` | `bigint` | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID" | [ADEMPIERE.M_PRODUCTION.USER1_ID](../../../source/data-model/m/m_production.md) | `latest."user1_id"` |
| `USER2_ID` | `bigint` | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID" | [ADEMPIERE.M_PRODUCTION.USER2_ID](../../../source/data-model/m/m_production.md) | `latest."user2_id"` |
| `PROCESSEDON` | `decimal(38,10)` |  | [ADEMPIERE.M_PRODUCTION.PROCESSEDON](../../../source/data-model/m/m_production.md) | `latest."processedon"` |
| `M_PRODUCTION_UU` | `varchar` |  | [ADEMPIERE.M_PRODUCTION.M_PRODUCTION_UU](../../../source/data-model/m/m_production.md) | `latest."m_production_uu"` |
| `DOCUMENTNO` | `varchar` | not_null | [ADEMPIERE.M_PRODUCTION.DOCUMENTNO](../../../source/data-model/m/m_production.md) | `latest."documentno"` |
| `M_PRODUCT_ID` | `bigint` | not_null, relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | [ADEMPIERE.M_PRODUCTION.M_PRODUCT_ID](../../../source/data-model/m/m_production.md) | `latest."m_product_id"` |
| `M_LOCATOR_ID` | `bigint` | not_null, relationships → ADEMPIERE__M_LOCATOR."M_LOCATOR_ID" | [ADEMPIERE.M_PRODUCTION.M_LOCATOR_ID](../../../source/data-model/m/m_production.md) | `latest."m_locator_id"` |
| `PRODUCTIONQTY` | `decimal(38,10)` | not_null | [ADEMPIERE.M_PRODUCTION.PRODUCTIONQTY](../../../source/data-model/m/m_production.md) | `latest."productionqty"` |
| `DATEPROMISED` | `timestamp(6)` |  | [ADEMPIERE.M_PRODUCTION.DATEPROMISED](../../../source/data-model/m/m_production.md) | `latest."datepromised"` |
| `ISCOMPLETE` | `boolean` |  | [ADEMPIERE.M_PRODUCTION.ISCOMPLETE](../../../source/data-model/m/m_production.md) | `CASE latest."iscomplete" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `C_ORDERLINE_ID` | `bigint` | relationships → ADEMPIERE__C_ORDERLINE."C_ORDERLINE_ID" | [ADEMPIERE.M_PRODUCTION.C_ORDERLINE_ID](../../../source/data-model/m/m_production.md) | `latest."c_orderline_id"` |
| `CREATEFROM` | `varchar` |  | [ADEMPIERE.M_PRODUCTION.CREATEFROM](../../../source/data-model/m/m_production.md) | `latest."createfrom"` |
| `C_BPARTNER_ID` | `bigint` | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | [ADEMPIERE.M_PRODUCTION.C_BPARTNER_ID](../../../source/data-model/m/m_production.md) | `latest."c_bpartner_id"` |
| `ISUSEPRODUCTIONPLAN` | `boolean` | not_null | [ADEMPIERE.M_PRODUCTION.ISUSEPRODUCTIONPLAN](../../../source/data-model/m/m_production.md) | `CASE latest."isuseproductionplan" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `DOCACTION` | `varchar` | not_null, accepted values `--` &lt;None&gt;, `AP` Approve, `CL` Close, `CO` Complete, `IN` Invalidate, `PO` Post, `PR` Prepare, `RA` Reverse - Accrual, `RC` Reverse - Correct, `RE` Re-activate, `RJ` Reject, `VO` Void, `WC` Wait Complete, `XL` Unlock | [ADEMPIERE.M_PRODUCTION.DOCACTION](../../../source/data-model/m/m_production.md) | `latest."docaction"` |
| `DOCSTATUS` | `varchar` | not_null, accepted values `??` Unknown, `AP` Approved, `CL` Closed, `CO` Completed, `DR` Drafted, `IN` Invalid, `IP` In Progress, `NA` Not Approved, `RE` Reversed, `VO` Voided, `WC` Waiting Confirmation, `WP` Waiting Payment | [ADEMPIERE.M_PRODUCTION.DOCSTATUS](../../../source/data-model/m/m_production.md) | `latest."docstatus"` |
| `REVERSAL_ID` | `bigint` | relationships → ADEMPIERE__M_PRODUCTION."M_PRODUCTION_ID" | [ADEMPIERE.M_PRODUCTION.REVERSAL_ID](../../../source/data-model/m/m_production.md) | `latest."reversal_id"` |
| `C_PROJECTPHASE_ID` | `bigint` | relationships → ADEMPIERE__C_PROJECTPHASE."C_PROJECTPHASE_ID" | [ADEMPIERE.M_PRODUCTION.C_PROJECTPHASE_ID](../../../source/data-model/m/m_production.md) | `latest."c_projectphase_id"` |
| `C_PROJECTTASK_ID` | `bigint` | relationships → ADEMPIERE__C_PROJECTTASK."C_PROJECTTASK_ID" | [ADEMPIERE.M_PRODUCTION.C_PROJECTTASK_ID](../../../source/data-model/m/m_production.md) | `latest."c_projecttask_id"` |
| `PP_PRODUCT_BOM_ID` | `bigint` | relationships → ADEMPIERE__PP_PRODUCT_BOM."PP_PRODUCT_BOM_ID" | [ADEMPIERE.M_PRODUCTION.PP_PRODUCT_BOM_ID](../../../source/data-model/m/m_production.md) | `latest."pp_product_bom_id"` |
| `M_INOUTLINE_ID` | `bigint` | relationships → ADEMPIERE__M_INOUTLINE."M_INOUTLINE_ID" | [ADEMPIERE.M_PRODUCTION.M_INOUTLINE_ID](../../../source/data-model/m/m_production.md) | `latest."m_inoutline_id"` |
| `C_DOCTYPE_ID` | `bigint` | not_null, relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID" | [ADEMPIERE.M_PRODUCTION.C_DOCTYPE_ID](../../../source/data-model/m/m_production.md) | `latest."c_doctype_id"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `M_PRODUCTION_ID` | unique | primary-key | the source's primary key |
| `M_PRODUCTION_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | foreign-key | foreign key ADORG_MPRODUCTION |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `MOVEMENTDATE` | not_null | not-null | the source column is NOT NULL |
| `ISCREATED` | not_null | not-null | the source column is NOT NULL |
| `POSTED` | not_null | not-null | the source column is NOT NULL |
| `PROCESSED` | not_null | not-null | the source column is NOT NULL |
| `AD_ORGTRX_ID` | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | foreign-key | foreign key ADORGTRX_MPRODUCTION |
| `C_PROJECT_ID` | relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID" | foreign-key | foreign key CPROJECT_MPRODUCTION |
| `C_CAMPAIGN_ID` | relationships → ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID" | foreign-key | foreign key CCAMPAIGN_MPRODUCTION |
| `C_ACTIVITY_ID` | relationships → ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID" | foreign-key | foreign key CACTIVITY_MPRODUCTION |
| `USER1_ID` | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID" | foreign-key | foreign key CELEMENTVALUEUSER1_MPROD |
| `USER2_ID` | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID" | foreign-key | foreign key CELEMENTVALUEUSER2_MPROD |
| `DOCUMENTNO` | not_null | not-null | the source column is NOT NULL |
| `M_PRODUCT_ID` | not_null | not-null | the source column is NOT NULL |
| `M_PRODUCT_ID` | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | foreign-key | foreign key MPRODUCT_MPRODUCTION |
| `M_LOCATOR_ID` | not_null | not-null | the source column is NOT NULL |
| `M_LOCATOR_ID` | relationships → ADEMPIERE__M_LOCATOR."M_LOCATOR_ID" | foreign-key | foreign key MLOCATOR_MPRODUCTION |
| `PRODUCTIONQTY` | not_null | not-null | the source column is NOT NULL |
| `C_ORDERLINE_ID` | relationships → ADEMPIERE__C_ORDERLINE."C_ORDERLINE_ID" | foreign-key | foreign key CORDERLINE_MPRODUCTION |
| `C_BPARTNER_ID` | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | foreign-key | foreign key CBPARTNER_MPRODUCTION |
| `ISUSEPRODUCTIONPLAN` | not_null | not-null | the source column is NOT NULL |
| `DOCACTION` | not_null | not-null | the source column is NOT NULL |
| `DOCACTION` | accepted values `--` &lt;None&gt;, `AP` Approve, `CL` Close, `CO` Complete, `IN` Invalidate, `PO` Post, `PR` Prepare, `RA` Reverse - Accrual, `RC` Reverse - Correct, `RE` Re-activate, `RJ` Reject, `VO` Void, `WC` Wait Complete, `XL` Unlock | code-list | the application model's list (code-declared; the dictionary can add values) |
| `DOCSTATUS` | not_null | not-null | the source column is NOT NULL |
| `DOCSTATUS` | accepted values `??` Unknown, `AP` Approved, `CL` Closed, `CO` Completed, `DR` Drafted, `IN` Invalid, `IP` In Progress, `NA` Not Approved, `RE` Reversed, `VO` Voided, `WC` Waiting Confirmation, `WP` Waiting Payment | code-list | the application model's list (code-declared; the dictionary can add values) |
| `REVERSAL_ID` | relationships → ADEMPIERE__M_PRODUCTION."M_PRODUCTION_ID" | foreign-key | foreign key REVERSAL_MPRODUCTION |
| `C_PROJECTPHASE_ID` | relationships → ADEMPIERE__C_PROJECTPHASE."C_PROJECTPHASE_ID" | foreign-key | foreign key CPROJECTPHASE_MPRODUCTION |
| `C_PROJECTTASK_ID` | relationships → ADEMPIERE__C_PROJECTTASK."C_PROJECTTASK_ID" | foreign-key | foreign key CPROJECTTASK_MPRODUCTION |
| `PP_PRODUCT_BOM_ID` | relationships → ADEMPIERE__PP_PRODUCT_BOM."PP_PRODUCT_BOM_ID" | foreign-key | foreign key PPPRODUCTBOM_MPRODUCTION |
| `M_INOUTLINE_ID` | relationships → ADEMPIERE__M_INOUTLINE."M_INOUTLINE_ID" | foreign-key | foreign key MINOUTLINE_MPRODUCTION |
| `C_DOCTYPE_ID` | not_null | not-null | the source column is NOT NULL |
| `C_DOCTYPE_ID` | relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID" | foreign-key | foreign key CDOCTYPE_MPRODUCTION |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='M_PRODUCTION') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'M_PRODUCTION') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "M_PRODUCTION_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "M_PRODUCTION_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "NAME",
    "DESCRIPTION",
    "MOVEMENTDATE",
    case "ISCREATED" when 'Y' then true when 'N' then false end as "ISCREATED",
    case "POSTED" when 'Y' then true when 'N' then false end as "POSTED",
    case "PROCESSED" when 'Y' then true when 'N' then false end as "PROCESSED",
    case "PROCESSING" when 'Y' then true when 'N' then false end as "PROCESSING",
    "AD_ORGTRX_ID",
    "C_PROJECT_ID",
    "C_CAMPAIGN_ID",
    "C_ACTIVITY_ID",
    "USER1_ID",
    "USER2_ID",
    "PROCESSEDON",
    "M_PRODUCTION_UU",
    "DOCUMENTNO",
    "M_PRODUCT_ID",
    "M_LOCATOR_ID",
    "PRODUCTIONQTY",
    "DATEPROMISED",
    case "ISCOMPLETE" when 'Y' then true when 'N' then false end as "ISCOMPLETE",
    "C_ORDERLINE_ID",
    "CREATEFROM",
    "C_BPARTNER_ID",
    case "ISUSEPRODUCTIONPLAN" when 'Y' then true when 'N' then false end as "ISUSEPRODUCTIONPLAN",
    "DOCACTION",
    "DOCSTATUS",
    "REVERSAL_ID",
    "C_PROJECTPHASE_ID",
    "C_PROJECTTASK_ID",
    "PP_PRODUCT_BOM_ID",
    "M_INOUTLINE_ID",
    "C_DOCTYPE_ID",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
