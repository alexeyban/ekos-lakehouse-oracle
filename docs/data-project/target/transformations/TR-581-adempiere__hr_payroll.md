---
title: "TR-581 ADEMPIERE__HR_PAYROLL"
order: 980
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.abf50e
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-581 ADEMPIERE__HR_PAYROLL

How `silver_ADEMPIERE.HR_PAYROLL` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-581 |
| Input | `bronze_idem_ADEMPIERE.HR_PAYROLL` (from [ADEMPIERE.HR_PAYROLL](../../source/data-model/hr/hr_payroll.md)) |
| Output | `silver_ADEMPIERE.HR_PAYROLL` — [model page](../../target/silver/tables/adempiere__hr_payroll.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.HR_PAYROLL`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `HR_PAYROLL_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `HR_PAYROLL_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `PROCESSED` = computed as `CASE "PROCESSED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `PROCESSING` = computed as `CASE "PROCESSING" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
13. (result) Pass through `NAME`, `VALUE`, `AD_PRINTFORMAT_ID`, `C_CHARGE_ID`, `CREATED`, `CREATEDBY`, `DESCRIPTION`, `HR_CONTRACT_ID`, `AD_CLIENT_ID`, `PAYMENTRULE`, `UPDATED`, `UPDATEDBY` and 3 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1973 | `silver_ADEMPIERE.HR_PAYROLL`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `HR_CONTRACT_ID`, `HR_PAYROLL_ID`, `ISACTIVE`, `NAME`, `PAYMENTRULE`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (11 columns): not run 11 |
| CON-2816 | `silver_ADEMPIERE.HR_PAYROLL` has one row per `HR_PAYROLL_ID`. | unique: not run |
| CON-370 | `ADEMPIERE__HR_PAYROLL`.`PAYMENTRULE`: accepted values `A` Direct Deposit, `C` Credit Card, `D` Direct Debit, `K` Check, `T` Account, `X` Cash (from application code). | accepted values `A` Direct Deposit, `C` Credit Card, `D` Direct Debit, `K` Check, `T` Account, `X` Cash: not run |
| CON-5410 | `ADEMPIERE__HR_PAYROLL`.`AD_PRINTFORMAT_ID` references ADEMPIERE__AD_PRINTFORMAT."AD_PRINTFORMAT_ID". | relationships → ADEMPIERE__AD_PRINTFORMAT."AD_PRINTFORMAT_ID": not run |
| CON-5411 | `ADEMPIERE__HR_PAYROLL`.`C_CHARGE_ID` references ADEMPIERE__C_CHARGE."C_CHARGE_ID". | relationships → ADEMPIERE__C_CHARGE."C_CHARGE_ID": not run |
| CON-5412 | `ADEMPIERE__HR_PAYROLL`.`HR_CONTRACT_ID` references ADEMPIERE__HR_CONTRACT."HR_CONTRACT_ID". | relationships → ADEMPIERE__HR_CONTRACT."HR_CONTRACT_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each HR_PAYROLL_ID; rows deleted in the source (tombstones).
- 15 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 1 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.HR_PAYROLL` — [model page](../../target/silver/tables/adempiere__hr_payroll.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__hr_payroll-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
