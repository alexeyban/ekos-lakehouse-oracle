---
title: "ADEMPIERE__GL_JOURNAL"
order: 761
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.63eb24
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__GL_JOURNAL

The silver table `silver_ADEMPIERE.GL_JOURNAL` holds the source table `ADEMPIERE.GL_JOURNAL` cleaned and typed for use: 36 column(s) checked by 39 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.GL_JOURNAL](../../../source/data-model/gl/gl_journal.md) |
| Bronze | `bronze_idem_ADEMPIERE.GL_JOURNAL` |
| Relation | `silver_ADEMPIERE.GL_JOURNAL` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__GL_JOURNAL.sql` |
| Materialized | table |
| Key | GL_JOURNAL_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `GL_JOURNAL_ID` | `bigint` | unique, not_null | [ADEMPIERE.GL_JOURNAL.GL_JOURNAL_ID](../../../source/data-model/gl/gl_journal.md) | `bronze."gl_journal_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.GL_JOURNAL.AD_CLIENT_ID](../../../source/data-model/gl/gl_journal.md) | `bronze."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.GL_JOURNAL.AD_ORG_ID](../../../source/data-model/gl/gl_journal.md) | `bronze."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.GL_JOURNAL.ISACTIVE](../../../source/data-model/gl/gl_journal.md) | `CASE bronze."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.GL_JOURNAL.CREATED](../../../source/data-model/gl/gl_journal.md) | `bronze."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.GL_JOURNAL.CREATEDBY](../../../source/data-model/gl/gl_journal.md) | `bronze."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.GL_JOURNAL.UPDATED](../../../source/data-model/gl/gl_journal.md) | `bronze."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.GL_JOURNAL.UPDATEDBY](../../../source/data-model/gl/gl_journal.md) | `bronze."updatedby"` |
| `C_ACCTSCHEMA_ID` | `bigint` | not_null, relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID" | [ADEMPIERE.GL_JOURNAL.C_ACCTSCHEMA_ID](../../../source/data-model/gl/gl_journal.md) | `bronze."c_acctschema_id"` |
| `C_DOCTYPE_ID` | `bigint` | not_null, relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID" | [ADEMPIERE.GL_JOURNAL.C_DOCTYPE_ID](../../../source/data-model/gl/gl_journal.md) | `bronze."c_doctype_id"` |
| `DOCUMENTNO` | `varchar` | not_null | [ADEMPIERE.GL_JOURNAL.DOCUMENTNO](../../../source/data-model/gl/gl_journal.md) | `bronze."documentno"` |
| `DOCSTATUS` | `varchar` | not_null, accepted values `??` Unknown, `AP` Approved, `CL` Closed, `CO` Completed, `DR` Drafted, `IN` Invalid, `IP` In Progress, `NA` Not Approved, `RE` Reversed, `VO` Voided, `WC` Waiting Confirmation, `WP` Waiting Payment | [ADEMPIERE.GL_JOURNAL.DOCSTATUS](../../../source/data-model/gl/gl_journal.md) | `bronze."docstatus"` |
| `DOCACTION` | `varchar` | not_null, accepted values `--` &lt;None&gt;, `AP` Approve, `CL` Close, `CO` Complete, `IN` Invalidate, `PO` Post, `PR` Prepare, `RA` Reverse - Accrual, `RC` Reverse - Correct, `RE` Re-activate, `RJ` Reject, `VO` Void, `WC` Wait Complete, `XL` Unlock | [ADEMPIERE.GL_JOURNAL.DOCACTION](../../../source/data-model/gl/gl_journal.md) | `bronze."docaction"` |
| `ISAPPROVED` | `boolean` | not_null | [ADEMPIERE.GL_JOURNAL.ISAPPROVED](../../../source/data-model/gl/gl_journal.md) | `CASE bronze."isapproved" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISPRINTED` | `boolean` | not_null | [ADEMPIERE.GL_JOURNAL.ISPRINTED](../../../source/data-model/gl/gl_journal.md) | `CASE bronze."isprinted" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `DESCRIPTION` | `varchar` | not_null | [ADEMPIERE.GL_JOURNAL.DESCRIPTION](../../../source/data-model/gl/gl_journal.md) | `bronze."description"` |
| `POSTINGTYPE` | `varchar` | not_null, accepted values `A` Actual, `B` Budget, `E` Commitment, `R` Reservation, `S` Statistical | [ADEMPIERE.GL_JOURNAL.POSTINGTYPE](../../../source/data-model/gl/gl_journal.md) | `bronze."postingtype"` |
| `GL_BUDGET_ID` | `bigint` | relationships → ADEMPIERE__GL_BUDGET."GL_BUDGET_ID" | [ADEMPIERE.GL_JOURNAL.GL_BUDGET_ID](../../../source/data-model/gl/gl_journal.md) | `bronze."gl_budget_id"` |
| `GL_CATEGORY_ID` | `bigint` | not_null, relationships → ADEMPIERE__GL_CATEGORY."GL_CATEGORY_ID" | [ADEMPIERE.GL_JOURNAL.GL_CATEGORY_ID](../../../source/data-model/gl/gl_journal.md) | `bronze."gl_category_id"` |
| `DATEDOC` | `timestamp(6)` | not_null | [ADEMPIERE.GL_JOURNAL.DATEDOC](../../../source/data-model/gl/gl_journal.md) | `bronze."datedoc"` |
| `DATEACCT` | `timestamp(6)` | not_null | [ADEMPIERE.GL_JOURNAL.DATEACCT](../../../source/data-model/gl/gl_journal.md) | `bronze."dateacct"` |
| `C_PERIOD_ID` | `bigint` | not_null, relationships → ADEMPIERE__C_PERIOD."C_PERIOD_ID" | [ADEMPIERE.GL_JOURNAL.C_PERIOD_ID](../../../source/data-model/gl/gl_journal.md) | `bronze."c_period_id"` |
| `C_CURRENCY_ID` | `bigint` | relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID" | [ADEMPIERE.GL_JOURNAL.C_CURRENCY_ID](../../../source/data-model/gl/gl_journal.md) | `bronze."c_currency_id"` |
| `CURRENCYRATE` | `decimal(38,0)` | not_null | [ADEMPIERE.GL_JOURNAL.CURRENCYRATE](../../../source/data-model/gl/gl_journal.md) | `bronze."currencyrate"` |
| `GL_JOURNALBATCH_ID` | `bigint` | relationships → ADEMPIERE__GL_JOURNALBATCH."GL_JOURNALBATCH_ID" | [ADEMPIERE.GL_JOURNAL.GL_JOURNALBATCH_ID](../../../source/data-model/gl/gl_journal.md) | `bronze."gl_journalbatch_id"` |
| `TOTALDR` | `decimal(38,0)` | not_null | [ADEMPIERE.GL_JOURNAL.TOTALDR](../../../source/data-model/gl/gl_journal.md) | `bronze."totaldr"` |
| `TOTALCR` | `decimal(38,0)` | not_null | [ADEMPIERE.GL_JOURNAL.TOTALCR](../../../source/data-model/gl/gl_journal.md) | `bronze."totalcr"` |
| `CONTROLAMT` | `decimal(38,0)` |  | [ADEMPIERE.GL_JOURNAL.CONTROLAMT](../../../source/data-model/gl/gl_journal.md) | `bronze."controlamt"` |
| `PROCESSING` | `boolean` |  | [ADEMPIERE.GL_JOURNAL.PROCESSING](../../../source/data-model/gl/gl_journal.md) | `CASE bronze."processing" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `PROCESSED` | `boolean` |  | [ADEMPIERE.GL_JOURNAL.PROCESSED](../../../source/data-model/gl/gl_journal.md) | `CASE bronze."processed" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `POSTED` | `boolean` | not_null | [ADEMPIERE.GL_JOURNAL.POSTED](../../../source/data-model/gl/gl_journal.md) | `CASE bronze."posted" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `C_CONVERSIONTYPE_ID` | `bigint` | not_null, relationships → ADEMPIERE__C_CONVERSIONTYPE."C_CONVERSIONTYPE_ID" | [ADEMPIERE.GL_JOURNAL.C_CONVERSIONTYPE_ID](../../../source/data-model/gl/gl_journal.md) | `bronze."c_conversiontype_id"` |
| `REVERSAL_ID` | `bigint` | relationships → ADEMPIERE__GL_JOURNAL."GL_JOURNAL_ID" | [ADEMPIERE.GL_JOURNAL.REVERSAL_ID](../../../source/data-model/gl/gl_journal.md) | `bronze."reversal_id"` |
| `PROCESSEDON` | `decimal(38,0)` |  | [ADEMPIERE.GL_JOURNAL.PROCESSEDON](../../../source/data-model/gl/gl_journal.md) | `bronze."processedon"` |
| `GL_JOURNAL_UU` | `varchar` |  | [ADEMPIERE.GL_JOURNAL.GL_JOURNAL_UU](../../../source/data-model/gl/gl_journal.md) | `bronze."gl_journal_uu"` |
| `COPYFROM` | `varchar` |  | [ADEMPIERE.GL_JOURNAL.COPYFROM](../../../source/data-model/gl/gl_journal.md) | `bronze."copyfrom"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `GL_JOURNAL_ID` | unique | primary-key | the source's primary key |
| `GL_JOURNAL_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `C_ACCTSCHEMA_ID` | not_null | not-null | the source column is NOT NULL |
| `C_ACCTSCHEMA_ID` | relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID" | foreign-key | foreign key C_ACCTSCHEMA_GL_JOURNAL |
| `C_DOCTYPE_ID` | not_null | not-null | the source column is NOT NULL |
| `C_DOCTYPE_ID` | relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID" | foreign-key | foreign key CDOCTYPE_GLJOURNAL |
| `DOCUMENTNO` | not_null | not-null | the source column is NOT NULL |
| `DOCSTATUS` | not_null | not-null | the source column is NOT NULL |
| `DOCSTATUS` | accepted values `??` Unknown, `AP` Approved, `CL` Closed, `CO` Completed, `DR` Drafted, `IN` Invalid, `IP` In Progress, `NA` Not Approved, `RE` Reversed, `VO` Voided, `WC` Waiting Confirmation, `WP` Waiting Payment | code-list | the application model's list (code-declared; the dictionary can add values) |
| `DOCACTION` | not_null | not-null | the source column is NOT NULL |
| `DOCACTION` | accepted values `--` &lt;None&gt;, `AP` Approve, `CL` Close, `CO` Complete, `IN` Invalidate, `PO` Post, `PR` Prepare, `RA` Reverse - Accrual, `RC` Reverse - Correct, `RE` Re-activate, `RJ` Reject, `VO` Void, `WC` Wait Complete, `XL` Unlock | code-list | the application model's list (code-declared; the dictionary can add values) |
| `ISAPPROVED` | not_null | not-null | the source column is NOT NULL |
| `ISPRINTED` | not_null | not-null | the source column is NOT NULL |
| `DESCRIPTION` | not_null | not-null | the source column is NOT NULL |
| `POSTINGTYPE` | not_null | not-null | the source column is NOT NULL |
| `POSTINGTYPE` | accepted values `A` Actual, `B` Budget, `E` Commitment, `R` Reservation, `S` Statistical | code-list | the application model's list (code-declared; the dictionary can add values) |
| `GL_BUDGET_ID` | relationships → ADEMPIERE__GL_BUDGET."GL_BUDGET_ID" | foreign-key | foreign key GLBUDGET_GLJOURNAL |
| `GL_CATEGORY_ID` | not_null | not-null | the source column is NOT NULL |
| `GL_CATEGORY_ID` | relationships → ADEMPIERE__GL_CATEGORY."GL_CATEGORY_ID" | foreign-key | foreign key GLCATEGORY_GLJOURNAL |
| `DATEDOC` | not_null | not-null | the source column is NOT NULL |
| `DATEACCT` | not_null | not-null | the source column is NOT NULL |
| `C_PERIOD_ID` | not_null | not-null | the source column is NOT NULL |
| `C_PERIOD_ID` | relationships → ADEMPIERE__C_PERIOD."C_PERIOD_ID" | foreign-key | foreign key C_PERIOD_JOURNAL |
| `C_CURRENCY_ID` | relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID" | foreign-key | foreign key CCURRENCY_GLJOURNAL |
| `CURRENCYRATE` | not_null | not-null | the source column is NOT NULL |
| `GL_JOURNALBATCH_ID` | relationships → ADEMPIERE__GL_JOURNALBATCH."GL_JOURNALBATCH_ID" | foreign-key | foreign key GLJOURNALBATCH_GLJOURNAL |
| `TOTALDR` | not_null | not-null | the source column is NOT NULL |
| `TOTALCR` | not_null | not-null | the source column is NOT NULL |
| `POSTED` | not_null | not-null | the source column is NOT NULL |
| `C_CONVERSIONTYPE_ID` | not_null | not-null | the source column is NOT NULL |
| `C_CONVERSIONTYPE_ID` | relationships → ADEMPIERE__C_CONVERSIONTYPE."C_CONVERSIONTYPE_ID" | foreign-key | foreign key CCONVERSIONTYPE_GLJOURNAL |
| `REVERSAL_ID` | relationships → ADEMPIERE__GL_JOURNAL."GL_JOURNAL_ID" | foreign-key | foreign key REVERSAL_GLJOURNAL |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='GL_JOURNAL') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'GL_JOURNAL') }}
)

select
    "GL_JOURNAL_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "C_ACCTSCHEMA_ID",
    "C_DOCTYPE_ID",
    "DOCUMENTNO",
    "DOCSTATUS",
    "DOCACTION",
    case "ISAPPROVED" when 'Y' then true when 'N' then false end as "ISAPPROVED",
    case "ISPRINTED" when 'Y' then true when 'N' then false end as "ISPRINTED",
    "DESCRIPTION",
    "POSTINGTYPE",
    "GL_BUDGET_ID",
    "GL_CATEGORY_ID",
    "DATEDOC",
    "DATEACCT",
    "C_PERIOD_ID",
    "C_CURRENCY_ID",
    "CURRENCYRATE",
    "GL_JOURNALBATCH_ID",
    "TOTALDR",
    "TOTALCR",
    "CONTROLAMT",
    case "PROCESSING" when 'Y' then true when 'N' then false end as "PROCESSING",
    case "PROCESSED" when 'Y' then true when 'N' then false end as "PROCESSED",
    case "POSTED" when 'Y' then true when 'N' then false end as "POSTED",
    "C_CONVERSIONTYPE_ID",
    "REVERSAL_ID",
    "PROCESSEDON",
    "GL_JOURNAL_UU",
    "COPYFROM",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from bronze
```
