---
title: "TR-363 ADEMPIERE__C_BANKACCOUNT_ACCT"
order: 762
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.f44477
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-363 ADEMPIERE__C_BANKACCOUNT_ACCT

How `silver_ADEMPIERE.C_BANKACCOUNT_ACCT` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-363 |
| Input | `bronze_idem_ADEMPIERE.C_BANKACCOUNT_ACCT` (from [ADEMPIERE.C_BANKACCOUNT_ACCT](../../source/data-model/c/c_bankaccount_acct.md)) |
| Output | `silver_ADEMPIERE.C_BANKACCOUNT_ACCT` — [model page](../../target/silver/tables/adempiere__c_bankaccount_acct.md) |
| Type | standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_BANKACCOUNT_ACCT`.
2. (bronze) Keep every input column.
3. (result) Read `bronze`.
4. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
5. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
6. (result) Pass through `C_BANKACCOUNT_ID`, `C_ACCTSCHEMA_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `B_INTRANSIT_ACCT`, `B_ASSET_ACCT`, `B_EXPENSE_ACCT`, `B_INTERESTREV_ACCT` and 9 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1756 | `silver_ADEMPIERE.C_BANKACCOUNT_ACCT`: `AD_CLIENT_ID`, `AD_ORG_ID`, `B_ASSET_ACCT`, `B_INTERESTEXP_ACCT`, `B_INTERESTREV_ACCT`, `B_INTRANSIT_ACCT`, `B_PAYMENTSELECT_ACCT`, `B_UNALLOCATEDCASH_ACCT`, `CREATED`, `CREATEDBY`, `C_ACCTSCHEMA_ID`, `C_BANKACCOUNT_ID`, `ISACTIVE`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (15 columns): not run 15 |
| CON-2600 | `silver_ADEMPIERE.C_BANKACCOUNT_ACCT` has one row per `C_BANKACCOUNT_ID`, `C_ACCTSCHEMA_ID`. | unique combination (C_BANKACCOUNT_ID, C_ACCTSCHEMA_ID): not run |

- **14 foreign key rules** of one kind, like `ADEMPIERE__C_BANKACCOUNT_ACCT`.`B_ASSET_ACCT` references ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" on `B_ASSET_ACCT`, `B_EXPENSE_ACCT`, `B_INTERESTEXP_ACCT`, `B_INTERESTREV_ACCT`, `B_INTRANSIT_ACCT`, `B_PAYMENTSELECT_ACCT`, `B_REVALUATIONGAIN_ACCT`, `B_REVALUATIONLOSS_ACCT`, `B_SETTLEMENTGAIN_ACCT`, `B_SETTLEMENTLOSS_ACCT`, `B_UNALLOCATEDCASH_ACCT`, `B_UNIDENTIFIED_ACCT`, `C_ACCTSCHEMA_ID`, `C_BANKACCOUNT_ID` (CON-4373 to CON-4386; tests: not run 14).

## Error handling

- No row is dropped by a filter.
- 30 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.C_BANKACCOUNT_ACCT` — [model page](../../target/silver/tables/adempiere__c_bankaccount_acct.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__c_bankaccount_acct-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
