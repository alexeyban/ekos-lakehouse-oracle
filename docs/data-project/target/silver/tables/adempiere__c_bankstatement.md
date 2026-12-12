---
title: "ADEMPIERE__C_BANKSTATEMENT"
order: 564
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.c5f7b5
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__C_BANKSTATEMENT

The silver table `silver_ADEMPIERE.C_BANKSTATEMENT` holds the source table `ADEMPIERE.C_BANKSTATEMENT` cleaned and typed for use: 33 column(s) checked by 26 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.C_BANKSTATEMENT](../../../source/data-model/c/c_bankstatement.md) |
| Bronze | `bronze_idem_ADEMPIERE.C_BANKSTATEMENT` |
| Relation | `silver_ADEMPIERE.C_BANKSTATEMENT` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__C_BANKSTATEMENT.sql` |
| Materialized | table |
| Key | C_BANKSTATEMENT_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `C_BANKSTATEMENT_ID` | `bigint` | unique, not_null | [ADEMPIERE.C_BANKSTATEMENT.C_BANKSTATEMENT_ID](../../../source/data-model/c/c_bankstatement.md) | `bronze."c_bankstatement_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.C_BANKSTATEMENT.AD_CLIENT_ID](../../../source/data-model/c/c_bankstatement.md) | `bronze."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.C_BANKSTATEMENT.AD_ORG_ID](../../../source/data-model/c/c_bankstatement.md) | `bronze."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.C_BANKSTATEMENT.ISACTIVE](../../../source/data-model/c/c_bankstatement.md) | `CASE bronze."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.C_BANKSTATEMENT.CREATED](../../../source/data-model/c/c_bankstatement.md) | `bronze."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.C_BANKSTATEMENT.CREATEDBY](../../../source/data-model/c/c_bankstatement.md) | `bronze."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.C_BANKSTATEMENT.UPDATED](../../../source/data-model/c/c_bankstatement.md) | `bronze."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.C_BANKSTATEMENT.UPDATEDBY](../../../source/data-model/c/c_bankstatement.md) | `bronze."updatedby"` |
| `C_BANKACCOUNT_ID` | `bigint` | not_null, relationships → ADEMPIERE__C_BANKACCOUNT."C_BANKACCOUNT_ID" | [ADEMPIERE.C_BANKSTATEMENT.C_BANKACCOUNT_ID](../../../source/data-model/c/c_bankstatement.md) | `bronze."c_bankaccount_id"` |
| `NAME` | `varchar` | not_null | [ADEMPIERE.C_BANKSTATEMENT.NAME](../../../source/data-model/c/c_bankstatement.md) | `bronze."name"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.C_BANKSTATEMENT.DESCRIPTION](../../../source/data-model/c/c_bankstatement.md) | `bronze."description"` |
| `ISMANUAL` | `boolean` | not_null | [ADEMPIERE.C_BANKSTATEMENT.ISMANUAL](../../../source/data-model/c/c_bankstatement.md) | `CASE bronze."ismanual" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `STATEMENTDATE` | `timestamp(6)` | not_null | [ADEMPIERE.C_BANKSTATEMENT.STATEMENTDATE](../../../source/data-model/c/c_bankstatement.md) | `bronze."statementdate"` |
| `BEGINNINGBALANCE` | `decimal(38,0)` |  | [ADEMPIERE.C_BANKSTATEMENT.BEGINNINGBALANCE](../../../source/data-model/c/c_bankstatement.md) | `bronze."beginningbalance"` |
| `ENDINGBALANCE` | `decimal(38,0)` | not_null | [ADEMPIERE.C_BANKSTATEMENT.ENDINGBALANCE](../../../source/data-model/c/c_bankstatement.md) | `bronze."endingbalance"` |
| `STATEMENTDIFFERENCE` | `decimal(38,0)` |  | [ADEMPIERE.C_BANKSTATEMENT.STATEMENTDIFFERENCE](../../../source/data-model/c/c_bankstatement.md) | `bronze."statementdifference"` |
| `CREATEFROM` | `boolean` |  | [ADEMPIERE.C_BANKSTATEMENT.CREATEFROM](../../../source/data-model/c/c_bankstatement.md) | `CASE bronze."createfrom" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `PROCESSING` | `boolean` |  | [ADEMPIERE.C_BANKSTATEMENT.PROCESSING](../../../source/data-model/c/c_bankstatement.md) | `CASE bronze."processing" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `PROCESSED` | `boolean` | not_null | [ADEMPIERE.C_BANKSTATEMENT.PROCESSED](../../../source/data-model/c/c_bankstatement.md) | `CASE bronze."processed" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `POSTED` | `boolean` | not_null | [ADEMPIERE.C_BANKSTATEMENT.POSTED](../../../source/data-model/c/c_bankstatement.md) | `CASE bronze."posted" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `EFTSTATEMENTREFERENCE` | `varchar` |  | [ADEMPIERE.C_BANKSTATEMENT.EFTSTATEMENTREFERENCE](../../../source/data-model/c/c_bankstatement.md) | `bronze."eftstatementreference"` |
| `EFTSTATEMENTDATE` | `timestamp(6)` |  | [ADEMPIERE.C_BANKSTATEMENT.EFTSTATEMENTDATE](../../../source/data-model/c/c_bankstatement.md) | `bronze."eftstatementdate"` |
| `MATCHSTATEMENT` | `varchar` |  | [ADEMPIERE.C_BANKSTATEMENT.MATCHSTATEMENT](../../../source/data-model/c/c_bankstatement.md) | `bronze."matchstatement"` |
| `ISAPPROVED` | `boolean` | not_null | [ADEMPIERE.C_BANKSTATEMENT.ISAPPROVED](../../../source/data-model/c/c_bankstatement.md) | `CASE bronze."isapproved" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `DOCSTATUS` | `varchar` | not_null, accepted values `??` Unknown, `AP` Approved, `CL` Closed, `CO` Completed, `DR` Drafted, `IN` Invalid, `IP` In Progress, `NA` Not Approved, `RE` Reversed, `VO` Voided, `WC` Waiting Confirmation, `WP` Waiting Payment | [ADEMPIERE.C_BANKSTATEMENT.DOCSTATUS](../../../source/data-model/c/c_bankstatement.md) | `bronze."docstatus"` |
| `DOCACTION` | `varchar` | not_null, accepted values `--` &lt;None&gt;, `AP` Approve, `CL` Close, `CO` Complete, `IN` Invalidate, `PO` Post, `PR` Prepare, `RA` Reverse - Accrual, `RC` Reverse - Correct, `RE` Re-activate, `RJ` Reject, `VO` Void, `WC` Wait Complete, `XL` Unlock | [ADEMPIERE.C_BANKSTATEMENT.DOCACTION](../../../source/data-model/c/c_bankstatement.md) | `bronze."docaction"` |
| `PROCESSEDON` | `decimal(38,0)` |  | [ADEMPIERE.C_BANKSTATEMENT.PROCESSEDON](../../../source/data-model/c/c_bankstatement.md) | `bronze."processedon"` |
| `C_BANKSTATEMENT_UU` | `varchar` |  | [ADEMPIERE.C_BANKSTATEMENT.C_BANKSTATEMENT_UU](../../../source/data-model/c/c_bankstatement.md) | `bronze."c_bankstatement_uu"` |
| `COPYFROM` | `varchar` |  | [ADEMPIERE.C_BANKSTATEMENT.COPYFROM](../../../source/data-model/c/c_bankstatement.md) | `bronze."copyfrom"` |
| `DATEACCT` | `timestamp(6)` | not_null | [ADEMPIERE.C_BANKSTATEMENT.DATEACCT](../../../source/data-model/c/c_bankstatement.md) | `bronze."dateacct"` |
| `CREATEFROMBATCH` | `varchar` |  | [ADEMPIERE.C_BANKSTATEMENT.CREATEFROMBATCH](../../../source/data-model/c/c_bankstatement.md) | `bronze."createfrombatch"` |
| `C_DOCTYPE_ID` | `bigint` | not_null, relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID" | [ADEMPIERE.C_BANKSTATEMENT.C_DOCTYPE_ID](../../../source/data-model/c/c_bankstatement.md) | `bronze."c_doctype_id"` |
| `DOCUMENTNO` | `varchar` | not_null | [ADEMPIERE.C_BANKSTATEMENT.DOCUMENTNO](../../../source/data-model/c/c_bankstatement.md) | `bronze."documentno"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `C_BANKSTATEMENT_ID` | unique | primary-key | the source's primary key |
| `C_BANKSTATEMENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `C_BANKACCOUNT_ID` | not_null | not-null | the source column is NOT NULL |
| `C_BANKACCOUNT_ID` | relationships → ADEMPIERE__C_BANKACCOUNT."C_BANKACCOUNT_ID" | foreign-key | foreign key CBANKACCOUNT_CBANKSTATEMENT |
| `NAME` | not_null | not-null | the source column is NOT NULL |
| `ISMANUAL` | not_null | not-null | the source column is NOT NULL |
| `STATEMENTDATE` | not_null | not-null | the source column is NOT NULL |
| `ENDINGBALANCE` | not_null | not-null | the source column is NOT NULL |
| `PROCESSED` | not_null | not-null | the source column is NOT NULL |
| `POSTED` | not_null | not-null | the source column is NOT NULL |
| `ISAPPROVED` | not_null | not-null | the source column is NOT NULL |
| `DOCSTATUS` | not_null | not-null | the source column is NOT NULL |
| `DOCSTATUS` | accepted values `??` Unknown, `AP` Approved, `CL` Closed, `CO` Completed, `DR` Drafted, `IN` Invalid, `IP` In Progress, `NA` Not Approved, `RE` Reversed, `VO` Voided, `WC` Waiting Confirmation, `WP` Waiting Payment | code-list | the application model's list (code-declared; the dictionary can add values) |
| `DOCACTION` | not_null | not-null | the source column is NOT NULL |
| `DOCACTION` | accepted values `--` &lt;None&gt;, `AP` Approve, `CL` Close, `CO` Complete, `IN` Invalidate, `PO` Post, `PR` Prepare, `RA` Reverse - Accrual, `RC` Reverse - Correct, `RE` Re-activate, `RJ` Reject, `VO` Void, `WC` Wait Complete, `XL` Unlock | code-list | the application model's list (code-declared; the dictionary can add values) |
| `DATEACCT` | not_null | not-null | the source column is NOT NULL |
| `C_DOCTYPE_ID` | not_null | not-null | the source column is NOT NULL |
| `C_DOCTYPE_ID` | relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID" | foreign-key | foreign key CDOCTYPE_CBANKSTATEMENT |
| `DOCUMENTNO` | not_null | not-null | the source column is NOT NULL |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='C_BANKSTATEMENT') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'C_BANKSTATEMENT') }}
)

select
    "C_BANKSTATEMENT_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "C_BANKACCOUNT_ID",
    "NAME",
    "DESCRIPTION",
    case "ISMANUAL" when 'Y' then true when 'N' then false end as "ISMANUAL",
    "STATEMENTDATE",
    "BEGINNINGBALANCE",
    "ENDINGBALANCE",
    "STATEMENTDIFFERENCE",
    case "CREATEFROM" when 'Y' then true when 'N' then false end as "CREATEFROM",
    case "PROCESSING" when 'Y' then true when 'N' then false end as "PROCESSING",
    case "PROCESSED" when 'Y' then true when 'N' then false end as "PROCESSED",
    case "POSTED" when 'Y' then true when 'N' then false end as "POSTED",
    "EFTSTATEMENTREFERENCE",
    "EFTSTATEMENTDATE",
    "MATCHSTATEMENT",
    case "ISAPPROVED" when 'Y' then true when 'N' then false end as "ISAPPROVED",
    "DOCSTATUS",
    "DOCACTION",
    "PROCESSEDON",
    "C_BANKSTATEMENT_UU",
    "COPYFROM",
    "DATEACCT",
    "CREATEFROMBATCH",
    "C_DOCTYPE_ID",
    "DOCUMENTNO",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from bronze
```
