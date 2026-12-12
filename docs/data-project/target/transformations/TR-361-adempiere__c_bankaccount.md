---
title: "TR-361 ADEMPIERE__C_BANKACCOUNT"
order: 760
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.457a60
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-361 ADEMPIERE__C_BANKACCOUNT

How `silver_ADEMPIERE.C_BANKACCOUNT` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-361 |
| Input | `bronze_idem_ADEMPIERE.C_BANKACCOUNT` (from [ADEMPIERE.C_BANKACCOUNT](../../source/data-model/c/c_bankaccount.md)) |
| Output | `silver_ADEMPIERE.C_BANKACCOUNT` — [model page](../../target/silver/tables/adempiere__c_bankaccount.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_BANKACCOUNT`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `C_BANKACCOUNT_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `C_BANKACCOUNT_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISDEFAULT` = computed as `CASE "ISDEFAULT" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
12. (result) Pass through `C_BANKACCOUNT_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `C_BANK_ID`, `C_CURRENCY_ID`, `BANKACCOUNTTYPE`, `ACCOUNTNO`, `CURRENTBALANCE` and 8 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1754 | `silver_ADEMPIERE.C_BANKACCOUNT`: `ACCOUNTNO`, `AD_CLIENT_ID`, `AD_ORG_ID`, `BANKACCOUNTTYPE`, `CREATED`, `CREATEDBY`, `CREDITLIMIT`, `CURRENTBALANCE`, `C_BANKACCOUNT_ID`, `C_BANK_ID`, `C_CURRENCY_ID`, `ISACTIVE`, `ISDEFAULT`, `NAME`, `UPDATED`, `UPDATEDBY`, `VALUE` never NULL. | not_null (17 columns): not run 17 |
| CON-238 | `ADEMPIERE__C_BANKACCOUNT`.`BANKACCOUNTTYPE`: accepted values `B` Cash, `C` Checking, `D` Card, `S` Savings (from application code). | accepted values `B` Cash, `C` Checking, `D` Card, `S` Savings: not run |
| CON-2598 | `silver_ADEMPIERE.C_BANKACCOUNT` has one row per `C_BANKACCOUNT_ID`. | unique: not run |
| CON-4369 | `ADEMPIERE__C_BANKACCOUNT`.`C_BANK_ID` references ADEMPIERE__C_BANK."C_BANK_ID". | relationships → ADEMPIERE__C_BANK."C_BANK_ID": not run |
| CON-4370 | `ADEMPIERE__C_BANKACCOUNT`.`C_CURRENCY_ID` references ADEMPIERE__C_CURRENCY."C_CURRENCY_ID". | relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each C_BANKACCOUNT_ID; rows deleted in the source (tombstones).
- 20 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 1 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.C_BANKACCOUNT` — [model page](../../target/silver/tables/adempiere__c_bankaccount.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__c_bankaccount-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
