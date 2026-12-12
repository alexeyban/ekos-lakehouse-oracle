---
title: "TR-429 ADEMPIERE__C_DUNNINGRUNLINE"
order: 828
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.15c593
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-429 ADEMPIERE__C_DUNNINGRUNLINE

How `silver_ADEMPIERE.C_DUNNINGRUNLINE` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-429 |
| Input | `bronze_idem_ADEMPIERE.C_DUNNINGRUNLINE` (from [ADEMPIERE.C_DUNNINGRUNLINE](../../source/data-model/c/c_dunningrunline.md)) |
| Output | `silver_ADEMPIERE.C_DUNNINGRUNLINE` — [model page](../../target/silver/tables/adempiere__c_dunningrunline.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_DUNNINGRUNLINE`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `C_DUNNINGRUNLINE_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `C_DUNNINGRUNLINE_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `PROCESSED` = computed as `CASE "PROCESSED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `ISINDISPUTE` = computed as `CASE "ISINDISPUTE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
13. (result) Pass through `C_DUNNINGRUNLINE_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `C_DUNNINGRUNENTRY_ID`, `C_INVOICE_ID`, `C_PAYMENT_ID`, `AMT`, `CONVERTEDAMT` and 8 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1822 | `silver_ADEMPIERE.C_DUNNINGRUNLINE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AMT`, `CONVERTEDAMT`, `CREATED`, `CREATEDBY`, `C_DUNNINGRUNENTRY_ID`, `C_DUNNINGRUNLINE_ID`, `DAYSDUE`, `FEEAMT`, `INTERESTAMT`, `ISACTIVE`, `ISINDISPUTE`, `OPENAMT`, `PROCESSED`, `TIMESDUNNED`, `TOTALAMT`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (19 columns): not run 19 |
| CON-2666 | `silver_ADEMPIERE.C_DUNNINGRUNLINE` has one row per `C_DUNNINGRUNLINE_ID`. | unique: not run |
| CON-4654 | `ADEMPIERE__C_DUNNINGRUNLINE`.`C_DUNNINGRUNENTRY_ID` references ADEMPIERE__C_DUNNINGRUNENTRY."C_DUNNINGRUNENTRY_ID". | relationships → ADEMPIERE__C_DUNNINGRUNENTRY."C_DUNNINGRUNENTRY_ID": not run |
| CON-4655 | `ADEMPIERE__C_DUNNINGRUNLINE`.`C_INVOICEPAYSCHEDULE_ID` references ADEMPIERE__C_INVOICEPAYSCHEDULE."C_INVOICEPAYSCHEDULE_ID". | relationships → ADEMPIERE__C_INVOICEPAYSCHEDULE."C_INVOICEPAYSCHEDULE_ID": not run |
| CON-4656 | `ADEMPIERE__C_DUNNINGRUNLINE`.`C_INVOICE_ID` references ADEMPIERE__C_INVOICE."C_INVOICE_ID". | relationships → ADEMPIERE__C_INVOICE."C_INVOICE_ID": not run |
| CON-4657 | `ADEMPIERE__C_DUNNINGRUNLINE`.`C_PAYMENT_ID` references ADEMPIERE__C_PAYMENT."C_PAYMENT_ID". | relationships → ADEMPIERE__C_PAYMENT."C_PAYMENT_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each C_DUNNINGRUNLINE_ID; rows deleted in the source (tombstones).
- 24 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.C_DUNNINGRUNLINE` — [model page](../../target/silver/tables/adempiere__c_dunningrunline.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__c_dunningrunline-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
