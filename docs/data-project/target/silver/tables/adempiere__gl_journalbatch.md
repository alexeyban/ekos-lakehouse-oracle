---
title: "ADEMPIERE__GL_JOURNALBATCH"
order: 762
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.095bbb
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__GL_JOURNALBATCH

The silver table `silver_ADEMPIERE.GL_JOURNALBATCH` holds the source table `ADEMPIERE.GL_JOURNALBATCH` cleaned and typed for use: 28 column(s) checked by 27 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.GL_JOURNALBATCH](../../../source/data-model/gl/gl_journalbatch.md) |
| Bronze | `bronze_idem_ADEMPIERE.GL_JOURNALBATCH` |
| Relation | `silver_ADEMPIERE.GL_JOURNALBATCH` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__GL_JOURNALBATCH.sql` |
| Materialized | table |
| Key | GL_JOURNALBATCH_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `GL_JOURNALBATCH_ID` | `bigint` | unique, not_null | [ADEMPIERE.GL_JOURNALBATCH.GL_JOURNALBATCH_ID](../../../source/data-model/gl/gl_journalbatch.md) | `bronze."gl_journalbatch_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.GL_JOURNALBATCH.AD_CLIENT_ID](../../../source/data-model/gl/gl_journalbatch.md) | `bronze."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.GL_JOURNALBATCH.AD_ORG_ID](../../../source/data-model/gl/gl_journalbatch.md) | `bronze."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.GL_JOURNALBATCH.ISACTIVE](../../../source/data-model/gl/gl_journalbatch.md) | `CASE bronze."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.GL_JOURNALBATCH.CREATED](../../../source/data-model/gl/gl_journalbatch.md) | `bronze."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.GL_JOURNALBATCH.CREATEDBY](../../../source/data-model/gl/gl_journalbatch.md) | `bronze."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.GL_JOURNALBATCH.UPDATED](../../../source/data-model/gl/gl_journalbatch.md) | `bronze."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.GL_JOURNALBATCH.UPDATEDBY](../../../source/data-model/gl/gl_journalbatch.md) | `bronze."updatedby"` |
| `DOCUMENTNO` | `varchar` | not_null | [ADEMPIERE.GL_JOURNALBATCH.DOCUMENTNO](../../../source/data-model/gl/gl_journalbatch.md) | `bronze."documentno"` |
| `DESCRIPTION` | `varchar` | not_null | [ADEMPIERE.GL_JOURNALBATCH.DESCRIPTION](../../../source/data-model/gl/gl_journalbatch.md) | `bronze."description"` |
| `POSTINGTYPE` | `varchar` | not_null, accepted values `A` Actual, `B` Budget, `E` Commitment, `R` Reservation, `S` Statistical | [ADEMPIERE.GL_JOURNALBATCH.POSTINGTYPE](../../../source/data-model/gl/gl_journalbatch.md) | `bronze."postingtype"` |
| `GL_CATEGORY_ID` | `bigint` | relationships → ADEMPIERE__GL_CATEGORY."GL_CATEGORY_ID" | [ADEMPIERE.GL_JOURNALBATCH.GL_CATEGORY_ID](../../../source/data-model/gl/gl_journalbatch.md) | `bronze."gl_category_id"` |
| `DATEDOC` | `timestamp(6)` |  | [ADEMPIERE.GL_JOURNALBATCH.DATEDOC](../../../source/data-model/gl/gl_journalbatch.md) | `bronze."datedoc"` |
| `DATEACCT` | `timestamp(6)` |  | [ADEMPIERE.GL_JOURNALBATCH.DATEACCT](../../../source/data-model/gl/gl_journalbatch.md) | `bronze."dateacct"` |
| `C_PERIOD_ID` | `bigint` | relationships → ADEMPIERE__C_PERIOD."C_PERIOD_ID" | [ADEMPIERE.GL_JOURNALBATCH.C_PERIOD_ID](../../../source/data-model/gl/gl_journalbatch.md) | `bronze."c_period_id"` |
| `C_CURRENCY_ID` | `bigint` | relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID" | [ADEMPIERE.GL_JOURNALBATCH.C_CURRENCY_ID](../../../source/data-model/gl/gl_journalbatch.md) | `bronze."c_currency_id"` |
| `TOTALDR` | `decimal(38,0)` | not_null | [ADEMPIERE.GL_JOURNALBATCH.TOTALDR](../../../source/data-model/gl/gl_journalbatch.md) | `bronze."totaldr"` |
| `TOTALCR` | `decimal(38,0)` | not_null | [ADEMPIERE.GL_JOURNALBATCH.TOTALCR](../../../source/data-model/gl/gl_journalbatch.md) | `bronze."totalcr"` |
| `CONTROLAMT` | `decimal(38,0)` |  | [ADEMPIERE.GL_JOURNALBATCH.CONTROLAMT](../../../source/data-model/gl/gl_journalbatch.md) | `bronze."controlamt"` |
| `PROCESSING` | `boolean` | not_null | [ADEMPIERE.GL_JOURNALBATCH.PROCESSING](../../../source/data-model/gl/gl_journalbatch.md) | `CASE bronze."processing" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `PROCESSED` | `boolean` | not_null | [ADEMPIERE.GL_JOURNALBATCH.PROCESSED](../../../source/data-model/gl/gl_journalbatch.md) | `CASE bronze."processed" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `COPYFROM` | `varchar` |  | [ADEMPIERE.GL_JOURNALBATCH.COPYFROM](../../../source/data-model/gl/gl_journalbatch.md) | `bronze."copyfrom"` |
| `C_DOCTYPE_ID` | `bigint` | not_null, relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID" | [ADEMPIERE.GL_JOURNALBATCH.C_DOCTYPE_ID](../../../source/data-model/gl/gl_journalbatch.md) | `bronze."c_doctype_id"` |
| `DOCSTATUS` | `varchar` | not_null, accepted values `??` Unknown, `AP` Approved, `CL` Closed, `CO` Completed, `DR` Drafted, `IN` Invalid, `IP` In Progress, `NA` Not Approved, `RE` Reversed, `VO` Voided, `WC` Waiting Confirmation, `WP` Waiting Payment | [ADEMPIERE.GL_JOURNALBATCH.DOCSTATUS](../../../source/data-model/gl/gl_journalbatch.md) | `bronze."docstatus"` |
| `DOCACTION` | `varchar` | not_null, accepted values `--` &lt;None&gt;, `AP` Approve, `CL` Close, `CO` Complete, `IN` Invalidate, `PO` Post, `PR` Prepare, `RA` Reverse - Accrual, `RC` Reverse - Correct, `RE` Re-activate, `RJ` Reject, `VO` Void, `WC` Wait Complete, `XL` Unlock | [ADEMPIERE.GL_JOURNALBATCH.DOCACTION](../../../source/data-model/gl/gl_journalbatch.md) | `bronze."docaction"` |
| `ISAPPROVED` | `boolean` |  | [ADEMPIERE.GL_JOURNALBATCH.ISAPPROVED](../../../source/data-model/gl/gl_journalbatch.md) | `CASE bronze."isapproved" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `REVERSAL_ID` | `bigint` | relationships → ADEMPIERE__GL_JOURNALBATCH."GL_JOURNALBATCH_ID" | [ADEMPIERE.GL_JOURNALBATCH.REVERSAL_ID](../../../source/data-model/gl/gl_journalbatch.md) | `bronze."reversal_id"` |
| `GL_JOURNALBATCH_UU` | `varchar` |  | [ADEMPIERE.GL_JOURNALBATCH.GL_JOURNALBATCH_UU](../../../source/data-model/gl/gl_journalbatch.md) | `bronze."gl_journalbatch_uu"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `GL_JOURNALBATCH_ID` | unique | primary-key | the source's primary key |
| `GL_JOURNALBATCH_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `DOCUMENTNO` | not_null | not-null | the source column is NOT NULL |
| `DESCRIPTION` | not_null | not-null | the source column is NOT NULL |
| `POSTINGTYPE` | not_null | not-null | the source column is NOT NULL |
| `POSTINGTYPE` | accepted values `A` Actual, `B` Budget, `E` Commitment, `R` Reservation, `S` Statistical | code-list | the application model's list (code-declared; the dictionary can add values) |
| `GL_CATEGORY_ID` | relationships → ADEMPIERE__GL_CATEGORY."GL_CATEGORY_ID" | foreign-key | foreign key GLCATEGORY_GLJOURNALBATCH |
| `C_PERIOD_ID` | relationships → ADEMPIERE__C_PERIOD."C_PERIOD_ID" | foreign-key | foreign key C_PERIOD_JOURNALBATCH |
| `C_CURRENCY_ID` | relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID" | foreign-key | foreign key CCURRENCY_GLJOURNALBATCH |
| `TOTALDR` | not_null | not-null | the source column is NOT NULL |
| `TOTALCR` | not_null | not-null | the source column is NOT NULL |
| `PROCESSING` | not_null | not-null | the source column is NOT NULL |
| `PROCESSED` | not_null | not-null | the source column is NOT NULL |
| `C_DOCTYPE_ID` | not_null | not-null | the source column is NOT NULL |
| `C_DOCTYPE_ID` | relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID" | foreign-key | foreign key CDOCTYPE_GLJOURNALBATCH |
| `DOCSTATUS` | not_null | not-null | the source column is NOT NULL |
| `DOCSTATUS` | accepted values `??` Unknown, `AP` Approved, `CL` Closed, `CO` Completed, `DR` Drafted, `IN` Invalid, `IP` In Progress, `NA` Not Approved, `RE` Reversed, `VO` Voided, `WC` Waiting Confirmation, `WP` Waiting Payment | code-list | the application model's list (code-declared; the dictionary can add values) |
| `DOCACTION` | not_null | not-null | the source column is NOT NULL |
| `DOCACTION` | accepted values `--` &lt;None&gt;, `AP` Approve, `CL` Close, `CO` Complete, `IN` Invalidate, `PO` Post, `PR` Prepare, `RA` Reverse - Accrual, `RC` Reverse - Correct, `RE` Re-activate, `RJ` Reject, `VO` Void, `WC` Wait Complete, `XL` Unlock | code-list | the application model's list (code-declared; the dictionary can add values) |
| `REVERSAL_ID` | relationships → ADEMPIERE__GL_JOURNALBATCH."GL_JOURNALBATCH_ID" | foreign-key | foreign key REVERSAL_GLJOURNALBATCH |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='GL_JOURNALBATCH') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'GL_JOURNALBATCH') }}
)

select
    "GL_JOURNALBATCH_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "DOCUMENTNO",
    "DESCRIPTION",
    "POSTINGTYPE",
    "GL_CATEGORY_ID",
    "DATEDOC",
    "DATEACCT",
    "C_PERIOD_ID",
    "C_CURRENCY_ID",
    "TOTALDR",
    "TOTALCR",
    "CONTROLAMT",
    case "PROCESSING" when 'Y' then true when 'N' then false end as "PROCESSING",
    case "PROCESSED" when 'Y' then true when 'N' then false end as "PROCESSED",
    "COPYFROM",
    "C_DOCTYPE_ID",
    "DOCSTATUS",
    "DOCACTION",
    case "ISAPPROVED" when 'Y' then true when 'N' then false end as "ISAPPROVED",
    "REVERSAL_ID",
    "GL_JOURNALBATCH_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from bronze
```
