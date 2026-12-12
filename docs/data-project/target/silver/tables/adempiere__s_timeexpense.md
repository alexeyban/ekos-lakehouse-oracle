---
title: "ADEMPIERE__S_TIMEEXPENSE"
order: 1016
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.3584fc
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__S_TIMEEXPENSE

The silver table `silver_ADEMPIERE.S_TIMEEXPENSE` holds the source table `ADEMPIERE.S_TIMEEXPENSE` cleaned and typed for use: 21 column(s) checked by 23 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.S_TIMEEXPENSE](../../../source/data-model/s/s_timeexpense.md) |
| Bronze | `bronze_idem_ADEMPIERE.S_TIMEEXPENSE` |
| Relation | `silver_ADEMPIERE.S_TIMEEXPENSE` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__S_TIMEEXPENSE.sql` |
| Materialized | table |
| Key | S_TIMEEXPENSE_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `S_TIMEEXPENSE_ID` | `bigint` | unique, not_null | [ADEMPIERE.S_TIMEEXPENSE.S_TIMEEXPENSE_ID](../../../source/data-model/s/s_timeexpense.md) | `bronze."s_timeexpense_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.S_TIMEEXPENSE.AD_CLIENT_ID](../../../source/data-model/s/s_timeexpense.md) | `bronze."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.S_TIMEEXPENSE.AD_ORG_ID](../../../source/data-model/s/s_timeexpense.md) | `bronze."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.S_TIMEEXPENSE.ISACTIVE](../../../source/data-model/s/s_timeexpense.md) | `CASE bronze."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.S_TIMEEXPENSE.CREATED](../../../source/data-model/s/s_timeexpense.md) | `bronze."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.S_TIMEEXPENSE.CREATEDBY](../../../source/data-model/s/s_timeexpense.md) | `bronze."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.S_TIMEEXPENSE.UPDATED](../../../source/data-model/s/s_timeexpense.md) | `bronze."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.S_TIMEEXPENSE.UPDATEDBY](../../../source/data-model/s/s_timeexpense.md) | `bronze."updatedby"` |
| `DOCUMENTNO` | `varchar` | not_null | [ADEMPIERE.S_TIMEEXPENSE.DOCUMENTNO](../../../source/data-model/s/s_timeexpense.md) | `bronze."documentno"` |
| `C_BPARTNER_ID` | `bigint` | not_null, relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | [ADEMPIERE.S_TIMEEXPENSE.C_BPARTNER_ID](../../../source/data-model/s/s_timeexpense.md) | `bronze."c_bpartner_id"` |
| `DATEREPORT` | `timestamp(6)` | not_null | [ADEMPIERE.S_TIMEEXPENSE.DATEREPORT](../../../source/data-model/s/s_timeexpense.md) | `bronze."datereport"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.S_TIMEEXPENSE.DESCRIPTION](../../../source/data-model/s/s_timeexpense.md) | `bronze."description"` |
| `PROCESSING` | `boolean` |  | [ADEMPIERE.S_TIMEEXPENSE.PROCESSING](../../../source/data-model/s/s_timeexpense.md) | `CASE bronze."processing" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `PROCESSED` | `boolean` | not_null | [ADEMPIERE.S_TIMEEXPENSE.PROCESSED](../../../source/data-model/s/s_timeexpense.md) | `CASE bronze."processed" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `M_PRICELIST_ID` | `bigint` | not_null, relationships → ADEMPIERE__M_PRICELIST."M_PRICELIST_ID" | [ADEMPIERE.S_TIMEEXPENSE.M_PRICELIST_ID](../../../source/data-model/s/s_timeexpense.md) | `bronze."m_pricelist_id"` |
| `M_WAREHOUSE_ID` | `bigint` | not_null, relationships → ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID" | [ADEMPIERE.S_TIMEEXPENSE.M_WAREHOUSE_ID](../../../source/data-model/s/s_timeexpense.md) | `bronze."m_warehouse_id"` |
| `ISAPPROVED` | `boolean` | not_null | [ADEMPIERE.S_TIMEEXPENSE.ISAPPROVED](../../../source/data-model/s/s_timeexpense.md) | `CASE bronze."isapproved" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `DOCSTATUS` | `varchar` | not_null, accepted values `??` Unknown, `AP` Approved, `CL` Closed, `CO` Completed, `DR` Drafted, `IN` Invalid, `IP` In Progress, `NA` Not Approved, `RE` Reversed, `VO` Voided, `WC` Waiting Confirmation, `WP` Waiting Payment | [ADEMPIERE.S_TIMEEXPENSE.DOCSTATUS](../../../source/data-model/s/s_timeexpense.md) | `bronze."docstatus"` |
| `DOCACTION` | `varchar` | not_null, accepted values `--` &lt;None&gt;, `AP` Approve, `CL` Close, `CO` Complete, `IN` Invalidate, `PO` Post, `PR` Prepare, `RA` Reverse - Accrual, `RC` Reverse - Correct, `RE` Re-activate, `RJ` Reject, `VO` Void, `WC` Wait Complete, `XL` Unlock | [ADEMPIERE.S_TIMEEXPENSE.DOCACTION](../../../source/data-model/s/s_timeexpense.md) | `bronze."docaction"` |
| `APPROVALAMT` | `decimal(38,0)` |  | [ADEMPIERE.S_TIMEEXPENSE.APPROVALAMT](../../../source/data-model/s/s_timeexpense.md) | `bronze."approvalamt"` |
| `S_TIMEEXPENSE_UU` | `varchar` |  | [ADEMPIERE.S_TIMEEXPENSE.S_TIMEEXPENSE_UU](../../../source/data-model/s/s_timeexpense.md) | `bronze."s_timeexpense_uu"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `S_TIMEEXPENSE_ID` | unique | primary-key | the source's primary key |
| `S_TIMEEXPENSE_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `DOCUMENTNO` | not_null | not-null | the source column is NOT NULL |
| `C_BPARTNER_ID` | not_null | not-null | the source column is NOT NULL |
| `C_BPARTNER_ID` | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | foreign-key | foreign key CBPARTNER_STIMEEXPENSE |
| `DATEREPORT` | not_null | not-null | the source column is NOT NULL |
| `PROCESSED` | not_null | not-null | the source column is NOT NULL |
| `M_PRICELIST_ID` | not_null | not-null | the source column is NOT NULL |
| `M_PRICELIST_ID` | relationships → ADEMPIERE__M_PRICELIST."M_PRICELIST_ID" | foreign-key | foreign key MPRICELIST_STIMEEXPENSE |
| `M_WAREHOUSE_ID` | not_null | not-null | the source column is NOT NULL |
| `M_WAREHOUSE_ID` | relationships → ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID" | foreign-key | foreign key MWAREHOUSE_STIMEEXPENSE |
| `ISAPPROVED` | not_null | not-null | the source column is NOT NULL |
| `DOCSTATUS` | not_null | not-null | the source column is NOT NULL |
| `DOCSTATUS` | accepted values `??` Unknown, `AP` Approved, `CL` Closed, `CO` Completed, `DR` Drafted, `IN` Invalid, `IP` In Progress, `NA` Not Approved, `RE` Reversed, `VO` Voided, `WC` Waiting Confirmation, `WP` Waiting Payment | code-list | the application model's list (code-declared; the dictionary can add values) |
| `DOCACTION` | not_null | not-null | the source column is NOT NULL |
| `DOCACTION` | accepted values `--` &lt;None&gt;, `AP` Approve, `CL` Close, `CO` Complete, `IN` Invalidate, `PO` Post, `PR` Prepare, `RA` Reverse - Accrual, `RC` Reverse - Correct, `RE` Re-activate, `RJ` Reject, `VO` Void, `WC` Wait Complete, `XL` Unlock | code-list | the application model's list (code-declared; the dictionary can add values) |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='S_TIMEEXPENSE') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'S_TIMEEXPENSE') }}
)

select
    "S_TIMEEXPENSE_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "DOCUMENTNO",
    "C_BPARTNER_ID",
    "DATEREPORT",
    "DESCRIPTION",
    case "PROCESSING" when 'Y' then true when 'N' then false end as "PROCESSING",
    case "PROCESSED" when 'Y' then true when 'N' then false end as "PROCESSED",
    "M_PRICELIST_ID",
    "M_WAREHOUSE_ID",
    case "ISAPPROVED" when 'Y' then true when 'N' then false end as "ISAPPROVED",
    "DOCSTATUS",
    "DOCACTION",
    "APPROVALAMT",
    "S_TIMEEXPENSE_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from bronze
```
