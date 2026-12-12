---
title: "ADEMPIERE__M_INOUTCONFIRM"
order: 844
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.046d54
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__M_INOUTCONFIRM

The silver table `silver_ADEMPIERE.M_INOUTCONFIRM` holds the source table `ADEMPIERE.M_INOUTCONFIRM` cleaned and typed for use: 25 column(s) checked by 24 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.M_INOUTCONFIRM](../../../source/data-model/m/m_inoutconfirm.md) |
| Bronze | `bronze_idem_ADEMPIERE.M_INOUTCONFIRM` |
| Relation | `silver_ADEMPIERE.M_INOUTCONFIRM` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__M_INOUTCONFIRM.sql` |
| Materialized | table |
| Key | M_INOUTCONFIRM_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `M_INOUTCONFIRM_ID` | `bigint` | unique, not_null | [ADEMPIERE.M_INOUTCONFIRM.M_INOUTCONFIRM_ID](../../../source/data-model/m/m_inoutconfirm.md) | `latest."m_inoutconfirm_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.M_INOUTCONFIRM.AD_CLIENT_ID](../../../source/data-model/m/m_inoutconfirm.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.M_INOUTCONFIRM.AD_ORG_ID](../../../source/data-model/m/m_inoutconfirm.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.M_INOUTCONFIRM.ISACTIVE](../../../source/data-model/m/m_inoutconfirm.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.M_INOUTCONFIRM.CREATED](../../../source/data-model/m/m_inoutconfirm.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.M_INOUTCONFIRM.CREATEDBY](../../../source/data-model/m/m_inoutconfirm.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.M_INOUTCONFIRM.UPDATED](../../../source/data-model/m/m_inoutconfirm.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.M_INOUTCONFIRM.UPDATEDBY](../../../source/data-model/m/m_inoutconfirm.md) | `latest."updatedby"` |
| `DOCUMENTNO` | `varchar` | not_null | [ADEMPIERE.M_INOUTCONFIRM.DOCUMENTNO](../../../source/data-model/m/m_inoutconfirm.md) | `latest."documentno"` |
| `M_INOUT_ID` | `bigint` | not_null, relationships → ADEMPIERE__M_INOUT."M_INOUT_ID" | [ADEMPIERE.M_INOUTCONFIRM.M_INOUT_ID](../../../source/data-model/m/m_inoutconfirm.md) | `latest."m_inout_id"` |
| `CONFIRMTYPE` | `varchar` | not_null, accepted values `DS` Drop Ship Confirm, `PC` Pick/QA Confirm, `SC` Ship/Receipt Confirm, `XC` Customer Confirmation, `XV` Vendor Confirmation | [ADEMPIERE.M_INOUTCONFIRM.CONFIRMTYPE](../../../source/data-model/m/m_inoutconfirm.md) | `latest."confirmtype"` |
| `ISAPPROVED` | `boolean` | not_null | [ADEMPIERE.M_INOUTCONFIRM.ISAPPROVED](../../../source/data-model/m/m_inoutconfirm.md) | `CASE latest."isapproved" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.M_INOUTCONFIRM.DESCRIPTION](../../../source/data-model/m/m_inoutconfirm.md) | `latest."description"` |
| `PROCESSING` | `boolean` |  | [ADEMPIERE.M_INOUTCONFIRM.PROCESSING](../../../source/data-model/m/m_inoutconfirm.md) | `CASE latest."processing" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `PROCESSED` | `boolean` | not_null | [ADEMPIERE.M_INOUTCONFIRM.PROCESSED](../../../source/data-model/m/m_inoutconfirm.md) | `CASE latest."processed" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATEPACKAGE` | `varchar` |  | [ADEMPIERE.M_INOUTCONFIRM.CREATEPACKAGE](../../../source/data-model/m/m_inoutconfirm.md) | `latest."createpackage"` |
| `ISCANCELLED` | `boolean` | not_null | [ADEMPIERE.M_INOUTCONFIRM.ISCANCELLED](../../../source/data-model/m/m_inoutconfirm.md) | `CASE latest."iscancelled" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `DOCSTATUS` | `varchar` | not_null, accepted values `??` Unknown, `AP` Approved, `CL` Closed, `CO` Completed, `DR` Drafted, `IN` Invalid, `IP` In Progress, `NA` Not Approved, `RE` Reversed, `VO` Voided, `WC` Waiting Confirmation, `WP` Waiting Payment | [ADEMPIERE.M_INOUTCONFIRM.DOCSTATUS](../../../source/data-model/m/m_inoutconfirm.md) | `latest."docstatus"` |
| `DOCACTION` | `varchar` | not_null, accepted values `--` &lt;None&gt;, `AP` Approve, `CL` Close, `CO` Complete, `IN` Invalidate, `PO` Post, `PR` Prepare, `RA` Reverse - Accrual, `RC` Reverse - Correct, `RE` Re-activate, `RJ` Reject, `VO` Void, `WC` Wait Complete, `XL` Unlock | [ADEMPIERE.M_INOUTCONFIRM.DOCACTION](../../../source/data-model/m/m_inoutconfirm.md) | `latest."docaction"` |
| `ISINDISPUTE` | `boolean` | not_null | [ADEMPIERE.M_INOUTCONFIRM.ISINDISPUTE](../../../source/data-model/m/m_inoutconfirm.md) | `CASE latest."isindispute" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `M_INVENTORY_ID` | `bigint` | relationships → ADEMPIERE__M_INVENTORY."M_INVENTORY_ID" | [ADEMPIERE.M_INOUTCONFIRM.M_INVENTORY_ID](../../../source/data-model/m/m_inoutconfirm.md) | `latest."m_inventory_id"` |
| `C_INVOICE_ID` | `bigint` | relationships → ADEMPIERE__C_INVOICE."C_INVOICE_ID" | [ADEMPIERE.M_INOUTCONFIRM.C_INVOICE_ID](../../../source/data-model/m/m_inoutconfirm.md) | `latest."c_invoice_id"` |
| `APPROVALAMT` | `decimal(38,10)` |  | [ADEMPIERE.M_INOUTCONFIRM.APPROVALAMT](../../../source/data-model/m/m_inoutconfirm.md) | `latest."approvalamt"` |
| `CONFIRMATIONNO` | `varchar` |  | [ADEMPIERE.M_INOUTCONFIRM.CONFIRMATIONNO](../../../source/data-model/m/m_inoutconfirm.md) | `latest."confirmationno"` |
| `M_INOUTCONFIRM_UU` | `varchar` |  | [ADEMPIERE.M_INOUTCONFIRM.M_INOUTCONFIRM_UU](../../../source/data-model/m/m_inoutconfirm.md) | `latest."m_inoutconfirm_uu"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `M_INOUTCONFIRM_ID` | unique | primary-key | the source's primary key |
| `M_INOUTCONFIRM_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `DOCUMENTNO` | not_null | not-null | the source column is NOT NULL |
| `M_INOUT_ID` | not_null | not-null | the source column is NOT NULL |
| `M_INOUT_ID` | relationships → ADEMPIERE__M_INOUT."M_INOUT_ID" | foreign-key | foreign key MINOUT_MINOUTCONFIRM |
| `CONFIRMTYPE` | not_null | not-null | the source column is NOT NULL |
| `CONFIRMTYPE` | accepted values `DS` Drop Ship Confirm, `PC` Pick/QA Confirm, `SC` Ship/Receipt Confirm, `XC` Customer Confirmation, `XV` Vendor Confirmation | code-list | the application model's list (code-declared; the dictionary can add values) |
| `ISAPPROVED` | not_null | not-null | the source column is NOT NULL |
| `PROCESSED` | not_null | not-null | the source column is NOT NULL |
| `ISCANCELLED` | not_null | not-null | the source column is NOT NULL |
| `DOCSTATUS` | not_null | not-null | the source column is NOT NULL |
| `DOCSTATUS` | accepted values `??` Unknown, `AP` Approved, `CL` Closed, `CO` Completed, `DR` Drafted, `IN` Invalid, `IP` In Progress, `NA` Not Approved, `RE` Reversed, `VO` Voided, `WC` Waiting Confirmation, `WP` Waiting Payment | code-list | the application model's list (code-declared; the dictionary can add values) |
| `DOCACTION` | not_null | not-null | the source column is NOT NULL |
| `DOCACTION` | accepted values `--` &lt;None&gt;, `AP` Approve, `CL` Close, `CO` Complete, `IN` Invalidate, `PO` Post, `PR` Prepare, `RA` Reverse - Accrual, `RC` Reverse - Correct, `RE` Re-activate, `RJ` Reject, `VO` Void, `WC` Wait Complete, `XL` Unlock | code-list | the application model's list (code-declared; the dictionary can add values) |
| `ISINDISPUTE` | not_null | not-null | the source column is NOT NULL |
| `M_INVENTORY_ID` | relationships → ADEMPIERE__M_INVENTORY."M_INVENTORY_ID" | foreign-key | foreign key MINVENTORY_MINOUTCONFIRM |
| `C_INVOICE_ID` | relationships → ADEMPIERE__C_INVOICE."C_INVOICE_ID" | foreign-key | foreign key CINVOICE_MINOUTCONFIRM |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='M_INOUTCONFIRM') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'M_INOUTCONFIRM') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "M_INOUTCONFIRM_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "M_INOUTCONFIRM_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "DOCUMENTNO",
    "M_INOUT_ID",
    "CONFIRMTYPE",
    case "ISAPPROVED" when 'Y' then true when 'N' then false end as "ISAPPROVED",
    "DESCRIPTION",
    case "PROCESSING" when 'Y' then true when 'N' then false end as "PROCESSING",
    case "PROCESSED" when 'Y' then true when 'N' then false end as "PROCESSED",
    "CREATEPACKAGE",
    case "ISCANCELLED" when 'Y' then true when 'N' then false end as "ISCANCELLED",
    "DOCSTATUS",
    "DOCACTION",
    case "ISINDISPUTE" when 'Y' then true when 'N' then false end as "ISINDISPUTE",
    "M_INVENTORY_ID",
    "C_INVOICE_ID",
    "APPROVALAMT",
    "CONFIRMATIONNO",
    "M_INOUTCONFIRM_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
