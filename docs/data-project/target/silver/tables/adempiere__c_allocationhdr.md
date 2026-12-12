---
title: "ADEMPIERE__C_ALLOCATIONHDR"
order: 557
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.4f8587
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__C_ALLOCATIONHDR

The silver table `silver_ADEMPIERE.C_ALLOCATIONHDR` holds the source table `ADEMPIERE.C_ALLOCATIONHDR` cleaned and typed for use: 25 column(s) checked by 25 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.C_ALLOCATIONHDR](../../../source/data-model/c/c_allocationhdr.md) |
| Bronze | `bronze_idem_ADEMPIERE.C_ALLOCATIONHDR` |
| Relation | `silver_ADEMPIERE.C_ALLOCATIONHDR` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__C_ALLOCATIONHDR.sql` |
| Materialized | table |
| Key | C_ALLOCATIONHDR_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `C_ALLOCATIONHDR_ID` | `bigint` | unique, not_null | [ADEMPIERE.C_ALLOCATIONHDR.C_ALLOCATIONHDR_ID](../../../source/data-model/c/c_allocationhdr.md) | `bronze."c_allocationhdr_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.C_ALLOCATIONHDR.AD_CLIENT_ID](../../../source/data-model/c/c_allocationhdr.md) | `bronze."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.C_ALLOCATIONHDR.AD_ORG_ID](../../../source/data-model/c/c_allocationhdr.md) | `bronze."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.C_ALLOCATIONHDR.ISACTIVE](../../../source/data-model/c/c_allocationhdr.md) | `CASE bronze."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.C_ALLOCATIONHDR.CREATED](../../../source/data-model/c/c_allocationhdr.md) | `bronze."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.C_ALLOCATIONHDR.CREATEDBY](../../../source/data-model/c/c_allocationhdr.md) | `bronze."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.C_ALLOCATIONHDR.UPDATED](../../../source/data-model/c/c_allocationhdr.md) | `bronze."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.C_ALLOCATIONHDR.UPDATEDBY](../../../source/data-model/c/c_allocationhdr.md) | `bronze."updatedby"` |
| `DOCUMENTNO` | `varchar` | not_null | [ADEMPIERE.C_ALLOCATIONHDR.DOCUMENTNO](../../../source/data-model/c/c_allocationhdr.md) | `bronze."documentno"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.C_ALLOCATIONHDR.DESCRIPTION](../../../source/data-model/c/c_allocationhdr.md) | `bronze."description"` |
| `DATETRX` | `timestamp(6)` | not_null | [ADEMPIERE.C_ALLOCATIONHDR.DATETRX](../../../source/data-model/c/c_allocationhdr.md) | `bronze."datetrx"` |
| `DATEACCT` | `timestamp(6)` | not_null | [ADEMPIERE.C_ALLOCATIONHDR.DATEACCT](../../../source/data-model/c/c_allocationhdr.md) | `bronze."dateacct"` |
| `C_CURRENCY_ID` | `bigint` | not_null, relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID" | [ADEMPIERE.C_ALLOCATIONHDR.C_CURRENCY_ID](../../../source/data-model/c/c_allocationhdr.md) | `bronze."c_currency_id"` |
| `APPROVALAMT` | `decimal(38,1)` | not_null | [ADEMPIERE.C_ALLOCATIONHDR.APPROVALAMT](../../../source/data-model/c/c_allocationhdr.md) | `bronze."approvalamt"` |
| `ISMANUAL` | `boolean` | not_null | [ADEMPIERE.C_ALLOCATIONHDR.ISMANUAL](../../../source/data-model/c/c_allocationhdr.md) | `CASE bronze."ismanual" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `DOCSTATUS` | `varchar` | not_null, accepted values `??` Unknown, `AP` Approved, `CL` Closed, `CO` Completed, `DR` Drafted, `IN` Invalid, `IP` In Progress, `NA` Not Approved, `RE` Reversed, `VO` Voided, `WC` Waiting Confirmation, `WP` Waiting Payment | [ADEMPIERE.C_ALLOCATIONHDR.DOCSTATUS](../../../source/data-model/c/c_allocationhdr.md) | `bronze."docstatus"` |
| `DOCACTION` | `varchar` | not_null, accepted values `--` &lt;None&gt;, `AP` Approve, `CL` Close, `CO` Complete, `IN` Invalidate, `PO` Post, `PR` Prepare, `RA` Reverse - Accrual, `RC` Reverse - Correct, `RE` Re-activate, `RJ` Reject, `VO` Void, `WC` Wait Complete, `XL` Unlock | [ADEMPIERE.C_ALLOCATIONHDR.DOCACTION](../../../source/data-model/c/c_allocationhdr.md) | `bronze."docaction"` |
| `ISAPPROVED` | `boolean` | not_null | [ADEMPIERE.C_ALLOCATIONHDR.ISAPPROVED](../../../source/data-model/c/c_allocationhdr.md) | `CASE bronze."isapproved" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `PROCESSING` | `boolean` |  | [ADEMPIERE.C_ALLOCATIONHDR.PROCESSING](../../../source/data-model/c/c_allocationhdr.md) | `CASE bronze."processing" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `PROCESSED` | `boolean` | not_null | [ADEMPIERE.C_ALLOCATIONHDR.PROCESSED](../../../source/data-model/c/c_allocationhdr.md) | `CASE bronze."processed" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `POSTED` | `boolean` | not_null | [ADEMPIERE.C_ALLOCATIONHDR.POSTED](../../../source/data-model/c/c_allocationhdr.md) | `CASE bronze."posted" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `PROCESSEDON` | `decimal(38,0)` |  | [ADEMPIERE.C_ALLOCATIONHDR.PROCESSEDON](../../../source/data-model/c/c_allocationhdr.md) | `bronze."processedon"` |
| `C_ALLOCATIONHDR_UU` | `varchar` |  | [ADEMPIERE.C_ALLOCATIONHDR.C_ALLOCATIONHDR_UU](../../../source/data-model/c/c_allocationhdr.md) | `bronze."c_allocationhdr_uu"` |
| `REVERSAL_ID` | `bigint` | relationships → ADEMPIERE__C_ALLOCATIONHDR."C_ALLOCATIONHDR_ID" | [ADEMPIERE.C_ALLOCATIONHDR.REVERSAL_ID](../../../source/data-model/c/c_allocationhdr.md) | `bronze."reversal_id"` |
| `C_DOCTYPE_ID` | `bigint` | relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID" | [ADEMPIERE.C_ALLOCATIONHDR.C_DOCTYPE_ID](../../../source/data-model/c/c_allocationhdr.md) | `bronze."c_doctype_id"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `C_ALLOCATIONHDR_ID` | unique | primary-key | the source's primary key |
| `C_ALLOCATIONHDR_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `DOCUMENTNO` | not_null | not-null | the source column is NOT NULL |
| `DATETRX` | not_null | not-null | the source column is NOT NULL |
| `DATEACCT` | not_null | not-null | the source column is NOT NULL |
| `C_CURRENCY_ID` | not_null | not-null | the source column is NOT NULL |
| `C_CURRENCY_ID` | relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID" | foreign-key | foreign key CCURRENCY_CALLOCATION |
| `APPROVALAMT` | not_null | not-null | the source column is NOT NULL |
| `ISMANUAL` | not_null | not-null | the source column is NOT NULL |
| `DOCSTATUS` | not_null | not-null | the source column is NOT NULL |
| `DOCSTATUS` | accepted values `??` Unknown, `AP` Approved, `CL` Closed, `CO` Completed, `DR` Drafted, `IN` Invalid, `IP` In Progress, `NA` Not Approved, `RE` Reversed, `VO` Voided, `WC` Waiting Confirmation, `WP` Waiting Payment | code-list | the application model's list (code-declared; the dictionary can add values) |
| `DOCACTION` | not_null | not-null | the source column is NOT NULL |
| `DOCACTION` | accepted values `--` &lt;None&gt;, `AP` Approve, `CL` Close, `CO` Complete, `IN` Invalidate, `PO` Post, `PR` Prepare, `RA` Reverse - Accrual, `RC` Reverse - Correct, `RE` Re-activate, `RJ` Reject, `VO` Void, `WC` Wait Complete, `XL` Unlock | code-list | the application model's list (code-declared; the dictionary can add values) |
| `ISAPPROVED` | not_null | not-null | the source column is NOT NULL |
| `PROCESSED` | not_null | not-null | the source column is NOT NULL |
| `POSTED` | not_null | not-null | the source column is NOT NULL |
| `REVERSAL_ID` | relationships → ADEMPIERE__C_ALLOCATIONHDR."C_ALLOCATIONHDR_ID" | foreign-key | foreign key REVERSAL_CALLOCATIONHDR |
| `C_DOCTYPE_ID` | relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID" | foreign-key | foreign key CDOCTYPE_CALLOCATIONHDR |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='C_ALLOCATIONHDR') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'C_ALLOCATIONHDR') }}
)

select
    "C_ALLOCATIONHDR_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "DOCUMENTNO",
    "DESCRIPTION",
    "DATETRX",
    "DATEACCT",
    "C_CURRENCY_ID",
    "APPROVALAMT",
    case "ISMANUAL" when 'Y' then true when 'N' then false end as "ISMANUAL",
    "DOCSTATUS",
    "DOCACTION",
    case "ISAPPROVED" when 'Y' then true when 'N' then false end as "ISAPPROVED",
    case "PROCESSING" when 'Y' then true when 'N' then false end as "PROCESSING",
    case "PROCESSED" when 'Y' then true when 'N' then false end as "PROCESSED",
    case "POSTED" when 'Y' then true when 'N' then false end as "POSTED",
    "PROCESSEDON",
    "C_ALLOCATIONHDR_UU",
    "REVERSAL_ID",
    "C_DOCTYPE_ID",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from bronze
```
