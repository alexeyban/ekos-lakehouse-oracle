---
title: "ADEMPIERE__A_ASSET_REVAL"
order: 474
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.f5406d
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__A_ASSET_REVAL

The silver table `silver_ADEMPIERE.A_ASSET_REVAL` holds the source table `ADEMPIERE.A_ASSET_REVAL` cleaned and typed for use: 24 column(s) checked by 22 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.A_ASSET_REVAL](../../../source/data-model/a/a_asset_reval.md) |
| Bronze | `bronze_idem_ADEMPIERE.A_ASSET_REVAL` |
| Relation | `silver_ADEMPIERE.A_ASSET_REVAL` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__A_ASSET_REVAL.sql` |
| Materialized | table |
| Key | A_ASSET_REVAL_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `A_ASSET_REVAL_ID` | `bigint` | unique, not_null | [ADEMPIERE.A_ASSET_REVAL.A_ASSET_REVAL_ID](../../../source/data-model/a/a_asset_reval.md) | `latest."a_asset_reval_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.A_ASSET_REVAL.AD_CLIENT_ID](../../../source/data-model/a/a_asset_reval.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.A_ASSET_REVAL.AD_ORG_ID](../../../source/data-model/a/a_asset_reval.md) | `latest."ad_org_id"` |
| `A_ASSET_ID` | `bigint` | not_null, relationships → ADEMPIERE__A_ASSET."A_ASSET_ID" | [ADEMPIERE.A_ASSET_REVAL.A_ASSET_ID](../../../source/data-model/a/a_asset_reval.md) | `latest."a_asset_id"` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.A_ASSET_REVAL.CREATED](../../../source/data-model/a/a_asset_reval.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.A_ASSET_REVAL.CREATEDBY](../../../source/data-model/a/a_asset_reval.md) | `latest."createdby"` |
| `DATEACCT` | `timestamp(6)` | not_null | [ADEMPIERE.A_ASSET_REVAL.DATEACCT](../../../source/data-model/a/a_asset_reval.md) | `latest."dateacct"` |
| `DATEDOC` | `timestamp(6)` |  | [ADEMPIERE.A_ASSET_REVAL.DATEDOC](../../../source/data-model/a/a_asset_reval.md) | `latest."datedoc"` |
| `DOCSTATUS` | `varchar` | not_null, accepted values `??` Unknown, `AP` Approved, `CL` Closed, `CO` Completed, `DR` Drafted, `IN` Invalid, `IP` In Progress, `NA` Not Approved, `RE` Reversed, `VO` Voided, `WC` Waiting Confirmation, `WP` Waiting Payment | [ADEMPIERE.A_ASSET_REVAL.DOCSTATUS](../../../source/data-model/a/a_asset_reval.md) | `latest."docstatus"` |
| `DOCUMENTNO` | `varchar` |  | [ADEMPIERE.A_ASSET_REVAL.DOCUMENTNO](../../../source/data-model/a/a_asset_reval.md) | `latest."documentno"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.A_ASSET_REVAL.ISACTIVE](../../../source/data-model/a/a_asset_reval.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `POSTED` | `boolean` |  | [ADEMPIERE.A_ASSET_REVAL.POSTED](../../../source/data-model/a/a_asset_reval.md) | `CASE latest."posted" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `POSTINGTYPE` | `varchar` | not_null, accepted values `A` Actual, `B` Budget, `E` Commitment, `R` Reservation, `S` Statistical | [ADEMPIERE.A_ASSET_REVAL.POSTINGTYPE](../../../source/data-model/a/a_asset_reval.md) | `latest."postingtype"` |
| `PROCESSED` | `boolean` | not_null | [ADEMPIERE.A_ASSET_REVAL.PROCESSED](../../../source/data-model/a/a_asset_reval.md) | `CASE latest."processed" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `PROCESSING` | `boolean` | not_null | [ADEMPIERE.A_ASSET_REVAL.PROCESSING](../../../source/data-model/a/a_asset_reval.md) | `CASE latest."processing" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.A_ASSET_REVAL.UPDATED](../../../source/data-model/a/a_asset_reval.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.A_ASSET_REVAL.UPDATEDBY](../../../source/data-model/a/a_asset_reval.md) | `latest."updatedby"` |
| `A_ASSET_COST` | `decimal(38,10)` |  | [ADEMPIERE.A_ASSET_REVAL.A_ASSET_COST](../../../source/data-model/a/a_asset_reval.md) | `latest."a_asset_cost"` |
| `A_ACCUMULATED_DEPR` | `decimal(38,10)` |  | [ADEMPIERE.A_ASSET_REVAL.A_ACCUMULATED_DEPR](../../../source/data-model/a/a_asset_reval.md) | `latest."a_accumulated_depr"` |
| `A_ASSET_COST_CHANGE` | `decimal(38,10)` | not_null | [ADEMPIERE.A_ASSET_REVAL.A_ASSET_COST_CHANGE](../../../source/data-model/a/a_asset_reval.md) | `latest."a_asset_cost_change"` |
| `A_CHANGE_ACUMULATED_DEPR` | `decimal(38,10)` | not_null | [ADEMPIERE.A_ASSET_REVAL.A_CHANGE_ACUMULATED_DEPR](../../../source/data-model/a/a_asset_reval.md) | `latest."a_change_acumulated_depr"` |
| `DOCACTION` | `varchar` | not_null, accepted values `--` &lt;None&gt;, `AP` Approve, `CL` Close, `CO` Complete, `IN` Invalidate, `PO` Post, `PR` Prepare, `RA` Reverse - Accrual, `RC` Reverse - Correct, `RE` Re-activate, `RJ` Reject, `VO` Void, `WC` Wait Complete, `XL` Unlock | [ADEMPIERE.A_ASSET_REVAL.DOCACTION](../../../source/data-model/a/a_asset_reval.md) | `latest."docaction"` |
| `PROCESSEDON` | `decimal(38,10)` |  | [ADEMPIERE.A_ASSET_REVAL.PROCESSEDON](../../../source/data-model/a/a_asset_reval.md) | `latest."processedon"` |
| `A_ASSET_REVAL_UU` | `varchar` |  | [ADEMPIERE.A_ASSET_REVAL.A_ASSET_REVAL_UU](../../../source/data-model/a/a_asset_reval.md) | `latest."a_asset_reval_uu"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `A_ASSET_REVAL_ID` | unique | primary-key | the source's primary key |
| `A_ASSET_REVAL_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `A_ASSET_ID` | not_null | not-null | the source column is NOT NULL |
| `A_ASSET_ID` | relationships → ADEMPIERE__A_ASSET."A_ASSET_ID" | foreign-key | foreign key AASSET_AASSETREVAL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `DATEACCT` | not_null | not-null | the source column is NOT NULL |
| `DOCSTATUS` | not_null | not-null | the source column is NOT NULL |
| `DOCSTATUS` | accepted values `??` Unknown, `AP` Approved, `CL` Closed, `CO` Completed, `DR` Drafted, `IN` Invalid, `IP` In Progress, `NA` Not Approved, `RE` Reversed, `VO` Voided, `WC` Waiting Confirmation, `WP` Waiting Payment | code-list | the application model's list (code-declared; the dictionary can add values) |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `POSTINGTYPE` | not_null | not-null | the source column is NOT NULL |
| `POSTINGTYPE` | accepted values `A` Actual, `B` Budget, `E` Commitment, `R` Reservation, `S` Statistical | code-list | the application model's list (code-declared; the dictionary can add values) |
| `PROCESSED` | not_null | not-null | the source column is NOT NULL |
| `PROCESSING` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `A_ASSET_COST_CHANGE` | not_null | not-null | the source column is NOT NULL |
| `A_CHANGE_ACUMULATED_DEPR` | not_null | not-null | the source column is NOT NULL |
| `DOCACTION` | not_null | not-null | the source column is NOT NULL |
| `DOCACTION` | accepted values `--` &lt;None&gt;, `AP` Approve, `CL` Close, `CO` Complete, `IN` Invalidate, `PO` Post, `PR` Prepare, `RA` Reverse - Accrual, `RC` Reverse - Correct, `RE` Re-activate, `RJ` Reject, `VO` Void, `WC` Wait Complete, `XL` Unlock | code-list | the application model's list (code-declared; the dictionary can add values) |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='A_ASSET_REVAL') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'A_ASSET_REVAL') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "A_ASSET_REVAL_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "A_ASSET_REVAL_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    "A_ASSET_ID",
    "CREATED",
    "CREATEDBY",
    "DATEACCT",
    "DATEDOC",
    "DOCSTATUS",
    "DOCUMENTNO",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    case "POSTED" when 'Y' then true when 'N' then false end as "POSTED",
    "POSTINGTYPE",
    case "PROCESSED" when 'Y' then true when 'N' then false end as "PROCESSED",
    case "PROCESSING" when 'Y' then true when 'N' then false end as "PROCESSING",
    "UPDATED",
    "UPDATEDBY",
    "A_ASSET_COST",
    "A_ACCUMULATED_DEPR",
    "A_ASSET_COST_CHANGE",
    "A_CHANGE_ACUMULATED_DEPR",
    "DOCACTION",
    "PROCESSEDON",
    "A_ASSET_REVAL_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
