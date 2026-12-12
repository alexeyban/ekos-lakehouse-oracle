---
title: "ADEMPIERE__A_ASSET_DISPOSED"
order: 463
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.5604cb
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__A_ASSET_DISPOSED

The silver table `silver_ADEMPIERE.A_ASSET_DISPOSED` holds the source table `ADEMPIERE.A_ASSET_DISPOSED` cleaned and typed for use: 39 column(s) checked by 38 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.A_ASSET_DISPOSED](../../../source/data-model/a/a_asset_disposed.md) |
| Bronze | `bronze_idem_ADEMPIERE.A_ASSET_DISPOSED` |
| Relation | `silver_ADEMPIERE.A_ASSET_DISPOSED` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__A_ASSET_DISPOSED.sql` |
| Materialized | table |
| Key | A_ASSET_DISPOSED_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `A_ASSET_DISPOSED_ID` | `bigint` | unique, not_null | [ADEMPIERE.A_ASSET_DISPOSED.A_ASSET_DISPOSED_ID](../../../source/data-model/a/a_asset_disposed.md) | `latest."a_asset_disposed_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.A_ASSET_DISPOSED.AD_CLIENT_ID](../../../source/data-model/a/a_asset_disposed.md) | `latest."ad_client_id"` |
| `A_ASSET_ID` | `bigint` | not_null, relationships → ADEMPIERE__A_ASSET."A_ASSET_ID" | [ADEMPIERE.A_ASSET_DISPOSED.A_ASSET_ID](../../../source/data-model/a/a_asset_disposed.md) | `latest."a_asset_id"` |
| `A_DISPOSED_DATE` | `timestamp(6)` | not_null | [ADEMPIERE.A_ASSET_DISPOSED.A_DISPOSED_DATE](../../../source/data-model/a/a_asset_disposed.md) | `latest."a_disposed_date"` |
| `A_DISPOSED_REASON` | `varchar` | accepted values `C` Charity, `D` Destroyed, `S` Scraped, `S1` Sold, `S2` Sold w/Trade, `T` Theft | [ADEMPIERE.A_ASSET_DISPOSED.A_DISPOSED_REASON](../../../source/data-model/a/a_asset_disposed.md) | `latest."a_disposed_reason"` |
| `C_PERIOD_ID` | `bigint` | relationships → ADEMPIERE__C_PERIOD."C_PERIOD_ID" | [ADEMPIERE.A_ASSET_DISPOSED.C_PERIOD_ID](../../../source/data-model/a/a_asset_disposed.md) | `latest."c_period_id"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.A_ASSET_DISPOSED.CREATEDBY](../../../source/data-model/a/a_asset_disposed.md) | `latest."createdby"` |
| `DATEDOC` | `timestamp(6)` | not_null | [ADEMPIERE.A_ASSET_DISPOSED.DATEDOC](../../../source/data-model/a/a_asset_disposed.md) | `latest."datedoc"` |
| `PROCESSED` | `boolean` | not_null | [ADEMPIERE.A_ASSET_DISPOSED.PROCESSED](../../../source/data-model/a/a_asset_disposed.md) | `CASE latest."processed" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.A_ASSET_DISPOSED.UPDATEDBY](../../../source/data-model/a/a_asset_disposed.md) | `latest."updatedby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.A_ASSET_DISPOSED.UPDATED](../../../source/data-model/a/a_asset_disposed.md) | `latest."updated"` |
| `PROCESSING` | `boolean` | not_null | [ADEMPIERE.A_ASSET_DISPOSED.PROCESSING](../../../source/data-model/a/a_asset_disposed.md) | `CASE latest."processing" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.A_ASSET_DISPOSED.ISACTIVE](../../../source/data-model/a/a_asset_disposed.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `DATEACCT` | `timestamp(6)` | not_null | [ADEMPIERE.A_ASSET_DISPOSED.DATEACCT](../../../source/data-model/a/a_asset_disposed.md) | `latest."dateacct"` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.A_ASSET_DISPOSED.CREATED](../../../source/data-model/a/a_asset_disposed.md) | `latest."created"` |
| `A_PROCEEDS` | `decimal(38,10)` |  | [ADEMPIERE.A_ASSET_DISPOSED.A_PROCEEDS](../../../source/data-model/a/a_asset_disposed.md) | `latest."a_proceeds"` |
| `A_DISPOSED_METHOD` | `varchar` | not_null, accepted values `C` Cash, `C_` Cash_, `PD` Partial Retirement, `PR` Preservation, `S` Simple, `S_` Simple_, `T1` Trade, `T2` Trade w/cash | [ADEMPIERE.A_ASSET_DISPOSED.A_DISPOSED_METHOD](../../../source/data-model/a/a_asset_disposed.md) | `latest."a_disposed_method"` |
| `A_ASSET_TRADE_ID` | `bigint` | relationships → ADEMPIERE__A_ASSET."A_ASSET_ID" | [ADEMPIERE.A_ASSET_DISPOSED.A_ASSET_TRADE_ID](../../../source/data-model/a/a_asset_disposed.md) | `latest."a_asset_trade_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.A_ASSET_DISPOSED.AD_ORG_ID](../../../source/data-model/a/a_asset_disposed.md) | `latest."ad_org_id"` |
| `A_ASSET_DISPOSED_UU` | `varchar` |  | [ADEMPIERE.A_ASSET_DISPOSED.A_ASSET_DISPOSED_UU](../../../source/data-model/a/a_asset_disposed.md) | `latest."a_asset_disposed_uu"` |
| `DOCACTION` | `varchar` | accepted values `--` &lt;None&gt;, `AP` Approve, `CL` Close, `CO` Complete, `IN` Invalidate, `PO` Post, `PR` Prepare, `RA` Reverse - Accrual, `RC` Reverse - Correct, `RE` Re-activate, `RJ` Reject, `VO` Void, `WC` Wait Complete, `XL` Unlock | [ADEMPIERE.A_ASSET_DISPOSED.DOCACTION](../../../source/data-model/a/a_asset_disposed.md) | `latest."docaction"` |
| `DOCSTATUS` | `varchar` | accepted values `??` Unknown, `AP` Approved, `CL` Closed, `CO` Completed, `DR` Drafted, `IN` Invalid, `IP` In Progress, `NA` Not Approved, `RE` Reversed, `VO` Voided, `WC` Waiting Confirmation, `WP` Waiting Payment | [ADEMPIERE.A_ASSET_DISPOSED.DOCSTATUS](../../../source/data-model/a/a_asset_disposed.md) | `latest."docstatus"` |
| `ISAPPROVED` | `boolean` | not_null | [ADEMPIERE.A_ASSET_DISPOSED.ISAPPROVED](../../../source/data-model/a/a_asset_disposed.md) | `CASE latest."isapproved" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `DOCUMENTNO` | `varchar` | not_null | [ADEMPIERE.A_ASSET_DISPOSED.DOCUMENTNO](../../../source/data-model/a/a_asset_disposed.md) | `latest."documentno"` |
| `A_ACTIVATION_METHOD` | `varchar` | not_null, accepted values `AA` Activation | [ADEMPIERE.A_ASSET_DISPOSED.A_ACTIVATION_METHOD](../../../source/data-model/a/a_asset_disposed.md) | `latest."a_activation_method"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.A_ASSET_DISPOSED.DESCRIPTION](../../../source/data-model/a/a_asset_disposed.md) | `latest."description"` |
| `ISDISPOSED` | `boolean` |  | [ADEMPIERE.A_ASSET_DISPOSED.ISDISPOSED](../../../source/data-model/a/a_asset_disposed.md) | `CASE latest."isdisposed" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `A_ASSET_STATUS` | `varchar` | accepted values `AC` Activated, `DI` Disposed, `DP` Depreciated, `NW` New, `PR` Preservation, `RE` Retired, `SO` Sold | [ADEMPIERE.A_ASSET_DISPOSED.A_ASSET_STATUS](../../../source/data-model/a/a_asset_disposed.md) | `latest."a_asset_status"` |
| `A_DISPOSAL_AMT` | `decimal(38,10)` | not_null | [ADEMPIERE.A_ASSET_DISPOSED.A_DISPOSAL_AMT](../../../source/data-model/a/a_asset_disposed.md) | `latest."a_disposal_amt"` |
| `EXPENSE` | `decimal(38,10)` | not_null | [ADEMPIERE.A_ASSET_DISPOSED.EXPENSE](../../../source/data-model/a/a_asset_disposed.md) | `latest."expense"` |
| `A_ACCUMULATED_DEPR` | `decimal(38,10)` | not_null | [ADEMPIERE.A_ASSET_DISPOSED.A_ACCUMULATED_DEPR](../../../source/data-model/a/a_asset_disposed.md) | `latest."a_accumulated_depr"` |
| `POSTINGTYPE` | `varchar` | not_null, accepted values `A` Actual, `B` Budget, `E` Commitment, `R` Reservation, `S` Statistical | [ADEMPIERE.A_ASSET_DISPOSED.POSTINGTYPE](../../../source/data-model/a/a_asset_disposed.md) | `latest."postingtype"` |
| `POSTED` | `boolean` | not_null | [ADEMPIERE.A_ASSET_DISPOSED.POSTED](../../../source/data-model/a/a_asset_disposed.md) | `CASE latest."posted" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `A_ACCUMULATED_DEPR_DELTA` | `decimal(38,10)` | not_null | [ADEMPIERE.A_ASSET_DISPOSED.A_ACCUMULATED_DEPR_DELTA](../../../source/data-model/a/a_asset_disposed.md) | `latest."a_accumulated_depr_delta"` |
| `A_ASSET_COST` | `decimal(38,10)` |  | [ADEMPIERE.A_ASSET_DISPOSED.A_ASSET_COST](../../../source/data-model/a/a_asset_disposed.md) | `latest."a_asset_cost"` |
| `PROCESSEDON` | `decimal(38,10)` |  | [ADEMPIERE.A_ASSET_DISPOSED.PROCESSEDON](../../../source/data-model/a/a_asset_disposed.md) | `latest."processedon"` |
| `C_INVOICE_ID` | `bigint` | relationships → ADEMPIERE__C_INVOICE."C_INVOICE_ID" | [ADEMPIERE.A_ASSET_DISPOSED.C_INVOICE_ID](../../../source/data-model/a/a_asset_disposed.md) | `latest."c_invoice_id"` |
| `C_INVOICELINE_ID` | `bigint` | relationships → ADEMPIERE__C_INVOICELINE."C_INVOICELINE_ID" | [ADEMPIERE.A_ASSET_DISPOSED.C_INVOICELINE_ID](../../../source/data-model/a/a_asset_disposed.md) | `latest."c_invoiceline_id"` |
| `C_DOCTYPE_ID` | `bigint` | relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID" | [ADEMPIERE.A_ASSET_DISPOSED.C_DOCTYPE_ID](../../../source/data-model/a/a_asset_disposed.md) | `latest."c_doctype_id"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `A_ASSET_DISPOSED_ID` | unique | primary-key | the source's primary key |
| `A_ASSET_DISPOSED_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `A_ASSET_ID` | not_null | not-null | the source column is NOT NULL |
| `A_ASSET_ID` | relationships → ADEMPIERE__A_ASSET."A_ASSET_ID" | foreign-key | foreign key AASSET_AASSETDISPOSED |
| `A_DISPOSED_DATE` | not_null | not-null | the source column is NOT NULL |
| `A_DISPOSED_REASON` | accepted values `C` Charity, `D` Destroyed, `S` Scraped, `S1` Sold, `S2` Sold w/Trade, `T` Theft | code-list | the application model's list (code-declared; the dictionary can add values) |
| `C_PERIOD_ID` | relationships → ADEMPIERE__C_PERIOD."C_PERIOD_ID" | foreign-key | foreign key CPERIOD_AASSETDISPOSED |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `DATEDOC` | not_null | not-null | the source column is NOT NULL |
| `PROCESSED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `PROCESSING` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `DATEACCT` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `A_DISPOSED_METHOD` | not_null | not-null | the source column is NOT NULL |
| `A_DISPOSED_METHOD` | accepted values `C` Cash, `C_` Cash_, `PD` Partial Retirement, `PR` Preservation, `S` Simple, `S_` Simple_, `T1` Trade, `T2` Trade w/cash | code-list | the application model's list (code-declared; the dictionary can add values) |
| `A_ASSET_TRADE_ID` | relationships → ADEMPIERE__A_ASSET."A_ASSET_ID" | foreign-key | foreign key AASSETTRADE_AASSETDISPOSED |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `DOCACTION` | accepted values `--` &lt;None&gt;, `AP` Approve, `CL` Close, `CO` Complete, `IN` Invalidate, `PO` Post, `PR` Prepare, `RA` Reverse - Accrual, `RC` Reverse - Correct, `RE` Re-activate, `RJ` Reject, `VO` Void, `WC` Wait Complete, `XL` Unlock | code-list | the application model's list (code-declared; the dictionary can add values) |
| `DOCSTATUS` | accepted values `??` Unknown, `AP` Approved, `CL` Closed, `CO` Completed, `DR` Drafted, `IN` Invalid, `IP` In Progress, `NA` Not Approved, `RE` Reversed, `VO` Voided, `WC` Waiting Confirmation, `WP` Waiting Payment | code-list | the application model's list (code-declared; the dictionary can add values) |
| `ISAPPROVED` | not_null | not-null | the source column is NOT NULL |
| `DOCUMENTNO` | not_null | not-null | the source column is NOT NULL |
| `A_ACTIVATION_METHOD` | not_null | not-null | the source column is NOT NULL |
| `A_ACTIVATION_METHOD` | accepted values `AA` Activation | code-list | the application model's list (code-declared; the dictionary can add values) |
| `A_ASSET_STATUS` | accepted values `AC` Activated, `DI` Disposed, `DP` Depreciated, `NW` New, `PR` Preservation, `RE` Retired, `SO` Sold | code-list | the application model's list (code-declared; the dictionary can add values) |
| `A_DISPOSAL_AMT` | not_null | not-null | the source column is NOT NULL |
| `EXPENSE` | not_null | not-null | the source column is NOT NULL |
| `A_ACCUMULATED_DEPR` | not_null | not-null | the source column is NOT NULL |
| `POSTINGTYPE` | not_null | not-null | the source column is NOT NULL |
| `POSTINGTYPE` | accepted values `A` Actual, `B` Budget, `E` Commitment, `R` Reservation, `S` Statistical | code-list | the application model's list (code-declared; the dictionary can add values) |
| `POSTED` | not_null | not-null | the source column is NOT NULL |
| `A_ACCUMULATED_DEPR_DELTA` | not_null | not-null | the source column is NOT NULL |
| `C_INVOICE_ID` | relationships → ADEMPIERE__C_INVOICE."C_INVOICE_ID" | foreign-key | foreign key CINVOICE_AASSETDISPOSED |
| `C_INVOICELINE_ID` | relationships → ADEMPIERE__C_INVOICELINE."C_INVOICELINE_ID" | foreign-key | foreign key CINVOICELINE_AASSETDISPOSED |
| `C_DOCTYPE_ID` | relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID" | foreign-key | foreign key CDOCTYPE_AASSETDISPOSED |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='A_ASSET_DISPOSED') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'A_ASSET_DISPOSED') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "A_ASSET_DISPOSED_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "A_ASSET_DISPOSED_ID",
    "AD_CLIENT_ID",
    "A_ASSET_ID",
    "A_DISPOSED_DATE",
    "A_DISPOSED_REASON",
    "C_PERIOD_ID",
    "CREATEDBY",
    "DATEDOC",
    case "PROCESSED" when 'Y' then true when 'N' then false end as "PROCESSED",
    "UPDATEDBY",
    "UPDATED",
    case "PROCESSING" when 'Y' then true when 'N' then false end as "PROCESSING",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "DATEACCT",
    "CREATED",
    "A_PROCEEDS",
    "A_DISPOSED_METHOD",
    "A_ASSET_TRADE_ID",
    "AD_ORG_ID",
    "A_ASSET_DISPOSED_UU",
    "DOCACTION",
    "DOCSTATUS",
    case "ISAPPROVED" when 'Y' then true when 'N' then false end as "ISAPPROVED",
    "DOCUMENTNO",
    "A_ACTIVATION_METHOD",
    "DESCRIPTION",
    case "ISDISPOSED" when 'Y' then true when 'N' then false end as "ISDISPOSED",
    "A_ASSET_STATUS",
    "A_DISPOSAL_AMT",
    "EXPENSE",
    "A_ACCUMULATED_DEPR",
    "POSTINGTYPE",
    case "POSTED" when 'Y' then true when 'N' then false end as "POSTED",
    "A_ACCUMULATED_DEPR_DELTA",
    "A_ASSET_COST",
    "PROCESSEDON",
    "C_INVOICE_ID",
    "C_INVOICELINE_ID",
    "C_DOCTYPE_ID",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
