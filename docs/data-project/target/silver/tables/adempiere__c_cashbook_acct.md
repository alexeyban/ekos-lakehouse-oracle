---
title: "ADEMPIERE__C_CASHBOOK_ACCT"
order: 587
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.706592
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__C_CASHBOOK_ACCT

The silver table `silver_ADEMPIERE.C_CASHBOOK_ACCT` holds the source table `ADEMPIERE.C_CASHBOOK_ACCT` cleaned and typed for use: 15 column(s) checked by 17 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.C_CASHBOOK_ACCT](../../../source/data-model/c/c_cashbook_acct.md) |
| Bronze | `bronze_idem_ADEMPIERE.C_CASHBOOK_ACCT` |
| Relation | `silver_ADEMPIERE.C_CASHBOOK_ACCT` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__C_CASHBOOK_ACCT.sql` |
| Materialized | table |
| Key | C_CASHBOOK_ID, C_ACCTSCHEMA_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `C_CASHBOOK_ID` | `bigint` | not_null, relationships → ADEMPIERE__C_CASHBOOK."C_CASHBOOK_ID" | [ADEMPIERE.C_CASHBOOK_ACCT.C_CASHBOOK_ID](../../../source/data-model/c/c_cashbook_acct.md) | `bronze."c_cashbook_id"` |
| `C_ACCTSCHEMA_ID` | `bigint` | not_null, relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID" | [ADEMPIERE.C_CASHBOOK_ACCT.C_ACCTSCHEMA_ID](../../../source/data-model/c/c_cashbook_acct.md) | `bronze."c_acctschema_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.C_CASHBOOK_ACCT.AD_CLIENT_ID](../../../source/data-model/c/c_cashbook_acct.md) | `bronze."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.C_CASHBOOK_ACCT.AD_ORG_ID](../../../source/data-model/c/c_cashbook_acct.md) | `bronze."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.C_CASHBOOK_ACCT.ISACTIVE](../../../source/data-model/c/c_cashbook_acct.md) | `CASE bronze."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.C_CASHBOOK_ACCT.CREATED](../../../source/data-model/c/c_cashbook_acct.md) | `bronze."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.C_CASHBOOK_ACCT.CREATEDBY](../../../source/data-model/c/c_cashbook_acct.md) | `bronze."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.C_CASHBOOK_ACCT.UPDATED](../../../source/data-model/c/c_cashbook_acct.md) | `bronze."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.C_CASHBOOK_ACCT.UPDATEDBY](../../../source/data-model/c/c_cashbook_acct.md) | `bronze."updatedby"` |
| `CB_ASSET_ACCT` | `bigint` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.C_CASHBOOK_ACCT.CB_ASSET_ACCT](../../../source/data-model/c/c_cashbook_acct.md) | `bronze."cb_asset_acct"` |
| `CB_CASHTRANSFER_ACCT` | `bigint` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.C_CASHBOOK_ACCT.CB_CASHTRANSFER_ACCT](../../../source/data-model/c/c_cashbook_acct.md) | `bronze."cb_cashtransfer_acct"` |
| `CB_DIFFERENCES_ACCT` | `bigint` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.C_CASHBOOK_ACCT.CB_DIFFERENCES_ACCT](../../../source/data-model/c/c_cashbook_acct.md) | `bronze."cb_differences_acct"` |
| `CB_EXPENSE_ACCT` | `bigint` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.C_CASHBOOK_ACCT.CB_EXPENSE_ACCT](../../../source/data-model/c/c_cashbook_acct.md) | `bronze."cb_expense_acct"` |
| `CB_RECEIPT_ACCT` | `bigint` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.C_CASHBOOK_ACCT.CB_RECEIPT_ACCT](../../../source/data-model/c/c_cashbook_acct.md) | `bronze."cb_receipt_acct"` |
| `C_CASHBOOK_ACCT_UU` | `varchar` |  | [ADEMPIERE.C_CASHBOOK_ACCT.C_CASHBOOK_ACCT_UU](../../../source/data-model/c/c_cashbook_acct.md) | `bronze."c_cashbook_acct_uu"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| _model_ | unique combination (C_CASHBOOK_ID, C_ACCTSCHEMA_ID) | primary-key | the source's primary key |
| `C_CASHBOOK_ID` | not_null | not-null | the source column is NOT NULL |
| `C_CASHBOOK_ID` | relationships → ADEMPIERE__C_CASHBOOK."C_CASHBOOK_ID" | foreign-key | foreign key CCASHBOOK_CCASHBOOKACCT |
| `C_ACCTSCHEMA_ID` | not_null | not-null | the source column is NOT NULL |
| `C_ACCTSCHEMA_ID` | relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID" | foreign-key | foreign key CACCTSCHEMA_CCASHBOOKACCT |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `CB_ASSET_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key VC_CBASSET_CCASHBOOK |
| `CB_CASHTRANSFER_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key VC_CBCASHTRANSFER_CCASHBOOK |
| `CB_DIFFERENCES_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key VC_CBDIFFERENCES_CCASHBOOK |
| `CB_EXPENSE_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key VC_CBEXPENSE_CCASHBOOK |
| `CB_RECEIPT_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key VC_CBRECEIPT_CCASHBOOK |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='C_CASHBOOK_ACCT') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'C_CASHBOOK_ACCT') }}
)

select
    "C_CASHBOOK_ID",
    "C_ACCTSCHEMA_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "CB_ASSET_ACCT",
    "CB_CASHTRANSFER_ACCT",
    "CB_DIFFERENCES_ACCT",
    "CB_EXPENSE_ACCT",
    "CB_RECEIPT_ACCT",
    "C_CASHBOOK_ACCT_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from bronze
```
