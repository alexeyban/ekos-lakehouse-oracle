---
title: "ADEMPIERE__A_DEPRECIATION_ENTRY"
order: 485
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.6665ad
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__A_DEPRECIATION_ENTRY

The silver table `silver_ADEMPIERE.A_DEPRECIATION_ENTRY` holds the source table `ADEMPIERE.A_DEPRECIATION_ENTRY` cleaned and typed for use: 27 column(s) checked by 32 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.A_DEPRECIATION_ENTRY](../../../source/data-model/a/a_depreciation_entry.md) |
| Bronze | `bronze_idem_ADEMPIERE.A_DEPRECIATION_ENTRY` |
| Relation | `silver_ADEMPIERE.A_DEPRECIATION_ENTRY` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__A_DEPRECIATION_ENTRY.sql` |
| Materialized | table |
| Key | A_DEPRECIATION_ENTRY_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `A_DEPRECIATION_ENTRY_ID` | `bigint` | unique, not_null | [ADEMPIERE.A_DEPRECIATION_ENTRY.A_DEPRECIATION_ENTRY_ID](../../../source/data-model/a/a_depreciation_entry.md) | `latest."a_depreciation_entry_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.A_DEPRECIATION_ENTRY.AD_CLIENT_ID](../../../source/data-model/a/a_depreciation_entry.md) | `latest."ad_client_id"` |
| `A_ENTRY_TYPE` | `varchar` | accepted values `DEP` Depreciation, `DIS` Disposals, `FOR` Forecasts, `NEW` New, `SPL` Splits, `TRN` Transfers | [ADEMPIERE.A_DEPRECIATION_ENTRY.A_ENTRY_TYPE](../../../source/data-model/a/a_depreciation_entry.md) | `latest."a_entry_type"` |
| `C_CURRENCY_ID` | `bigint` | not_null, relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID" | [ADEMPIERE.A_DEPRECIATION_ENTRY.C_CURRENCY_ID](../../../source/data-model/a/a_depreciation_entry.md) | `latest."c_currency_id"` |
| `C_PERIOD_ID` | `bigint` | not_null, relationships → ADEMPIERE__C_PERIOD."C_PERIOD_ID" | [ADEMPIERE.A_DEPRECIATION_ENTRY.C_PERIOD_ID](../../../source/data-model/a/a_depreciation_entry.md) | `latest."c_period_id"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.A_DEPRECIATION_ENTRY.CREATEDBY](../../../source/data-model/a/a_depreciation_entry.md) | `latest."createdby"` |
| `DATEDOC` | `timestamp(6)` | not_null | [ADEMPIERE.A_DEPRECIATION_ENTRY.DATEDOC](../../../source/data-model/a/a_depreciation_entry.md) | `latest."datedoc"` |
| `DOCUMENTNO` | `varchar` | not_null | [ADEMPIERE.A_DEPRECIATION_ENTRY.DOCUMENTNO](../../../source/data-model/a/a_depreciation_entry.md) | `latest."documentno"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.A_DEPRECIATION_ENTRY.ISACTIVE](../../../source/data-model/a/a_depreciation_entry.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.A_DEPRECIATION_ENTRY.UPDATEDBY](../../../source/data-model/a/a_depreciation_entry.md) | `latest."updatedby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.A_DEPRECIATION_ENTRY.UPDATED](../../../source/data-model/a/a_depreciation_entry.md) | `latest."updated"` |
| `PROCESSING` | `boolean` | not_null | [ADEMPIERE.A_DEPRECIATION_ENTRY.PROCESSING](../../../source/data-model/a/a_depreciation_entry.md) | `CASE latest."processing" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `PROCESSED` | `boolean` | not_null | [ADEMPIERE.A_DEPRECIATION_ENTRY.PROCESSED](../../../source/data-model/a/a_depreciation_entry.md) | `CASE latest."processed" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `POSTINGTYPE` | `varchar` | not_null, accepted values `A` Actual, `B` Budget, `E` Commitment, `R` Reservation, `S` Statistical | [ADEMPIERE.A_DEPRECIATION_ENTRY.POSTINGTYPE](../../../source/data-model/a/a_depreciation_entry.md) | `latest."postingtype"` |
| `GL_CATEGORY_ID` | `bigint` | relationships → ADEMPIERE__GL_CATEGORY."GL_CATEGORY_ID" | [ADEMPIERE.A_DEPRECIATION_ENTRY.GL_CATEGORY_ID](../../../source/data-model/a/a_depreciation_entry.md) | `latest."gl_category_id"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.A_DEPRECIATION_ENTRY.DESCRIPTION](../../../source/data-model/a/a_depreciation_entry.md) | `latest."description"` |
| `DATEACCT` | `timestamp(6)` | not_null | [ADEMPIERE.A_DEPRECIATION_ENTRY.DATEACCT](../../../source/data-model/a/a_depreciation_entry.md) | `latest."dateacct"` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.A_DEPRECIATION_ENTRY.CREATED](../../../source/data-model/a/a_depreciation_entry.md) | `latest."created"` |
| `C_DOCTYPE_ID` | `bigint` | not_null, relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID" | [ADEMPIERE.A_DEPRECIATION_ENTRY.C_DOCTYPE_ID](../../../source/data-model/a/a_depreciation_entry.md) | `latest."c_doctype_id"` |
| `C_ACCTSCHEMA_ID` | `bigint` | not_null, relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID" | [ADEMPIERE.A_DEPRECIATION_ENTRY.C_ACCTSCHEMA_ID](../../../source/data-model/a/a_depreciation_entry.md) | `latest."c_acctschema_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.A_DEPRECIATION_ENTRY.AD_ORG_ID](../../../source/data-model/a/a_depreciation_entry.md) | `latest."ad_org_id"` |
| `A_DEPRECIATION_ENTRY_UU` | `varchar` |  | [ADEMPIERE.A_DEPRECIATION_ENTRY.A_DEPRECIATION_ENTRY_UU](../../../source/data-model/a/a_depreciation_entry.md) | `latest."a_depreciation_entry_uu"` |
| `DOCSTATUS` | `varchar` | not_null, accepted values `??` Unknown, `AP` Approved, `CL` Closed, `CO` Completed, `DR` Drafted, `IN` Invalid, `IP` In Progress, `NA` Not Approved, `RE` Reversed, `VO` Voided, `WC` Waiting Confirmation, `WP` Waiting Payment | [ADEMPIERE.A_DEPRECIATION_ENTRY.DOCSTATUS](../../../source/data-model/a/a_depreciation_entry.md) | `latest."docstatus"` |
| `DOCACTION` | `varchar` | not_null, accepted values `--` &lt;None&gt;, `AP` Approve, `CL` Close, `CO` Complete, `IN` Invalidate, `PO` Post, `PR` Prepare, `RA` Reverse - Accrual, `RC` Reverse - Correct, `RE` Re-activate, `RJ` Reject, `VO` Void, `WC` Wait Complete, `XL` Unlock | [ADEMPIERE.A_DEPRECIATION_ENTRY.DOCACTION](../../../source/data-model/a/a_depreciation_entry.md) | `latest."docaction"` |
| `ISAPPROVED` | `boolean` | not_null | [ADEMPIERE.A_DEPRECIATION_ENTRY.ISAPPROVED](../../../source/data-model/a/a_depreciation_entry.md) | `CASE latest."isapproved" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `POSTED` | `boolean` | not_null | [ADEMPIERE.A_DEPRECIATION_ENTRY.POSTED](../../../source/data-model/a/a_depreciation_entry.md) | `CASE latest."posted" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `PROCESSEDON` | `decimal(38,10)` |  | [ADEMPIERE.A_DEPRECIATION_ENTRY.PROCESSEDON](../../../source/data-model/a/a_depreciation_entry.md) | `latest."processedon"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `A_DEPRECIATION_ENTRY_ID` | unique | primary-key | the source's primary key |
| `A_DEPRECIATION_ENTRY_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `A_ENTRY_TYPE` | accepted values `DEP` Depreciation, `DIS` Disposals, `FOR` Forecasts, `NEW` New, `SPL` Splits, `TRN` Transfers | code-list | the application model's list (code-declared; the dictionary can add values) |
| `C_CURRENCY_ID` | not_null | not-null | the source column is NOT NULL |
| `C_CURRENCY_ID` | relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID" | foreign-key | foreign key CCURRENCY_ADEPRECIATIONENTRY |
| `C_PERIOD_ID` | not_null | not-null | the source column is NOT NULL |
| `C_PERIOD_ID` | relationships → ADEMPIERE__C_PERIOD."C_PERIOD_ID" | foreign-key | foreign key CPERIOD_ADEPRECIATIONENTRY |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `DATEDOC` | not_null | not-null | the source column is NOT NULL |
| `DOCUMENTNO` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `PROCESSING` | not_null | not-null | the source column is NOT NULL |
| `PROCESSED` | not_null | not-null | the source column is NOT NULL |
| `POSTINGTYPE` | not_null | not-null | the source column is NOT NULL |
| `POSTINGTYPE` | accepted values `A` Actual, `B` Budget, `E` Commitment, `R` Reservation, `S` Statistical | code-list | the application model's list (code-declared; the dictionary can add values) |
| `GL_CATEGORY_ID` | relationships → ADEMPIERE__GL_CATEGORY."GL_CATEGORY_ID" | foreign-key | foreign key GLCATEGORY_ADEPRECIATIONENTRY |
| `DATEACCT` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `C_DOCTYPE_ID` | not_null | not-null | the source column is NOT NULL |
| `C_DOCTYPE_ID` | relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID" | foreign-key | foreign key CDOCTYPE_ADEPRECIATIONENTRY |
| `C_ACCTSCHEMA_ID` | not_null | not-null | the source column is NOT NULL |
| `C_ACCTSCHEMA_ID` | relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID" | foreign-key | foreign key CACCTSCHEMA_ADEPRECIATIONENTRY |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `DOCSTATUS` | not_null | not-null | the source column is NOT NULL |
| `DOCSTATUS` | accepted values `??` Unknown, `AP` Approved, `CL` Closed, `CO` Completed, `DR` Drafted, `IN` Invalid, `IP` In Progress, `NA` Not Approved, `RE` Reversed, `VO` Voided, `WC` Waiting Confirmation, `WP` Waiting Payment | code-list | the application model's list (code-declared; the dictionary can add values) |
| `DOCACTION` | not_null | not-null | the source column is NOT NULL |
| `DOCACTION` | accepted values `--` &lt;None&gt;, `AP` Approve, `CL` Close, `CO` Complete, `IN` Invalidate, `PO` Post, `PR` Prepare, `RA` Reverse - Accrual, `RC` Reverse - Correct, `RE` Re-activate, `RJ` Reject, `VO` Void, `WC` Wait Complete, `XL` Unlock | code-list | the application model's list (code-declared; the dictionary can add values) |
| `ISAPPROVED` | not_null | not-null | the source column is NOT NULL |
| `POSTED` | not_null | not-null | the source column is NOT NULL |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='A_DEPRECIATION_ENTRY') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'A_DEPRECIATION_ENTRY') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "A_DEPRECIATION_ENTRY_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "A_DEPRECIATION_ENTRY_ID",
    "AD_CLIENT_ID",
    "A_ENTRY_TYPE",
    "C_CURRENCY_ID",
    "C_PERIOD_ID",
    "CREATEDBY",
    "DATEDOC",
    "DOCUMENTNO",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "UPDATEDBY",
    "UPDATED",
    case "PROCESSING" when 'Y' then true when 'N' then false end as "PROCESSING",
    case "PROCESSED" when 'Y' then true when 'N' then false end as "PROCESSED",
    "POSTINGTYPE",
    "GL_CATEGORY_ID",
    "DESCRIPTION",
    "DATEACCT",
    "CREATED",
    "C_DOCTYPE_ID",
    "C_ACCTSCHEMA_ID",
    "AD_ORG_ID",
    "A_DEPRECIATION_ENTRY_UU",
    "DOCSTATUS",
    "DOCACTION",
    case "ISAPPROVED" when 'Y' then true when 'N' then false end as "ISAPPROVED",
    case "POSTED" when 'Y' then true when 'N' then false end as "POSTED",
    "PROCESSEDON",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
