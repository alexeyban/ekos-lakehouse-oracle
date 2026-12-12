---
title: "ADEMPIERE__M_REQUISITION"
order: 901
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.3e5eeb
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__M_REQUISITION

The silver table `silver_ADEMPIERE.M_REQUISITION` holds the source table `ADEMPIERE.M_REQUISITION` cleaned and typed for use: 27 column(s) checked by 30 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.M_REQUISITION](../../../source/data-model/m/m_requisition.md) |
| Bronze | `bronze_idem_ADEMPIERE.M_REQUISITION` |
| Relation | `silver_ADEMPIERE.M_REQUISITION` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__M_REQUISITION.sql` |
| Materialized | table |
| Key | M_REQUISITION_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `M_REQUISITION_ID` | `bigint` | unique, not_null | [ADEMPIERE.M_REQUISITION.M_REQUISITION_ID](../../../source/data-model/m/m_requisition.md) | `bronze."m_requisition_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.M_REQUISITION.AD_CLIENT_ID](../../../source/data-model/m/m_requisition.md) | `bronze."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.M_REQUISITION.AD_ORG_ID](../../../source/data-model/m/m_requisition.md) | `bronze."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.M_REQUISITION.ISACTIVE](../../../source/data-model/m/m_requisition.md) | `CASE bronze."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.M_REQUISITION.CREATED](../../../source/data-model/m/m_requisition.md) | `bronze."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.M_REQUISITION.CREATEDBY](../../../source/data-model/m/m_requisition.md) | `bronze."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.M_REQUISITION.UPDATED](../../../source/data-model/m/m_requisition.md) | `bronze."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.M_REQUISITION.UPDATEDBY](../../../source/data-model/m/m_requisition.md) | `bronze."updatedby"` |
| `DOCUMENTNO` | `varchar` | not_null | [ADEMPIERE.M_REQUISITION.DOCUMENTNO](../../../source/data-model/m/m_requisition.md) | `bronze."documentno"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.M_REQUISITION.DESCRIPTION](../../../source/data-model/m/m_requisition.md) | `bronze."description"` |
| `HELP` | `varchar` |  | [ADEMPIERE.M_REQUISITION.HELP](../../../source/data-model/m/m_requisition.md) | `bronze."help"` |
| `AD_USER_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_USER."AD_USER_ID" | [ADEMPIERE.M_REQUISITION.AD_USER_ID](../../../source/data-model/m/m_requisition.md) | `bronze."ad_user_id"` |
| `M_PRICELIST_ID` | `bigint` | not_null, relationships → ADEMPIERE__M_PRICELIST."M_PRICELIST_ID" | [ADEMPIERE.M_REQUISITION.M_PRICELIST_ID](../../../source/data-model/m/m_requisition.md) | `bronze."m_pricelist_id"` |
| `M_WAREHOUSE_ID` | `bigint` | not_null, relationships → ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID" | [ADEMPIERE.M_REQUISITION.M_WAREHOUSE_ID](../../../source/data-model/m/m_requisition.md) | `bronze."m_warehouse_id"` |
| `ISAPPROVED` | `boolean` | not_null | [ADEMPIERE.M_REQUISITION.ISAPPROVED](../../../source/data-model/m/m_requisition.md) | `CASE bronze."isapproved" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `PRIORITYRULE` | `varchar` | not_null, accepted values `1` Urgent, `3` High, `5` Medium, `7` Low, `9` Minor | [ADEMPIERE.M_REQUISITION.PRIORITYRULE](../../../source/data-model/m/m_requisition.md) | `bronze."priorityrule"` |
| `DATEREQUIRED` | `timestamp(6)` | not_null | [ADEMPIERE.M_REQUISITION.DATEREQUIRED](../../../source/data-model/m/m_requisition.md) | `bronze."daterequired"` |
| `TOTALLINES` | `decimal(38,2)` | not_null | [ADEMPIERE.M_REQUISITION.TOTALLINES](../../../source/data-model/m/m_requisition.md) | `bronze."totallines"` |
| `DOCACTION` | `varchar` | not_null, accepted values `--` &lt;None&gt;, `AP` Approve, `CL` Close, `CO` Complete, `IN` Invalidate, `PO` Post, `PR` Prepare, `RA` Reverse - Accrual, `RC` Reverse - Correct, `RE` Re-activate, `RJ` Reject, `VO` Void, `WC` Wait Complete, `XL` Unlock | [ADEMPIERE.M_REQUISITION.DOCACTION](../../../source/data-model/m/m_requisition.md) | `bronze."docaction"` |
| `DOCSTATUS` | `varchar` | not_null, accepted values `??` Unknown, `AP` Approved, `CL` Closed, `CO` Completed, `DR` Drafted, `IN` Invalid, `IP` In Progress, `NA` Not Approved, `RE` Reversed, `VO` Voided, `WC` Waiting Confirmation, `WP` Waiting Payment | [ADEMPIERE.M_REQUISITION.DOCSTATUS](../../../source/data-model/m/m_requisition.md) | `bronze."docstatus"` |
| `PROCESSING` | `boolean` |  | [ADEMPIERE.M_REQUISITION.PROCESSING](../../../source/data-model/m/m_requisition.md) | `CASE bronze."processing" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `PROCESSED` | `boolean` | not_null | [ADEMPIERE.M_REQUISITION.PROCESSED](../../../source/data-model/m/m_requisition.md) | `CASE bronze."processed" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `POSTED` | `boolean` | not_null | [ADEMPIERE.M_REQUISITION.POSTED](../../../source/data-model/m/m_requisition.md) | `CASE bronze."posted" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `DATEDOC` | `timestamp(6)` | not_null | [ADEMPIERE.M_REQUISITION.DATEDOC](../../../source/data-model/m/m_requisition.md) | `bronze."datedoc"` |
| `C_DOCTYPE_ID` | `bigint` | not_null, relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID" | [ADEMPIERE.M_REQUISITION.C_DOCTYPE_ID](../../../source/data-model/m/m_requisition.md) | `bronze."c_doctype_id"` |
| `PROCESSEDON` | `decimal(38,0)` |  | [ADEMPIERE.M_REQUISITION.PROCESSEDON](../../../source/data-model/m/m_requisition.md) | `bronze."processedon"` |
| `M_REQUISITION_UU` | `varchar` |  | [ADEMPIERE.M_REQUISITION.M_REQUISITION_UU](../../../source/data-model/m/m_requisition.md) | `bronze."m_requisition_uu"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `M_REQUISITION_ID` | unique | primary-key | the source's primary key |
| `M_REQUISITION_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `DOCUMENTNO` | not_null | not-null | the source column is NOT NULL |
| `AD_USER_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_USER_ID` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | foreign-key | foreign key ADUSER_MREQUISITION |
| `M_PRICELIST_ID` | not_null | not-null | the source column is NOT NULL |
| `M_PRICELIST_ID` | relationships → ADEMPIERE__M_PRICELIST."M_PRICELIST_ID" | foreign-key | foreign key MPROCELIST_MREQUISITION |
| `M_WAREHOUSE_ID` | not_null | not-null | the source column is NOT NULL |
| `M_WAREHOUSE_ID` | relationships → ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID" | foreign-key | foreign key MWAREHOUSE_MREQUISITION |
| `ISAPPROVED` | not_null | not-null | the source column is NOT NULL |
| `PRIORITYRULE` | not_null | not-null | the source column is NOT NULL |
| `PRIORITYRULE` | accepted values `1` Urgent, `3` High, `5` Medium, `7` Low, `9` Minor | code-list | the application model's list (code-declared; the dictionary can add values) |
| `DATEREQUIRED` | not_null | not-null | the source column is NOT NULL |
| `TOTALLINES` | not_null | not-null | the source column is NOT NULL |
| `DOCACTION` | not_null | not-null | the source column is NOT NULL |
| `DOCACTION` | accepted values `--` &lt;None&gt;, `AP` Approve, `CL` Close, `CO` Complete, `IN` Invalidate, `PO` Post, `PR` Prepare, `RA` Reverse - Accrual, `RC` Reverse - Correct, `RE` Re-activate, `RJ` Reject, `VO` Void, `WC` Wait Complete, `XL` Unlock | code-list | the application model's list (code-declared; the dictionary can add values) |
| `DOCSTATUS` | not_null | not-null | the source column is NOT NULL |
| `DOCSTATUS` | accepted values `??` Unknown, `AP` Approved, `CL` Closed, `CO` Completed, `DR` Drafted, `IN` Invalid, `IP` In Progress, `NA` Not Approved, `RE` Reversed, `VO` Voided, `WC` Waiting Confirmation, `WP` Waiting Payment | code-list | the application model's list (code-declared; the dictionary can add values) |
| `PROCESSED` | not_null | not-null | the source column is NOT NULL |
| `POSTED` | not_null | not-null | the source column is NOT NULL |
| `DATEDOC` | not_null | not-null | the source column is NOT NULL |
| `C_DOCTYPE_ID` | not_null | not-null | the source column is NOT NULL |
| `C_DOCTYPE_ID` | relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID" | foreign-key | foreign key CDOCTYPE_MREQUISITION |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='M_REQUISITION') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'M_REQUISITION') }}
)

select
    "M_REQUISITION_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "DOCUMENTNO",
    "DESCRIPTION",
    "HELP",
    "AD_USER_ID",
    "M_PRICELIST_ID",
    "M_WAREHOUSE_ID",
    case "ISAPPROVED" when 'Y' then true when 'N' then false end as "ISAPPROVED",
    "PRIORITYRULE",
    "DATEREQUIRED",
    "TOTALLINES",
    "DOCACTION",
    "DOCSTATUS",
    case "PROCESSING" when 'Y' then true when 'N' then false end as "PROCESSING",
    case "PROCESSED" when 'Y' then true when 'N' then false end as "PROCESSED",
    case "POSTED" when 'Y' then true when 'N' then false end as "POSTED",
    "DATEDOC",
    "C_DOCTYPE_ID",
    "PROCESSEDON",
    "M_REQUISITION_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from bronze
```
