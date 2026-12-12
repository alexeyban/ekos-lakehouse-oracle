---
title: "TR-389 ADEMPIERE__C_CASHLINE"
order: 788
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.4fdab2
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-389 ADEMPIERE__C_CASHLINE

How `silver_ADEMPIERE.C_CASHLINE` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-389 |
| Input | `bronze_idem_ADEMPIERE.C_CASHLINE` (from [ADEMPIERE.C_CASHLINE](../../source/data-model/c/c_cashline.md)) |
| Output | `silver_ADEMPIERE.C_CASHLINE` — [model page](../../target/silver/tables/adempiere__c_cashline.md) |
| Type | standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_CASHLINE`.
2. (bronze) Keep every input column.
3. (result) Read `bronze`.
4. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
5. (result) `ISGENERATED` = computed as `CASE "ISGENERATED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
6. (result) `PROCESSED` = computed as `CASE "PROCESSED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
7. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
8. (result) Pass through `C_CASHLINE_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `C_CASH_ID`, `LINE`, `DESCRIPTION`, `CASHTYPE`, `C_BANKACCOUNT_ID` and 8 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1782 | `silver_ADEMPIERE.C_CASHLINE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AMOUNT`, `CASHTYPE`, `CREATED`, `CREATEDBY`, `C_CASHLINE_ID`, `C_CASH_ID`, `ISACTIVE`, `LINE`, `PROCESSED`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (13 columns): not run 13 |
| CON-262 | `ADEMPIERE__C_CASHLINE`.`CASHTYPE`: accepted values `C` Charge, `D` Difference, `E` General Expense, `I` Invoice, `R` General Receipts, `T` Bank Account Transfer (from application code). | accepted values `C` Charge, `D` Difference, `E` General Expense, `I` Invoice, `R` General Receipts, `T` Bank Account Transfer: not run |
| CON-2626 | `silver_ADEMPIERE.C_CASHLINE` has one row per `C_CASHLINE_ID`. | unique: not run |

- **6 foreign key rules** of one kind, like `ADEMPIERE__C_CASHLINE`.`C_BANKACCOUNT_ID` references ADEMPIERE__C_BANKACCOUNT."C_BANKACCOUNT_ID" on `C_BANKACCOUNT_ID`, `C_CASH_ID`, `C_CHARGE_ID`, `C_CURRENCY_ID`, `C_INVOICE_ID`, `C_PAYMENT_ID` (CON-4514 to CON-4519; tests: not run 6).

## Error handling

- No row is dropped by a filter.
- 20 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 1 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.C_CASHLINE` — [model page](../../target/silver/tables/adempiere__c_cashline.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__c_cashline-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
