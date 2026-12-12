---
title: "ADEMPIERE__M_INVENTORY"
order: 848
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.0bdf77
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__M_INVENTORY

The silver table `silver_ADEMPIERE.M_INVENTORY` holds the source table `ADEMPIERE.M_INVENTORY` cleaned and typed for use: 35 column(s) checked by 33 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

Physical Incentory

|  |  |
|---|---|
| Source | [ADEMPIERE.M_INVENTORY](../../../source/data-model/m/m_inventory.md) |
| Bronze | `bronze_idem_ADEMPIERE.M_INVENTORY` |
| Relation | `silver_ADEMPIERE.M_INVENTORY` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__M_INVENTORY.sql` |
| Materialized | table |
| Key | M_INVENTORY_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `M_INVENTORY_ID` | `bigint` | unique, not_null | [ADEMPIERE.M_INVENTORY.M_INVENTORY_ID](../../../source/data-model/m/m_inventory.md) | `latest."m_inventory_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.M_INVENTORY.AD_CLIENT_ID](../../../source/data-model/m/m_inventory.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | [ADEMPIERE.M_INVENTORY.AD_ORG_ID](../../../source/data-model/m/m_inventory.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.M_INVENTORY.ISACTIVE](../../../source/data-model/m/m_inventory.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.M_INVENTORY.CREATED](../../../source/data-model/m/m_inventory.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.M_INVENTORY.CREATEDBY](../../../source/data-model/m/m_inventory.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.M_INVENTORY.UPDATED](../../../source/data-model/m/m_inventory.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.M_INVENTORY.UPDATEDBY](../../../source/data-model/m/m_inventory.md) | `latest."updatedby"` |
| `DOCUMENTNO` | `varchar` | not_null | [ADEMPIERE.M_INVENTORY.DOCUMENTNO](../../../source/data-model/m/m_inventory.md) | `latest."documentno"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.M_INVENTORY.DESCRIPTION](../../../source/data-model/m/m_inventory.md) | `latest."description"` |
| `M_WAREHOUSE_ID` | `bigint` | relationships → ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID" | [ADEMPIERE.M_INVENTORY.M_WAREHOUSE_ID](../../../source/data-model/m/m_inventory.md) | `latest."m_warehouse_id"` |
| `MOVEMENTDATE` | `timestamp(6)` | not_null | [ADEMPIERE.M_INVENTORY.MOVEMENTDATE](../../../source/data-model/m/m_inventory.md) | `latest."movementdate"` |
| `POSTED` | `boolean` | not_null | [ADEMPIERE.M_INVENTORY.POSTED](../../../source/data-model/m/m_inventory.md) | `CASE latest."posted" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `PROCESSED` | `boolean` | not_null | [ADEMPIERE.M_INVENTORY.PROCESSED](../../../source/data-model/m/m_inventory.md) | `CASE latest."processed" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `PROCESSING` | `boolean` |  | [ADEMPIERE.M_INVENTORY.PROCESSING](../../../source/data-model/m/m_inventory.md) | `CASE latest."processing" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `UPDATEQTY` | `boolean` |  | [ADEMPIERE.M_INVENTORY.UPDATEQTY](../../../source/data-model/m/m_inventory.md) | `CASE latest."updateqty" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `GENERATELIST` | `boolean` |  | [ADEMPIERE.M_INVENTORY.GENERATELIST](../../../source/data-model/m/m_inventory.md) | `CASE latest."generatelist" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `M_PERPETUALINV_ID` | `bigint` | relationships → ADEMPIERE__M_PERPETUALINV."M_PERPETUALINV_ID" | [ADEMPIERE.M_INVENTORY.M_PERPETUALINV_ID](../../../source/data-model/m/m_inventory.md) | `latest."m_perpetualinv_id"` |
| `AD_ORGTRX_ID` | `bigint` | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | [ADEMPIERE.M_INVENTORY.AD_ORGTRX_ID](../../../source/data-model/m/m_inventory.md) | `latest."ad_orgtrx_id"` |
| `C_PROJECT_ID` | `bigint` | relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID" | [ADEMPIERE.M_INVENTORY.C_PROJECT_ID](../../../source/data-model/m/m_inventory.md) | `latest."c_project_id"` |
| `C_CAMPAIGN_ID` | `bigint` | relationships → ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID" | [ADEMPIERE.M_INVENTORY.C_CAMPAIGN_ID](../../../source/data-model/m/m_inventory.md) | `latest."c_campaign_id"` |
| `C_ACTIVITY_ID` | `bigint` | relationships → ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID" | [ADEMPIERE.M_INVENTORY.C_ACTIVITY_ID](../../../source/data-model/m/m_inventory.md) | `latest."c_activity_id"` |
| `USER1_ID` | `bigint` | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID" | [ADEMPIERE.M_INVENTORY.USER1_ID](../../../source/data-model/m/m_inventory.md) | `latest."user1_id"` |
| `USER2_ID` | `bigint` | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID" | [ADEMPIERE.M_INVENTORY.USER2_ID](../../../source/data-model/m/m_inventory.md) | `latest."user2_id"` |
| `ISAPPROVED` | `boolean` | not_null | [ADEMPIERE.M_INVENTORY.ISAPPROVED](../../../source/data-model/m/m_inventory.md) | `CASE latest."isapproved" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `DOCSTATUS` | `varchar` | not_null, accepted values `??` Unknown, `AP` Approved, `CL` Closed, `CO` Completed, `DR` Drafted, `IN` Invalid, `IP` In Progress, `NA` Not Approved, `RE` Reversed, `VO` Voided, `WC` Waiting Confirmation, `WP` Waiting Payment | [ADEMPIERE.M_INVENTORY.DOCSTATUS](../../../source/data-model/m/m_inventory.md) | `latest."docstatus"` |
| `DOCACTION` | `varchar` | not_null, accepted values `--` &lt;None&gt;, `AP` Approve, `CL` Close, `CO` Complete, `IN` Invalidate, `PO` Post, `PR` Prepare, `RA` Reverse - Accrual, `RC` Reverse - Correct, `RE` Re-activate, `RJ` Reject, `VO` Void, `WC` Wait Complete, `XL` Unlock | [ADEMPIERE.M_INVENTORY.DOCACTION](../../../source/data-model/m/m_inventory.md) | `latest."docaction"` |
| `APPROVALAMT` | `decimal(38,0)` |  | [ADEMPIERE.M_INVENTORY.APPROVALAMT](../../../source/data-model/m/m_inventory.md) | `latest."approvalamt"` |
| `C_DOCTYPE_ID` | `bigint` | not_null, relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID" | [ADEMPIERE.M_INVENTORY.C_DOCTYPE_ID](../../../source/data-model/m/m_inventory.md) | `latest."c_doctype_id"` |
| `REVERSAL_ID` | `bigint` | relationships → ADEMPIERE__M_INVENTORY."M_INVENTORY_ID" | [ADEMPIERE.M_INVENTORY.REVERSAL_ID](../../../source/data-model/m/m_inventory.md) | `latest."reversal_id"` |
| `PROCESSEDON` | `decimal(38,10)` |  | [ADEMPIERE.M_INVENTORY.PROCESSEDON](../../../source/data-model/m/m_inventory.md) | `latest."processedon"` |
| `M_INVENTORY_UU` | `varchar` |  | [ADEMPIERE.M_INVENTORY.M_INVENTORY_UU](../../../source/data-model/m/m_inventory.md) | `latest."m_inventory_uu"` |
| `COSTINGMETHOD` | `varchar` | accepted values `A` Average PO, `F` Fifo, `I` Average Invoice, `L` Lifo, `S` Standard Costing, `U` User Defined, `i` Last Invoice, `p` Last PO Price, `x` _ | [ADEMPIERE.M_INVENTORY.COSTINGMETHOD](../../../source/data-model/m/m_inventory.md) | `latest."costingmethod"` |
| `C_CONVERSIONTYPE_ID` | `bigint` | relationships → ADEMPIERE__C_CONVERSIONTYPE."C_CONVERSIONTYPE_ID" | [ADEMPIERE.M_INVENTORY.C_CONVERSIONTYPE_ID](../../../source/data-model/m/m_inventory.md) | `latest."c_conversiontype_id"` |
| `C_CURRENCY_ID` | `bigint` | relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID" | [ADEMPIERE.M_INVENTORY.C_CURRENCY_ID](../../../source/data-model/m/m_inventory.md) | `latest."c_currency_id"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `M_INVENTORY_ID` | unique | primary-key | the source's primary key |
| `M_INVENTORY_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | foreign-key | foreign key ADORG_MINVENTORY |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `DOCUMENTNO` | not_null | not-null | the source column is NOT NULL |
| `M_WAREHOUSE_ID` | relationships → ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID" | foreign-key | foreign key MWAREHOUSE_MINVENTORY |
| `MOVEMENTDATE` | not_null | not-null | the source column is NOT NULL |
| `POSTED` | not_null | not-null | the source column is NOT NULL |
| `PROCESSED` | not_null | not-null | the source column is NOT NULL |
| `M_PERPETUALINV_ID` | relationships → ADEMPIERE__M_PERPETUALINV."M_PERPETUALINV_ID" | foreign-key | foreign key MPERPETUALINV_MINVENTORY |
| `AD_ORGTRX_ID` | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | foreign-key | foreign key ADORGTRX_MINVENTORY |
| `C_PROJECT_ID` | relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID" | foreign-key | foreign key CPROJECT_MINVENTORY |
| `C_CAMPAIGN_ID` | relationships → ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID" | foreign-key | foreign key CCAMPAIGN_MINVENTORY |
| `C_ACTIVITY_ID` | relationships → ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID" | foreign-key | foreign key CACTIVITY_MINVENTORY |
| `USER1_ID` | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID" | foreign-key | foreign key CELEMENTVALUEUSER1_MINVENT |
| `USER2_ID` | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID" | foreign-key | foreign key CELEMENTVALUEUSER2_MINVENT |
| `ISAPPROVED` | not_null | not-null | the source column is NOT NULL |
| `DOCSTATUS` | not_null | not-null | the source column is NOT NULL |
| `DOCSTATUS` | accepted values `??` Unknown, `AP` Approved, `CL` Closed, `CO` Completed, `DR` Drafted, `IN` Invalid, `IP` In Progress, `NA` Not Approved, `RE` Reversed, `VO` Voided, `WC` Waiting Confirmation, `WP` Waiting Payment | code-list | the application model's list (code-declared; the dictionary can add values) |
| `DOCACTION` | not_null | not-null | the source column is NOT NULL |
| `DOCACTION` | accepted values `--` &lt;None&gt;, `AP` Approve, `CL` Close, `CO` Complete, `IN` Invalidate, `PO` Post, `PR` Prepare, `RA` Reverse - Accrual, `RC` Reverse - Correct, `RE` Re-activate, `RJ` Reject, `VO` Void, `WC` Wait Complete, `XL` Unlock | code-list | the application model's list (code-declared; the dictionary can add values) |
| `C_DOCTYPE_ID` | not_null | not-null | the source column is NOT NULL |
| `C_DOCTYPE_ID` | relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID" | foreign-key | foreign key CDOCTYPE_MINVENTORY |
| `REVERSAL_ID` | relationships → ADEMPIERE__M_INVENTORY."M_INVENTORY_ID" | foreign-key | foreign key REVERSAL_MINVENTORY |
| `COSTINGMETHOD` | accepted values `A` Average PO, `F` Fifo, `I` Average Invoice, `L` Lifo, `S` Standard Costing, `U` User Defined, `i` Last Invoice, `p` Last PO Price, `x` _ | code-list | the application model's list (code-declared; the dictionary can add values) |
| `C_CONVERSIONTYPE_ID` | relationships → ADEMPIERE__C_CONVERSIONTYPE."C_CONVERSIONTYPE_ID" | foreign-key | foreign key CCONVERSIONTYPE_MINVENTORY |
| `C_CURRENCY_ID` | relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID" | foreign-key | foreign key CCURRENCY_MINVENTORY |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='M_INVENTORY') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'M_INVENTORY') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "M_INVENTORY_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "M_INVENTORY_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "DOCUMENTNO",
    "DESCRIPTION",
    "M_WAREHOUSE_ID",
    "MOVEMENTDATE",
    case "POSTED" when 'Y' then true when 'N' then false end as "POSTED",
    case "PROCESSED" when 'Y' then true when 'N' then false end as "PROCESSED",
    case "PROCESSING" when 'Y' then true when 'N' then false end as "PROCESSING",
    case "UPDATEQTY" when 'Y' then true when 'N' then false end as "UPDATEQTY",
    case "GENERATELIST" when 'Y' then true when 'N' then false end as "GENERATELIST",
    "M_PERPETUALINV_ID",
    "AD_ORGTRX_ID",
    "C_PROJECT_ID",
    "C_CAMPAIGN_ID",
    "C_ACTIVITY_ID",
    "USER1_ID",
    "USER2_ID",
    case "ISAPPROVED" when 'Y' then true when 'N' then false end as "ISAPPROVED",
    "DOCSTATUS",
    "DOCACTION",
    "APPROVALAMT",
    "C_DOCTYPE_ID",
    "REVERSAL_ID",
    "PROCESSEDON",
    "M_INVENTORY_UU",
    "COSTINGMETHOD",
    "C_CONVERSIONTYPE_ID",
    "C_CURRENCY_ID",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
