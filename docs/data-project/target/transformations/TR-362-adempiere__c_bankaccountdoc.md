---
title: "TR-362 ADEMPIERE__C_BANKACCOUNTDOC"
order: 761
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.63dc20
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-362 ADEMPIERE__C_BANKACCOUNTDOC

How `silver_ADEMPIERE.C_BANKACCOUNTDOC` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-362 |
| Input | `bronze_idem_ADEMPIERE.C_BANKACCOUNTDOC` (from [ADEMPIERE.C_BANKACCOUNTDOC](../../source/data-model/c/c_bankaccountdoc.md)) |
| Output | `silver_ADEMPIERE.C_BANKACCOUNTDOC` — [model page](../../target/silver/tables/adempiere__c_bankaccountdoc.md) |
| Type | standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_BANKACCOUNTDOC`.
2. (bronze) Keep every input column.
3. (result) Read `bronze`.
4. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
5. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
6. (result) Pass through `C_BANKACCOUNTDOC_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `C_BANKACCOUNT_ID`, `NAME`, `DESCRIPTION`, `PAYMENTRULE`, `CURRENTNEXT` and 2 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1755 | `silver_ADEMPIERE.C_BANKACCOUNTDOC`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `CURRENTNEXT`, `C_BANKACCOUNTDOC_ID`, `C_BANKACCOUNT_ID`, `ISACTIVE`, `NAME`, `PAYMENTRULE`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (12 columns): not run 12 |
| CON-239 | `ADEMPIERE__C_BANKACCOUNTDOC`.`PAYMENTRULE`: accepted values `B` Cash, `D` Direct Debit, `K` Credit Card, `M` Mixed POS Payment, `P` On Credit, `S` Check, `T` Direct Deposit (from application code). | accepted values `B` Cash, `D` Direct Debit, `K` Credit Card, `M` Mixed POS Payment, `P` On Credit, `S` Check, `T` Direct Deposit: not run |
| CON-2599 | `silver_ADEMPIERE.C_BANKACCOUNTDOC` has one row per `C_BANKACCOUNTDOC_ID`. | unique: not run |
| CON-4371 | `ADEMPIERE__C_BANKACCOUNTDOC`.`CHECK_PRINTFORMAT_ID` references ADEMPIERE__AD_PRINTFORMAT."AD_PRINTFORMAT_ID". | relationships → ADEMPIERE__AD_PRINTFORMAT."AD_PRINTFORMAT_ID": not run |
| CON-4372 | `ADEMPIERE__C_BANKACCOUNTDOC`.`C_BANKACCOUNT_ID` references ADEMPIERE__C_BANKACCOUNT."C_BANKACCOUNT_ID". | relationships → ADEMPIERE__C_BANKACCOUNT."C_BANKACCOUNT_ID": not run |

## Error handling

- No row is dropped by a filter.
- 15 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 1 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.C_BANKACCOUNTDOC` — [model page](../../target/silver/tables/adempiere__c_bankaccountdoc.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__c_bankaccountdoc-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
