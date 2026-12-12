---
title: "ADEMPIERE__M_RMA"
order: 903
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.a63533
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__M_RMA

The silver table `silver_ADEMPIERE.M_RMA` holds the source table `ADEMPIERE.M_RMA` cleaned and typed for use: 31 column(s) checked by 29 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.M_RMA](../../../source/data-model/m/m_rma.md) |
| Bronze | `bronze_idem_ADEMPIERE.M_RMA` |
| Relation | `silver_ADEMPIERE.M_RMA` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__M_RMA.sql` |
| Materialized | table |
| Key | M_RMA_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `M_RMA_ID` | `bigint` | unique, not_null | [ADEMPIERE.M_RMA.M_RMA_ID](../../../source/data-model/m/m_rma.md) | `bronze."m_rma_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.M_RMA.AD_CLIENT_ID](../../../source/data-model/m/m_rma.md) | `bronze."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.M_RMA.AD_ORG_ID](../../../source/data-model/m/m_rma.md) | `bronze."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.M_RMA.ISACTIVE](../../../source/data-model/m/m_rma.md) | `CASE bronze."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.M_RMA.CREATED](../../../source/data-model/m/m_rma.md) | `bronze."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.M_RMA.CREATEDBY](../../../source/data-model/m/m_rma.md) | `bronze."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.M_RMA.UPDATED](../../../source/data-model/m/m_rma.md) | `bronze."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.M_RMA.UPDATEDBY](../../../source/data-model/m/m_rma.md) | `bronze."updatedby"` |
| `DOCUMENTNO` | `varchar` | not_null | [ADEMPIERE.M_RMA.DOCUMENTNO](../../../source/data-model/m/m_rma.md) | `bronze."documentno"` |
| `NAME` | `varchar` | not_null | [ADEMPIERE.M_RMA.NAME](../../../source/data-model/m/m_rma.md) | `bronze."name"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.M_RMA.DESCRIPTION](../../../source/data-model/m/m_rma.md) | `bronze."description"` |
| `INOUT_ID` | `bigint` | not_null, relationships → ADEMPIERE__M_INOUT."M_INOUT_ID" | [ADEMPIERE.M_RMA.INOUT_ID](../../../source/data-model/m/m_rma.md) | `bronze."inout_id"` |
| `PROCESSING` | `boolean` |  | [ADEMPIERE.M_RMA.PROCESSING](../../../source/data-model/m/m_rma.md) | `CASE bronze."processing" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `PROCESSED` | `boolean` | not_null | [ADEMPIERE.M_RMA.PROCESSED](../../../source/data-model/m/m_rma.md) | `CASE bronze."processed" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `C_ORDER_ID` | `bigint` | relationships → ADEMPIERE__C_ORDER."C_ORDER_ID" | [ADEMPIERE.M_RMA.C_ORDER_ID](../../../source/data-model/m/m_rma.md) | `bronze."c_order_id"` |
| `C_DOCTYPE_ID` | `bigint` | not_null, relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID" | [ADEMPIERE.M_RMA.C_DOCTYPE_ID](../../../source/data-model/m/m_rma.md) | `bronze."c_doctype_id"` |
| `SALESREP_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_USER."AD_USER_ID" | [ADEMPIERE.M_RMA.SALESREP_ID](../../../source/data-model/m/m_rma.md) | `bronze."salesrep_id"` |
| `DOCACTION` | `varchar` | not_null, accepted values `--` &lt;None&gt;, `AP` Approve, `CL` Close, `CO` Complete, `IN` Invalidate, `PO` Post, `PR` Prepare, `RA` Reverse - Accrual, `RC` Reverse - Correct, `RE` Re-activate, `RJ` Reject, `VO` Void, `WC` Wait Complete, `XL` Unlock | [ADEMPIERE.M_RMA.DOCACTION](../../../source/data-model/m/m_rma.md) | `bronze."docaction"` |
| `DOCSTATUS` | `varchar` | not_null, accepted values `??` Unknown, `AP` Approved, `CL` Closed, `CO` Completed, `DR` Drafted, `IN` Invalid, `IP` In Progress, `NA` Not Approved, `RE` Reversed, `VO` Voided, `WC` Waiting Confirmation, `WP` Waiting Payment | [ADEMPIERE.M_RMA.DOCSTATUS](../../../source/data-model/m/m_rma.md) | `bronze."docstatus"` |
| `ISAPPROVED` | `boolean` | not_null | [ADEMPIERE.M_RMA.ISAPPROVED](../../../source/data-model/m/m_rma.md) | `CASE bronze."isapproved" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `AMT` | `decimal(38,2)` |  | [ADEMPIERE.M_RMA.AMT](../../../source/data-model/m/m_rma.md) | `bronze."amt"` |
| `M_RMATYPE_ID` | `bigint` | relationships → ADEMPIERE__M_RMATYPE."M_RMATYPE_ID" | [ADEMPIERE.M_RMA.M_RMATYPE_ID](../../../source/data-model/m/m_rma.md) | `bronze."m_rmatype_id"` |
| `HELP` | `varchar` |  | [ADEMPIERE.M_RMA.HELP](../../../source/data-model/m/m_rma.md) | `bronze."help"` |
| `C_CURRENCY_ID` | `bigint` | relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID" | [ADEMPIERE.M_RMA.C_CURRENCY_ID](../../../source/data-model/m/m_rma.md) | `bronze."c_currency_id"` |
| `C_BPARTNER_ID` | `bigint` | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | [ADEMPIERE.M_RMA.C_BPARTNER_ID](../../../source/data-model/m/m_rma.md) | `bronze."c_bpartner_id"` |
| `ISSOTRX` | `boolean` | not_null | [ADEMPIERE.M_RMA.ISSOTRX](../../../source/data-model/m/m_rma.md) | `CASE bronze."issotrx" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `GENERATETO` | `varchar` |  | [ADEMPIERE.M_RMA.GENERATETO](../../../source/data-model/m/m_rma.md) | `bronze."generateto"` |
| `REF_RMA_ID` | `bigint` | relationships → ADEMPIERE__M_RMA."M_RMA_ID" | [ADEMPIERE.M_RMA.REF_RMA_ID](../../../source/data-model/m/m_rma.md) | `bronze."ref_rma_id"` |
| `M_RMA_UU` | `varchar` |  | [ADEMPIERE.M_RMA.M_RMA_UU](../../../source/data-model/m/m_rma.md) | `bronze."m_rma_uu"` |
| `CREATEFROM` | `varchar` |  | [ADEMPIERE.M_RMA.CREATEFROM](../../../source/data-model/m/m_rma.md) | `bronze."createfrom"` |
| `CREATELINESFROM` | `varchar` |  | [ADEMPIERE.M_RMA.CREATELINESFROM](../../../source/data-model/m/m_rma.md) | `bronze."createlinesfrom"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `M_RMA_ID` | unique | primary-key | the source's primary key |
| `M_RMA_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `DOCUMENTNO` | not_null | not-null | the source column is NOT NULL |
| `NAME` | not_null | not-null | the source column is NOT NULL |
| `INOUT_ID` | not_null | not-null | the source column is NOT NULL |
| `INOUT_ID` | relationships → ADEMPIERE__M_INOUT."M_INOUT_ID" | foreign-key | foreign key MINOUT_MRMA |
| `PROCESSED` | not_null | not-null | the source column is NOT NULL |
| `C_ORDER_ID` | relationships → ADEMPIERE__C_ORDER."C_ORDER_ID" | foreign-key | foreign key CORDER_MRMA |
| `C_DOCTYPE_ID` | not_null | not-null | the source column is NOT NULL |
| `C_DOCTYPE_ID` | relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID" | foreign-key | foreign key CDOCTYPE_MRMA |
| `SALESREP_ID` | not_null | not-null | the source column is NOT NULL |
| `SALESREP_ID` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | foreign-key | foreign key SALESREP_MRMA |
| `DOCACTION` | not_null | not-null | the source column is NOT NULL |
| `DOCACTION` | accepted values `--` &lt;None&gt;, `AP` Approve, `CL` Close, `CO` Complete, `IN` Invalidate, `PO` Post, `PR` Prepare, `RA` Reverse - Accrual, `RC` Reverse - Correct, `RE` Re-activate, `RJ` Reject, `VO` Void, `WC` Wait Complete, `XL` Unlock | code-list | the application model's list (code-declared; the dictionary can add values) |
| `DOCSTATUS` | not_null | not-null | the source column is NOT NULL |
| `DOCSTATUS` | accepted values `??` Unknown, `AP` Approved, `CL` Closed, `CO` Completed, `DR` Drafted, `IN` Invalid, `IP` In Progress, `NA` Not Approved, `RE` Reversed, `VO` Voided, `WC` Waiting Confirmation, `WP` Waiting Payment | code-list | the application model's list (code-declared; the dictionary can add values) |
| `ISAPPROVED` | not_null | not-null | the source column is NOT NULL |
| `M_RMATYPE_ID` | relationships → ADEMPIERE__M_RMATYPE."M_RMATYPE_ID" | foreign-key | foreign key MRMATYPE_MRMA |
| `C_CURRENCY_ID` | relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID" | foreign-key | foreign key CCURRENCY_MRMA |
| `C_BPARTNER_ID` | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | foreign-key | foreign key CBPARTNER_MRMA |
| `ISSOTRX` | not_null | not-null | the source column is NOT NULL |
| `REF_RMA_ID` | relationships → ADEMPIERE__M_RMA."M_RMA_ID" | foreign-key | foreign key REFRMA_MRMA |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='M_RMA') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'M_RMA') }}
)

select
    "M_RMA_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "DOCUMENTNO",
    "NAME",
    "DESCRIPTION",
    "INOUT_ID",
    case "PROCESSING" when 'Y' then true when 'N' then false end as "PROCESSING",
    case "PROCESSED" when 'Y' then true when 'N' then false end as "PROCESSED",
    "C_ORDER_ID",
    "C_DOCTYPE_ID",
    "SALESREP_ID",
    "DOCACTION",
    "DOCSTATUS",
    case "ISAPPROVED" when 'Y' then true when 'N' then false end as "ISAPPROVED",
    "AMT",
    "M_RMATYPE_ID",
    "HELP",
    "C_CURRENCY_ID",
    "C_BPARTNER_ID",
    case "ISSOTRX" when 'Y' then true when 'N' then false end as "ISSOTRX",
    "GENERATETO",
    "REF_RMA_ID",
    "M_RMA_UU",
    "CREATEFROM",
    "CREATELINESFROM",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from bronze
```
