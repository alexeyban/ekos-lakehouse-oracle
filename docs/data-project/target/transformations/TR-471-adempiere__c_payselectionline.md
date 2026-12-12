---
title: "TR-471 ADEMPIERE__C_PAYSELECTIONLINE"
order: 870
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.ddea8d
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-471 ADEMPIERE__C_PAYSELECTIONLINE

How `silver_ADEMPIERE.C_PAYSELECTIONLINE` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-471 |
| Input | `bronze_idem_ADEMPIERE.C_PAYSELECTIONLINE` (from [ADEMPIERE.C_PAYSELECTIONLINE](../../source/data-model/c/c_payselectionline.md)) |
| Output | `silver_ADEMPIERE.C_PAYSELECTIONLINE` — [model page](../../target/silver/tables/adempiere__c_payselectionline.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_PAYSELECTIONLINE`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `C_PAYSELECTIONLINE_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `C_PAYSELECTIONLINE_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISMANUAL` = computed as `CASE "ISMANUAL" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `PROCESSED` = computed as `CASE "PROCESSED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) `ISSOTRX` = computed as `CASE "ISSOTRX" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
13. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
14. (result) Pass through `C_PAYSELECTIONLINE_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `C_PAYSELECTION_ID`, `LINE`, `DESCRIPTION`, `PAYMENTRULE`, `C_INVOICE_ID` and 7 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1864 | `silver_ADEMPIERE.C_PAYSELECTIONLINE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_INVOICE_ID`, `C_PAYSELECTIONLINE_ID`, `C_PAYSELECTION_ID`, `DIFFERENCEAMT`, `DISCOUNTAMT`, `ISACTIVE`, `ISMANUAL`, `ISSOTRX`, `LINE`, `OPENAMT`, `PAYAMT`, `PAYMENTRULE`, `PROCESSED`, `UPDATED`, `UPDATEDBY`, `WRITEOFFAMT` never NULL. | not_null (20 columns): not run 20 |
| CON-2708 | `silver_ADEMPIERE.C_PAYSELECTIONLINE` has one row per `C_PAYSELECTIONLINE_ID`. | unique: not run |
| CON-315 | `ADEMPIERE__C_PAYSELECTIONLINE`.`PAYMENTRULE`: accepted values `B` Cash, `D` Direct Debit, `K` Credit Card, `M` Mixed POS Payment, `P` On Credit, `S` Check, `T` Direct Deposit (from application code). | accepted values `B` Cash, `D` Direct Debit, `K` Credit Card, `M` Mixed POS Payment, `P` On Credit, `S` Check, `T` Direct Deposit: not run |
| CON-4918 | `ADEMPIERE__C_PAYSELECTIONLINE`.`C_INVOICE_ID` references ADEMPIERE__C_INVOICE."C_INVOICE_ID". | relationships → ADEMPIERE__C_INVOICE."C_INVOICE_ID": not run |
| CON-4919 | `ADEMPIERE__C_PAYSELECTIONLINE`.`C_PAYSELECTIONCHECK_ID` references ADEMPIERE__C_PAYSELECTIONCHECK."C_PAYSELECTIONCHECK_ID". | relationships → ADEMPIERE__C_PAYSELECTIONCHECK."C_PAYSELECTIONCHECK_ID": not run |
| CON-4920 | `ADEMPIERE__C_PAYSELECTIONLINE`.`C_PAYSELECTION_ID` references ADEMPIERE__C_PAYSELECTION."C_PAYSELECTION_ID". | relationships → ADEMPIERE__C_PAYSELECTION."C_PAYSELECTION_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each C_PAYSELECTIONLINE_ID; rows deleted in the source (tombstones).
- 24 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 1 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.C_PAYSELECTIONLINE` — [model page](../../target/silver/tables/adempiere__c_payselectionline.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__c_payselectionline-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
