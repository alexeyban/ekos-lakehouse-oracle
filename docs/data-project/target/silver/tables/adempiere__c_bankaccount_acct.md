---
title: "ADEMPIERE__C_BANKACCOUNT_ACCT"
order: 562
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.dba7eb
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__C_BANKACCOUNT_ACCT

|  |  |
|---|---|
| Source | [ADEMPIERE.C_BANKACCOUNT_ACCT](../../../source/tables/adempiere.c_bankaccount_acct.md) |
| Bronze | `bronze_idem_ADEMPIERE.C_BANKACCOUNT_ACCT` |
| Relation | `silver_ADEMPIERE.C_BANKACCOUNT_ACCT` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__C_BANKACCOUNT_ACCT.sql` |
| Materialized | table |
| Key | C_BANKACCOUNT_ID, C_ACCTSCHEMA_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `C_BANKACCOUNT_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__C_BANKACCOUNT."C_BANKACCOUNT_ID" | [ADEMPIERE.C_BANKACCOUNT_ACCT.C_BANKACCOUNT_ID](../../../source/tables/adempiere.c_bankaccount_acct.md) | `bronze."c_bankaccount_id"` |
| `C_ACCTSCHEMA_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID" | [ADEMPIERE.C_BANKACCOUNT_ACCT.C_ACCTSCHEMA_ID](../../../source/tables/adempiere.c_bankaccount_acct.md) | `bronze."c_acctschema_id"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.C_BANKACCOUNT_ACCT.AD_CLIENT_ID](../../../source/tables/adempiere.c_bankaccount_acct.md) | `bronze."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.C_BANKACCOUNT_ACCT.AD_ORG_ID](../../../source/tables/adempiere.c_bankaccount_acct.md) | `bronze."ad_org_id"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.C_BANKACCOUNT_ACCT.ISACTIVE](../../../source/tables/adempiere.c_bankaccount_acct.md) | `CASE bronze."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.C_BANKACCOUNT_ACCT.CREATED](../../../source/tables/adempiere.c_bankaccount_acct.md) | `bronze."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.C_BANKACCOUNT_ACCT.CREATEDBY](../../../source/tables/adempiere.c_bankaccount_acct.md) | `bronze."createdby"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.C_BANKACCOUNT_ACCT.UPDATED](../../../source/tables/adempiere.c_bankaccount_acct.md) | `bronze."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.C_BANKACCOUNT_ACCT.UPDATEDBY](../../../source/tables/adempiere.c_bankaccount_acct.md) | `bronze."updatedby"` |
| `B_INTRANSIT_ACCT` | `bigint` |  | not_null, relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.C_BANKACCOUNT_ACCT.B_INTRANSIT_ACCT](../../../source/tables/adempiere.c_bankaccount_acct.md) | `bronze."b_intransit_acct"` |
| `B_ASSET_ACCT` | `bigint` |  | not_null, relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.C_BANKACCOUNT_ACCT.B_ASSET_ACCT](../../../source/tables/adempiere.c_bankaccount_acct.md) | `bronze."b_asset_acct"` |
| `B_EXPENSE_ACCT` | `bigint` |  | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.C_BANKACCOUNT_ACCT.B_EXPENSE_ACCT](../../../source/tables/adempiere.c_bankaccount_acct.md) | `bronze."b_expense_acct"` |
| `B_INTERESTREV_ACCT` | `bigint` |  | not_null, relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.C_BANKACCOUNT_ACCT.B_INTERESTREV_ACCT](../../../source/tables/adempiere.c_bankaccount_acct.md) | `bronze."b_interestrev_acct"` |
| `B_INTERESTEXP_ACCT` | `bigint` |  | not_null, relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.C_BANKACCOUNT_ACCT.B_INTERESTEXP_ACCT](../../../source/tables/adempiere.c_bankaccount_acct.md) | `bronze."b_interestexp_acct"` |
| `B_UNIDENTIFIED_ACCT` | `bigint` |  | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.C_BANKACCOUNT_ACCT.B_UNIDENTIFIED_ACCT](../../../source/tables/adempiere.c_bankaccount_acct.md) | `bronze."b_unidentified_acct"` |
| `B_UNALLOCATEDCASH_ACCT` | `bigint` |  | not_null, relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.C_BANKACCOUNT_ACCT.B_UNALLOCATEDCASH_ACCT](../../../source/tables/adempiere.c_bankaccount_acct.md) | `bronze."b_unallocatedcash_acct"` |
| `B_PAYMENTSELECT_ACCT` | `bigint` |  | not_null, relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.C_BANKACCOUNT_ACCT.B_PAYMENTSELECT_ACCT](../../../source/tables/adempiere.c_bankaccount_acct.md) | `bronze."b_paymentselect_acct"` |
| `B_SETTLEMENTGAIN_ACCT` | `bigint` |  | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.C_BANKACCOUNT_ACCT.B_SETTLEMENTGAIN_ACCT](../../../source/tables/adempiere.c_bankaccount_acct.md) | `bronze."b_settlementgain_acct"` |
| `B_SETTLEMENTLOSS_ACCT` | `bigint` |  | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.C_BANKACCOUNT_ACCT.B_SETTLEMENTLOSS_ACCT](../../../source/tables/adempiere.c_bankaccount_acct.md) | `bronze."b_settlementloss_acct"` |
| `B_REVALUATIONGAIN_ACCT` | `bigint` |  | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.C_BANKACCOUNT_ACCT.B_REVALUATIONGAIN_ACCT](../../../source/tables/adempiere.c_bankaccount_acct.md) | `bronze."b_revaluationgain_acct"` |
| `B_REVALUATIONLOSS_ACCT` | `bigint` |  | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.C_BANKACCOUNT_ACCT.B_REVALUATIONLOSS_ACCT](../../../source/tables/adempiere.c_bankaccount_acct.md) | `bronze."b_revaluationloss_acct"` |
| `C_BANKACCOUNT_ACCT_UU` | `varchar` |  |  | [ADEMPIERE.C_BANKACCOUNT_ACCT.C_BANKACCOUNT_ACCT_UU](../../../source/tables/adempiere.c_bankaccount_acct.md) | `bronze."c_bankaccount_acct_uu"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| _model_ | unique combination (C_BANKACCOUNT_ID, C_ACCTSCHEMA_ID) | primary-key | the source's primary key | — |
| `C_BANKACCOUNT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `C_BANKACCOUNT_ID` | relationships → ADEMPIERE__C_BANKACCOUNT."C_BANKACCOUNT_ID" | foreign-key | foreign key CBANKACCOUNT_CBANKACCTACCT | — |
| `C_ACCTSCHEMA_ID` | not_null | not-null | the source column is NOT NULL | — |
| `C_ACCTSCHEMA_ID` | relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID" | foreign-key | foreign key CACCTSCHEMA_CBANKACCOUNTACCT | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `B_INTRANSIT_ACCT` | not_null | not-null | the source column is NOT NULL | — |
| `B_INTRANSIT_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key VC_BINTRANSIT_CBANKACCOUNT | — |
| `B_ASSET_ACCT` | not_null | not-null | the source column is NOT NULL | — |
| `B_ASSET_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key VC_BASSET_CBANKACCOUNT | — |
| `B_EXPENSE_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key VC_BEXPENSE_CBANKACCOUNT | — |
| `B_INTERESTREV_ACCT` | not_null | not-null | the source column is NOT NULL | — |
| `B_INTERESTREV_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key VC_BINTERESTREV_CBANKACCOUNT | — |
| `B_INTERESTEXP_ACCT` | not_null | not-null | the source column is NOT NULL | — |
| `B_INTERESTEXP_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key VC_BINTERESTEXP_CBANKACCOUNT | — |
| `B_UNIDENTIFIED_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key VC_BUNIDENTIFIED_CBANKACCOUNT | — |
| `B_UNALLOCATEDCASH_ACCT` | not_null | not-null | the source column is NOT NULL | — |
| `B_UNALLOCATEDCASH_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key VC_BUNALLOCATEDCASH_CBANKACCOU | — |
| `B_PAYMENTSELECT_ACCT` | not_null | not-null | the source column is NOT NULL | — |
| `B_PAYMENTSELECT_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key VC_BPAYMENTSELECT_CBANKACCOUNT | — |
| `B_SETTLEMENTGAIN_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key VC_BSETTLEMENTGAIN_CBANKACCOUN | — |
| `B_SETTLEMENTLOSS_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key VC_BSETTLEMENTLOSS_CBANKACCOUN | — |
| `B_REVALUATIONGAIN_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key VC_BREVALUATIONGAIN_CBANKACCOU | — |
| `B_REVALUATIONLOSS_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key VC_BREVALUATIONLOSS_CBANKACCOU | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='C_BANKACCOUNT_ACCT') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'C_BANKACCOUNT_ACCT') }}
)

select
    "C_BANKACCOUNT_ID",
    "C_ACCTSCHEMA_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "B_INTRANSIT_ACCT",
    "B_ASSET_ACCT",
    "B_EXPENSE_ACCT",
    "B_INTERESTREV_ACCT",
    "B_INTERESTEXP_ACCT",
    "B_UNIDENTIFIED_ACCT",
    "B_UNALLOCATEDCASH_ACCT",
    "B_PAYMENTSELECT_ACCT",
    "B_SETTLEMENTGAIN_ACCT",
    "B_SETTLEMENTLOSS_ACCT",
    "B_REVALUATIONGAIN_ACCT",
    "B_REVALUATIONLOSS_ACCT",
    "C_BANKACCOUNT_ACCT_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from bronze
```
