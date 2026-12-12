---
title: "ADEMPIERE__C_DEPOSITBATCH"
order: 616
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.74048e
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__C_DEPOSITBATCH

The silver table `silver_ADEMPIERE.C_DEPOSITBATCH` holds the source table `ADEMPIERE.C_DEPOSITBATCH` cleaned and typed for use: 22 column(s) checked by 23 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.C_DEPOSITBATCH](../../../source/data-model/c/c_depositbatch.md) |
| Bronze | `bronze_idem_ADEMPIERE.C_DEPOSITBATCH` |
| Relation | `silver_ADEMPIERE.C_DEPOSITBATCH` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__C_DEPOSITBATCH.sql` |
| Materialized | table |
| Key | C_DEPOSITBATCH_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.C_DEPOSITBATCH.AD_CLIENT_ID](../../../source/data-model/c/c_depositbatch.md) | `bronze."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.C_DEPOSITBATCH.AD_ORG_ID](../../../source/data-model/c/c_depositbatch.md) | `bronze."ad_org_id"` |
| `C_BANKACCOUNT_ID` | `bigint` | not_null, relationships → ADEMPIERE__C_BANKACCOUNT."C_BANKACCOUNT_ID" | [ADEMPIERE.C_DEPOSITBATCH.C_BANKACCOUNT_ID](../../../source/data-model/c/c_depositbatch.md) | `bronze."c_bankaccount_id"` |
| `C_DOCTYPE_ID` | `bigint` | not_null, relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID" | [ADEMPIERE.C_DEPOSITBATCH.C_DOCTYPE_ID](../../../source/data-model/c/c_depositbatch.md) | `bronze."c_doctype_id"` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.C_DEPOSITBATCH.CREATED](../../../source/data-model/c/c_depositbatch.md) | `bronze."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.C_DEPOSITBATCH.CREATEDBY](../../../source/data-model/c/c_depositbatch.md) | `bronze."createdby"` |
| `CREATEFROM` | `varchar` |  | [ADEMPIERE.C_DEPOSITBATCH.CREATEFROM](../../../source/data-model/c/c_depositbatch.md) | `bronze."createfrom"` |
| `DATEDEPOSIT` | `timestamp(6)` | not_null | [ADEMPIERE.C_DEPOSITBATCH.DATEDEPOSIT](../../../source/data-model/c/c_depositbatch.md) | `bronze."datedeposit"` |
| `DATEDOC` | `timestamp(6)` | not_null | [ADEMPIERE.C_DEPOSITBATCH.DATEDOC](../../../source/data-model/c/c_depositbatch.md) | `bronze."datedoc"` |
| `DEPOSITAMT` | `decimal(38,10)` | not_null | [ADEMPIERE.C_DEPOSITBATCH.DEPOSITAMT](../../../source/data-model/c/c_depositbatch.md) | `bronze."depositamt"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.C_DEPOSITBATCH.DESCRIPTION](../../../source/data-model/c/c_depositbatch.md) | `bronze."description"` |
| `DOCSTATUS` | `varchar` | not_null, accepted values `??` Unknown, `AP` Approved, `CL` Closed, `CO` Completed, `DR` Drafted, `IN` Invalid, `IP` In Progress, `NA` Not Approved, `RE` Reversed, `VO` Voided, `WC` Waiting Confirmation, `WP` Waiting Payment | [ADEMPIERE.C_DEPOSITBATCH.DOCSTATUS](../../../source/data-model/c/c_depositbatch.md) | `bronze."docstatus"` |
| `DOCUMENTNO` | `varchar` | not_null | [ADEMPIERE.C_DEPOSITBATCH.DOCUMENTNO](../../../source/data-model/c/c_depositbatch.md) | `bronze."documentno"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.C_DEPOSITBATCH.ISACTIVE](../../../source/data-model/c/c_depositbatch.md) | `CASE bronze."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `PROCESSED` | `boolean` | not_null | [ADEMPIERE.C_DEPOSITBATCH.PROCESSED](../../../source/data-model/c/c_depositbatch.md) | `CASE bronze."processed" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `PROCESSING` | `varchar` |  | [ADEMPIERE.C_DEPOSITBATCH.PROCESSING](../../../source/data-model/c/c_depositbatch.md) | `bronze."processing"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.C_DEPOSITBATCH.UPDATED](../../../source/data-model/c/c_depositbatch.md) | `bronze."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.C_DEPOSITBATCH.UPDATEDBY](../../../source/data-model/c/c_depositbatch.md) | `bronze."updatedby"` |
| `C_DEPOSITBATCH_ID` | `bigint` | unique, not_null | [ADEMPIERE.C_DEPOSITBATCH.C_DEPOSITBATCH_ID](../../../source/data-model/c/c_depositbatch.md) | `bronze."c_depositbatch_id"` |
| `C_DEPOSITBATCH_UU` | `varchar` |  | [ADEMPIERE.C_DEPOSITBATCH.C_DEPOSITBATCH_UU](../../../source/data-model/c/c_depositbatch.md) | `bronze."c_depositbatch_uu"` |
| `DOCACTION` | `varchar` | accepted values `--` &lt;None&gt;, `AP` Approve, `CL` Close, `CO` Complete, `IN` Invalidate, `PO` Post, `PR` Prepare, `RA` Reverse - Accrual, `RC` Reverse - Correct, `RE` Re-activate, `RJ` Reject, `VO` Void, `WC` Wait Complete, `XL` Unlock | [ADEMPIERE.C_DEPOSITBATCH.DOCACTION](../../../source/data-model/c/c_depositbatch.md) | `bronze."docaction"` |
| `C_CURRENCY_ID` | `bigint` | not_null, relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID" | [ADEMPIERE.C_DEPOSITBATCH.C_CURRENCY_ID](../../../source/data-model/c/c_depositbatch.md) | `bronze."c_currency_id"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `C_BANKACCOUNT_ID` | not_null | not-null | the source column is NOT NULL |
| `C_BANKACCOUNT_ID` | relationships → ADEMPIERE__C_BANKACCOUNT."C_BANKACCOUNT_ID" | foreign-key | foreign key CBANKACCOUNT_CDEPOSITBATCH |
| `C_DOCTYPE_ID` | not_null | not-null | the source column is NOT NULL |
| `C_DOCTYPE_ID` | relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID" | foreign-key | foreign key CDOCTYPE_CDEPOSITBATCH |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `DATEDEPOSIT` | not_null | not-null | the source column is NOT NULL |
| `DATEDOC` | not_null | not-null | the source column is NOT NULL |
| `DEPOSITAMT` | not_null | not-null | the source column is NOT NULL |
| `DOCSTATUS` | not_null | not-null | the source column is NOT NULL |
| `DOCSTATUS` | accepted values `??` Unknown, `AP` Approved, `CL` Closed, `CO` Completed, `DR` Drafted, `IN` Invalid, `IP` In Progress, `NA` Not Approved, `RE` Reversed, `VO` Voided, `WC` Waiting Confirmation, `WP` Waiting Payment | code-list | the application model's list (code-declared; the dictionary can add values) |
| `DOCUMENTNO` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `PROCESSED` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `C_DEPOSITBATCH_ID` | unique | primary-key | the source's primary key |
| `C_DEPOSITBATCH_ID` | not_null | not-null | the source column is NOT NULL |
| `DOCACTION` | accepted values `--` &lt;None&gt;, `AP` Approve, `CL` Close, `CO` Complete, `IN` Invalidate, `PO` Post, `PR` Prepare, `RA` Reverse - Accrual, `RC` Reverse - Correct, `RE` Re-activate, `RJ` Reject, `VO` Void, `WC` Wait Complete, `XL` Unlock | code-list | the application model's list (code-declared; the dictionary can add values) |
| `C_CURRENCY_ID` | not_null | not-null | the source column is NOT NULL |
| `C_CURRENCY_ID` | relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID" | foreign-key | foreign key CCURRENCY_CDEPOSITBATCH |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='C_DEPOSITBATCH') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'C_DEPOSITBATCH') }}
)

select
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    "C_BANKACCOUNT_ID",
    "C_DOCTYPE_ID",
    "CREATED",
    "CREATEDBY",
    "CREATEFROM",
    "DATEDEPOSIT",
    "DATEDOC",
    "DEPOSITAMT",
    "DESCRIPTION",
    "DOCSTATUS",
    "DOCUMENTNO",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    case "PROCESSED" when 'Y' then true when 'N' then false end as "PROCESSED",
    "PROCESSING",
    "UPDATED",
    "UPDATEDBY",
    "C_DEPOSITBATCH_ID",
    "C_DEPOSITBATCH_UU",
    "DOCACTION",
    "C_CURRENCY_ID",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from bronze
```
