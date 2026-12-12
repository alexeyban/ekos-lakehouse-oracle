---
title: "ADEMPIERE__C_CASH"
order: 585
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.7a50a2
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__C_CASH

The silver table `silver_ADEMPIERE.C_CASH` holds the source table `ADEMPIERE.C_CASH` cleaned and typed for use: 30 column(s) checked by 30 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.C_CASH](../../../source/data-model/c/c_cash.md) |
| Bronze | `bronze_idem_ADEMPIERE.C_CASH` |
| Relation | `silver_ADEMPIERE.C_CASH` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__C_CASH.sql` |
| Materialized | table |
| Key | C_CASH_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `C_CASH_ID` | `bigint` | unique, not_null | [ADEMPIERE.C_CASH.C_CASH_ID](../../../source/data-model/c/c_cash.md) | `bronze."c_cash_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.C_CASH.AD_CLIENT_ID](../../../source/data-model/c/c_cash.md) | `bronze."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | [ADEMPIERE.C_CASH.AD_ORG_ID](../../../source/data-model/c/c_cash.md) | `bronze."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.C_CASH.ISACTIVE](../../../source/data-model/c/c_cash.md) | `CASE bronze."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.C_CASH.CREATED](../../../source/data-model/c/c_cash.md) | `bronze."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.C_CASH.CREATEDBY](../../../source/data-model/c/c_cash.md) | `bronze."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.C_CASH.UPDATED](../../../source/data-model/c/c_cash.md) | `bronze."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.C_CASH.UPDATEDBY](../../../source/data-model/c/c_cash.md) | `bronze."updatedby"` |
| `C_CASHBOOK_ID` | `bigint` | not_null, relationships → ADEMPIERE__C_CASHBOOK."C_CASHBOOK_ID" | [ADEMPIERE.C_CASH.C_CASHBOOK_ID](../../../source/data-model/c/c_cash.md) | `bronze."c_cashbook_id"` |
| `NAME` | `varchar` | not_null | [ADEMPIERE.C_CASH.NAME](../../../source/data-model/c/c_cash.md) | `bronze."name"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.C_CASH.DESCRIPTION](../../../source/data-model/c/c_cash.md) | `bronze."description"` |
| `STATEMENTDATE` | `timestamp(6)` | not_null | [ADEMPIERE.C_CASH.STATEMENTDATE](../../../source/data-model/c/c_cash.md) | `bronze."statementdate"` |
| `DATEACCT` | `timestamp(6)` | not_null | [ADEMPIERE.C_CASH.DATEACCT](../../../source/data-model/c/c_cash.md) | `bronze."dateacct"` |
| `BEGINNINGBALANCE` | `decimal(38,0)` | not_null | [ADEMPIERE.C_CASH.BEGINNINGBALANCE](../../../source/data-model/c/c_cash.md) | `bronze."beginningbalance"` |
| `ENDINGBALANCE` | `decimal(38,2)` | not_null | [ADEMPIERE.C_CASH.ENDINGBALANCE](../../../source/data-model/c/c_cash.md) | `bronze."endingbalance"` |
| `STATEMENTDIFFERENCE` | `decimal(38,2)` |  | [ADEMPIERE.C_CASH.STATEMENTDIFFERENCE](../../../source/data-model/c/c_cash.md) | `bronze."statementdifference"` |
| `PROCESSING` | `boolean` |  | [ADEMPIERE.C_CASH.PROCESSING](../../../source/data-model/c/c_cash.md) | `CASE bronze."processing" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `PROCESSED` | `boolean` | not_null | [ADEMPIERE.C_CASH.PROCESSED](../../../source/data-model/c/c_cash.md) | `CASE bronze."processed" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `POSTED` | `boolean` | not_null | [ADEMPIERE.C_CASH.POSTED](../../../source/data-model/c/c_cash.md) | `CASE bronze."posted" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `AD_ORGTRX_ID` | `bigint` | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | [ADEMPIERE.C_CASH.AD_ORGTRX_ID](../../../source/data-model/c/c_cash.md) | `bronze."ad_orgtrx_id"` |
| `C_PROJECT_ID` | `bigint` | relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID" | [ADEMPIERE.C_CASH.C_PROJECT_ID](../../../source/data-model/c/c_cash.md) | `bronze."c_project_id"` |
| `C_CAMPAIGN_ID` | `bigint` | relationships → ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID" | [ADEMPIERE.C_CASH.C_CAMPAIGN_ID](../../../source/data-model/c/c_cash.md) | `bronze."c_campaign_id"` |
| `C_ACTIVITY_ID` | `bigint` | relationships → ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID" | [ADEMPIERE.C_CASH.C_ACTIVITY_ID](../../../source/data-model/c/c_cash.md) | `bronze."c_activity_id"` |
| `USER1_ID` | `bigint` | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID" | [ADEMPIERE.C_CASH.USER1_ID](../../../source/data-model/c/c_cash.md) | `bronze."user1_id"` |
| `USER2_ID` | `bigint` | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID" | [ADEMPIERE.C_CASH.USER2_ID](../../../source/data-model/c/c_cash.md) | `bronze."user2_id"` |
| `ISAPPROVED` | `boolean` | not_null | [ADEMPIERE.C_CASH.ISAPPROVED](../../../source/data-model/c/c_cash.md) | `CASE bronze."isapproved" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `DOCSTATUS` | `varchar` | not_null, accepted values `??` Unknown, `AP` Approved, `CL` Closed, `CO` Completed, `DR` Drafted, `IN` Invalid, `IP` In Progress, `NA` Not Approved, `RE` Reversed, `VO` Voided, `WC` Waiting Confirmation, `WP` Waiting Payment | [ADEMPIERE.C_CASH.DOCSTATUS](../../../source/data-model/c/c_cash.md) | `bronze."docstatus"` |
| `DOCACTION` | `varchar` | not_null, accepted values `--` &lt;None&gt;, `AP` Approve, `CL` Close, `CO` Complete, `IN` Invalidate, `PO` Post, `PR` Prepare, `RA` Reverse - Accrual, `RC` Reverse - Correct, `RE` Re-activate, `RJ` Reject, `VO` Void, `WC` Wait Complete, `XL` Unlock | [ADEMPIERE.C_CASH.DOCACTION](../../../source/data-model/c/c_cash.md) | `bronze."docaction"` |
| `PROCESSEDON` | `decimal(38,0)` |  | [ADEMPIERE.C_CASH.PROCESSEDON](../../../source/data-model/c/c_cash.md) | `bronze."processedon"` |
| `C_CASH_UU` | `varchar` |  | [ADEMPIERE.C_CASH.C_CASH_UU](../../../source/data-model/c/c_cash.md) | `bronze."c_cash_uu"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `C_CASH_ID` | unique | primary-key | the source's primary key |
| `C_CASH_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | foreign-key | foreign key ADORG_CCASH |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `C_CASHBOOK_ID` | not_null | not-null | the source column is NOT NULL |
| `C_CASHBOOK_ID` | relationships → ADEMPIERE__C_CASHBOOK."C_CASHBOOK_ID" | foreign-key | foreign key CCASHBOOK_CCASH |
| `NAME` | not_null | not-null | the source column is NOT NULL |
| `STATEMENTDATE` | not_null | not-null | the source column is NOT NULL |
| `DATEACCT` | not_null | not-null | the source column is NOT NULL |
| `BEGINNINGBALANCE` | not_null | not-null | the source column is NOT NULL |
| `ENDINGBALANCE` | not_null | not-null | the source column is NOT NULL |
| `PROCESSED` | not_null | not-null | the source column is NOT NULL |
| `POSTED` | not_null | not-null | the source column is NOT NULL |
| `AD_ORGTRX_ID` | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | foreign-key | foreign key ADORGTRX_CCASH |
| `C_PROJECT_ID` | relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID" | foreign-key | foreign key CPROJECT_CCASH |
| `C_CAMPAIGN_ID` | relationships → ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID" | foreign-key | foreign key CCAMPAIGN_CCASH |
| `C_ACTIVITY_ID` | relationships → ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID" | foreign-key | foreign key CACTIVITY_CCASH |
| `USER1_ID` | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID" | foreign-key | foreign key CELEMENTVALUEUSER1_CCASH |
| `USER2_ID` | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID" | foreign-key | foreign key CELEMENTVALUEUSER2_CCASH |
| `ISAPPROVED` | not_null | not-null | the source column is NOT NULL |
| `DOCSTATUS` | not_null | not-null | the source column is NOT NULL |
| `DOCSTATUS` | accepted values `??` Unknown, `AP` Approved, `CL` Closed, `CO` Completed, `DR` Drafted, `IN` Invalid, `IP` In Progress, `NA` Not Approved, `RE` Reversed, `VO` Voided, `WC` Waiting Confirmation, `WP` Waiting Payment | code-list | the application model's list (code-declared; the dictionary can add values) |
| `DOCACTION` | not_null | not-null | the source column is NOT NULL |
| `DOCACTION` | accepted values `--` &lt;None&gt;, `AP` Approve, `CL` Close, `CO` Complete, `IN` Invalidate, `PO` Post, `PR` Prepare, `RA` Reverse - Accrual, `RC` Reverse - Correct, `RE` Re-activate, `RJ` Reject, `VO` Void, `WC` Wait Complete, `XL` Unlock | code-list | the application model's list (code-declared; the dictionary can add values) |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='C_CASH') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'C_CASH') }}
)

select
    "C_CASH_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "C_CASHBOOK_ID",
    "NAME",
    "DESCRIPTION",
    "STATEMENTDATE",
    "DATEACCT",
    "BEGINNINGBALANCE",
    "ENDINGBALANCE",
    "STATEMENTDIFFERENCE",
    case "PROCESSING" when 'Y' then true when 'N' then false end as "PROCESSING",
    case "PROCESSED" when 'Y' then true when 'N' then false end as "PROCESSED",
    case "POSTED" when 'Y' then true when 'N' then false end as "POSTED",
    "AD_ORGTRX_ID",
    "C_PROJECT_ID",
    "C_CAMPAIGN_ID",
    "C_ACTIVITY_ID",
    "USER1_ID",
    "USER2_ID",
    case "ISAPPROVED" when 'Y' then true when 'N' then false end as "ISAPPROVED",
    "DOCSTATUS",
    "DOCACTION",
    "PROCESSEDON",
    "C_CASH_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from bronze
```
